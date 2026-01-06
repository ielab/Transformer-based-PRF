import torch
import os
from tqdm import tqdm
from faiss import read_index
from torch.utils.data import DataLoader, Dataset
from helper import AnceEncoder
from transformers import RobertaConfig, RobertaTokenizer
from typing import List

DEVICE = torch.device('cuda' if torch.cuda.is_available() else 'cpu')


class ANCE_MSMARCO_DATASET(Dataset):
    def __init__(self, tokenizer, qids, queries, pids, max_length):
        self.max_length = max_length
        self.pids = pids
        self.qids = qids
        self.queries = queries
        self.tokenizer = tokenizer

    def __getitem__(self, index):
        pid = self.pids[index]
        qid = self.qids[index]
        query = self.queries[index]
        # If query, first element of input ids is 0, if passage, first element of input ids is 1
        query_inputs = self.tokenizer(query, add_special_tokens=True, return_tensors="pt",
                                      padding='max_length',
                                      max_length=self.max_length, truncation=True)
        return query_inputs["input_ids"][0], query_inputs["attention_mask"][0], qid, pid

    def __len__(self):
        return len(self.pids)


class AnceQueryEncoder:

    def __init__(self, encoder_dir: str = None, device: str = DEVICE):
        if encoder_dir:
            self.device = device
            self.model = AnceEncoder.from_pretrained(encoder_dir)
            self.model.to(self.device)
            self.model.eval()
            self.tokenizer = RobertaTokenizer.from_pretrained(encoder_dir)

    def prf_batch_encode(self, query: List[str]):
        inputs = self.tokenizer(
            query,
            max_length=512,
            padding='longest',
            truncation=True,
            add_special_tokens=False,
            return_tensors='pt'
        )
        inputs.to(self.device)
        embeddings = self.model(inputs["input_ids"]).detach().cpu().numpy()
        return embeddings


def generate_query_embedding(tokenizer, max_query_length, qids, queries, index, pids, model):
    embeddings = []
    dataset = ANCE_MSMARCO_DATASET(tokenizer, qids, queries, pids, max_query_length)
    batch_size = 512
    dataloader = DataLoader(dataset, batch_size=batch_size, drop_last=False, shuffle=False, num_workers=4,
                            pin_memory=True)
    for batch in tqdm(dataloader, desc="Generating ANCE-PRF Query Embedding"):
        model.eval()
        query_inputs, attention_mask, batch_qids, batch_pids = batch
        with torch.no_grad():
            inputs = {
                "input_ids": query_inputs.long(),
                "attention_mask": attention_mask.long()}
            output = model.query_emb(**inputs)
            sequence_embeddings = output.detach().cpu().numpy().astype('float32')
            passage_embeddings = get_passage_embeddings(index, batch_pids)
            for ind, value in enumerate(batch_qids):
                embeddings.append([batch_qids[ind], sequence_embeddings[ind], batch_pids[ind], passage_embeddings[ind]])
    return embeddings


def get_passage_embeddings(index, pids):
    embeddings = []
    for pid in pids:
        embedding = index.reconstruct(int(pid))
        embeddings.append(embedding)
    return embeddings


if __name__ == '__main__':

    config = RobertaConfig.from_pretrained('./ance_prf_k3_checkpoint')
    tokenizer = RobertaTokenizer.from_pretrained(
        './ance_prf_k3_checkpoint',
        do_lower_case=True,
    )
    model = AnceEncoder.from_pretrained(
        './ance_prf_k3_checkpoint',
        config=config,
    )
    model.to(DEVICE)

    doc_query_file_path = './data/msmarco_passage/train/doc_query_pairs.train.with_qids_pids.tsv'
    ance_res_file_path = './result'
    queries = []
    qids = []
    pids = []

    total_size = sum(1 for _ in open(doc_query_file_path))
    with open(doc_query_file_path, 'r') as f:
        for line in tqdm(f, total=total_size, desc=f"Load: {os.path.basename(doc_query_file_path)}"):
            [qid, query, pid, _] = line.strip().split("\t")
            qids.append(qid)
            pids.append(pid)
            queries.append(query)

    print('Loading Index...')
    index = read_index('./data/trec_deep_2019/index/ANCE_FlatIP_collection.index')
    print(f'Index Loaded')

    embeddings = generate_query_embedding(tokenizer, 64, qids, queries, index, pids, model)

    output = open('./data/msmarco_passage/train/ance-prf/doc_query_pairs.train.embeddings.with_qids_pids.tsv', 'a+')
    for ind, embedding in enumerate(embeddings):
        output.write(
            f'{embedding[0]}\t{",".join([str(p) for p in list(embedding[1])])}\t{embedding[2]}\t{",".join([str(q) for q in list(embedding[3])])}\n')

# qid\tembedding,embedding,embedding\tpid\tembedding,embedding,embedding\n
