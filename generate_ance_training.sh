#!/bin/bash
#SBATCH -N 1
#SBATCH --job-name=ance-gen
#SBATCH -n 1
#SBATCH --mem-per-cpu=60G
#SBATCH -o genprint_log.txt
#SBATCH -e generror_log.txt
#SBATCH --partition=gpu
#SBATCH --gres=gpu:tesla-smx2:1
#SBATCH --cpus-per-task=5

module load anaconda/3.6
source activate /scratch/itee/uqhli31/Vector-PRF/envs
module load cuda/10.0.130
module load gnu/5.4.0
module load mvapich2

srun python3 generate_ance_training_embeddings.py
