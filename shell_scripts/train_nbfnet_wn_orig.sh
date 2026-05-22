#!/bin/bash

# node: dn001, job1, gpu:1

# conda
source /share/apps/NYUAD5/miniconda/3-4.11.0/bin/activate
conda activate nbfnet

module load gcc
module load cuda

# variables
CODE_DIR=/scratch/dd115/NBFNet
CONFIG=config/inductive/wn18rr.yaml
VERSION=v1
GPU=1
cd "$CODE_DIR"

echo "Script:  $CONFIG"
echo "Version: $VERSION"
echo "Started: $(date)"

# Train
python script/run.py \
    -c $CONFIG \
    --gpus [$GPU] \
    --version $VERSION

echo "Finished: $(date)"
module purge

# load
echo "Running load.py"
python misc/load.py
