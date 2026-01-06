from trectools import TrecRes
import numpy as np
from collections import OrderedDict
import matplotlib.pyplot as plt
from scipy import spatial


ance_no_prf_run_file = open('../result/trec2019+2020/no_prf_retrieval.res')
ance_no_prf_eval_file = '../result/trec2019+2020/evaluation/no_prf_retrieval.eval'
ance_rocchio_prf_run_file = open('../result/trec2019+2020/prf_retrieval_ANCE_rocchio_alpha0.4_beta0.6_prf5_1.res')
ance_rocchio_prf_eval_file = '../result/trec2019+2020/evaluation/rocchio_prf.eval'
qrel_file = open('../data/trec2019+2020/qrels/full.txt')


pre_prf_embeddings_file = open('../result/trec2019+2020/evaluation/no_prf_query_embeddings.txt')
after_prf_embeddings_file = open('../result/trec2019+2020/evaluation/rocchio_prf_query_embeddings.txt')


pre_prf_embeddings = dict()
after_prf_embeddings = dict()

for pre_line in pre_prf_embeddings_file:
    [qid, str_emb] = pre_line.strip().split('\t')
    pre_emb = [float(e) for e in str_emb.strip().split(',')]
    pre_prf_embeddings[qid] = pre_emb

for after_line in after_prf_embeddings_file:
    [qid, str_emb] = after_line.strip().split('\t')
    after_emb = [float(e) for e in str_emb.strip().split(',')]
    after_prf_embeddings[qid] = after_emb

no_prf = dict()
rocchio = dict()
qrels = dict()

ance_no_prf = TrecRes(ance_no_prf_eval_file)
ance_rocchio_prf = TrecRes(ance_rocchio_prf_eval_file)

no_prf_scores = ance_no_prf.get_results_for_metric('ndcg_cut_5')
rocchio_scores = ance_rocchio_prf.get_results_for_metric('ndcg_cut_5')

ind = np.arange(len(no_prf_scores))
diff = np.subtract(list(rocchio_scores.values()), list(no_prf_scores.values()))
keys = no_prf_scores.keys()

zip_iterator = zip(keys, diff)
diff_dict = dict(zip_iterator)

sorted_dict = dict(sorted(diff_dict.items(), key=lambda x: x[1], reverse=False))
sorted_keys = list(sorted_dict.keys())


for qline in qrel_file:
    [qid, _, pid, rel] = qline.split()
    if qid not in qrels:
        qrels[qid] = {pid: int(rel)}
    else:
        qrels[qid][pid] = int(rel)


for no_line in ance_no_prf_run_file:
    [qid, _, pid, rank, score, _] = no_line.split()
    if qid not in no_prf:
        no_prf[qid] = [pid]
    else:
        if int(rank) < 6:
            no_prf[qid].append(pid)


for prf_line in ance_rocchio_prf_run_file:
    [qid, _, pid, rank, score, _] = prf_line.split()
    if qid not in rocchio:
        rocchio[qid] = [pid]
    else:
        if int(rank) < 6:
            rocchio[qid].append(pid)

no_prf_signals = dict()
prf_signals = dict()

for qid in no_prf:
    pids = no_prf[qid]
    if qid not in no_prf_signals:
        no_prf_signals[qid] = {-1: 0, 0: 0, 1: 0, 2: 0, 3: 0}
    for pid in pids:
        if pid in qrels[qid]:
            rel = qrels[qid][pid]
            no_prf_signals[qid][rel] += 1
        else:
            no_prf_signals[qid][-1] += 1

for qid in rocchio:
    pids = rocchio[qid]
    if qid not in prf_signals:
        prf_signals[qid] = {-1: 0, 0: 0, 1: 0, 2: 0, 3: 0}
    for pid in pids:
        if pid in qrels[qid]:
            rel = qrels[qid][pid]
            prf_signals[qid][rel] += 1
        else:
            prf_signals[qid][-1] += 1

no_prf_signals_preserve_order = dict()
prf_signals_preserve_order = dict()

for qid in no_prf:
    pids = no_prf[qid]
    if qid not in no_prf_signals_preserve_order:
        no_prf_signals_preserve_order[qid] = {}
    for inn, pid in enumerate(pids):
        if pid in qrels[qid]:
            rel = qrels[qid][pid]
            no_prf_signals_preserve_order[qid][inn+1] = int(rel)
        else:
            no_prf_signals_preserve_order[qid][inn+1] = -1

for qid in rocchio:
    pids = rocchio[qid]
    if qid not in prf_signals_preserve_order:
        prf_signals_preserve_order[qid] = {}
    for inn, pid in enumerate(pids):
        if pid in qrels[qid]:
            rel = qrels[qid][pid]
            prf_signals_preserve_order[qid][inn+1] = int(rel)
        else:
            prf_signals_preserve_order[qid][inn+1] = -1

sorted_no_prf_signals = OrderedDict([(el, no_prf_signals[el]) for el in sorted_keys])
sorted_prf_signals = OrderedDict([(el, prf_signals[el]) for el in sorted_keys])

sorted_no_prf_signals_preserve_order = OrderedDict([(el, no_prf_signals_preserve_order[el]) for el in sorted_keys])
sorted_prf_signals_preserve_order = OrderedDict([(el, prf_signals_preserve_order[el]) for el in sorted_keys])

x = sorted_keys

sorted_similarity = []

for sk in sorted_keys:
    sim = 1 - spatial.distance.cosine(pre_prf_embeddings[sk], after_prf_embeddings[sk])
    sorted_similarity.append(sim)

overlap = dict()

for qid in sorted_dict:
    no_prf_qids = no_prf[qid]
    rocchio_qids = rocchio[qid]
    difference = sorted_dict[qid]
    overlap[qid] = dict()
    if float(difference) == 0:
        overlap[qid]['Diff'] = float(difference)
        overlap[qid]['Overlap'] = len(list(set(no_prf_qids) & set(rocchio_qids)))
    elif float(difference) < 0:
        overlap[qid]['Diff'] = float(difference)
        overlap[qid]['Overlap'] = len(list(set(no_prf_qids) & set(rocchio_qids)))
    elif float(difference) > 0:
        overlap[qid]['Diff'] = float(difference)
        overlap[qid]['Overlap'] = len(list(set(no_prf_qids) & set(rocchio_qids)))

fig, axs = plt.subplots(3, sharex=True)

no_prf_signal_unjudged = np.array([sorted_no_prf_signals[q][-1] for q in sorted_no_prf_signals])
no_prf_signal_not_rel = np.array([sorted_no_prf_signals[q][0] for q in sorted_no_prf_signals])
no_prf_signal_low_rel = np.array([sorted_no_prf_signals[q][1] for q in sorted_no_prf_signals])
no_prf_signal_rel = np.array([sorted_no_prf_signals[q][2] for q in sorted_no_prf_signals])
no_prf_signal_high_rel = np.array([sorted_no_prf_signals[q][3] for q in sorted_no_prf_signals])

prf_signal_unjudged = np.array([sorted_prf_signals[q][-1] for q in sorted_prf_signals])
prf_signal_not_rel = np.array([sorted_prf_signals[q][0] for q in sorted_prf_signals])
prf_signal_low_rel = np.array([sorted_prf_signals[q][1] for q in sorted_prf_signals])
prf_signal_rel = np.array([sorted_prf_signals[q][2] for q in sorted_prf_signals])
prf_signal_high_rel = np.array([sorted_prf_signals[q][3] for q in sorted_prf_signals])

no_prf_signals_preserve_order_rank1 = np.array([sorted_no_prf_signals_preserve_order[q][1] for q in sorted_no_prf_signals_preserve_order])
no_prf_signals_preserve_order_rank2 = np.array([sorted_no_prf_signals_preserve_order[q][2] for q in sorted_no_prf_signals_preserve_order])
no_prf_signals_preserve_order_rank3 = np.array([sorted_no_prf_signals_preserve_order[q][3] for q in sorted_no_prf_signals_preserve_order])
no_prf_signals_preserve_order_rank4 = np.array([sorted_no_prf_signals_preserve_order[q][4] for q in sorted_no_prf_signals_preserve_order])
no_prf_signals_preserve_order_rank5 = np.array([sorted_no_prf_signals_preserve_order[q][5] for q in sorted_no_prf_signals_preserve_order])

prf_signals_preserve_order_rank1 = np.array([sorted_prf_signals_preserve_order[q][1] for q in sorted_prf_signals_preserve_order])
prf_signals_preserve_order_rank2 = np.array([sorted_prf_signals_preserve_order[q][2] for q in sorted_prf_signals_preserve_order])
prf_signals_preserve_order_rank3 = np.array([sorted_prf_signals_preserve_order[q][3] for q in sorted_prf_signals_preserve_order])
prf_signals_preserve_order_rank4 = np.array([sorted_prf_signals_preserve_order[q][4] for q in sorted_prf_signals_preserve_order])
prf_signals_preserve_order_rank5 = np.array([sorted_prf_signals_preserve_order[q][5] for q in sorted_prf_signals_preserve_order])

axs[0].bar(ind, sorted_dict.values(), color='midnightblue')
axs[0].set_ylim(-0.35, 0.35)
# axs[0].set_title('ANCE vs. ANCE-VPRF-Rocchio', fontsize=20)
axs[0].set_ylabel('nDCG@5',  color='midnightblue', fontsize=13)
axs[0].tick_params(axis='y', colors='midnightblue', labelsize=13)
#
# axs2 = axs[0].twinx()
# axs2.plot(x, sorted_similarity, color='red', marker='o')
# axs2.set_ylabel("Similarity", color='red')

axs2 = axs[0].twinx()
axs2.scatter(ind, [(overlap[a]['Overlap']/5)*100 for a in overlap], color='red', marker='*', s=150)
axs[0].set_xticks(ind, list(sorted_keys), rotation="vertical", fontsize=13)
axs2.set_ylabel("Overlap Percentage", color='red', fontsize=13)
axs2.tick_params(axis='y', colors='red', labelsize=13)

axs[1].bar(x, no_prf_signal_unjudged, color='lightgrey')
axs[1].bar(x, no_prf_signal_not_rel, bottom=no_prf_signal_unjudged, color='firebrick')
axs[1].bar(x, no_prf_signal_low_rel, bottom=no_prf_signal_unjudged+no_prf_signal_not_rel, color='lightcoral')
axs[1].bar(x, no_prf_signal_rel, bottom=no_prf_signal_unjudged+no_prf_signal_not_rel+no_prf_signal_low_rel, color='darkblue')
axs[1].bar(x, no_prf_signal_high_rel, bottom=no_prf_signal_unjudged+no_prf_signal_not_rel+no_prf_signal_low_rel+no_prf_signal_rel, color='slateblue')
axs[1].set_ylabel("SQ Before PRF", fontsize=13)

axs[2].bar(x, prf_signal_unjudged, color='lightgrey')
axs[2].bar(x, prf_signal_not_rel, bottom=prf_signal_unjudged, color='firebrick')
axs[2].bar(x, prf_signal_low_rel, bottom=prf_signal_unjudged+prf_signal_not_rel, color='lightcoral')
axs[2].bar(x, prf_signal_rel, bottom=prf_signal_unjudged+prf_signal_not_rel+prf_signal_low_rel, color='darkblue')
axs[2].bar(x, prf_signal_high_rel, bottom=prf_signal_unjudged+prf_signal_not_rel+prf_signal_low_rel+prf_signal_rel, color='slateblue')
axs[2].set_ylabel("SQ After PRF", fontsize=13)
axs[2].legend(["Unjudged", "Relevance 0", "Relevance 1", "Relevance 2", "Relevance 3"], bbox_to_anchor=(0.95, 0.45), fontsize=13)
axs[2].set_xticks(ind, list(x), rotation="vertical", fontsize=13)
axs[2].set_xlabel("Query IDs", fontsize=13)


mask_unjudged_rank1 = no_prf_signals_preserve_order_rank1 == -1
mask_irrel_rank1 = no_prf_signals_preserve_order_rank1 == 0
mask_lowrel_rank1 = no_prf_signals_preserve_order_rank1 == 1
mask_rel_rank1 = no_prf_signals_preserve_order_rank1 == 2
mask_highrel_rank1 = no_prf_signals_preserve_order_rank1 == 3

mask_unjudged_rank2 = no_prf_signals_preserve_order_rank2 == -1
mask_irrel_rank2 = no_prf_signals_preserve_order_rank2 == 0
mask_lowrel_rank2 = no_prf_signals_preserve_order_rank2 == 1
mask_rel_rank2 = no_prf_signals_preserve_order_rank2 == 2
mask_highrel_rank2 = no_prf_signals_preserve_order_rank2 == 3

mask_unjudged_rank3 = no_prf_signals_preserve_order_rank3 == -1
mask_irrel_rank3 = no_prf_signals_preserve_order_rank3 == 0
mask_lowrel_rank3 = no_prf_signals_preserve_order_rank3 == 1
mask_rel_rank3 = no_prf_signals_preserve_order_rank3 == 2
mask_highrel_rank3 = no_prf_signals_preserve_order_rank3 == 3

mask_unjudged_rank4 = no_prf_signals_preserve_order_rank4 == -1
mask_irrel_rank4 = no_prf_signals_preserve_order_rank4 == 0
mask_lowrel_rank4 = no_prf_signals_preserve_order_rank4 == 1
mask_rel_rank4 = no_prf_signals_preserve_order_rank4 == 2
mask_highrel_rank4 = no_prf_signals_preserve_order_rank4 == 3

mask_unjudged_rank5 = no_prf_signals_preserve_order_rank5 == -1
mask_irrel_rank5 = no_prf_signals_preserve_order_rank5 == 0
mask_lowrel_rank5 = no_prf_signals_preserve_order_rank5 == 1
mask_rel_rank5 = no_prf_signals_preserve_order_rank5 == 2
mask_highrel_rank5 = no_prf_signals_preserve_order_rank5 == 3

# axs[3].bar(np.array(x)[mask_unjudged_rank1], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank1])), color='lightgrey')
# axs[3].bar(np.array(x)[mask_irrel_rank1], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank1])), color='firebrick')
# axs[3].bar(np.array(x)[mask_lowrel_rank1], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank1])), color='lightcoral')
# axs[3].bar(np.array(x)[mask_rel_rank1], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank1])), color='darkblue')
# axs[3].bar(np.array(x)[mask_highrel_rank1], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank1])), color='slateblue')
#
# axs[3].bar(np.array(x)[mask_unjudged_rank2], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank2])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank2])), color='lightgrey')
# axs[3].bar(np.array(x)[mask_irrel_rank2], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank2])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank2])), color='firebrick')
# axs[3].bar(np.array(x)[mask_lowrel_rank2], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank2])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank2])), color='lightcoral')
# axs[3].bar(np.array(x)[mask_rel_rank2], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank2])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank2])), color='darkblue')
# axs[3].bar(np.array(x)[mask_highrel_rank2], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank2])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank2])), color='slateblue')
#
# axs[3].bar(np.array(x)[mask_unjudged_rank3], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank3])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank3]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank3])), color='lightgrey')
# axs[3].bar(np.array(x)[mask_irrel_rank3], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank3])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank3]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank3])), color='firebrick')
# axs[3].bar(np.array(x)[mask_lowrel_rank3], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank3])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank3]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank3])), color='lightcoral')
# axs[3].bar(np.array(x)[mask_rel_rank3], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank3])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank3]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank3])), color='darkblue')
# axs[3].bar(np.array(x)[mask_highrel_rank3], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank3])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank3]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank3])), color='slateblue')
#
# axs[3].bar(np.array(x)[mask_unjudged_rank4], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank4])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank4])), color='lightgrey')
# axs[3].bar(np.array(x)[mask_irrel_rank4], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank4])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank4])), color='firebrick')
# axs[3].bar(np.array(x)[mask_lowrel_rank4], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank4])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank4])), color='lightcoral')
# axs[3].bar(np.array(x)[mask_rel_rank4], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank4])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank4])), color='darkblue')
# axs[3].bar(np.array(x)[mask_highrel_rank4], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank4])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank4]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank4])), color='slateblue')
#
# axs[3].bar(np.array(x)[mask_unjudged_rank5], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank5])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_unjudged_rank5])), color='lightgrey')
# axs[3].bar(np.array(x)[mask_irrel_rank5], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank5])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_irrel_rank5])), color='firebrick')
# axs[3].bar(np.array(x)[mask_lowrel_rank5], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank5])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_lowrel_rank5])), color='lightcoral')
# axs[3].bar(np.array(x)[mask_rel_rank5], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank5])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_rel_rank5])), color='darkblue')
# axs[3].bar(np.array(x)[mask_highrel_rank5], np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank5])), bottom=np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank5]))+np.repeat([1], len(no_prf_signals_preserve_order_rank1[mask_highrel_rank5])), color='slateblue')
#
# axs[3].set_ylabel("SQ w/ Rank Before PRF", fontsize=13)
#
# mask_prf_unjudged_rank1 = prf_signals_preserve_order_rank1 == -1
# mask_prf_irrel_rank1 = prf_signals_preserve_order_rank1 == 0
# mask_prf_lowrel_rank1 = prf_signals_preserve_order_rank1 == 1
# mask_prf_rel_rank1 = prf_signals_preserve_order_rank1 == 2
# mask_prf_highrel_rank1 = prf_signals_preserve_order_rank1 == 3
#
# mask_prf_unjudged_rank2 = prf_signals_preserve_order_rank2 == -1
# mask_prf_irrel_rank2 = prf_signals_preserve_order_rank2 == 0
# mask_prf_lowrel_rank2 = prf_signals_preserve_order_rank2 == 1
# mask_prf_rel_rank2 = prf_signals_preserve_order_rank2 == 2
# mask_prf_highrel_rank2 = prf_signals_preserve_order_rank2 == 3
#
# mask_prf_unjudged_rank3 = prf_signals_preserve_order_rank3 == -1
# mask_prf_irrel_rank3 = prf_signals_preserve_order_rank3 == 0
# mask_prf_lowrel_rank3 = prf_signals_preserve_order_rank3 == 1
# mask_prf_rel_rank3 = prf_signals_preserve_order_rank3 == 2
# mask_prf_highrel_rank3 = prf_signals_preserve_order_rank3 == 3
#
# mask_prf_unjudged_rank4 = prf_signals_preserve_order_rank4 == -1
# mask_prf_irrel_rank4 = prf_signals_preserve_order_rank4 == 0
# mask_prf_lowrel_rank4 = prf_signals_preserve_order_rank4 == 1
# mask_prf_rel_rank4 = prf_signals_preserve_order_rank4 == 2
# mask_prf_highrel_rank4 = prf_signals_preserve_order_rank4 == 3
#
# mask_prf_unjudged_rank5 = prf_signals_preserve_order_rank5 == -1
# mask_prf_irrel_rank5 = prf_signals_preserve_order_rank5 == 0
# mask_prf_lowrel_rank5 = prf_signals_preserve_order_rank5 == 1
# mask_prf_rel_rank5 = prf_signals_preserve_order_rank5 == 2
# mask_prf_highrel_rank5 = prf_signals_preserve_order_rank5 == 3
#
# axs[4].bar(np.array(x)[mask_prf_unjudged_rank1], np.repeat([1], len(prf_signals_preserve_order_rank1[mask_prf_unjudged_rank1])), color='lightgrey')
# axs[4].bar(np.array(x)[mask_prf_irrel_rank1], np.repeat([1], len(prf_signals_preserve_order_rank1[mask_prf_irrel_rank1])), color='firebrick')
# axs[4].bar(np.array(x)[mask_prf_lowrel_rank1], np.repeat([1], len(prf_signals_preserve_order_rank1[mask_prf_lowrel_rank1])), color='lightcoral')
# axs[4].bar(np.array(x)[mask_prf_rel_rank1], np.repeat([1], len(prf_signals_preserve_order_rank1[mask_prf_rel_rank1])), color='darkblue')
# axs[4].bar(np.array(x)[mask_prf_highrel_rank1], np.repeat([1], len(prf_signals_preserve_order_rank1[mask_prf_highrel_rank1])), color='slateblue')
#
# axs[4].bar(np.array(x)[mask_prf_unjudged_rank2], np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_unjudged_rank2])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_unjudged_rank2])), color='lightgrey')
# axs[4].bar(np.array(x)[mask_prf_irrel_rank2], np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_irrel_rank2])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_irrel_rank2])), color='firebrick')
# axs[4].bar(np.array(x)[mask_prf_lowrel_rank2], np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_lowrel_rank2])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_lowrel_rank2])), color='lightcoral')
# axs[4].bar(np.array(x)[mask_prf_rel_rank2], np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_rel_rank2])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_rel_rank2])), color='darkblue')
# axs[4].bar(np.array(x)[mask_prf_highrel_rank2], np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_highrel_rank2])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank2[mask_prf_highrel_rank2])), color='slateblue')
#
# axs[4].bar(np.array(x)[mask_prf_unjudged_rank3], np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_unjudged_rank3])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_unjudged_rank3]))+np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_unjudged_rank3])), color='lightgrey')
# axs[4].bar(np.array(x)[mask_prf_irrel_rank3], np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_irrel_rank3])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_irrel_rank3]))+np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_irrel_rank3])), color='firebrick')
# axs[4].bar(np.array(x)[mask_prf_lowrel_rank3], np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_lowrel_rank3])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_lowrel_rank3]))+np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_lowrel_rank3])), color='lightcoral')
# axs[4].bar(np.array(x)[mask_prf_rel_rank3], np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_rel_rank3])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_rel_rank3]))+np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_rel_rank3])), color='darkblue')
# axs[4].bar(np.array(x)[mask_prf_highrel_rank3], np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_highrel_rank3])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_highrel_rank3]))+np.repeat([1], len(prf_signals_preserve_order_rank3[mask_prf_highrel_rank3])), color='slateblue')
#
# axs[4].bar(np.array(x)[mask_prf_unjudged_rank4], np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_unjudged_rank4])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_unjudged_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_unjudged_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_unjudged_rank4])), color='lightgrey')
# axs[4].bar(np.array(x)[mask_prf_irrel_rank4], np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_irrel_rank4])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_irrel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_irrel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_irrel_rank4])), color='firebrick')
# axs[4].bar(np.array(x)[mask_prf_lowrel_rank4], np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_lowrel_rank4])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_lowrel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_lowrel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_lowrel_rank4])), color='lightcoral')
# axs[4].bar(np.array(x)[mask_prf_rel_rank4], np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_rel_rank4])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_rel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_rel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_rel_rank4])), color='darkblue')
# axs[4].bar(np.array(x)[mask_prf_highrel_rank4], np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_highrel_rank4])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_highrel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_highrel_rank4]))+np.repeat([1], len(prf_signals_preserve_order_rank4[mask_prf_highrel_rank4])), color='slateblue')
#
# axs[4].bar(np.array(x)[mask_prf_unjudged_rank5], np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_unjudged_rank5])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_unjudged_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_unjudged_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_unjudged_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_unjudged_rank5])), color='lightgrey')
# axs[4].bar(np.array(x)[mask_prf_irrel_rank5], np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_irrel_rank5])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_irrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_irrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_irrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_irrel_rank5])), color='firebrick')
# axs[4].bar(np.array(x)[mask_prf_lowrel_rank5], np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_lowrel_rank5])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_lowrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_lowrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_lowrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_lowrel_rank5])), color='lightcoral')
# axs[4].bar(np.array(x)[mask_prf_rel_rank5], np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_rel_rank5])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_rel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_rel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_rel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_rel_rank5])), color='darkblue')
# axs[4].bar(np.array(x)[mask_prf_highrel_rank5], np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_highrel_rank5])), bottom=np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_highrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_highrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_highrel_rank5]))+np.repeat([1], len(prf_signals_preserve_order_rank5[mask_prf_highrel_rank5])), color='slateblue')
#
# axs[4].set_ylabel("SQ w/ Rank After PRF", fontsize=13)
# axs[4].set_xticks(ind, list(x), rotation="vertical", fontsize=13)
# axs[4].set_xlabel("Query IDs", fontsize=13)

plt.subplots_adjust(left=0.058, bottom=0.11, right=0.942, top=0.96, wspace=0.163, hspace=0.056)

plt.show()
