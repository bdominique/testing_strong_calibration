#!/bin/bash

# Master script to orchestrate all 12 calibration experiments
# 6 datasets × 2 alternatives = 12 sequential jobs

# Configuration
NUM_SEEDS=100  # 100 takes a very long time to run due to the number of features being tested in 'plot_feature_importance.py' (~1700 on average).
SCRIPT_NAME="run_calibration_pipeline_parameters.sh"  # Script name

# Dataset list
DATASETS=(
    "prove"
    "isic" 
    "isic_single_model_meta"
    "prove_single_model_meta"
    "isic_single_model_no_meta"
    "prove_single_model_no_meta"
)

# Alternative list (can add 'both')
ALTERNATIVES=("less" "greater")

echo "============================================================"
echo "Starting Master Calibration Pipeline Orchestrator"
echo "Total experiments: 12 (6 datasets × 2 alternatives)"
echo "Seeds per experiment: ${NUM_SEEDS}"
echo "Start time: $(date)"
echo "============================================================"

# Create a single consolidated output file for all jobs
MASTER_OUTPUT="results_$(date +%Y%m%d_%H%M%S).out"
echo "All job outputs will be consolidated in: ${MASTER_OUTPUT}"
echo ""

# Keep track of job IDs for dependencies
PREVIOUS_JOB_ID=""
JOB_COUNTER=1

# Loop through all combinations
for DATASET in "${DATASETS[@]}"; do
    for ALTERNATIVE in "${ALTERNATIVES[@]}"; do
        echo "Submitting job ${JOB_COUNTER}/12: ${DATASET} ${ALTERNATIVE}"
        
        # Create a temporary script for this specific combination
        TEMP_SCRIPT="temp_${DATASET}_${ALTERNATIVE}.sh"
        
        # Copy the main script and modify parameters
        cp ${SCRIPT_NAME} ${TEMP_SCRIPT}
        
        # Update parameters in the temporary script
        sed -i "s/NUM_SEEDS=2/NUM_SEEDS=${NUM_SEEDS}/" ${TEMP_SCRIPT}
        sed -i "s/DATASET=\"prove\"/DATASET=\"${DATASET}\"/" ${TEMP_SCRIPT}
        sed -i "s/ALTERNATIVE=\"less\"/ALTERNATIVE=\"${ALTERNATIVE}\"/" ${TEMP_SCRIPT}
        
        # Change this line in orchestrator:
        sed -i "s/#SBATCH --output=run_calibration_pipeline_main_%j.out/#SBATCH --output=${MASTER_OUTPUT}/" ${TEMP_SCRIPT}
        sed -i "s/#SBATCH --error=run_calibration_pipeline_main_%j.out/#SBATCH --error=${MASTER_OUTPUT}/" ${TEMP_SCRIPT}
        sed -i "s/#SBATCH --error=run_calibration_pipeline_main_%j.out/#SBATCH --error=${MASTER_OUTPUT}/" ${TEMP_SCRIPT}
        
        # Remove the output file move command since we want all outputs in one file
        sed -i '/mv "run_calibration_pipeline_/d' ${TEMP_SCRIPT}
        
        # Submit job with dependency (if not the first job)
        if [ -z "$PREVIOUS_JOB_ID" ]; then
            # First job - no dependency
            JOB_ID=$(sbatch ${TEMP_SCRIPT} | awk '{print $4}')
            echo "  → Job ID: ${JOB_ID} (no dependency)"
        else
            # Subsequent jobs - depend on previous job completion
            JOB_ID=$(sbatch --dependency=afterok:${PREVIOUS_JOB_ID} ${TEMP_SCRIPT} | awk '{print $4}')
            echo "  → Job ID: ${JOB_ID} (depends on: ${PREVIOUS_JOB_ID})"
        fi
        
        # Keep first temp script for debugging - comment out for production
        if [ $JOB_COUNTER -eq 1 ]; then
            echo "DEBUG: Keeping first temp script: ${TEMP_SCRIPT}"
        else
            rm ${TEMP_SCRIPT}
        fi
        
        # Update for next iteration
        PREVIOUS_JOB_ID=${JOB_ID}
        JOB_COUNTER=$((JOB_COUNTER + 1))
        
        # Brief pause to avoid overwhelming the scheduler
        sleep 1
    done
done

echo "============================================================"
echo "All jobs submitted"
echo "Check job status with: squeue -u \$USER"
echo ""
echo "Job sequence:"
JOB_COUNTER=1
for DATASET in "${DATASETS[@]}"; do
    for ALTERNATIVE in "${ALTERNATIVES[@]}"; do
        echo "  ${JOB_COUNTER}. ${DATASET} ${ALTERNATIVE}"
        JOB_COUNTER=$((JOB_COUNTER + 1))
    done
done
echo ""
echo "Results will be in directories:"
for DATASET in "${DATASETS[@]}"; do
    for ALTERNATIVE in "${ALTERNATIVES[@]}"; do
        echo "  calibration_pipeline_${DATASET}_${ALTERNATIVE}/_output/"
    done
done
echo "============================================================"