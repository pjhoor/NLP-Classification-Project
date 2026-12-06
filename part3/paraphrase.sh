#!/bin/bash
#SBATCH --time=00:20:00
#SBATCH --partition=gpu_a100
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus=1

date '+[%H:%M:%S-%d/%m/%y]'

PROJECT_HOME=/home/scur0110/NLP-Classification-Project
FOLD=0  
PARAPHRASE_MODEL="DipperParaphraser"
INPUT_PATH="part3/data/cross_validation_sets.pkl"
OUTPUT_PATH="part3/data/paraphrases"
NUM_SAMPLES_PER_CLASS=100

cd "$PROJECT_HOME"

echo "Activating environment"
#Add the path to the virtual environment you have created
source /home/scur0110/venv/bin/activate

export HF_HOME=/home/scur0110/.cache/huggingface
export NLTK_DATA=/home/scur0110/nltk_data

mkdir -p "$HF_HOME" "$NLTK_DATA"
python -c "import nltk; nltk.download('punkt_tab', download_dir='$NLTK_DATA')"
hf download kalpeshk2011/dipper-paraphraser-xxl --max-workers 1

echo "Starting paraphrasing"
python3 part3/utils/paraphrase.py \
  --paraphrase_model "${PARAPHRASE_MODEL}" \
  --fold "${FOLD}" \
  --input_path "${INPUT_PATH}" \
  --output_path "${OUTPUT_PATH}" \
  --num_samples_per_class "${NUM_SAMPLES_PER_CLASS}"

date '+[%H:%M:%S-%d/%m/%y]'
