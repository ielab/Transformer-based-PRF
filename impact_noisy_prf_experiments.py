# BM25, BM25+RM3, BM25+Rocchio, ANCE PRF, ANCE+Rocchio VPRF, TCTV2+Rocchio VPRF
from pyserini.search import SimpleSearcher
from tqdm import tqdm
import random
import numpy as np
from searcher import Searcher
from faiss import read_index
import faiss
from helper import ANCE, ANCE_MSMARCO_DATASET, TCTV2_MSMARCO_DATASET, AnceEncoder, DISTILBERT_BALANCED_MSMARCO_DATASET
from transformers import RobertaConfig, RobertaTokenizer, BertModel, BertTokenizer, AutoModel, AutoTokenizer
import torch
import argparse
from torch.utils.data import DataLoader
import os

DEVICE = torch.device('cuda:0' if torch.cuda.is_available() else 'cpu')


class AnceQueryEncoder:

    def __init__(self, encoder_dir: str = None, device: str = 'cpu'):
        self.device = device
        self.model = AnceEncoder.from_pretrained(encoder_dir)
        self.model.to(self.device)
        self.tokenizer = RobertaTokenizer.from_pretrained(encoder_dir)

    def encode(self, query: str):
        inputs = self.tokenizer(
            [query],
            max_length=64,
            padding='longest',
            truncation=True,
            add_special_tokens=True,
            return_tensors='pt'
        )
        inputs.to(self.device)
        embeddings = self.model(inputs["input_ids"]).detach().cpu().numpy()
        return embeddings.flatten()

    def prf_encode(self, query: str):

        inputs = self.tokenizer(
            [query],
            max_length=512,
            padding='longest',
            truncation=True,
            add_special_tokens=False,
            return_tensors='pt'
        )
        inputs.to(self.device)
        embeddings = self.model(inputs["input_ids"]).detach().cpu().numpy()
        return embeddings.flatten()


class AutoQueryEncoder:
    def __init__(self, encoder_dir: str = None, device: str = 'cpu'):
        self.device = device
        self.model = AutoModel.from_pretrained(encoder_dir)
        self.model.to(self.device)
        self.tokenizer = AutoTokenizer.from_pretrained(encoder_dir)

    def prf_encode(self, query: str):
        inputs = self.tokenizer(
            query,
            padding='longest',
            truncation=True,
            add_special_tokens=True,
            return_tensors='pt'
        )
        inputs.to(self.device)
        outputs = self.model(**inputs)
        embeddings = outputs[0][:, 0, :].detach().cpu().numpy()
        return embeddings.flatten()


class TctColBertQueryEncoder:

    def __init__(self, encoder_dir: str = None, device: str = 'cpu'):
        self.device = device
        self.model = BertModel.from_pretrained(encoder_dir)
        self.model.to(self.device)
        self.tokenizer = BertTokenizer.from_pretrained(encoder_dir)

    def encode(self, query: str):
        max_length = 36  # hardcode for now
        inputs = self.tokenizer(
            '[CLS] [Q] ' + query + '[MASK]' * max_length,
            max_length=max_length,
            truncation=True,
            add_special_tokens=False,
            return_tensors='pt'
        )
        inputs.to(self.device)
        outputs = self.model(**inputs)
        embeddings = outputs.last_hidden_state.detach().cpu().numpy()
        return np.average(embeddings[:, 4:, :], axis=-2).flatten()

    def prf_encode(self, query: str):
        inputs = self.tokenizer(
            '[CLS] [Q] ' + query + '[MASK]' * 512,
            max_length=512,
            truncation=True,
            add_special_tokens=False,
            return_tensors='pt'
        )
        inputs.to(self.device)
        outputs = self.model(**inputs)
        embeddings = outputs.last_hidden_state.detach().cpu().numpy()
        return np.average(embeddings[:, 4:, :], axis=-2).flatten()


def generate_distilbert_balanced_query_embedding(args, model):
    query_embeddings = dict()
    dataset = DISTILBERT_BALANCED_MSMARCO_DATASET(args.tokenizer, args.query_file)
    dataloader = DataLoader(dataset, batch_size=64, drop_last=False, shuffle=False, num_workers=4, pin_memory=True)

    for batch in tqdm(dataloader, desc='Generating DistilBERT Balanced Query Embedding'):
        model.eval()
        input_ids, attention_mask, qids = batch
        with torch.no_grad():
            inputs = {
                "input_ids": input_ids.long(),
                "attention_mask": attention_mask.long()
            }
            outputs = model(**inputs)
            embeddings = outputs[0][:, 0, :].detach().cpu().numpy()
            for ind, value in enumerate(qids):
                query_embeddings[qids[ind]] = embeddings[ind]
    return query_embeddings


def generate_ance_query_embedding(args, model):
    query_embeddings = dict()
    dataset = ANCE_MSMARCO_DATASET(args.tokenizer, args.query_file, 64)
    dataloader = DataLoader(dataset, batch_size=64, drop_last=False, shuffle=False, num_workers=4,
                            pin_memory=True)
    for batch in tqdm(dataloader, desc="Generating ANCE Query Embedding"):
        model.eval()
        query_inputs, attention_mask, qids = batch
        with torch.no_grad():
            inputs = {
                "input_ids": query_inputs.long(),
                "attention_mask": attention_mask.long()}
            output = model.query_emb(**inputs)
            sequence_embeddings = output.detach().cpu().numpy().astype('float32')
            for ind, value in enumerate(qids):
                query_embeddings[qids[ind]] = sequence_embeddings[ind]
    return query_embeddings


def generate_tctv2_query_embedding(args, model):
    query_embeddings = dict()
    dataset = TCTV2_MSMARCO_DATASET(args.tokenizer, args.query_file)
    dataloader = DataLoader(dataset, batch_size=64, drop_last=False, shuffle=False, num_workers=4, pin_memory=True)

    for batch in tqdm(dataloader, desc='Generating TCTV2 HN+ Query Embedding'):
        model.eval()
        input_ids, attention_mask, token_type_ids, qids = batch
        with torch.no_grad():
            inputs = {
                "input_ids": input_ids.long(),
                "attention_mask": attention_mask.long(),
                "token_type_ids": token_type_ids.long()
            }
            outputs = model(**inputs)
            embeddings = outputs.last_hidden_state.detach().cpu().numpy().astype('float32')
            q_embeds = np.average(embeddings[:, 4:, :], axis=-2)
            for ind, value in enumerate(qids):
                query_embeddings[qids[ind]] = q_embeds[ind]
    return query_embeddings


def read_query_file(query_path):
    query_dict = dict()
    total = sum(1 for _ in open(query_path))
    for line in tqdm(open(query_path), desc='Load Query File', total=total):
        [qid, query] = line.strip().split('\t')
        query_dict[qid] = query
    return query_dict


def read_base_runfile(path):
    res_dict = dict()
    total = sum(1 for _ in open(path))
    for line in tqdm(open(path), desc='Loading Base Run File', total=total):
        [qid, _, pid, _, _, _] = line.strip().split()
        if qid not in res_dict:
            res_dict[qid] = [pid]
        else:
            res_dict[qid].append(pid)
    return res_dict


def read_qrels_file(qrels_path, r):
    qrels_dict = dict()
    total = sum(1 for _ in open(qrels_path))
    for line in tqdm(open(qrels_path), desc='Loading QRels File', total=total):
        [qid, _, pid, rel] = line.strip().split()
        if r == 0:
            if int(rel) == 0:
                if qid not in qrels_dict:
                    qrels_dict[qid] = [pid]
                else:
                    qrels_dict[qid].append(pid)
            else:
                continue
        elif r == 1:
            if int(rel) == 1:
                if qid not in qrels_dict:
                    qrels_dict[qid] = [pid]
                else:
                    qrels_dict[qid].append(pid)
            else:
                continue
        else:
            if int(rel) >= 2:
                if qid not in qrels_dict:
                    qrels_dict[qid] = [pid]
                else:
                    qrels_dict[qid].append(pid)
            else:
                continue
    return qrels_dict


def filter_unjudged(res_dict, qrels_dict):
    original = res_dict.copy()
    for qid in res_dict:
        res_pid_set = set(res_dict[qid])
        if qid not in qrels_dict:
            qrels_pid_set = set()
        else:
            qrels_pid_set = set(qrels_dict[qid])
        valid = res_pid_set.intersection(qrels_pid_set)
        res_dict[qid] = list(valid)
    return original, res_dict


def chunks(lst, n):
    """Yield successive n-sized chunks from lst."""
    for i in range(0, len(lst), n):
        yield lst[i:i + n]


def randomly_select_and_split(res_dict, num, chunk_size):
    not_enough = []
    for qid in res_dict:
        if len(res_dict[qid]) < num:
            not_enough.append(qid)
            new_num = len(res_dict[qid])
            while new_num % 3 != 0:
                new_num -= 1
            res_dict[qid] = random.sample(res_dict[qid], new_num)
        else:
            res_dict[qid] = random.sample(res_dict[qid], num)
        res_dict[qid] = list(chunks(res_dict[qid], chunk_size))
    return res_dict, not_enough


def perform_vector_prf(args, searcher, queries, query_embeddings, base_res):
    if args.controlled:
        if args.sample_from == 'base':
            _, res = filter_unjudged(base_res, args.qrels_dict)
            controlled_fb, not_enough = randomly_select_and_split(res, args.doc_num, args.chunk_size)
            logout_path = os.path.join(args.log_output, 'not_enough.log')
            logout = open(logout_path, 'w+')
            logout.write(f'These queries do not have {args.doc_num} required passages: \n{", ".join(not_enough)}')
        else:
            controlled_fb, not_enough = randomly_select_and_split(args.qrels_dict, args.doc_num, args.chunk_size)
            logout_path = os.path.join(args.log_output, 'not_enough.log')
            logout = open(logout_path, 'w+')
            logout.write(f'These queries do not have {args.doc_num} required passages: \n{", ".join(not_enough)}')
        if args.prf_method == 'rocchio':
            for qid in controlled_fb:
                for ind, piece in enumerate(controlled_fb[qid]):
                    qids, scores, doc_ids = rocchio_prf({qid: query_embeddings[qid]}, {qid: piece}, searcher, args)
                    write_results(qids, scores, doc_ids, args, ind)
        elif args.prf_method == 'ance-prf':
            for qid in controlled_fb:
                for ind, piece in enumerate(controlled_fb[qid]):
                    qids, scores, doc_ids = ance_prf({qid: queries[qid]}, {qid: piece}, searcher, args)
                    write_results(qids, scores, doc_ids, args, ind)
        elif args.prf_method == 'tctv2-prf':
            for qid in controlled_fb:
                for ind, piece in enumerate(controlled_fb[qid]):
                    qids, scores, doc_ids = tctv2_prf({qid: queries[qid]}, {qid: piece}, searcher, args)
                    write_results(qids, scores, doc_ids, args, ind)
        elif args.prf_method == 'distilbert-prf':
            for qid in controlled_fb:
                for ind, piece in enumerate(controlled_fb[qid]):
                    qids, scores, doc_ids = distilbert_prf({qid: queries[qid]}, {qid: piece}, searcher, args)
                    write_results(qids, scores, doc_ids, args, ind)
        else:
            raise NotImplementedError()
    else:
        if args.prf_method == 'rocchio':
            qids, scores, doc_ids = rocchio_prf(query_embeddings, base_res, searcher, args)
            write_results(qids, scores, doc_ids, args)
        elif args.prf_method == 'ance-prf':
            qids, scores, doc_ids = ance_prf(queries, base_res, searcher, args)
            write_results(qids, scores, doc_ids, args)
        elif args.prf_method == 'tctv2-prf':
            qids, scores, doc_ids = tctv2_prf(queries, base_res, searcher, args)
            write_results(qids, scores, doc_ids, args)
        elif args.prf_method == 'distilbert-prf':
            qids, scores, doc_ids = distilbert_prf(queries, base_res, searcher, args)
            write_results(qids, scores, doc_ids, args)
        else:
            raise NotImplementedError()


def distilbert_prf(queries, base_res, searcher, args):
    new_query_embeddings = {}
    for qid in queries:
        passage_texts = [queries[qid]]
        prf_pass_ids = base_res[qid][:args.prf_depth]
        for pass_id in prf_pass_ids:
            passage_text = args.sparse_searcher.doc(pass_id).raw()
            passage_texts.append(passage_text)
        full_text = f'{args.prf_query_encoder.tokenizer.cls_token}{args.prf_query_encoder.tokenizer.sep_token.join(passage_texts)}{args.prf_query_encoder.tokenizer.sep_token}'
        emb_q = args.prf_query_encoder.prf_encode(full_text)
        emb_q = emb_q.reshape((1, len(emb_q)))
        new_query_embeddings[qid] = emb_q[0]

    qids, scores, doc_ids, _ = searcher.search(new_query_embeddings, args.hit, False)
    return qids, scores, doc_ids


def tctv2_prf(queries, base_res, searcher, args):
    new_query_embeddings = {}
    for qid in queries:
        passage_texts = [queries[qid]]
        prf_pass_ids = base_res[qid][:args.prf_depth]
        for pass_id in prf_pass_ids:
            passage_text = args.sparse_searcher.doc(pass_id).raw()
            passage_texts.append(passage_text)
        full_text = f'{args.prf_query_encoder.tokenizer.cls_token}{args.prf_query_encoder.tokenizer.sep_token.join(passage_texts)}{args.prf_query_encoder.tokenizer.sep_token}'
        emb_q = args.prf_query_encoder.prf_encode(full_text)
        emb_q = emb_q.reshape((1, len(emb_q)))
        new_query_embeddings[qid] = emb_q[0]

    qids, scores, doc_ids, _ = searcher.search(new_query_embeddings, args.hit, False)
    return qids, scores, doc_ids


def ance_prf(queries, base_res, searcher, args):
    new_query_embeddings = {}
    for qid in queries:
        passage_texts = [queries[qid]]
        prf_pass_ids = base_res[qid][:args.prf_depth]
        for pass_id in prf_pass_ids:
            passage_text = args.sparse_searcher.doc(pass_id).raw()
            passage_texts.append(passage_text)
        full_text = f'{args.prf_query_encoder.tokenizer.cls_token}{args.prf_query_encoder.tokenizer.sep_token.join(passage_texts)}{args.prf_query_encoder.tokenizer.sep_token}'
        emb_q = args.prf_query_encoder.prf_encode(full_text)
        emb_q = emb_q.reshape((1, len(emb_q)))
        new_query_embeddings[qid] = emb_q[0]

    qids, scores, doc_ids, _ = searcher.search(new_query_embeddings, args.hit, False)
    return qids, scores, doc_ids


def rocchio_prf(query_embeddings, base_res, searcher, args):
    new_query_embeddings = {}
    qids = list(query_embeddings.keys())
    for i, qid in enumerate(qids):
        query_embedding = query_embeddings[qid]
        top_pass_ids = base_res[qid][:args.prf_depth]
        passage_embeddings = []
        for prf_pass_id in top_pass_ids:
            passage_embedding = args.index_vector[int(prf_pass_id)]
            passage_embeddings.append(passage_embedding)
        mean_doc_embeddings = [float(v) * float(args.beta) for v in np.mean(passage_embeddings, axis=0)]
        weighted_query_embeddings = [float(q) * float(args.alpha) for q in query_embedding]
        new_query_embeddings[qid] = np.sum(np.vstack((weighted_query_embeddings, mean_doc_embeddings)), axis=0)

    qids, scores, doc_ids, _ = searcher.search(new_query_embeddings, args.hit, False)
    return qids, scores, doc_ids


def write_results(qids, scores, doc_ids, args, ind=None):
    if ind is not None:
        desc = 'Controlled PRF'
        output = open(os.path.join(args.result_output, f'{qids[0]}_{args.prf_depth}_{ind}.res'), 'a+')
    else:
        desc = 'PRF'
        output = open(os.path.join(args.result_output, f'results.res'), 'a+')
    result = []
    for outter_index, docid_set in enumerate(doc_ids):
        for inner_index, did in enumerate(docid_set):
            result.append([qids[outter_index], did, float(scores[outter_index][inner_index])])
    result = sorted(result, key=lambda x: (x[0], x[2]), reverse=True)
    current_qid = result[0][0]
    rank = 1
    for res in result:
        if res[0] != current_qid:
            rank = 1
            output.write(f'{res[0]} Q0 {res[1]} {rank} {res[2]} {desc}\n')
            rank += 1
            current_qid = res[0]
        else:
            output.write(f'{res[0]} Q0 {res[1]} {rank} {res[2]} {desc}\n')
            rank += 1


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--query-file', type=str)
    parser.add_argument("--base-runfile", type=str)
    parser.add_argument("--qrels-file", type=str)
    parser.add_argument("--controlled", action="store_true", default=False)
    parser.add_argument("--sample-from", type=str, help="base or qrels")
    parser.add_argument("--doc-num", type=int)
    parser.add_argument("--chunk-size", type=int)
    parser.add_argument("--rel-level", type=str, metavar="format like this {0:1, 1:2, 2:2, 3:5} if PRF depth 10")
    parser.add_argument("--prf-depth", type=int)
    parser.add_argument("--prf-method", type=str, help="rocchio or ance-prf or distilbert-prf or tctv2-prf")
    parser.add_argument("--result-output", type=str, help="Write Final Result")
    parser.add_argument("--beta", default=0.1, type=float)
    parser.add_argument("--alpha", default=0.9, type=float)
    parser.add_argument("--hit", type=int, default=1000)
    parser.add_argument("--model", type=str)
    parser.add_argument("--model-path", type=str)
    parser.add_argument("--collection-index", type=str)
    parser.add_argument("--ance-prf-encoder", type=str)
    parser.add_argument("--tctv2-prf-encoder", type=str)
    parser.add_argument("--distilbert-prf-encoder", type=str)
    parser.add_argument("--sparse-index", type=str)
    parser.add_argument("--log-output", type=str)
    args = parser.parse_args()

    options = vars(args)

    print('------------------------------------------------------')
    print('Configurations:')
    for k, v in options.items():
        print(f'{k}: {v}')
    print('------------------------------------------------------')
    print('Loading Index...')
    index = read_index(args.collection_index)
    index_array = faiss.vector_to_array(index.xb)
    index_vector = index_array.reshape(-1, 768)
    sparse_searcher = SimpleSearcher(args.sparse_index)
    print(f'Index Loaded')
    print('------------------------------------------------------')

    args.emb_index = index
    args.index_vector = index_vector
    args.sparse_searcher = sparse_searcher

    res_dict = read_base_runfile(args.base_runfile)
    queries = read_query_file(args.query_file)
    qrels_dict = read_qrels_file(args.qrels_file, args.rel_level)
    args.qrels_dict = qrels_dict

    searcher = Searcher(index)

    if args.model == "TCTV2-HN+":
        if args.prf_method == "tctv2-prf":
            prf_query_encoder = TctColBertQueryEncoder(encoder_dir=args.tctv2_prf_encoder, device='cpu')
            args.prf_query_encoder = prf_query_encoder
            perform_vector_prf(args, searcher, queries, None, res_dict)
        else:
            model = BertModel.from_pretrained(args.model_path)
            model.to(DEVICE)
            tokenizer = BertTokenizer.from_pretrained(args.model_path)
            args.tokenizer = tokenizer
            query_embeddings = generate_tctv2_query_embedding(args, model)
            perform_vector_prf(args, searcher, queries, query_embeddings, res_dict)
    elif args.model == "ANCE":
        if args.prf_method == "ance-prf":
            prf_query_encoder = AnceQueryEncoder(encoder_dir=args.ance_prf_encoder, device='cpu')
            args.prf_query_encoder = prf_query_encoder
            perform_vector_prf(args, searcher, queries, None, res_dict)
        else:
            config = RobertaConfig.from_pretrained(
                args.model_path,
            )
            tokenizer = RobertaTokenizer.from_pretrained(
                args.model_path,
                do_lower_case=True,
            )
            args.tokenizer = tokenizer
            model = ANCE.from_pretrained(
                args.model_path,
                config=config,
            )
            model.to(DEVICE)
            query_embeddings = generate_ance_query_embedding(args, model)
            perform_vector_prf(args, searcher, queries, query_embeddings, res_dict)
    elif args.model == "DistilBERT-Balanced":
        if args.prf_method == "distilbert-prf":
            prf_query_encoder = AutoQueryEncoder(encoder_dir=args.distilbert_prf_encoder, device='cpu')
            args.prf_query_encoder = prf_query_encoder
            perform_vector_prf(args, searcher, queries, None, res_dict)
        else:
            model = AutoModel.from_pretrained(args.model_path)
            tokenizer = AutoTokenizer.from_pretrained(args.model_path)
            model.to(DEVICE)
            args.tokenizer = tokenizer
            query_embeddings = generate_distilbert_balanced_query_embedding(args, model)
            perform_vector_prf(args, searcher, queries, query_embeddings, res_dict)
