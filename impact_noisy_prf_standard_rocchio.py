from pyserini.index import IndexReader
from pyserini.analysis import get_lucene_analyzer, Analyzer
from pyserini.search import SimpleSearcher
from tqdm import tqdm
import argparse
import random
from collections import defaultdict
import math
from nltk.corpus import stopwords
import nltk
nltk.download('stopwords')
import os


def read_query_file(query_path):
    query_dict = dict()
    total = sum(1 for _ in open(query_path))
    for line in tqdm(open(query_path), desc='Load Query File', total=total):
        [qid, query] = line.strip().split('\t')
        query_dict[qid] = query
    return query_dict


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


def get_standard_rocchio_feedback_passages(base_res, prf_depth):
    base_res_neg = dict()
    for qid in base_res:
        base_res[qid] = base_res[qid][:prf_depth]
        base_res_neg[qid] = base_res[qid][prf_depth:]
    return base_res, base_res_neg


def get_controlled_neg_fb(base_res, controlled_feedback, args):
    base_res_negs = dict()
    for qid in controlled_feedback:
        controlled_negs = []
        for piece in controlled_feedback[qid]:
            if args.sample_from == "qrels":
                temp_base_res = base_res.copy()
                if len(list(set(temp_base_res[qid]).difference(set(piece)))) != args.chunk_size:
                    negs = list(set(temp_base_res[qid]).difference(set(piece)))
                    diff = args.chunk_size - len(negs)
                    negs = negs[diff:]
                    controlled_negs.append(negs)
                else:
                    negs = list(set(temp_base_res[qid]).difference(set(piece)))
                    controlled_negs.append(negs)
            else:
                temp_base_res = base_res.copy()
                negs = list(set(temp_base_res[qid]).difference(set(piece)))
                controlled_negs.append(negs)
        base_res_negs[qid] = controlled_negs
    return controlled_feedback, base_res_negs


def standard_rocchio(query_results, query_neg_results, query, searcher, num_terms_added, index_reader, alpha=0.75, beta=0.15):
    N = index_reader.stats()['documents']
    analyzer = Analyzer(get_lucene_analyzer(stemming=True, stemmer='porter', stopwords=True))
    query_tokens = analyzer.analyze(query)
    re_vectors, irre_vectors, doc_freq = [], [], defaultdict(list)

    for ind, pos in enumerate(query_results):
        vector = defaultdict(int)
        positive_passage = searcher.doc(pos).raw()
        postive_passage_tokens = analyzer.analyze(positive_passage)
        for token in postive_passage_tokens:
            df, cf = index_reader.get_term_counts(token, analyzer=None)
            doc_freq[token].append(df)
            vector[token] += 1
        re_vectors.append(vector)

    for ind, neg in enumerate(query_neg_results):
        vector = defaultdict(int)
        negative_passage = searcher.doc(neg).raw()
        negative_passage_tokens = analyzer.analyze(negative_passage)
        for token in negative_passage_tokens:
            df, cf = index_reader.get_term_counts(token, analyzer=None)
            doc_freq[token].append(df)
            vector[token] += 1
        irre_vectors.append(vector)

    for vector in re_vectors:
        for token in vector:
            vector[token] = math.log(1 + vector[token], 10) * math.log(float(N) / float(doc_freq[token][0] + 1), 10)

    for vector in irre_vectors:
        for token in vector:
            vector[token] = math.log(1 + vector[token], 10) * math.log(float(N) / float(doc_freq[token][0] + 1), 10)

    DR, DNR = len(re_vectors), len(irre_vectors)
    new_vector = defaultdict(float)

    for vector in re_vectors:
        for token in vector:
            new_vector[token] += vector[token] * alpha / DR

    for vector in irre_vectors:
        for token in vector:
            new_vector[token] = max(0, new_vector[token] - vector[token] * beta / DNR)

    new_vector = dict(sorted(new_vector.items(), key=lambda item: item[1], reverse=True))

    expanded_terms = []

    for token in new_vector:
        if token not in query_tokens and token not in stopwords.words() and new_vector[token] > 0 and len(expanded_terms) < num_terms_added:
            expanded_terms.append(token)

    expanded_query = query_tokens + list(expanded_terms)
    return expanded_query


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--query-file', type=str)
    parser.add_argument("--base-runfile", type=str)
    parser.add_argument("--qrels-file", type=str)
    parser.add_argument("--sample-from", type=str, help="qrels or base")
    parser.add_argument("--controlled", action="store_true")
    parser.add_argument("--doc-num", type=int)
    parser.add_argument("--chunk-size", type=int)
    parser.add_argument("--rel-level", type=int)
    parser.add_argument("--prf-depth", type=int)
    parser.add_argument("--result-output", type=str, help="Write Final Result")
    parser.add_argument("--beta", default=0.15, type=float)
    parser.add_argument("--alpha", default=0.75, type=float)
    parser.add_argument("--num-added-terms", default=10, type=int)
    parser.add_argument("--hit", type=int, default=1000)
    parser.add_argument("--sparse-index", type=str, default='./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco')
    parser.add_argument("--log-output", type=str)
    args = parser.parse_args()

    options = vars(args)
    print('------------------------------------------------------')
    print('Configurations:')
    for k, v in options.items():
        print(f'{k}: {v}')
    print('------------------------------------------------------')

    simple_searcher = SimpleSearcher(args.sparse_index)

    index_reader = IndexReader(args.sparse_index)
    queries = read_query_file(args.query_file)
    base_run = read_base_runfile(args.base_runfile)

    if args.controlled:
        if args.sample_from == 'base':
            qrels = read_qrels_file(args.qrels_file, args.rel_level)
            original_res, res = filter_unjudged(base_run, qrels)
            controlled_fb, not_enough = randomly_select_and_split(res, args.doc_num, args.chunk_size)
            logout_path = os.path.join(args.log_output, 'not_enough.log')
            logout = open(logout_path, 'w+')
            logout.write(f'These queries do not have {args.doc_num} required passages: \n{", ".join(not_enough)}')
        else:
            qrels = read_qrels_file(args.qrels_file, args.rel_level)
            controlled_fb, not_enough = randomly_select_and_split(qrels, args.doc_num, args.chunk_size)
            logout_path = os.path.join(args.log_output, 'not_enough.log')
            logout = open(logout_path, 'w+')
            logout.write(f'These queries do not have {args.doc_num} required passages: \n{", ".join(not_enough)}')
            original_res = base_run.copy()
        prf_feedback, prf_neg_feedback = get_controlled_neg_fb(original_res, controlled_fb, args)
        for qid in queries:
            if qid in prf_feedback:
                poss = prf_feedback[qid]
            else:
                continue
            negs = prf_neg_feedback[qid]
            if len(poss) == 0:
                continue
            else:
                for ind, fb in enumerate(poss):
                    single_query_fout = open(os.path.join(args.result_output, f'{qid}_{args.prf_depth}_{ind}.res'), 'a+')
                    new_single_query = standard_rocchio(fb, negs[ind], queries[qid], simple_searcher, args.num_added_terms, index_reader, args.alpha, args.beta)
                    hits = simple_searcher.search(' '.join(new_single_query), args.hit)
                    for i in range(0, args.hit):
                        single_query_fout.write(f'{qid} Q0 {hits[i].docid:7} {i + 1} {hits[i].score:.6f} Controlled-Rocchio\n')
    else:
        if os.path.isfile(args.result_output):
            os.remove(args.result_output)
        fout = open(args.result_output, 'a+')
        prf_feedback, prf_neg_feedback = get_standard_rocchio_feedback_passages(base_run, args.prf_depth)
        for qid in queries:
            new_query = standard_rocchio(prf_feedback[qid], prf_neg_feedback[qid], queries[qid], simple_searcher, args.num_added_terms, index_reader, args.alpha, args.beta)
            hits = simple_searcher.search(' '.join(new_query), args.hit)
            for i in range(0, args.hit):
                fout.write(f'{qid} Q0 {hits[i].docid:7} {i + 1} {hits[i].score:.6f} Rocchio-Standard\n')
