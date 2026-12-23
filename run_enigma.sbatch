#!/bin/bash
#SBATCH -p pi_fiete
#SBATCH --gres=gpu:1
#SBATCH -c 8
#SBATCH --mem=64G
#SBATCH -t 12:00:00
#SBATCH -J enigma_recon
#SBATCH -o logs/enigma_%j.out
#SBATCH -e logs/enigma_%j.err

mkdir -p logs
cd ~/eeg_fmri/ENIGMA

module load miniforge
source "$(conda info --base)/etc/profile.d/conda.sh"
conda activate ~/orcd/pool/conda_envs/enigma
which python

./reconstruction.sh
