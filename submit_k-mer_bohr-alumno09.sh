#!/bin/bash
#SBATCH -p hpc-bio-bohr
#SBATCH --chdir=/home/alumno09/
#SBATCH -J lab4-job
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mail-type=NONE

module load anaconda/2025.06

time ipython ./kmers-optimizado-alumno09.ipynb -- --k1 6 --k2 10 --kmerlength 1000000 --hammingNumSeq 1000 --hamSeqLen1 1000 --hamSeqLen2 3000

module unload anaconda/2025.06