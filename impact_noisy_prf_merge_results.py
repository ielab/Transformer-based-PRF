import os
import argparse


def run_evaluation(qrels, run_dir):
    all_filenames = [f for f in os.listdir(run_dir) if os.path.isfile(os.path.join(run_dir, f))]
    cmd = '/Users/hangli/ielab/trec_eval/trec_eval.9.0/trec_eval -m map -m recip_rank -m ndcg_cut.1,3,10,100 -m recall.1000 -l 2 {} {}'

    file_categories = {}
    for filename in all_filenames:
        if filename == ".DS_Store" or 'log' in filename:
            continue
        [qid, _, _] = filename.strip().split('_')
        if qid not in file_categories:
            file_categories[qid] = [filename]
        else:
            file_categories[qid].append(filename)

    all_evaluations = {}
    for qid in file_categories:
        file_per_query = file_categories[qid]
        if qid not in all_evaluations:
            all_evaluations[qid] = {}
        for f in file_per_query:
            stream = os.popen(cmd.format(qrels, os.path.join(run_dir, f)))
            output = stream.readlines()
            for eval in output:
                [metric, _, value] = eval.strip().split()
                if metric not in all_evaluations[qid]:
                    all_evaluations[qid][metric] = [float(value)]
                else:
                    all_evaluations[qid][metric].append(float(value))

    per_query_merged_evaluation = {}
    for qid in all_evaluations:
        per_query_merged_evaluation[qid] = {}
        for metric in all_evaluations[qid]:
            per_query_merged_evaluation[qid][metric] = sum(all_evaluations[qid][metric]) / len(all_evaluations[qid][metric])
    print(f'Total {len(per_query_merged_evaluation)} queries evaluated!')
    full_evaluation = {}
    for qid in per_query_merged_evaluation:
        for metric in per_query_merged_evaluation[qid]:
            if metric not in full_evaluation:
                full_evaluation[metric] = [per_query_merged_evaluation[qid][metric]]
            else:
                full_evaluation[metric].append(per_query_merged_evaluation[qid][metric])

    for metric in full_evaluation:
        full_evaluation[metric] = sum(full_evaluation[metric]) / len(full_evaluation[metric])
    
    for k, v in full_evaluation.items():
        print(k, '\t', 'all', '\t', "{0:.4f}".format(v))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--qrels-file', type=str)
    parser.add_argument("--run-dir", type=str)
    args = parser.parse_args()

    options = vars(args)
    print('------------------------------------------------------')
    print('Configurations:')
    for k, v in options.items():
        print(f'{k}: {v}')
    print('------------------------------------------------------')

    run_evaluation(args.qrels_file, args.run_dir)
