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
#SBATCH --output=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/runs/v04_RealisticDwarves_rerun/log_MakeBalrog

if [ "$USER" == "dhayaa" ]
then
    source /home/dhayaa/.bashrc
    cd /home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/
    conda activate shearDM
    source /home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/bash_profile.sh
fi

#SCRIPT_PATH="$(realpath "${BASH_SOURCE[0]}")"
#SCRIPT_DIR="$(dirname "$SCRIPT_PATH")"

export PATH=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/:${PATH}
export PYTHONPATH=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/:${PYTHONPATH}
SCRIPT_DIR=/home/dhayaa/Desktop/DECADE/Balrog_of_the_dwarves/runs/v04_RealisticDwarves_rerun/

python -u ${SCRIPT_DIR}/Make_balrog_cat.py
