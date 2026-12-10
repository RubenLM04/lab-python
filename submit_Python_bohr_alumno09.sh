#!/bin/bash
#SBATCH -p hpc-bio-bohr
#SBATCH --chdir=/home/alumno09/
#SBATCH -J lab4-job
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mail-type=NONE

module load anaconda/2025.06

time ipython ./reduc-operation-alumno09.ipynb -- --value 10000000
echo "Terminado con 10**7"

time ipython ./reduc-operation-alumno09.ipynb -- --value 100000000
echo "Terminado con 10**8"

module unload anaconda/2025.06