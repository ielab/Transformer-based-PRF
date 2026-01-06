import torch
import os
from tqdm import tqdm
from helper import RepBERT
from torch.utils.data import Dataset
from torch.utils.data import DataLoader
from transformers import BertConfig
from transformers import BertTokenizer

TOKENIZER = BertTokenizer.from_pretrained('bert-base-uncased')


class MSMARCO_DATASET(Dataset):
    def __init__(self, max_length, passages):
        self.max_length = max_length
        self.passages = passages

    def __getitem__(self, index):
        passage = self.passages[index]
        passage_inputs = TOKENIZER(passage, add_special_tokens=True, return_tensors="pt", padding='max_length',
                                   max_length=self.max_length, truncation=True)
        return passage_inputs["input_ids"][0], passage_inputs["attention_mask"][0]

    def __len__(self):
        return len(self.passages)


def generate_query_embedding(model, queries):
    embeddings = []
    dataset = MSMARCO_DATASET(20, queries)
    batch_size = 64
    dataloader = DataLoader(dataset, batch_size=batch_size, drop_last=False, shuffle=False, num_workers=4, pin_memory=True)
    for batch in tqdm(dataloader, desc="Evaluating"):
        model.eval()
        query_inputs, attention_mask = batch
        with torch.no_grad():
            output = model(query_inputs.to(DEVICE), attention_mask.to(DEVICE))
            sequence_embeddings = output.detach().cpu().numpy().astype('float32')
            for sequence_embedding in sequence_embeddings:
                embeddings.append(sequence_embedding)
    return embeddings


def generate_embeddings(model, passages):
    embeddings = []
    dataset = MSMARCO_DATASET(256, passages)
    batch_size = 64
    dataloader = DataLoader(dataset, batch_size=batch_size, drop_last=False, shuffle=False, num_workers=4, pin_memory=True)
    for batch in tqdm(dataloader, desc="Evaluating"):
        model.eval()
        passage_inputs, attention_mask = batch
        with torch.no_grad():
            output = model(passage_inputs.to(DEVICE), attention_mask.to(DEVICE))
            sequence_embeddings = output.detach().cpu().numpy().astype('float32')
            for sequence_embedding in sequence_embeddings:
                embeddings.append(sequence_embedding)
    return embeddings


if __name__ == '__main__':
    DEVICE = torch.device('cuda' if torch.cuda.is_available() else 'cpu')

    query_config = BertConfig.from_pretrained('./RepBERT_Model')
    query_config.encode_type = "query"
    query_model = RepBERT.from_pretrained('./RepBERT_Model', config=query_config)
    query_model.to(DEVICE)

    pass_config = BertConfig.from_pretrained('./RepBERT_Model')
    pass_config.encode_type = "doc"
    pass_model = RepBERT.from_pretrained('./RepBERT_Model', config=pass_config)
    pass_model.to(DEVICE)

    path = './data/msmarco_passage/train/doc_query_pairs.train.with_qids_pids.tsv'
    queries = []
    passages = []
    qids = []
    pids = []

    total_size = sum(1 for _ in open(path))
    with open(path, 'r') as f:
        for line in tqdm(f, total=total_size, desc=f"Load: {os.path.basename(path)}"):
            [qid, query, pid, passage] = line.strip().split("\t")
            qids.append(qid)
            pids.append(pid)
            queries.append(query)
            passages.append(passage)

    query_embeddings = generate_query_embedding(query_model, queries)
    passage_embeddings = generate_embeddings(pass_model, passages)

    output = open('./data/msmarco_passage/train/repbert/doc_query_pairs.train.embeddings.with_qids_pids.tsv', 'a+')
    for ind, query_embedding in enumerate(query_embeddings):
        output.write(f'{qids[ind]}\t{",".join([str(p) for p in query_embedding])}\t{pids[ind]}\t{",".join([str(q) for q in passage_embeddings[ind]])}\n')

# qid\tembedding,embedding,embedding\tpid\tembedding,embedding,embedding\n
