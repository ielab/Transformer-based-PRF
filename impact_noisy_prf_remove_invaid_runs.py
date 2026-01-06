import os
import argparse


def remove_invalid(run_dir):
    valid_id_file = open(os.path.join(run_dir, 'valid_ids.txt'), 'r').readline()
    valid_ids = valid_id_file.strip().split(',')

    # remove from baseline run files
    baseline_filenames = [f for f in os.listdir(run_dir) if os.path.isfile(os.path.join(run_dir, f)) and not f.startswith('.') and 'txt' not in f]
    baseline_valid_path = os.path.join(run_dir, 'valid')
    if os.path.isdir(baseline_valid_path):
        pass
    else:
        os.makedirs(baseline_valid_path)
    for baseline_filename in baseline_filenames:
        baseline_path = os.path.join(run_dir, baseline_filename)
        fout = open(f'{os.path.join(baseline_valid_path, baseline_filename)}', 'a+')
        for line in open(baseline_path):
            segments = line.strip().split()
            qid = segments[0]
            if qid in valid_ids:
                fout.write(line)
            else:
                continue

    # remove from individual sub folders
    subdirs = [f for f in os.listdir(run_dir) if os.path.isdir(os.path.join(run_dir, f))]
    for subdir in subdirs:
        subsubdirs = [f for f in os.listdir(os.path.join(run_dir, subdir)) if os.path.isdir(os.path.join(os.path.join(run_dir, subdir), f)) and 'rm3' not in f]
        for subsubdir in subsubdirs:
            subsubdir_path = os.path.join(os.path.join(run_dir, subdir), subsubdir)
            filenames = [f for f in os.listdir(subsubdir_path) if os.path.isfile(os.path.join(subsubdir_path, f)) and not f.startswith('.') and 'log' not in f]
            if os.path.isdir(os.path.join(subsubdir_path, 'valid')):
                pass
            else:
                os.makedirs(os.path.join(subsubdir_path, 'valid'))
            for filename in filenames:
                [qid, _, _] = filename.strip().split('_')
                if qid in valid_ids:
                    file_path = os.path.join(subsubdir_path, filename)
                    file_out_path = os.path.join(subsubdir_path, 'valid', filename)
                    fout = open(f'{file_out_path}', 'a+')
                    for line in open(file_path, 'r'):
                        segments = line.strip().split()
                        qid = segments[0]
                        if qid in valid_ids:
                            fout.write(line)
                        else:
                            continue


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

    remove_invalid(args.run_dir)
