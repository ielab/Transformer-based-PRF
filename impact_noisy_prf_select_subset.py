import os
import argparse


def select_subset(run_dir):
    full_ids = {}
    all_subdir = [f for f in os.listdir(run_dir) if os.path.isdir(os.path.join(run_dir, f))]
    for subdir in all_subdir:
        if subdir not in full_ids:
            full_ids[subdir] = {}
        all_subsubdir = [f for f in os.listdir(os.path.join(run_dir, subdir)) if os.path.isdir(os.path.join(os.path.join(run_dir, subdir), f)) and 'rm3' not in f]
        for subsubdir in all_subsubdir:
            if subsubdir not in full_ids[subdir]:
                full_ids[subdir][subsubdir] = set()
            subdir_path = os.path.join(run_dir, subdir)
            subsubdir_path = os.path.join(subdir_path, subsubdir)
            all_filenames = [f for f in os.listdir(subsubdir_path) if os.path.isfile(os.path.join(subsubdir_path, f)) and not f.startswith('.') and 'log' not in f]
            for filename in all_filenames:
                [qid, _, _] = filename.strip().split('_')
                full_ids[subdir][subsubdir].add(qid)

    temp_list = []
    for item in full_ids:
        for sub in full_ids[item]:
            temp_list.append(full_ids[item][sub])

    valid_ids = temp_list.pop().intersection(*temp_list)
    open(os.path.join(run_dir, 'valid_ids.txt'), 'w+').write(f'{",".join(valid_ids)}')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument("--run-dir", type=str)
    args = parser.parse_args()

    options = vars(args)
    print('------------------------------------------------------')
    print('Configurations:')
    for k, v in options.items():
        print(f'{k}: {v}')
    print('------------------------------------------------------')

    select_subset(args.run_dir)
