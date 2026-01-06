from tqdm import tqdm
import numpy as np
from faiss import read_index
from searcher import Searcher
from timeit import default_timer as timer


print('------------------------------------------------------')
print('Creating Searcher...')
start = timer()
SEARCHER = Searcher(read_index('./data/trec_deep_2019/index/FlatIP_collection.index'))
end = timer()
print(f'Searcher Created Took: {end - start} Seconds')
print('------------------------------------------------------')


doc_query_pair_file = open('./data/msmarco_passage/train/repbert/doc_query_pairs.train.embeddings.with_qids_pids.tsv', 'r')
output = open('./data/msmarco_passage/train/repbert/doc_query_pairs.train.top10_and_random10_10-1000.embeddings.with_pids_qids.tsv', 'a+')
output2 = open('./data/msmarco_passage/train/repbert/doc_query_pairs.train.top10_and_random10_10-1000.embeddings.tsv', 'a+')

qrels_file = open('./data/msmarco_passage/qrels/qrels.train.tsv', 'r')

total_size = sum(1 for _ in open('./data/msmarco_passage/train/repbert/doc_query_pairs.train.embeddings.with_qids_pids.tsv'))

all_query_embeddings = []
all_qids = []
qrels_dict = {}

for qrels_line in qrels_file:
    [qid, _, docid, _] = qrels_line.strip().split('\t')
    if qid not in qrels_dict:
        qrels_dict[qid] = [docid]
    else:
        qrels_dict[qid].append(docid)

for line in tqdm(doc_query_pair_file, desc='Processing Pair File', total=total_size):
    [qid, query, pid, passage] = line.strip().split('\t')
    query_embedding_str = query.strip().split(',')
    query_embedding = [float(q) for q in query_embedding_str]
    all_query_embeddings.append(query_embedding)
    all_qids.append(qid)

all_batchs = [all_query_embeddings[x:x+10000] for x in range(0, len(all_query_embeddings), 10000)]
all_qid_batchs = [all_qids[x:x+10000] for x in range(0, len(all_qids), 10000)]

for b_index, batch in tqdm(enumerate(all_batchs), desc='Processing Batch', total=len(all_batchs)):
    pids, returned_passage_embeddings = SEARCHER.search(batch, 1000)
    qids = all_qid_batchs[b_index]
    for index, returned_passage_embedding in enumerate(returned_passage_embeddings):
        final_list = []
        qid = qids[index]

        pids_in_batch = pids[index]
        rel_pids = qrels_dict[qid]

        ind_dict = dict((k, i) for i, k in enumerate(pids_in_batch))
        inter = set(ind_dict).intersection(rel_pids)
        rel_indices = [ind_dict[x] for x in inter]

        rel_indices_after_top10 = []
        for y in rel_indices:
            if y > 9:
                rel_indices_after_top10.append(y)

        pids_in_batch = list(pids_in_batch)
        for rel_index in rel_indices_after_top10:
            del pids_in_batch[rel_index]

        for rel_index in rel_indices_after_top10:
            returned_passage_embedding = np.delete(returned_passage_embedding, (rel_index), axis=0)

        pids_in_batch = np.array(pids_in_batch)
        top_10 = returned_passage_embedding[:10]
        top_10_pids = pids_in_batch[:10]
        except_top10 = returned_passage_embedding[10:]
        idx = np.random.randint(except_top10.shape[0], size=10)
        selected_passage_embeddings = except_top10[idx, :]
        selected_passage_pids = pids_in_batch[idx]
        all_chosen_pass_pids = np.hstack((top_10_pids, selected_passage_pids))
        str_pids = [str(pid) for pid in all_chosen_pass_pids]
        all_chosen_pass_embeddings = np.concatenate((top_10, selected_passage_embeddings), axis=0)

        for pass_embed in all_chosen_pass_embeddings:
            final_list.append(','.join([str(p) for p in pass_embed]))
        final_str = '\t'.join(final_list)
        output.write(f'{qid}\t{",".join(str_pids)}\t{final_str}\n')
        output2.write(f'{final_str}\n')

# qid\tpid,pid,pid\tembedding,embedding,embedding\tembedding,embedding,embedding\tembedding,embedding,embedding\n
