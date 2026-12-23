#! /bin/bash      
#SBATCH	--account=MST113077                                                                                     
#SBATCH --job-name=QE_optical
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
name=mos2

cat > pw.$name.scf.in << EOF
 &CONTROL
    calculation = 'scf'
    pseudo_dir = './'
    outdir = './'
    prefix = '$name'
 /
 &SYSTEM
    ibrav = 4,
    a = 3.1378055413,
    c = 20.0,
    nat = 3,
    ntyp = 2,
    ecutwfc = 80.0,
/
 &ELECTRONS
    mixing_beta = 0.7
    conv_thr = 1.0d-6
/
ATOMIC_SPECIES
  Mo  95.94   Mo.pz-hgh.UPF
  S   32.065  S.pz-hgh.UPF
ATOMIC_POSITIONS (crystal)
  Mo  -0.0000000000  -0.0000000000   0.5000000000
  S    0.3333333333   0.6666666667   0.4218571774
  S    0.3333333333   0.6666666667   0.5781427066
K_POINTS (automatic)
   6 6 1 0 0 0
EOF
run="mpiexec pw.x -in pw.$name.scf.in > pw.$name.scf.out"  # type waht you mainly want to run here
eval $run 1> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out) 2> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out)

echo "scf done"

cat > pw.$name.nscf.in << EOF
 &CONTROL
    calculation = 'nscf'
    pseudo_dir = './'
    outdir = './'
    prefix = '$name'
 /
 &SYSTEM
    ibrav = 4,
    a = 3.1378055413,
    c = 20.0,
    nat = 3,
    ntyp = 2,
	nosym = .true.,
    noinv = .true., 
	
    ecutwfc = 80.0,
    nbnd =40
/
 &ELECTRONS
    mixing_beta = 0.7
    conv_thr = 1.0d-6
/
ATOMIC_SPECIES
  Mo  95.94   Mo.pz-hgh.UPF
  S   32.065  S.pz-hgh.UPF
ATOMIC_POSITIONS (crystal)
  Mo  -0.0000000000  -0.0000000000   0.5000000000
  S    0.3333333333   0.6666666667   0.4218571774
  S    0.3333333333   0.6666666667   0.5781427066
K_POINTS (automatic)
   24 24 1 0 0 0
EOF
run="mpiexec pw.x -in pw.$name.nscf.in > pw.$name.nscf.out"  # type waht you mainly want to run here
eval $run 1> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out) 2> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out)

echo "nscf done"

cat > epsilon.$name.in << EOF
 &INPUTPP
    outdir = './',
    prefix = '$name',
	calculation = 'eps',
/
 &ENERGY_GRID
    smeartype = 'gauss',
    intersmear = 0.15,
    intrasmear = 0.0,
    wmin = 0.0,
    wmax = 10.0,
    nw = 500,
    shift = 0.0,
/
EOF

run="mpiexec epsilon.x -in epsilon.$name.in > epsilon.$name.out"  # type waht you mainly want to run here
eval $run 1> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out) 2> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out)

echo "epsilon done"

cat > epsilon-jdos.$name.in << EOF
 &INPUTPP
    outdir = './',
    prefix = '$name',
	calculation = 'jdos',
/
 &ENERGY_GRID
    smeartype = 'gauss',
    intersmear = 0.15,
    intrasmear = 0.0,
    wmin = 0.0,
    wmax = 10.0,
    nw = 500,
    shift = 0.0,
/
EOF

run="mpiexec epsilon.x -in epsilon-jdos.$name.in > epsilon-jdos.$name.out"  # type waht you mainly want to run here
eval $run 1> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out) 2> >(tee -a ${SLURM_JOBID}.${SLURM_JOBNAME}.out)

echo "epsilon-jdos done"
