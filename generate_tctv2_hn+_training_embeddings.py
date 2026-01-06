import torch
import os
import numpy as np
from tqdm import tqdm
from faiss import read_index
from torch.utils.data import DataLoader, Dataset
from transformers import BertModel, BertTokenizer


class TCT_ColBERT_MSMARCO_Datasets(Dataset):
    def __init__(self, tokenizer, qids, queries, pids):
        self.max_length = 36
        self.pids = pids
        self.qids = qids
        self.queries = queries
        self.tokenizer = tokenizer

    def __getitem__(self, index):
        pid = self.pids[index]
        qid = self.qids[index]
        query = self.queries[index]
        inputs = self.tokenizer(
            '[CLS] [Q] ' + query + '[MASK]' * self.max_length,
            max_length=self.max_length,
            truncation=True,
            add_special_tokens=False,
            return_tensors='pt'
        )
        return inputs["input_ids"][0], inputs["attention_mask"][0], inputs["token_type_ids"][0], qid, pid

    def __len__(self):
        return len(self.pids)


def generate_query_embedding(tokenizer, qids, queries, index, pids, model):
    res = []
    dataset = TCT_ColBERT_MSMARCO_Datasets(tokenizer, qids, queries, pids)
    batch_size = 512
    dataloader = DataLoader(dataset, batch_size=batch_size, drop_last=False, shuffle=False, num_workers=4,
                            pin_memory=True)
    for batch in tqdm(dataloader, desc='Generating TCT V2 HN+ Query Embedding'):
        model.eval()
        query_inputs, attention_mask, type_id, batch_qids, batch_pids = batch
        with torch.no_grad():
            inputs = {
                "input_ids": query_inputs.long(),
                "attention_mask": attention_mask.long(),
                "token_type_ids": type_id.int()}
            outputs = model(**inputs)
            embeddings = outputs.last_hidden_state.detach().cpu().numpy()
            q_embs = np.average(embeddings[:, 4:, :], axis=-2).flatten()
            q_embs = q_embs.reshape(-1, 768)
            passage_embeddings = get_passage_embeddings(index, batch_pids)
            for ind, value in enumerate(batch_qids):
                res.append([batch_qids[ind], q_embs[ind], batch_pids[ind], passage_embeddings[ind]])
    return res


def get_passage_embeddings(index, pids):
    passage_embeddings = []
    for pid in pids:
        passage_embedding = index.reconstruct(int(pid))
        passage_embeddings.append(passage_embedding)
    return passage_embeddings


if __name__ == '__main__':
    DEVICE = torch.device('cuda' if torch.cuda.is_available() else 'cpu')

    tokenizer = BertTokenizer.from_pretrained('./TCT_V2_HN+_Model')
    model = BertModel.from_pretrained('./TCT_V2_HN+_Model')
    model.to(DEVICE)

    doc_query_file_path = './data/msmarco_passage/train/doc_query_pairs.train.with_qids_pids.tsv'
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
    index = read_index('./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index')
    print(f'Index Loaded')

    all_embeddings = generate_query_embedding(tokenizer, qids, queries, index, pids, model)

    output = open('./data/msmarco_passage/train/tctv2-hn+/doc_query_pairs.train.embeddings.with_qids_pids.tsv', 'a+')

    for ind, embedding in enumerate(all_embeddings):
        output.write(
            f'{embedding[0]}\t{",".join([str(p) for p in list(embedding[1])])}\t{embedding[2]}\t{",".join([str(q) for q in list(embedding[3])])}\n')