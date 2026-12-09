#!/bin/bash
#SBATCH --time=00:30:00
#SBATCH --partition=gpu_a100
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus=1

date '+[%H:%M:%S-%d/%m/%y]'

#Change the directories to correspond to the ones you have saved the project and data
PROJECT_HOME=/home/scur0110/NLP-Classification-Project
INSTRUCTION_TYPE="few-shot"
MODEL_NAME="llama-3b-instruct" # llama-3b-instruct # qwen-0.5b-instruct
INPUT_OOD_PATH="part3/data/ood_set.pkl"
OUTPUT_OOD_PATH="part3/predictions/ood_different_prompt"

echo "Activating environment"
#Add the path to the virtual environment you have created
source /home/scur0110/venv/bin/activate

cd "$PROJECT_HOME"

echo "Creating output directory"
mkdir -p "$OUTPUT_OOD_PATH"

echo "Executing python script"
# In order to generate the out-of-distribution predictions
python3 part3/utils/generate.py \
  --instruction_type "${INSTRUCTION_TYPE}" \
  --model_name "${MODEL_NAME}" \
  --input_path "${INPUT_OOD_PATH}" \
  --output_path "${OUTPUT_OOD_PATH}"

date '+[%H:%M:%S-%d/%m/%y]'
