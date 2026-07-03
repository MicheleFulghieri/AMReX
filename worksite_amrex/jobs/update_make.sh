#!/bin/bash

#SBATCH --nodes=1                   
#SBATCH --ntasks-per-node=4         
#SBATCH --mem=60G                  
#SBATCH --time=05:00:00             
#SBATCH -J UpdMakeAMReX
#SBATCH -p long
#SBATCH -o /data/mfulghieri/amrex_project/worksite_amrex/outputs/compilation/compilation.out
#SBATCH -e /data/mfulghieri/amrex_project/worksite_amrex/outputs/compilation/compilation.err

source $(conda info --base)/etc/profile.d/conda.sh
conda activate amrex

module load gcc-11.3.0/ompi-4.1.4_nccl

cd /data/mfulghieri/amrex_project/worksite_amrex/build_worksite

# Recompile
make -j30 

echo "Successfully make the modified files."

cd /data/mfulghieri/amrex_project/worksite_amrex/bin

# Launch the job
mpirun -np 4 --mca btl ^openib ./executable