#!/bin/bash
echo ""
echo "========== (Script A) =========="
echo ""

# conda
source /share/apps/NYUAD5/miniconda/3-4.11.0/bin/activate
conda activate nbfnet

module load gcc
module load cuda

# variables
CODE_DIR=/scratch/dd115/NBFNet
CONFIG=config/inductive/wn18rr_ppr.yaml
VERSION=v1
GPU=0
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


# --- Stop Logic ---
REFERENCE_FILE="shell_scripts/stop1.txt"
echo "Checking contents of $REFERENCE_FILE"
while true
do
    # Check for 'exit' in any line
    if grep -Fxq "exit" "$REFERENCE_FILE"; then
        echo "'exit' found in $REFERENCE_FILE. Exiting loop."
        exit 0
    fi

    sleep 1
done