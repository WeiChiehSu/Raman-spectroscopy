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
#SBATCH --no-requeue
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
# Convergence test of cut-off energy.
# Set a variable ecut from 20 to 80 Ry.
for ecut in 20 22 24 26 30 35 40 45 50 55 60 65 70 75 80; do
# Make input file for the SCF calculation.
# ecutwfc is assigned by variable ecut.
cat > ecut.$ecut.in << EOF
 &CONTROL
    calculation  = 'scf'
    pseudo_dir   = './'
    outdir       = './'
    prefix       = '$name'
 /
 &SYSTEM
    ibrav = 4
    celldm(1)=4.653073,
    celldm(3)=8.122487,
    nat = 2
    ntyp = 1
    occupations = 'smearing'
    smearing = 'mp'
    degauss = 0.02
    ecutwfc = $ecut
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
   12 12 1 0 0 0
EOF

run="mpiexec pw.x -in ecut.$ecut.in > ecut.$ecut.out"  # type waht you mainly want to run here
eval $run 1> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out) 2> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out)

echo "scf done"
# Write cut-off and total energies in calc-ecut.dat.
awk '/!/ {printf"%d %s\n",'$ecut',$5}' ecut.$ecut.out >> calc-ecut.dat
# End of for loop

done
