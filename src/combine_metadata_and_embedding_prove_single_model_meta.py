import os
import pickle
import argparse
import logging
from pathlib import Path

import numpy as np
import pandas as pd
from scipy.sparse import csr_matrix

from sklearn.compose import (
    ColumnTransformer,
    make_column_selector,
    make_column_transformer,
)
from sklearn.impute import SimpleImputer
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import OneHotEncoder, RobustScaler, FunctionTransformer

def parse_args():
    parser = argparse.ArgumentParser(description="Read data")
    parser.add_argument(
        "--seed",
        type=int,
        default=1
    )
    parser.add_argument(
        "--train-frac",
        type=float,
        default=0.75
    )
    parser.add_argument(
        "--data-files",
        type=str,
        default="exp_prove/prove-ai_ground_truth.csv",
    )
    parser.add_argument(
        "--feat-files",
        type=str,
        default="exp_prove/1st_prove_features.csv",
    )
    parser.add_argument(
        "--out-file-template",
        type=str,
        default="_output/prove_metadata_1st_prove_features_SEED.pkl",
    )
    parser.add_argument(
        "--log-file-template",
        type=str,
        default="_output/logSEED.txt",
    )
    args = parser.parse_args()
    args.data_files = args.data_files.split(",")
    args.feat_files = args.feat_files.split(",")
    args.out_file = args.out_file_template.replace('SEED', str(args.seed))
    args.log_file = args.log_file_template.replace('SEED', str(args.seed))
    return args

def sample_data(dat_df):
    """
    Randomly grab an encounter from each patient (so randomness comes from patients with multiple encounters)
    """
    # Shuffle data
    shuffled_idx = np.random.choice(dat_df.shape[0], size=dat_df.shape[0], replace=False)
    dat_df = dat_df.iloc[shuffled_idx]
    # Grab first encounter per patient in the shuffled list
    dat_df = dat_df.groupby('pat_id_surrogate').first().reset_index()
    print(dat_df)
    return dat_df

def make_sparse_boolean_columns(df):
    """
    Converts columns of a data frame into SparseArrays and returns the data frame with transformed columns.
    :param df: pandas data frame
    """
    print("pre MEM", df.memory_usage().sum())
    converted_cols = []
    for idx, columnName in enumerate(df.columns):
        if df[columnName].dtype != 'boolean':
            continue
        print(idx, columnName)
        df[columnName] = pd.arrays.SparseArray(
            df[columnName].values,
            dtype=bool,
            fill_value=False
        )
        converted_cols.append(columnName[:5])
    print("CONVERTEd", set(converted_cols))
    print("new MEM", df.memory_usage().sum())

def main():
    args = parse_args()
    logging.basicConfig(
        format="%(message)s", filename=args.log_file, level=logging.INFO
    )
    logging.info(args)

    data_df = pd.concat([pd.read_csv(data_file) for data_file in args.data_files])
    feat_df = pd.concat([pd.read_csv(data_file) for data_file in args.feat_files])
    
    dat_df = pd.concat([data_df,feat_df], axis=1)
    print("orig data_df %s", data_df.shape)
    print("new dat_df %s", dat_df.shape)
    np.random.seed(args.seed)
    shuffled_idx = np.random.choice(dat_df.shape[0], size=dat_df.shape[0], replace=False)
    dat_df = dat_df.iloc[shuffled_idx].reset_index(drop=True)
    # Randomly select one encounter per patient
    #sampled_df = sample_data(dat_df)
    sampled_df = dat_df
    #logging.info("sampled dat_df %s", sampled_df.shape)
    y = sampled_df["target"].to_numpy()
    outcome_cols = [col_name for col_name in sampled_df.columns if col_name.startswith("target")]
    X = sampled_df.iloc[:, ~sampled_df.columns.isin(outcome_cols)]
    make_sparse_boolean_columns(X)
    print("Sparse boolean: ", X)
    print("new dat_df %s", dat_df.shape)
    #print(ds)

    pat_ids = sampled_df.image_name
    # Feature transformations, imputations, etc
    categorical_transformer = Pipeline(steps=[
        # Encodes the missing data as a separate category
        ('imputer_na', SimpleImputer(strategy='constant')),#, fill_value='missing')),
        ('imputer_unknown', SimpleImputer(strategy='constant')),##, missing_values="Unknown", fill_value='missing')),
        ('encoder', OneHotEncoder(drop='if_binary', handle_unknown="ignore"))])

    transformers = make_column_transformer(
        # TODO: do something smarter for continuous-valued data
        #(
        #    SimpleImputer(strategy="mean"),
        #    make_column_selector(dtype_include=[np.number]),
        #),
        (
            SimpleImputer(strategy="mean"),
            make_column_selector(pattern="age_approx*",dtype_include=[np.number]),
        ),
        (
            SimpleImputer(strategy="mean"),
            make_column_selector(pattern="([1-9]|[1-9][0-9]|[1-9][0-9][0-9]|[1-9][0-9][0-9][0-9])",dtype_include=[np.number]),
        ), 
        (
            categorical_transformer,
            make_column_selector(pattern="^sex*",
                dtype_exclude=[np.number, "boolean"]),
        ),
        (
            categorical_transformer,
            make_column_selector(pattern="^skin_type*",
                dtype_exclude=["boolean"]),
        ),
        (
            categorical_transformer,
            make_column_selector(
                pattern="^anatom_site_general*", dtype_exclude=[np.number, "boolean"]
            ),
           
        ),
        n_jobs=1,
        remainder='drop',
        verbose=True,
    )
    steps = [
        ("col_transforms", transformers),
    ]

    # Fit imputer
    pipe = Pipeline(steps=steps, verbose=True)
    processed_X = pipe.fit_transform(X)
    print("After the fit_transform:", processed_X)
    feature_names = pipe.get_feature_names_out(X.columns)

    # Randomly allocate patients to train v test
    all_patients = pat_ids.unique()
    logging.info("NUM TOT PATIENTS %d", all_patients.size)
    print("NUM TOT PATIENTS %d", all_patients.size)
    #all_patients = np.random.choice(all_patients, all_patients.size, replace=False)
    #train_patients = all_patients[:int(all_patients.size * args.train_frac)]
    test_patients = all_patients
    #logging.info("train patients %s", train_patients)
    #train_idx = pat_ids.isin(train_patients)
    test_idx = pat_ids.isin(test_patients)
    print(test_patients)
    print(test_idx)
    #logging.info("num train %d", train_idx.sum())
    logging.info("num test %d", test_idx.sum())
    print("num test %d", test_idx.sum())
    print("FEATURES: ", [(np.where(feature_names == feature),feature) for feature in feature_names], "\n SAMPLE: ", pat_ids[np.where(test_idx == True)[0][0]], csr_matrix(processed_X[test_idx][0])) 

    with open(args.out_file, "wb") as f:
        pickle.dump({
                #"train": {
                #    "X": csr_matrix(processed_X[train_idx]),
                #    "y": y[train_idx],
                #},
                "test": {
                    "X": csr_matrix(processed_X[test_idx]),
                    "y": y[test_idx],
                },
                "feature_names": feature_names,
            },
            f,
        )

if __name__ == "__main__":
    main()
