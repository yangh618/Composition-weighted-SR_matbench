#!/bin/bash

#SBATCH -p debug
#SBATCH --ntasks=32
#SBATCH --cpus-per-task=1
#SBATCH --mem=20G

# Tabulated Invariant Symbolic Regression (TISR) Runner Script

echo "Running TISR with all available options..."

wdir=fold_0$1
if ! [ -e $wdir ]
then
    mkdir $wdir
fi

echo $wdir
python ../../../run_tisr.py \
       --task matbench_expt_is_metal \
       --fold $1 \
       --ops mul sub add div sqrt exp log Max Min Pow R\
       --var_count 3 \
       --K 1000 \
       --gp_rate 0.2 \
       --mutation_rate 0.5 \
       --max_constants 8 \
       --exploration_rate 0.25 \
       --max_depth 6 \
       --max_expressions 500000 \
       --optimization_method LD_LBFGS \
       --num_parallel 32 \
       --num_batches 128 \
       --num_trials 2 \
       --output_dir $wdir 1>$wdir/OUT 2>$wdir/ERR
echo "TISR run completed!"
