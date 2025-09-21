# Code for "On the Role of Calibration in Algorithmic Fairness Benchmarking for Skin Cancer Detection"

This repository provides the R code used to generate all results seen in section 4.1. This corresponds to Tables 1-6 in our paper. The files are located at `testing_strong_calibration/ISIC_statistical_analysis.R` and `testing_strong_calibration/prove_statistical_analysis.R`.


This repository also provides the python code used to generate all results seen in section 4.2. This corresponds to Table 7 and Figures 1-4 in our paper. This is an experiment pipeline for testing strong calibration in pre-trained models across different subgroups, adapted from Feng et al.'s paper ["Is this model reliable for everyone? Testing for strong calibration"](https://arxiv.org/abs/2307.15247). 

**Original Repository:** [https://github.com/jjfeng/testing_strong_calibration](https://github.com/jjfeng/testing_strong_calibration)

## What This Pipeline Does

Unlike the original implementation that trains and tests models simultaneously, this adaptation focuses on testing pre-trained models for strong calibration. It takes existing model predictions and tests whether the model is poorly calibrated for any subgroup beyond a specified tolerance level, using the **CVScore** test from Feng et al.

## Prerequisites

- **HPC Environment:** SLURM job scheduler
- **Python Environment:** See `requirements.txt` for exact package versions
- **Data Structure:** 
  - Model prediction files (CSV format)
  - Ground truth/metadata files (CSV format) 
  - **Optional:** Feature/embedding files (CSV format)

## Step-by-Step Setup

### 1. Clone and Setup Environment

```bash
git clone [your-repo-url]
cd testing_strong_calibration
conda create -n calibration_env python=3.9
conda activate calibration_env
pip install -r requirements.txt
```

### 2. Configure SLURM Parameters

Edit both `run_calibration_pipeline_parameters.sh` and `run_calibration_pipeline_main.sh`:

```bash
#SBATCH --partition=your_partition     # Change to your partition
#SBATCH --mem=32G                      # Adjust based on your data size
#SBATCH --time=24:00:00               # Adjust to your partition's limits
#SBATCH --cpus-per-task=8             # Adjust based on available resources
```

### 3. Update File Paths

In `run_calibration_pipeline_parameters.sh`, modify:

```bash
# Conda environment activation
source ~/miniconda3/etc/profile.d/conda.sh  # Adjust to your conda installation
conda activate /path/to/your/conda/environment

# Working directory
cd /path/to/testing_strong_calibration/src
```

### 4. Prepare Your Data

Create data files in the expected locations:
- `exp_[dataset]/[dataset]_ground_truth.csv` - Ground truth labels
- `exp_[dataset]/1st_[dataset]_features.csv` - Feature embeddings
- `data/1st_[dataset].csv` - Model predictions

#### Example format of our data:

#### 1. Ground Truth/Metadata File (`exp_[dataset]/[dataset]_ground_truth.csv`)
Contains target labels and metadata for analysis:

```csv
image_name,acquisition_day,age_approx,anatom_site_general,benign_malignant,diagnosis_confirm_type,lesion_id,patient_id,sex,target,skin_type
ISIC_0080539,0,0,example,example,example,example,example,example,0,0
```

#### 2. Feature/Embedding File (`exp_[dataset]/1st_[dataset]_features.csv`)  
Contains numerical features or model embeddings (column names are typically indices):

```csv
0,1,2,3,4,5,6,7,8,9,10
0.44841588,0.13383603,-0.18591605,0.18252468,0.04953650,-0.02741989,-0.14359243,-0.09481203,0.21453777,-0.21322304,0.75521696
```

#### 3. Prediction File (`data/1st_[dataset].csv`)
Contains model predictions (probabilities):

```csv
image_name,target
ISIC_0080539,0.00000000
```




---

## Running the Pipeline

### Quick Test Run

```bash
# Test with a single experiment
sbatch run_calibration_pipeline_parameters.sh
```

### Full Experimental Run (12 experiments)

```bash
# Configure number of seeds in main script
nano run_calibration_pipeline_main.sh 

# Launch all experiments
./run_calibration_pipeline_main.sh

# Monitor progress
tail -f results_*.out
```

## Pipeline Steps Overview

Each experiment runs through 7 sequential steps:

### Step 1: Data Preprocessing
- **Script:** `combine_metadata_and_embedding_[dataset].py`
- **Purpose:** Combines ground truth, metadata, and feature embeddings with proper random shuffling
- **Output:** `[dataset]_metadata_1st_[dataset]_features_[seed].pkl`

### Step 2: Dummy Model Creation
- **Script:** `train_ml.py`
- **Purpose:** Creates placeholder model objects (not used for prediction, required for compatibility)
- **Output:** `mdl[seed].pkl`

### Step 3: Calibration Testing
- **Script:** `subgroup_testing.py`
- **Purpose:** Core calibration testing using adaptive score-based CUSUM methodology
- **Output:** `detector[seed].pkl`, `res[seed].csv`, `plot[seed].csv`

### Step 4: Statistical Aggregation
- **Script:** `aggregate.py`
- **Purpose:** Combines results across seeds for robust statistical inference
- **Output:** `aggregated_results_[dataset]_[alternative].csv`

### Step 5: Feature Importance Analysis
- **Script:** `plot_feature_importance.py`
- **Purpose:** Identifies which features are most important for detecting miscalibration
- **Output:** `feat[seed].csv`
- This step can take several hours for datasets with many features (e.g., high-dimensional embeddings)

### Step 6: Feature Importance Aggregation
- **Script:** `aggregate_feat_files.py`
- **Purpose:** Combines feature importance across seeds
- **Output:** `feat_summary_[dataset]_[alternative].csv`, feature importance plots

### Step 7: CUSUM Diagnostic Plots
- **Script:** `plot_cusum.py`
- **Purpose:** Generates diagnostic plots showing calibration patterns
- **Output:** `plot[seed].png`

---

## Adding Your Own Datasets

### Option A: With Model Embeddings/Features

If you have pre-computed model embeddings or features:

#### 1. Create Data Processing Script

Create `combine_metadata_and_embedding_[your_dataset].py` by copying and modifying an existing script:

```bash
cp combine_metadata_and_embedding_prove.py combine_metadata_and_embedding_[your_dataset].py
# Edit the new script to handle your data format
```

### Option B: Without Model Embeddings (Metadata Only)

If you only have metadata and ground truth labels (no pre-computed embeddings):

#### 1. Create Data Processing Script

Copy one of the basic `data_prep_*.py` files instead:

```bash
cp data_prep_prove.py data_prep_[your_dataset].py
# Edit the new script to handle your data format and feature processing
```

#### 2. Update Step 1 Command

In your dataset configuration, change Step 1 to use the `data_prep_*` script:

```bash
# In run_calibration_pipeline_parameters.sh, Step 1 becomes:
"data_prep_${DATASET}.py --data-files '${DATA_FILE}' --out-file-template '${JOB_OUTPUT_DIR}/${OUTPUT_PREFIX}_metadata_SEED.pkl'"
```

### 2. Update Parameters Script

Add your dataset configuration to `run_calibration_pipeline_parameters.sh`:

```bash
elif [ "$DATASET" = "your_dataset" ]; then
    DATA_FILE="exp_your_dataset/your_dataset_ground_truth.csv"
    FEAT_FILE="exp_your_dataset/1st_your_dataset_features.csv"
    PRED_FILE="data/1st_your_dataset.csv"
    OUTPUT_PREFIX="your_dataset"
```

Also update the error message to include your new dataset:

```bash
else
    echo "ERROR: Invalid dataset. Use 'prove', 'isic', 'isic_single_model_meta', 'prove_single_model_meta', 'isic_single_model_no_meta', 'prove_single_model_no_meta', or 'your_dataset'"
    exit 1
fi
```

### 3. Update Main Script

Add your dataset to the array in `run_calibration_pipeline_main.sh`:

```bash
DATASETS=(
    "prove"
    "isic"
    "your_dataset"  # Add here
)
```


## Output Structure

Results are organized by experiment:

```
calibration_pipeline_[dataset]_[alternative]/_output/[job_id]/
├── aggregated_results_[dataset]_[alternative].csv    # Main results
├── feat_import_[dataset]_[alternative].png          # Feature importance plot
├── feat_summary_[dataset]_[alternative].csv         # Feature importance data
├── plot1.png, plot2.png, ...                       # CUSUM diagnostic plots
└── [individual seed files...]
```

### Key Results Files

- **`aggregated_results_*.csv`:** Statistical test results, p-values, confidence intervals
- **`feat_import_*.png`:** Visual ranking of feature importance for detecting miscalibration
- **`plot*.png`:** CUSUM control charts showing calibration patterns over ordered observations




### Monitoring Progress

```bash
# Check job queue
squeue -u $USER

# Monitor real-time output
tail -f results_*.out

# Check specific experiment
ls calibration_pipeline_[dataset]_[alternative]/_output/
```

## License and Citation

Our adaptations and extensions are intended for research and educational use. The original methodology is from Feng et al. (2023). Please contact the original authors regarding licensing of their base implementation. If you use this pipeline, please cite both this work and the original methodology:

```
Jean Feng, Alexej Gossmann, Romain Pirracchio, Nicholas A. Petrick, Gene A Pennello, and Berkman Sahiner. Is this model reliable for everyone? testing for strong calibration. In International Conference on Artificial Intelligence and Statistics, 2023. URL https://api.semanticscholar.org/CorpusID:260315933.917
```
