from tqdm import tqdm

# Total 502939 queries
pair_file_path = './data/msmarco_passage/train/doc_query_pairs.train.with_qids_pids.tsv'

pair_dict = {}
total_pair = sum(1 for _ in open(pair_file_path))
with open(pair_file_path, 'r') as pair_in:
    for pair_line in tqdm(pair_in, total=total_pair, desc='Load Pair'):
        [qid, _, docid, _] = pair_line.strip().split('\t')
        if qid not in pair_dict:
            pair_dict[qid] = [docid]
        else:
            pair_dict[qid].append(docid)

# Total 502930 queries, 9 query do not retrieve anything with BM25
bm25_run_file_path = './data/msmarco_passage/train/doc_query_pair_query_bm25_tuned_k1_0.82_b_0.68.res'

bm25_dict = {}
total_bm25 = sum(1 for _ in open(bm25_run_file_path))
with open(bm25_run_file_path, 'r') as bm25_in:
    for bm25_line in tqdm(bm25_in, total=total_bm25, desc='Load BM25'):
        [query_id, _, passage_id, _, _, _] = bm25_line.strip().split(' ')
        if query_id in pair_dict:
            if passage_id not in pair_dict[query_id]:
                if query_id not in bm25_dict:
                    bm25_dict[query_id] = [passage_id]
                else:
                    bm25_dict[query_id].append(passage_id)
            else:
                continue
        else:
            continue

with open('./data/msmarco_passage/train/bm25_qid_all_pids.txt', 'a+') as bm25_out:
    for key, value in tqdm(bm25_dict.items(), total=len(bm25_dict.keys()), desc='Write File'):
        bm25_out.write(f'{key},{",".join(value)}\n')
