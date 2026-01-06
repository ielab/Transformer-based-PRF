from trectools import TrecRes
import numpy as np
from collections import OrderedDict
import matplotlib.pyplot as plt


ance_no_prf_run_file = open('../result/trec2019+2020/no_prf_retrieval.res')
ance_no_prf_eval_file = '../result/trec2019+2020/evaluation/no_prf_retrieval.eval'
ance_rocchio_prf_run_file = open('../result/trec2019+2020/prf_retrieval_ANCE_rocchio_alpha0.4_beta0.6_prf5_1.res')
ance_rocchio_prf_eval_file = '../result/trec2019+2020/evaluation/rocchio_prf.eval'

no_prf = dict()
rocchio = dict()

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

# for qid in sorted_keys:
#     if float(sorted_dict[qid]) == 0:
#         sorted_dict.pop(qid, None)
#
# sorted_keys = sorted_dict.keys()
#
# ind = np.arange(len(sorted_keys))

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

# total_gain_queries = 0
# total_gain_overlap = 0
# total_loss_queries = 0
# total_loss_overlap = 0
#
# loss_overlap_3 = 0
# loss_overlap_5 = 0
#
# gain_overlap_3 = 0
# gain_overlap_5 = 0
#
# for qid in overlap:
#     if overlap[qid]['Diff'] < 0:
#         if overlap[qid]['Overlap'] == 3:
#             loss_overlap_3 += 1
#         elif overlap[qid]['Overlap'] == 5:
#             loss_overlap_5 += 1
#         # total_loss_queries += 1
#         # total_loss_overlap += overlap[qid]['Overlap']
#     elif overlap[qid]['Diff'] > 0:
#         if overlap[qid]['Overlap'] == 3:
#             gain_overlap_3 += 1
#         elif overlap[qid]['Overlap'] == 5:
#             gain_overlap_5 += 1
#         # total_gain_queries += 1
#         # total_gain_overlap += overlap[qid]['Overlap']
#
# print(gain_overlap_3)
# print(gain_overlap_5)
# print(loss_overlap_3)
# print(loss_overlap_5)

fig, axs = plt.subplots(1, sharex=True)

axs.bar(ind, sorted_dict.values())
axs.set_xticks(ind, list(sorted_keys), rotation="vertical", fontsize=13)
axs.set_ylim(-0.35, 0.35)
axs.set_title('ANCE vs. ANCE-VPRF-Rocchio', fontsize=20)
axs.set_ylabel('nDCG@5',  color='blue', fontsize=16)
axs.tick_params(axis='y', colors='blue', labelsize=13)

axs2 = axs.twinx()
axs2.scatter(ind, [(overlap[a]['Overlap']/5)*100 for a in overlap], color='red', marker='*', s=150)
axs.set_xticks(ind, list(sorted_keys), rotation="vertical", fontsize=13)
axs2.set_ylabel("Overlap Percentage", color='red', fontsize=16)
axs2.tick_params(axis='y', colors='red', labelsize=13)

plt.show()
