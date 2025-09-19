#!/bin/bash
#SBATCH --job-name=run_calibration_pipeline_main
#SBATCH --output=run_calibration_pipeline_main_%j.out
#SBATCH --error=run_calibration_pipeline_main_%j.out
#SBATCH --partition=jdy #Change to your partition
#SBATCH --nodes=1
#SBATCH --mem=64G
#SBATCH --time=24:00:00 #Change to your partition's time limit. You may have to lower the number of seeds in main.sh for an experiment to complete on time.
#SBATCH --cpus-per-task=8

# Seed, dataset and alternative Parameters. These get changed by the run_calibration_pipeline_main.sh script for each experiment.
NUM_SEEDS=2  # Change this for different runs
DATASET="prove"  # one of the 6 options below
ALTERNATIVE="less"  # less, greater, or both

# Create experiment-specific directory structure
EXPERIMENT_NAME="calibration_pipeline_${DATASET}_${ALTERNATIVE}"
EXPERIMENT_DIR="${EXPERIMENT_NAME}/_output"
JOB_OUTPUT_DIR="${EXPERIMENT_DIR}/${SLURM_JOB_ID}"
mkdir -p ${JOB_OUTPUT_DIR}

# Load conda environment (change to your environment)
# source ~/miniconda3/etc/profile.d/conda.sh  # Adjust path to your conda installation
# conda activate /path/to/your/conda/environment  # Replace with your environment path

# Change to your working directory
# cd /path/to/testing_strong_calibration/src  # Replace with your repository path

#parameters
if [ "$DATASET" = "prove" ]; then
    DATA_FILE="exp_prove/prove-ai_ground_truth.csv"
    FEAT_FILE="exp_prove/1st_prove_features.csv" #these are embeddings extracted from the model while it was doing inference on each sample
    PRED_FILE="data/1st_prove.csv"
    OUTPUT_PREFIX="prove"
elif [ "$DATASET" = "isic" ]; then
    DATA_FILE="exp_isic/gttest_copy.csv"  
    FEAT_FILE="exp_isic/1st_isic_features.csv" #these are embeddings extracted from the model while it was doing inference on each sample
    PRED_FILE="data/1st_isic.csv"
    OUTPUT_PREFIX="isic"
elif [ "$DATASET" = "isic_single_model_meta" ]; then
    DATA_FILE="exp_isic/gttest_copy.csv"
    FEAT_FILE="exp_isic/1st_isic_single_model_features_meta.csv" #these are embeddings extracted from the model while it was doing inference on each sample
    PRED_FILE="data/1st_isic_single_model_meta.csv"
    OUTPUT_PREFIX="isic_single_model_meta"
elif [ "$DATASET" = "prove_single_model_meta" ]; then
    DATA_FILE="exp_prove/prove-ai_ground_truth.csv"  
    FEAT_FILE="exp_prove/1st_prove_single_model_features_meta.csv" #these are embeddings extracted from the model while it was doing inference on each sample
    PRED_FILE="data/1st_prove_single_model_meta.csv"
    OUTPUT_PREFIX="prove_single_model_meta"
elif [ "$DATASET" = "isic_single_model_no_meta" ]; then
    DATA_FILE="exp_isic/gttest_copy.csv"
    FEAT_FILE="exp_isic/1st_isic_single_model_features_no_meta.csv" #these are embeddings extracted from the model while it was doing inference on each sample
    PRED_FILE="data/1st_isic_single_model_no_meta.csv"
    OUTPUT_PREFIX="isic_single_model_no_meta"
elif [ "$DATASET" = "prove_single_model_no_meta" ]; then
    DATA_FILE="exp_prove/prove-ai_ground_truth.csv"  
    FEAT_FILE="exp_prove/1st_prove_single_model_features_no_meta.csv" #these are embeddings extracted from the model while it was doing inference on each sample
    PRED_FILE="data/1st_prove_single_model_no_meta.csv"
    OUTPUT_PREFIX="prove_single_model_no_meta"
else
    echo "ERROR: Invalid dataset. Use 'prove', 'isic', 'isic_single_model_meta', 'prove_single_model_meta', 'isic_single_model_no_meta', or 'prove_single_model_no_meta'"
    exit 1
fi



echo "============================================================"
echo "Starting ${DATASET^^} Strong Calibration Pipeline"
echo "Experiment: ${EXPERIMENT_NAME}"
echo "Job ID: ${SLURM_JOB_ID}"
echo "Output Directory: ${JOB_OUTPUT_DIR}"
echo "Seeds: ${NUM_SEEDS}"
echo "Alternative: ${ALTERNATIVE}"
echo "Dataset: ${DATA_FILE}"
echo "Features: ${FEAT_FILE}"
echo "Predictions: ${PRED_FILE}"
echo "Start time: $(date)"
echo "============================================================"

# Step 1: Generate Preprocessed Data (with proper shuffling)
echo "Step 1: Generating preprocessed data with shuffling..."
python run_script.py \
  --cluster local \
  --target-template-files "${JOB_OUTPUT_DIR}/${OUTPUT_PREFIX}_metadata_1st_${OUTPUT_PREFIX}_features_SEED.pkl" \
  --num-seeds ${NUM_SEEDS} \
  --run-line "combine_metadata_and_embedding_${DATASET}.py --data-files '${DATA_FILE}' --feat-files '${FEAT_FILE}' --out-file-template '${JOB_OUTPUT_DIR}/${OUTPUT_PREFIX}_metadata_1st_${OUTPUT_PREFIX}_features_SEED.pkl' --log-file-template '${JOB_OUTPUT_DIR}/logSEED.txt' "

if [ $? -ne 0 ]; then
    echo "ERROR: Step 1 failed - preprocessing"
    exit 1
fi
echo "Step 1 completed at $(date)"

# Step 2: Generate Dummy Model Files
echo "Step 2: Generating dummy model files..."
python run_script.py \
  --cluster local \
  --target-template-files "${JOB_OUTPUT_DIR}/mdlSEED.pkl" \
  --num-seeds ${NUM_SEEDS} \
  --run-line "train_ml.py --model-type LogisticRegression --dataset-template '${JOB_OUTPUT_DIR}/${OUTPUT_PREFIX}_metadata_1st_${OUTPUT_PREFIX}_features_SEED.pkl' --mdl-file-template '${JOB_OUTPUT_DIR}/mdlSEED.pkl' --log-file-template '${JOB_OUTPUT_DIR}/logSEED.txt'"

if [ $? -ne 0 ]; then
    echo "ERROR: Step 2 failed - dummy models"
    exit 1
fi
echo "Step 2 completed at $(date)"

# Step 3: Main Calibration Testing
echo "Step 3: Running main calibration testing (alternative: ${ALTERNATIVE})..."
python run_script.py \
  --cluster local \
  --target-template-files "${JOB_OUTPUT_DIR}/detectorSEED.pkl,${JOB_OUTPUT_DIR}/resSEED.csv,${JOB_OUTPUT_DIR}/plotSEED.csv" \
  --num-seeds ${NUM_SEEDS} \
  --run-line "subgroup_testing.py --detector CVScore --detection-models KernelLogistic --alternative '${ALTERNATIVE}' --dataset-template '${JOB_OUTPUT_DIR}/${OUTPUT_PREFIX}_metadata_1st_${OUTPUT_PREFIX}_features_SEED.pkl' --pred-file '${PRED_FILE}' --detector-file-template '${JOB_OUTPUT_DIR}/detectorSEED.pkl' --res-file-template '${JOB_OUTPUT_DIR}/resSEED.csv' --mdl-file-template '${JOB_OUTPUT_DIR}/mdlSEED.pkl' --plot-file-template '${JOB_OUTPUT_DIR}/plotSEED.csv' --log-file-template '${JOB_OUTPUT_DIR}/logSEED.txt'"

if [ $? -ne 0 ]; then
    echo "ERROR: Step 3 failed - calibration testing"
    exit 1
fi
echo "Step 3 completed at $(date)"

# Step 4: Aggregate Statistical Results
echo "Step 4: Aggregating statistical results..."
python aggregate.py \
  --num-seeds ${NUM_SEEDS} \
  --result-files "${JOB_OUTPUT_DIR}/resSEED.csv" \
  --detector-name "CVScore_KernelLogistic" \
  --alpha 0.05 \
  --do-agg \
  --csv-file "${JOB_OUTPUT_DIR}/aggregated_results_${OUTPUT_PREFIX}_${ALTERNATIVE}.csv" \
  --log-file "${JOB_OUTPUT_DIR}/aggregated_log_${OUTPUT_PREFIX}_${ALTERNATIVE}.txt"

if [ $? -ne 0 ]; then
    echo "ERROR: Step 4 failed - result aggregation"
    exit 1
fi
echo "Step 4 completed at $(date)"

# Step 5: Generate Feature Importance Files
echo "Step 5: Generating feature importance files (this may take a while)..."
python run_script.py \
  --cluster local \
  --target-template-files "${JOB_OUTPUT_DIR}/featSEED.csv" \
  --num-seeds ${NUM_SEEDS} \
  --run-line "plot_feature_importance.py --dataset-template '${JOB_OUTPUT_DIR}/${OUTPUT_PREFIX}_metadata_1st_${OUTPUT_PREFIX}_features_SEED.pkl' --pred-file '${PRED_FILE}' --res-file-template '${JOB_OUTPUT_DIR}/resSEED.csv' --detector-file-template '${JOB_OUTPUT_DIR}/detectorSEED.pkl' --feature-file-template '${JOB_OUTPUT_DIR}/featSEED.csv' --log-file-template '${JOB_OUTPUT_DIR}/logSEED.txt' --mdl-file-template '${JOB_OUTPUT_DIR}/mdlSEED.pkl'"

if [ $? -ne 0 ]; then
    echo "ERROR: Step 5 failed - feature importance"
    exit 1
fi
echo "Step 5 completed at $(date)"

# Step 6: Aggregate Feature Importance Results
echo "Step 6: Aggregating feature importance results..."
# Build the result files list dynamically
FEAT_FILES=""
for i in $(seq 1 ${NUM_SEEDS}); do
    if [ $i -eq 1 ]; then
        FEAT_FILES="${JOB_OUTPUT_DIR}/feat${i}.csv"
    else
        FEAT_FILES="${FEAT_FILES}+${JOB_OUTPUT_DIR}/feat${i}.csv"
    fi
done

python aggregate_feat_files.py \
  --test-stat "max_gval" \
  --result-files "${FEAT_FILES}" \
  --csv-file "${JOB_OUTPUT_DIR}/feat_summary_${OUTPUT_PREFIX}_${ALTERNATIVE}.csv" \
  --plot-file "${JOB_OUTPUT_DIR}/feat_import_${OUTPUT_PREFIX}_${ALTERNATIVE}.png" \
  --log-file "${JOB_OUTPUT_DIR}/aggregated_log_${OUTPUT_PREFIX}_${ALTERNATIVE}.txt"

if [ $? -ne 0 ]; then
    echo "ERROR: Step 6 failed - feature importance aggregation"
    exit 1
fi
echo "Step 6 completed at $(date)"

# Step 7: Generate CUSUM Diagnostic Plots
echo "Step 7: Generating CUSUM diagnostic plots..."
python run_script.py \
  --cluster local \
  --target-template-files "${JOB_OUTPUT_DIR}/plotSEED.png" \
  --num-seeds ${NUM_SEEDS} \
  --run-line "plot_cusum.py --dataset-template '${JOB_OUTPUT_DIR}/${OUTPUT_PREFIX}_metadata_1st_${OUTPUT_PREFIX}_features_SEED.pkl' --mdl-file-template '${JOB_OUTPUT_DIR}/mdlSEED.pkl' --plot-input-file-template '${JOB_OUTPUT_DIR}/plotSEED.csv' --detector-file-template '${JOB_OUTPUT_DIR}/detectorSEED.pkl' --plot-output-file-template '${JOB_OUTPUT_DIR}/plotSEED.png'"

if [ $? -ne 0 ]; then
    echo "ERROR: Step 7 failed - CUSUM plots"
    exit 1
fi
echo "Step 7 completed at $(date)"

# Move the job output file to the experiment directory
#mv "run_calibration_pipeline_${DATASET}_${ALTERNATIVE}_${SLURM_JOB_ID}.out" "${JOB_OUTPUT_DIR}/" 2>/dev/null || echo "Warning: Could not move output file"

echo "============================================================"
echo "Pipeline completed successfully"
echo "End time: $(date)"
echo ""
echo "output files in ${JOB_OUTPUT_DIR}"
echo "============================================================"