#!/bin/bash
#SBATCH --job-name=Job_1
#SBATCH --nodes=1
#SBATCH -p nvidia
#SBATCH --gres=gpu:v100:2
#SBATCH --cpus-per-task=8
#SBATCH --mem=50GB
#SBATCH --time=95:59:59
#SBATCH --mail-type=ALL
#SBATCH --mail-user=slamichhane@nyu.edu
#SBATCH --output=./job_outputs/%x_%j.log
#SBATCH --error=./job_outputs/%x_%j.log

# conda
source /share/apps/NYUAD5/miniconda/3-4.11.0/bin/activate
conda activate nbfnet

# jobs.sh
SCRIPT_A=shell_scripts/job_1a.sh
SCRIPT_B=shell_scripts/job_1b.sh
chmod +x $SCRIPT_A
chmod +x $SCRIPT_B

# Infinite loop to execute jobs.sh
while true; do
    $SCRIPT_A
    $SCRIPT_B
done