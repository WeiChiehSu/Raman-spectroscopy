#! /bin/bash      
#SBATCH	--account=MST113077                                                                                     
#SBATCH --job-name=QE_elph_ph
##---------------------------------------------------------------------------------------------------
#SBATCH	--partition=ctest
##---------------------------------------------------------------------------------------------------
###number of tasks and node on each node and memory
##---------------------------------------------------------------------------------------------------
#SBATCH --cpus-per-task=10 --ntasks=5
##---------------------------------------------------------------------------------------------------
###Wall time limit(days-hrs:min:sec)
##---------------------------------------------------------------------------------------------------
#SBATCH --time=0-02:00:00
##---------------------------------------------------------------------------------------------------
###Path to the standard output files relative to the working directory
##---------------------------------------------------------------------------------------------------
#SBATCH --output=%j.out
##---------------------------------------------------------------------------------------------------
###PPath to the error files relative to the working directory
##---------------------------------------------------------------------------------------------------
#SBATCH --error=%j.cash
##---------------------------------------------------------------------------------------------------

export OMP_NUM_THREADS=1

if ! $(type module &>/dev/null) || [[ -z "$LMOD_CMD" ]]; then
    echo "The \`module' or lua mod command failed, pleae contact the administrator"
    exit
fi

cd $SLURM_SUBMIT_DIR
echo -e "you are acquiring the resoures\n$(cat $SLURM_JOB_NODELIST)"

source ~/intel/oneapi/setvars.sh


export PATH=/home/l26111201/qe_code/qe-6.8/bin:$PATH
echo -e "using MPI: mpiexec is \n$(type -p mpiexec)"
#np=$(cat $SLURM_JOB_NODELIST |wc -l)
name=gr
# Convergence test of k-points grid.
# Set a variable k-point from 4 to 14.
for k in 4 5 6 7 8 9 10 11 12 13 14; do
# Make input file for the SCF calculation.
# k-points grid is assigned by variable n.

cat > kpoint.$k.in << EOF
 &CONTROL
   calculation = 'scf'
   pseudo_dir = './'
   outdir = './'
   prefix = '$name'
/
 &SYSTEM
    ibrav = 4
    a = 2.4623
    c = 10.0
    nat = 2
    ntyp = 1
    occupations = 'smearing'
    smearing = 'mp'
    degauss = 0.02
    ecutwfc = 40
/
 &ELECTRONS
    mixing_beta  = 0.7
    conv_thr     = 1.0D-6
/
ATOMIC_SPECIES
C 12.0107 C.pbe-n-rrkjus_psl.0.1.UPF
ATOMIC_POSITIONS (crystal)
C  0.333333333  0.666666666  0.500000000
C  0.666666666  0.333333333  0.500000000
K_POINTS (automatic)
${k} ${k} 1 0 0 0
EOF

run="mpiexec pw.x -in kpoint.$k.in > kpoint.$k.out"  # type waht you mainly want to run here
eval $run 1> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out) 2> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out)

echo "scf done"

# Write the number of k-points (= k*k*1) and
# the total energy in calc-kpoint.dat
awk '/!/ {printf"%d %s\n",'$k*$k',$5}' kpoint.$k.out >> calc-kpoint.dat
# End of for loop.

done
