#!/usr/bin/env python
# coding: utf-8
#**********************************************************************************************************************
# author:       Ahmed Mourad
# date:         Jan 2022
# description:  Utility script to analyze the results of TPRF experiments
#**********************************************************************************************************************
import re
import itertools
import pandas as pd
pd.set_option('display.max_colwidth', None)
pd.set_option('mode.chained_assignment', 'raise')
import seaborn as sns
sns.set_theme()
import matplotlib.pyplot as plt

NUMBER_OF_BASELINES = 5

# all input files
files_list = {
            'trec_dl_2019':['TPRF - ANCE-TREC DL 2019.csv', 'TPRF - DistilBERT-Balanced-TREC DL 2019.csv', 'TPRF - TCTV2-HN+-TREC DL 2019.csv'],
            'trec_dl_2020':['TPRF - ANCE-TREC DL 2020.csv', 'TPRF - DistilBERT-Balanced-TREC DL 2020.csv', 'TPRF - TCTV2-HN+-TREC DL 2020.csv']
              }
space_filename = 'TPRF - Spaces.csv'
latency_filename = 'TPRF - Latency and Space.csv'

# best of results dataframe based on nDCG@10 over MSMARCO-Dev
# one row per model (over all checkpoints and parameters) per dataset
best = pd.DataFrame()

# remane models names to shorten them, all patterns are common across all models
# (ANCE, DistilBERT and TCT), except for the segment where the top-k document are
# retrieved for TPRF
rep = {'Model': {"sim_model_direct_loss/ninp768_": "", 
                "nhead": "H", 
                "nhid1024_": "", 
                "nlayer": "L", 
                "dropout0.2_lr1e-\d+/": "", 
                "ance_top3_ance": "ANCE3", # should add one of these per model
                "ance_top1_ance": "ANCE1", 
                "ance_top5_ance": "ANCE5", 
                "ance_top10_ance": "ANCE10", 
                "distilbert_balanced_top3_distilbert_balanced": "DB3", 
                "distilbert_balanced_top1_distilbert_balanced": "DB1", 
                "distilbert_balanced_top5_distilbert_balanced": "DB5", 
                "distilbert_balanced_top10_distilbert_balanced": "DB10", 
                "tctv2_hn\\+_top3_tctv2_hn\\+": "TCT3", 
                "tctv2_hn\\+_top1_tctv2_hn\\+": "TCT1", 
                "tctv2_hn\\+_top5_tctv2_hn\\+": "TCT5", 
                "tctv2_hn\\+_top10_tctv2_hn\\+": "TCT10", 
                "random20": "R", 
                "-200_": "_", 
                "extrahard2":"EH2", 
                "epoch": "EP", 
                "_ckpt":"", 
                "-e\d+$": "",
                "DistilBERT-Balanced":"DistilBERT",
                "TCTV2-HN\+":"TCTV2"}}

#**********************************************************************************************************************
# EFFECTIVENESS ANALYSIS
#**********************************************************************************************************************
for dataset in files_list:
    # results dataframe of all loaded files; this includes all checkpoints for all parameter settings (models)
    results = pd.DataFrame()
    baselines = []

    for results_filename in files_list[dataset]:
        curr_results = pd.read_csv(results_filename)

        curr_results.dropna(how='all', inplace=True)

        for col in ['CheckpointIndex', 'delta-nDCG@10', 'MSMARCO-Dev-MRR@10']:
            if col in curr_results.columns.to_list():
                curr_results.drop(columns=col, inplace=True)
        
        curr_results.rename(columns={curr_results.columns[0]:'Model'}, inplace=True)
        
        # rename the checkpoints names to shorten them based on the patterns in rep
        curr_results['Model_Display'] = curr_results.replace(rep, value=None, regex=True)['Model']

        baselines = baselines + curr_results['Model_Display'].to_list()[:NUMBER_OF_BASELINES]
        
        # select the model with the best nDCG@10 based on MSMARCO-Dev if it exists, else based on the test set
        best_ndcg10 = curr_results.loc[curr_results.Model_Display.isin(baselines)==False]

        msmarco = True if 'MSMARCO-Dev-nDCG@10' in curr_results.columns.to_list() else False
        if msmarco:
            best_ndcg10 = best_ndcg10.loc[best_ndcg10['MSMARCO-Dev-nDCG@10'] == best_ndcg10['MSMARCO-Dev-nDCG@10'].max()]
            best_ndcg10.drop(columns=['Model', 'MSMARCO-Dev-nDCG@10'], inplace=True)
        else:
            best_ndcg10 = best_ndcg10.loc[best_ndcg10['nDCG@10'] == best_ndcg10['nDCG@10'].max()]
            best_ndcg10.drop(columns=['Model'], inplace=True)
        
        best_ndcg10.loc[best_ndcg10.Model_Display.str.contains('ANCE\d'), 'Model_Display'] = 'TPRF-ANCE'
        best_ndcg10.loc[best_ndcg10.Model_Display.str.contains('DB\d'), 'Model_Display'] = 'TPRF-DistilBERT'
        best_ndcg10.loc[best_ndcg10.Model_Display.str.contains('TCT\d'), 'Model_Display'] = 'TPRF-TCTV2'

        # add the baselines of this file
        base_tmp = curr_results.loc[curr_results.Model_Display.isin(baselines)==True].copy()
        if msmarco:
            base_tmp.drop(columns=['Model', 'MSMARCO-Dev-nDCG@10'], inplace=True)
        else:
            base_tmp.drop(columns=['Model'], inplace=True)

        best_ndcg10 = pd.concat([base_tmp, best_ndcg10])

        best_ndcg10['Dataset'] = dataset

        best = pd.concat([best, best_ndcg10])

        results = pd.concat([results, curr_results])
    
    # remove duplicates because some the common baselines across different files (e.g. BM25) will be added multiple times
    results = results.drop_duplicates()
    best = best.drop_duplicates()

    # TODO: DELETE select the maximum value of each metric from the checkpoints of a model
    # max_results = results.drop(columns='Model').groupby('Model_Display').max().reset_index()

    # select the checkpoints with the max nDCG@10 based on MSMARCO-Dev if it has a value
    max_results = results.loc[results.loc[results['MSMARCO-Dev-nDCG@10'].isna() == False]\
                                          .groupby('Model_Display')['MSMARCO-Dev-nDCG@10'].idxmax()]
    
    # this line to handle TCT and DistilBERT until we generate their MSMARCO results
    max_results = max_results.append(results.loc[results.loc[results['MSMARCO-Dev-nDCG@10'].isna() == True]\
                                                 .groupby('Model_Display')['nDCG@10'].idxmax()])

    max_results.drop(columns=['Model', 'MSMARCO-Dev-nDCG@10'], inplace=True)

    # add a base model for TPRF models getting feedback documents from the same source (e.g. ANCE)
    max_results['Model_Base'] = max_results.Model_Display
    max_results.loc[max_results.Model_Base.str.contains('ANCE\d'), 'Model_Base'] = 'TPRF-ANCE'
    max_results.loc[max_results.Model_Base.str.contains('DB\d'), 'Model_Base'] = 'TPRF-DistilBERT'
    max_results.loc[max_results.Model_Base.str.contains('TCT\d'), 'Model_Base'] = 'TPRF-TCTV2'
    # max_results = max_results.drop(columns='Model_Display')
    
    metrics = max_results.drop(columns='Model_Display').columns.to_list()[:-1]
    # compare effectiness over metrics
    max_results_long = pd.melt(max_results.drop(columns='Model_Display'), 
                        id_vars=['Model_Base'], 
                        value_vars=metrics, 
                        var_name='Metric', value_name='Score')

    g = sns.catplot(x='Model_Base', y='Score', col='Metric',
                    data=max_results_long[max_results_long.Model_Base.isin(baselines)==False],
                    kind="box", showfliers=False, showmeans=True,
                    palette="deep", 
                    sharex=True, sharey=False)

    la = max_results.loc[max_results.Model_Base.isin(baselines)==True].drop(columns='Model_Display').to_dict(orient='list')
    colors = ['blue', 'blue', 'blue', 'red', 'red', 'orange', 'orange', 'orange', 'green', 'green', 'green']
    ls = ['-', '--', '-.', '-', '--', '-', '--', '-.', '-', '--', '-.']
    for ax, metric in zip(g.axes[0], g.col_names):
        for model, value, color, l in zip(la['Model_Base'], la[metric], colors, ls):
            ax.axhline(value, ls=l, c=color, label=model)

    g.set_titles(template='{col_name}')

    g.set_xticklabels(rotation=90)
    g.set_xlabels('')
    g.set_ylabels('')
    # sns.set(font_scale = 2)
    plt.legend(loc='upper left', bbox_to_anchor=(-5.5, 1.15), ncol = 11)

    g.savefig('effectiveness_{}.pdf'.format(dataset), bbox_inches='tight')
    # sns.set()

    # best = best.drop_duplicates()


    #**********************************************************************************************************************
    # SPACE ANALYSIS
    #**********************************************************************************************************************
    space = pd.read_csv(space_filename)

    # preprocessing
    space.rename(columns={'Model':'Model_Base', 'Model Name':'Model_Display'}, inplace=True)

    space.replace({'Model_Base':rep['Model'], 'Model_Display':rep['Model']}, value=None, regex=True, inplace=True)

    # plotting
    space_baselines = [x+'-PRF' for x in space.Model_Base.unique()]
    
    # select the checkpoints with either nDCG@10 or R@1000 better than the baseline DR
    space_effectiveness = pd.DataFrame()
    best_criteria = ['R@1000', 'nDCG@10']
    
    for baseline in ['ANCE', 'DistilBERT', 'TCTV2']:
        for metric in best_criteria:
            # add the baselines to the result, once with each label
            tmp = max_results[['Model_Display']+best_criteria].loc[max_results.Model_Display.isin(space_baselines)==True]
            tmp['Best_Label'] = metric
            for bc in [c for c in best_criteria if c != metric]:
                tmp[bc] = None
            
            space_effectiveness = pd.concat([space_effectiveness, tmp])
            
            # threshold is the DR score for the current metric
            threshold = max_results.loc[max_results['Model_Display'] == baseline, metric].values[0]
            
            # evaluation metrics of interest
            tmp = max_results[['Model_Display']+best_criteria]
            # excluding baselines from results
            tmp = tmp.loc[tmp.Model_Display.isin(baselines)==False]
            # identifying checkpoints that exceed the threshold
            tmp = tmp.loc[tmp[metric] > threshold]
            # append metric label
            tmp['Best_Label'] = metric
            for bc in [c for c in best_criteria if c != metric]:
                tmp[bc] = None
            
            space_effectiveness = pd.concat([space_effectiveness, tmp])

    # selecting the maximum value across checkpoints of the same model
    space_effectiveness = space_effectiveness.groupby(['Model_Display', 'Best_Label']).max().reset_index()

    # join space with effectiveness
    space = space.join(space_effectiveness.set_index('Model_Display'), on='Model_Display', how='left')
    
    # space['Model_Base'] = space.Model_Base.str.replace('DistilBERT-Balanced', 'DistilBERT', regex=False)
    # space['Model_Base'] = space.Model_Base.str.replace('TCTV2-HN+', 'TCTV2', regex=False)

    g = sns.catplot(x='Model_Base', y='Space (MB)', hue='Best_Label',
                    data=space[space.Model_Display.isin(space_baselines)==False], 
                    kind='box', showfliers=True, palette="deep")

    la = space.loc[space.Model_Display.isin(space_baselines)==True, ['Model_Display', 'Space (MB)']]\
            .drop_duplicates()\
            .to_dict(orient='list')
    colors = ['red', 'yellow', 'green']

    for model, value, color in zip(la['Model_Display'], la['Space (MB)'], colors):
        g.axes[0,0].axhline(value, ls='--', c=color, label=model)

    # plot the space of the TPRF model with the best effectiveness across all training parameters
    # g.map(sns.swarmplot, x='Model_Base', y='Space (MB)', hue='Best_Label',
    #       data=space[space.Model_Display.isin(space_baselines)==False]\
    #       .groupby(['Model_Base', 'Best_Label']).max().reset_index(), 
    #       order=['TPRF-ANCE', 'TPRF-DistilBERT', 'TPRF-TCTV2'])

    g.set_xticklabels(['TPRF-ANCE', 'TPRF-DistilBERT', 'TPRF-TCTV2'])
    g.set_xlabels('')
    g._legend.set_title("")
    # plt.legend(loc='upper right')

    plt.savefig(space_filename.replace('.csv', '_{}.pdf'.format(dataset))\
                            .replace(' - ', '-')\
                            .replace(' ', '-'), bbox_inches='tight')

    # copy the space dataframe for color formatting later of scatter plot with empty and solid markers
    space_colored = space.copy()

    # plot the variance in space based on effectiveness
    space.loc[space.Model_Display.isin(space_baselines) == True, 'Model_Base'] = \
                    space.loc[space.Model_Display.isin(space_baselines) == True, 'Model_Display']
    space.loc[space.Model_Display.isin(space_baselines) == False, 'Model_Base'] = \
                    space.loc[space.Model_Display.isin(space_baselines) == False, 'Model_Base'].map(lambda x: 'TPRF-'+x)

    # manually generate a pallette for DR baselines only (3 in this case)
    palette = dict(zip(space_colored.Model_Base.unique(), sns.color_palette("gray", len(space_colored.Model_Base.unique()))))
    # map all models edge color to the corresponding DR
    space_colored['Edge_Color'] = space_colored.Model_Base.map(palette)
    # map all models face color to the corresponding DR
    space_colored['Face_Color'] = space_colored.Edge_Color
    # remove face color of TPRF models
    space_colored.loc[space.Model_Base.isin(space_baselines)==False, 'Face_Color'] = 'none'

    # expand the palette by repeating each item twice to represent the PRF baseline and the matching TPRF
    colors = list(itertools.chain.from_iterable(itertools.repeat(x, 2) for x in palette.values()))
    palette = dict(zip(space.Model_Base.unique(), colors))
    space_colored.Model_Base = space.Model_Base
    
    space_long = pd.melt(space_colored.drop(columns='Model_Display'), 
                        id_vars=['Model_Base', 'Space (MB)', 'Best_Label', 'Edge_Color', 'Face_Color'], 
                        value_vars=['R@1000', 'nDCG@10'], 
                        var_name='Metric', value_name='Score')
    
    # rename column name because it appears as the legend title
    space_long.rename(columns={'Model_Base':'Model'}, inplace=True)
    # remove NA explicitly to avoid messing the coloring
    space_long.dropna(inplace=True)

    g = sns.relplot(x='Space (MB)', y='Score', col='Metric', hue='Model', data=space_long, 
                    size='Space (MB)', sizes=(15,200),
                    palette=palette, style='Model', 
                    facet_kws={'sharey': False, 'sharex': True}, 
                    markers=['o', 'o', 's', 's', 'D', 'D'], linewidth=1.5,
                    ec=space_long.Edge_Color, fc=space_long.Face_Color)
    
    g.set_titles(template='{col_name}')
    g.set_ylabels('')
    # g._legend.set_title("")
    plt.savefig(space_filename.replace('.csv', '-Effectiveness_{}.pdf'.format(dataset))\
                            .replace(' - ', '-')\
                            .replace(' ', '-'), bbox_inches='tight')

    g = sns.relplot(x='Space (MB)', y='Score', col='Metric', hue='Model', 
                    data=space_long.loc[space_long.Model.str.contains('ANCE')],
                    size='Space (MB)', sizes=(15,200),
                    palette=palette, style='Model', 
                    facet_kws={'sharey': False, 'sharex': True}, 
                    markers=['o', 'o'], linewidth=1.5,
                    ec=space_long.loc[space_long.Model.str.contains('ANCE'), 'Edge_Color'], 
                    fc=space_long.loc[space_long.Model.str.contains('ANCE'), 'Face_Color'])
                    
    g.set_titles(template='{col_name}')
    g.set_ylabels('')
    # g._legend.set_title("")
    plt.savefig(space_filename.replace('.csv', '-ANCE-Effectiveness_{}.pdf'.format(dataset))\
                            .replace(' - ', '-')\
                            .replace(' ', '-'), bbox_inches='tight')

    
    #**********************************************************************************************************************
    # LATENCY ANALYSIS
    #**********************************************************************************************************************
    latency = pd.read_csv(latency_filename)

    # preprocessing
    latency.rename(columns={'Model':'Model_Base', 'Model Name':'Model'}, inplace=True)
    if 'Checkpoint' in latency.columns.to_list():
        latency.rename(columns={'Checkpoint':'Model_Display'}, inplace=True)
        latency.replace({'Model_Display':rep['Model']}, value=None, regex=True, inplace=True)
    
    # plotting
    g = sns.catplot(data =latency, 
                    x='PRF Depth', y='Latency (s/100 Queries)', hue='Model',
                    kind='point', palette='deep')
    g._legend.set_title("")
    plt.savefig(latency_filename.replace('.csv', '_{}.pdf'.format(dataset))\
                                .replace(' - ', '-')\
                                .replace(' ', '-'), bbox_inches='tight')

    # latency vs effectiveness
    # join latency with effectiveness
    # space_colored['PRF Depth'] = space_colored['Model_Display']\
    #                                 .apply(lambda m: m.split('_'))\
    #                                 .apply(lambda m: int(re.split('(\d+)', m[2])[1]) if len(m) > 1 else 3)
    
    # latency = latency.join(space_colored.set_index(['Model_Base', 'PRF Depth', 'Space (MB)']), 
    #                     on=['Model_Base', 'PRF Depth', 'Space (MB)'], how='left')
    
    # print('ANCE Space Colored {}:\n'.format(dataset), 
    #     space_colored.loc[space_colored.Model_Base.str.contains('ANCE') == False, 
    #         ['Model_Display', 'Model_Base', 'Space (MB)', 'Best_Label', 'R@1000', 'nDCG@10']].to_string())

    latency = latency.join(space_colored.set_index(['Model_Display', 'Space (MB)']), 
                        on=['Model_Display', 'Space (MB)'], how='left', rsuffix='s')

    # print('ANCE Latency {}:\n'.format(dataset), 
    #     latency.loc[latency.Model_Base.str.contains('ANCE') == False, 
    #         ['Model_Display', 'Model_Base', 'Space (MB)', 'Best_Label', 'R@1000', 'nDCG@10', 'Latency (s/100 Queries)']].to_string())

    latency_long = pd.melt(latency.drop(columns='Model'), 
                        id_vars=['Model_Base', 'Latency (s/100 Queries)', 'Edge_Color', 'Face_Color'], 
                        value_vars=['R@1000', 'nDCG@10'], 
                        var_name='Metric', value_name='Score')

    latency_long.rename(columns={'Model_Base':'Model'}, inplace=True)
    latency_long.dropna(inplace=True)
    
    g = sns.relplot(x='Latency (s/100 Queries)', y='Score', col='Metric', hue='Model', 
                    data=latency_long,
                    size='Latency (s/100 Queries)', sizes=(15,200),
                    palette=palette, style='Model', 
                    facet_kws={'sharey': False, 'sharex': True}, 
                    markers=['o', 'o', 's', 's', 'D', 'D'],
                    linewidth=1.5,
                    ec=latency_long.Edge_Color, 
                    fc=latency_long.Face_Color)
    
    g.set_titles(template='{col_name}')
    g.set_ylabels('')
    # g.set(xscale="log")
    # g._legend.set_title("")
    plt.savefig(latency_filename.replace('.csv', '-Effectiveness_{}.pdf'.format(dataset))\
                                .replace(' - ', '-')\
                                .replace(' ', '-'), bbox_inches='tight')

    g = sns.relplot(x='Latency (s/100 Queries)', y='Score', col='Metric', hue='Model', 
                    data=latency_long.loc[latency_long.Model.str.contains('ANCE')], 
                    size='Latency (s/100 Queries)', sizes=(15,200),
                    palette=palette, style='Model', 
                    facet_kws={'sharey': False, 'sharex': True}, 
                    markers=['o', 'o'], linewidth=1.5,
                    ec=latency_long.loc[latency_long.Model.str.contains('ANCE'), 'Edge_Color'], 
                    fc=latency_long.loc[latency_long.Model.str.contains('ANCE'), 'Face_Color'])
    g.set_titles(template='{col_name}')
    g.set_ylabels('')
    # g.set(xscale="log")
    # g._legend.set_title("")
    plt.savefig(latency_filename.replace('.csv', '-ANCE-Effectiveness_{}.pdf'.format(dataset))\
                                .replace(' - ', '-')\
                                .replace(' ', '-'), bbox_inches='tight')


#**********************************************************************************************************************
# RESULTS TABLE IN LATEX
#**********************************************************************************************************************
best_latex = best.drop(columns='nDCG@100')
best_latex = best_latex.pivot(index='Model_Display', columns='Dataset')
best_latex.columns.names = ['Metric', 'Dataset']
best_latex = best_latex.reorder_levels(['Dataset', 'Metric'], axis='columns')
best_latex = best_latex.sort_index(axis='columns', level='Dataset')

with open('results_best.tex', 'w') as ftex:
    ftex.write(best_latex.to_latex(multicolumn=True))
print('Results best:\n', best_latex)
