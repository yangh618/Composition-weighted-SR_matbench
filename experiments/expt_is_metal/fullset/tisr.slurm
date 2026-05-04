#!/bin/bash

#SBATCH -p debug
#SBATCH --ntasks=32
#SBATCH --cpus-per-task=1
#SBATCH --mem=20G

# Tabulated Invariant Symbolic Regression (TISR) Runner Script

echo "Running TISR with all available options..."

python ../../../run_tisr.py \
       --task matbench_expt_is_metal \
       --fold -1 \
       --ops mul sub add div sqrt exp log Max Min Pow R\
       --var_count 3 \
       --K 5000 \
       --gp_rate 0.25 \
       --mutation_rate 0.5 \
       --max_constants 6 \
       --exploration_rate 0.25 \
       --max_depth 6 \
       --max_expressions 500000 \
       --optimization_method LD_LBFGS \
       --num_parallel 32 \
       --num_batches 128 \
       --num_trials 4 1>./OUT 2>./ERR

echo "TISR run completed!"
