#!/bin/bash

#SBATCH --nodes=1 
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=4         
#SBATCH --mem=60G                   
#SBATCH --time=05:00:00             
#SBATCH -J CompileWorksite
#SBATCH -p long                 
#SBATCH -o /data/mfulghieri/amrex_project/worksite_amrex/outputs/compilation/compilation.out
#SBATCH -e /data/mfulghieri/amrex_project/worksite_amrex/outputs/compilation/compilation.err


source $(conda info --base)/etc/profile.d/conda.sh
conda activate amrex

module load gcc-11.3.0/ompi-4.1.4_nccl
module load cmake-3.22.1

# Move to the build
mkdir -p /data/mfulghieri/amrex_project/worksite_amrex/build_worksite
cd /data/mfulghieri/amrex_project/worksite_amrex/build_worksite

cmake .. -DAMReX_ROOT=/data/mfulghieri/amrex_project/install_amrex

# Compilation
make -j 30
