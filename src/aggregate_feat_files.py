import os
import argparse
import logging

import pandas as pd
import numpy as np

import seaborn as sns
from matplotlib import pyplot as plt

def parse_args():
    parser = argparse.ArgumentParser(
        description="aggregate feature importance files"
    )
    parser.add_argument(
        "--num-seeds",
        type=int,
    )
    parser.add_argument(
        "--result-files",
        type=str,
    )
    parser.add_argument(
        "--test-stat",
        type=str,
        help="which test stat to plot"
    )
    parser.add_argument(
        "--model-idx",
        type=int,
        help="which model/test stat to plot"
    )
    parser.add_argument(
        "--plot-file",
        type=str,
        default="_output/feat_import1.png",
    )
    parser.add_argument(
        "--csv-file",
        type=str,
        default="_output/feat_summ1.csv",
    )
    parser.add_argument(
        "--log-file",
        type=str,
        default="_output/logSEED.txt",
    )
    args = parser.parse_args()
    args.result_files = args.result_files.split("+")
    return args

def main():
    args = parse_args()
    logging.basicConfig(
        format="%(message)s", filename=args.log_file, level=logging.INFO
    )
    logging.info(args)
    
    all_res = []
    for f in args.result_files:
        try:
            res = pd.read_csv(f)
            all_res.append(res)
        except FileNotFoundError as e:
            logging.info(e)
            continue

    all_res = pd.concat(all_res).reset_index()
    all_res = all_res[all_res.test_stat == args.test_stat]
    #all_res = all_res.iloc[args.model_idx]
    all_res['feature'].replace({'simpleimputer-1__age_approx': 'Age'}, inplace=True)
    all_res['feature'].replace({'pipeline-1__sex_male': 'Gender'}, inplace=True)
    all_res['feature'].replace({'pipeline-3__dataset_Athens': 'Data Collection Location: Athens'}, inplace=True)
    all_res['feature'].replace({'pipeline-3__dataset_Sydney': 'Data Collection Location: Sydney'}, inplace=True)
    all_res['feature'].replace({'pipeline-3__anatom_site_general_lower extremity': 'Lesion Site: Lower Extremity'}, inplace=True)
    all_res['feature'].replace({'pipeline-3__anatom_site_general_lateral torso': 'Lesion Site: Lateral Torso'}, inplace=True)
    all_res['feature'] = all_res['feature'].str.replace(r'.*2__', 'Feature Embedding ', regex=True)
    all_res['feature'].replace({'orig_pred': 'Prediction'}, inplace=True)
    if (all_res.feature == 'x0').any():
        mask = all_res.feature.str.startswith('x')
        feat_idx = all_res[mask].feature.str.split("x",
                expand=True)[1].astype(int)
        all_res['feature'][mask] = "x" + (feat_idx + 1).astype(str)
        feat_order = ["Prediction"] + [f"x{i + 1}" for i in range(feat_idx.unique().size)]

    print("all_res", all_res)

    #feat_summ_df = all_res.groupby(['n_test', 'feature']).mean().reset_index()
    feat_summ_df = all_res.groupby(['test_stat', 'feature']).mean().reset_index()
    feat_summ_df.to_csv(args.csv_file, index=False)
    #feat_summ_df = feat_summ_df.rename({'n_test': 'n'}, axis=1)

    # Plot only a subset of the test statistics
    # Plot only the top-most important variables
    threshold = feat_summ_df.importance.sort_values().iloc[-11]
    #threshold2 = feat_summ_df.importance.sort_values().iloc[-11]
    #print("T1", threshold, "t2", threshold2)

    feat_summ_df = feat_summ_df[feat_summ_df.importance >= threshold]
    #get rid of prediction
    feat_summ_df = feat_summ_df[1.5 >= feat_summ_df.importance]
    #sns.set_context('paper', font_scale=1.8)

    ax = sns.barplot(
        feat_summ_df,
        y="feature",
        x="importance",
        #hue="n",
        order=feat_summ_df.sort_values('importance').feature
    )
    sns.despine()
    ax.set(xlabel="Importance", ylabel="")
    plt.tight_layout()
    plt.savefig(args.plot_file)

if __name__ == "__main__":
    main()
