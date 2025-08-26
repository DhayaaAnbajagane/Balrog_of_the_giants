#!/bin/bash
#SBATCH --job-name balrog_concat
#SBATCH --partition=broadwl
##SBATCH --partition=bigmem2
#SBATCH --account=pi-chihway
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=28
#SBATCH --time=10:00:00
#SBATCH --mail-user=dhayaa@uchicago.edu
#SBATCH --mail-type=BEGIN,END
#SBATCH --output=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/runs/v01_FirstRun/log_MakeBalrog

if [ "$USER" == "dhayaa" ]
then
    source /home/dhayaa/.bashrc
    cd /home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/
    conda activate shearDM
    source /home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/bash_profile.sh
fi

export PATH=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/:${PATH}
export PYTHONPATH=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/:${PYTHONPATH}
SCRIPT_DIR=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/runs/v01_FirstRun/

# python -u ${SCRIPT_DIR}/Make_balrog_cat.py

python -u ${SCRIPT_DIR}/Make_difference_cat.py
