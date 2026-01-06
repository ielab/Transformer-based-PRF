#!/bin/bash
#SBATCH -N 1
#SBATCH --job-name=tctv2
#SBATCH -n 1
#SBATCH --mem-per-cpu=10G
#SBATCH -o tctv2_log.txt
#SBATCH -e tctv2_error.txt
#SBATCH --gres=gpu:0
#SBATCH --cpus-per-task=10

module load anaconda/3.6
source activate ./tprfenv
module load cuda/10.0.130
module load gnu/5.4.0
module load mvapich2

python generate_tctv2_hn+_training_embeddings.py
