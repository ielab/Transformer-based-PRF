## TREC DL 2019
## Standard Rocchio Strong Signal From Base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/bm25+rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/bm25+rocchio_12_runs \
--controlled \
--sample-from base

# Standard Rocchio Moderate Signal From Base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/bm25+rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/bm25+rocchio_12_runs \
--controlled \
--sample-from base

# Standard Rocchio Weak Signal From Base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/bm25+rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/bm25+rocchio_12_runs \
--controlled \
--sample-from base

# Standard Rocchio Strong Signal From Qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/bm25+rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/bm25+rocchio_12_runs \
--controlled \
--sample-from qrels

# Standard Rocchio Moderate Signal From Qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/bm25+rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/bm25+rocchio_12_runs \
--controlled \
--sample-from qrels

# Standard Rocchio Weak Signal From Qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/bm25+rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2019/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/bm25+rocchio_12_runs \
--controlled \
--sample-from qrels

# ANCE + Rocchio Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/ance_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/ance_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/ance_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/ance_rocchio_12_runs \
--controlled \
--sample-from base

# ANCE + Rocchio Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/ance_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/ance_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/ance_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/ance_rocchio_12_runs \
--controlled \
--sample-from base

# ANCE + Rocchio Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/ance_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/ance_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/ance_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/ance_rocchio_12_runs \
--controlled \
--sample-from base

# ANCE + Rocchio Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/ance_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/ance_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/ance_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/ance_rocchio_12_runs \
--controlled \
--sample-from qrels

# ANCE + Rocchio Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/ance_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/ance_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/ance_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/ance_rocchio_12_runs \
--controlled \
--sample-from qrels

# ANCE + Rocchio Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/ance_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/ance_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/ance_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/ance_rocchio_12_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+ + Rocchio Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/tctv2_hn+_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/tctv2_hn+_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from base

# TCTV2-HN+ + Rocchio Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/tctv2_hn+_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/tctv2_hn+_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from base

# TCTV2-HN+ + Rocchio Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/tctv2_hn+_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/tctv2_hn+_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from base

# TCTV2-HN+ + Rocchio Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/tctv2_hn+_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/tctv2_hn+_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+ + Rocchio Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/tctv2_hn+_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/tctv2_hn+_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+ + Rocchio Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/tctv2_hn+_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/tctv2_hn+_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced + Rocchio Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/distilbert_balanced_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/distilbert_balanced_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from base

# DistilBERT Balanced + Rocchio Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/distilbert_balanced_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/distilbert_balanced_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from base

# DistilBERT Balanced + Rocchio Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/distilbert_balanced_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/distilbert_balanced_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from base

# DistilBERT Balanced + Rocchio Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/distilbert_balanced_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/distilbert_balanced_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced + Rocchio Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/distilbert_balanced_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/distilbert_balanced_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced + Rocchio Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/distilbert_balanced_rocchio_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/distilbert_balanced_rocchio_12_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced-PRF Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from base

# DistilBERT Balanced-PRF Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from base

# DistilBERT Balanced-PRF Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from base

# DistilBERT Balanced-PRF Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced-PRF Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced-PRF Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-dbb.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from qrels

# ANCE-PRF Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/ance_prf_4_runs \
--controlled \
--sample-from base

# ANCE-PRF Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/ance_prf_4_runs \
--controlled \
--sample-from base

# ANCE-PRF Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/ance_prf_4_runs \
--controlled \
--sample-from base

# ANCE-PRF Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/ance_prf_4_runs \
--controlled \
--sample-from qrels

# ANCE-PRF Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/ance_prf_4_runs \
--controlled \
--sample-from qrels

# ANCE-PRF Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-ance.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/ance_prf_4_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+-PRF Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_strong/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from base

# TCTV2-HN+-PRF Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_moderate/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from base

# TCTV2-HN+-PRF Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/baseline_weak/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from base

# TCTV2-HN+-PRF Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_strong/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+-PRF Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_moderate/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+-PRF Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2019/query/topics.tsv \
--base-runfile ../pyserini/runs/dl19-tctv2.trec \
--qrels-file ./data/trec_deep_2019/qrels/trec2019_test.qrels \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2019/comparator_weak/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from qrels

# TREC DL 2020
# Standard Rocchio Strong Signal From Base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/bm25+rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/bm25+rocchio_12_runs \
--controlled \
--sample-from base

# Standard Rocchio Moderate Signal From Base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/bm25+rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/bm25+rocchio_12_runs \
--controlled \
--sample-from base

# Standard Rocchio Weak Signal From Base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/bm25+rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/bm25+rocchio_12_runs \
--controlled \
--sample-from base

# Standard Rocchio Strong Signal From Qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/bm25+rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/bm25+rocchio_12_runs \
--controlled \
--sample-from qrels

# Standard Rocchio Moderate Signal From Qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/bm25+rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/bm25+rocchio_12_runs \
--controlled \
--sample-from qrels

# Standard Rocchio Weak Signal From Qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/bm25+rocchio_4_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/bm25+rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_standard_rocchio.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ./Text-PRF/result/trec_deep_2020/bm25/bm25_default_cleaned.res \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/bm25+rocchio_12_runs \
--num-added-terms 2 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--alpha 0.75 \
--beta 0.15 \
--log-out ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/bm25+rocchio_12_runs \
--controlled \
--sample-from qrels

# ANCE + Rocchio Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/ance_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/ance_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/ance_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/ance_rocchio_12_runs \
--controlled \
--sample-from base

# ANCE + Rocchio Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/ance_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/ance_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/ance_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/ance_rocchio_12_runs \
--controlled \
--sample-from base

# ANCE + Rocchio Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/ance_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/ance_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/ance_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/ance_rocchio_12_runs \
--controlled \
--sample-from base

# ANCE + Rocchio Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/ance_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/ance_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/ance_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/ance_rocchio_12_runs \
--controlled \
--sample-from qrels

# ANCE + Rocchio Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/ance_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/ance_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/ance_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/ance_rocchio_12_runs \
--controlled \
--sample-from qrels

# ANCE + Rocchio Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/ance_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/ance_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/ance_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/ance_rocchio_12_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+ + Rocchio Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/tctv2_hn+_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/tctv2_hn+_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from base

# TCTV2-HN+ + Rocchio Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/tctv2_hn+_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/tctv2_hn+_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from base

# TCTV2-HN+ + Rocchio Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/tctv2_hn+_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/tctv2_hn+_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from base

# TCTV2-HN+ + Rocchio Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/tctv2_hn+_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/tctv2_hn+_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+ + Rocchio Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/tctv2_hn+_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/tctv2_hn+_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+ + Rocchio Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/tctv2_hn+_rocchio_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/tctv2_hn+_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/tctv2_hn+_rocchio_12_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/tctv2_hn+_rocchio_12_runs \
--controlled \
--sample-from qrels

# ANCE-PRF Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/ance_prf_4_runs \
--controlled \
--sample-from base

# ANCE-PRF Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/ance_prf_4_runs \
--controlled \
--sample-from base

# ANCE-PRF Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/ance_prf_4_runs \
--controlled \
--sample-from base

# ANCE-PRF Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/ance_prf_4_runs \
--controlled \
--sample-from qrels

# ANCE-PRF Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/ance_prf_4_runs \
--controlled \
--sample-from qrels

# ANCE-PRF Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-ance.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method ance-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/ance_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model ANCE \
--model-path ./ANCE_Model \
--collection-index ./data/trec_deep_2019/index/ANCE_FlatIP_collection.index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/ance_prf_4_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+-PRF Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from base

# TCTV2-HN+-PRF Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from base

# TCTV2-HN+-PRF Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from base

# TCTV2-HN+-PRF Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+-PRF Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from qrels

# TCTV2-HN+-PRF Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-tctv2.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method tctv2-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/tctv2_hn+_prf_4_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model TCTV2-HN+ \
--model-path ./TCT_V2_HN+_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-tct_colbert-v2-hnp-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/tctv2_hn+_prf_4_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced + Rocchio Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/distilbert_balanced_rocchio_4_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/distilbert_balanced_rocchio_12_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from base

# DistilBERT Balanced + Rocchio Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/distilbert_balanced_rocchio_4_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/distilbert_balanced_rocchio_12_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from base

# DistilBERT Balanced + Rocchio Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/distilbert_balanced_rocchio_4_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/distilbert_balanced_rocchio_12_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from base

# DistilBERT Balanced + Rocchio Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/distilbert_balanced_rocchio_4_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 2 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/distilbert_balanced_rocchio_12_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced + Rocchio Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/distilbert_balanced_rocchio_4_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 1 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/distilbert_balanced_rocchio_12_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced + Rocchio Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/distilbert_balanced_rocchio_4_runs \
--beta 0.5 \
--alpha 0.5 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/distilbert_balanced_rocchio_4_runs \
--controlled \
--sample-from qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 1 \
--rel-level 0 \
--prf-depth 1 \
--prf-method rocchio \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/distilbert_balanced_rocchio_12_runs \
--beta 0.6 \
--alpha 0.4 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/distilbert_balanced_rocchio_12_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced-PRF Strong Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_strong/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from base

# DistilBERT Balanced-PRF Moderate Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_moderate/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from base

# DistilBERT Balanced-PRF Weak Signal From Base

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/baseline_weak/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from base

# DistilBERT Balanced-PRF Strong Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 2 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_strong/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced-PRF Moderate Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 1 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_moderate/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from qrels

# DistilBERT Balanced-PRF Weak Signal From Qrels

python impact_noisy_prf_experiments.py \
--query-file ./data/trec_deep_2020/query/topics.tsv \
--base-runfile ../pyserini/runs/dl20-dbb.trec \
--qrels-file ./data/trec_deep_2020/qrels/2020-qrels-pass-final_ndcg.txt \
--doc-num 12 \
--chunk-size 3 \
--rel-level 0 \
--prf-depth 3 \
--prf-method distilbert-prf \
--result-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/distilbert_balanced_prf_4_runs \
--beta 0.4 \
--alpha 0.6 \
--hit 1000 \
--model DistilBERT-Balanced \
--model-path ./DistilBERT_Balanced_Model \
--collection-index ./data/trec_deep_2019/index/dindex-msmarco-passage-distilbert-dot-tas_b-b256-bf/index \
--ance-prf-encoder ../pyserini/data/cikm_ckpt/ance_prf_k3_checkpoint \
--tctv2-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/tct-colbert-v2-hnp-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-10000 \
--distilbert-prf-encoder ../ecir2022-reproduce/ance-prf-repo/tevatron/ckpt/distillbert-balanced-prf3-sample21-top200-10epoch-gpu2-batch64-no-in-batch-1e-5-adam-no-pooler/checkpoint-20000 \
--sparse-index ./Text-PRF/data/trec_deep_2019/index/lucene-index-msmarco \
--log-output ~/Desktop/Impact-Noise-PRF/TREC2020/comparator_weak/distilbert_balanced_prf_4_runs \
--controlled \
--sample-from qrels