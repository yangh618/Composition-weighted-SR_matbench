#!/bin/bash

echo "Running TISR evaluation..."

python ../../../eval.py \
       --model_path ./tisr_output*.json \
       --task matbench_expt_is_metal \
       --fold -2 \
       --ops mul sub add div sqrt exp log Max Min Pow R\
       --var_count 3 \
       --K 1000 \
       --gp_rate 0.2 \
       --mutation_rate 0.5 \
       --max_constants 8 \
       --exploration_rate 0.2 \
       --max_depth 6 \
       --max_expressions 10000 \
       --optimization_method LD_LBFGS \
       --num_parallel 16 \
       --num_batches 64 \
       --num_trials 4 #2>/tmp/NUL

echo "TISR evaluation completed!"
