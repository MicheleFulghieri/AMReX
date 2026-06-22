#!/bin/bash

#SBATCH --nodes=1                   
#SBATCH --ntasks-per-node=4         
#SBATCH --mem=60G                  
#SBATCH --time=05:00:00             
#SBATCH -J RunAMReX
#SBATCH -p long
#SBATCH -o /data/mfulghieri/amrex_project/worksite_amrex/outputs/runs/run.out
#SBATCH -e /data/mfulghieri/amrex_project/worksite_amrex/outputs/runs/run.err

source $(conda info --base)/etc/profile.d/conda.sh
conda activate amrex

module load gcc-11.3.0/ompi-4.1.4_nccl

cd /data/mfulghieri/amrex_project/worksite_amrex/build_worksite

mpirun -np 4 --mca btl ^openib ./executable  # ^ for exclude (error in the logs)


