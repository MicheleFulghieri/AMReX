#!/bin/bash

#SBATCH --nodes=1 
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=60G
#SBATCH --time=05:00:00 
#SBATCH -J CompileAMReX
#SBATCH -p long
#SBATCH -o /data/mfulghieri/amrex_project/build_amrex/compilation_logs/compilation.out
#SBATCH -e /data/mfulghieri/amrex_project/build_amrex/compilation_logs/compilation.err
#SBATCH --mail-type=END 
#SBATCH --mail-user=m.fulghieri@campus.unimib.it 



source $(conda info --base)/etc/profile.d/conda.sh
conda activate amrex

module load gcc-11.3.0/ompi-4.1.4_nccl
module load cmake-3.22.1

cd /data/mfulghieri/amrex_project/build_amrex

# cmake [options] -DCMAKE_BUILD_TYPE=[Debug|Release|RelWithDebInfo|MinSizeRel] -DCMAKE_INSTALL_PREFIX=/path/to/installdir  /path/to/amrex
cmake -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_PREFIX=/data/mfulghieri/amrex_project/install_amrex \
      -DAMReX_MPI=ON \
      -DAMReX_SPACEDIM=3 \
      /data/mfulghieri/amrex_project/amrex


# compilation
make -j 30 install

make  test_install  # optional step to test if the installation is working

