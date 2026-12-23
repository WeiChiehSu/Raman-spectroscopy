#! /bin/bash                                                                                           
#PBS -N raman-scf
#PBS -q workq
##---------------------------------------------------------------------------------------------------
## -l select=<# of chunks>[:<ncpus=#>], how many chunks. ncpus, how many cpus for each chunk.
## chunks is the set of resources allocated, typically, there is one chunk per MPI process.
## recommend select=2:ncpus=1 for 2-rank MPI job, select=1:ncpus=2 for 2-threads openMP job.
## select=<...>:cpu=9960 or cpu=7720 for request the i9-9960X CPU nodes or zen2 7702 CPU nodes.
##---------------------------------------------------------------------------------------------------
#PBS -l select=48:ncpus=1:mem=5gb:host=trnfat01
##---------------------------------------------------------------------------------------------------
## -l place= <type>[:<sharing>][:<group>]
## place the chunks on which way.
## vnodes is a virtual node, a abstract object representing a sub set of resources of a machine(host).
###     free,     on any vnode(s)
###     pack,     all chunks will be taken from one host
###     scatter,  only one chunk is taken from any host(means try to distribute your MPI rank to nodes)
###     vscatter, only one chunk is taken from any vnode(same as above but to vnodes)
## recommned place=pack for avoiding the hosts-crossing jobs
## place=pack:excl(exclhost) for exclusively using the vnode(node)
## a placement set will try to allocate the node for the jobs best,
## example: <...>:group=switch will arrange the vnodes(or nodes) for jobs at the same switch if possible
##---------------------------------------------------------------------------------------------------
#PBS -l place=pack
##---------------------------------------------------------------------------------------------------

export OMP_NUM_THREADS=1

#if ! $(type module &>/dev/null) || [[ -z "$LMOD_CMD" ]]; then
#    echo "The \`module' or lua mod command failed, pleae contact the administrator"
#    exit
#fi

cd $PBS_O_WORKDIR
echo -e "you are acquiring the resoures\n$(cat $PBS_NODEFILE)"

source ~/intel/oneapi/setvars.sh


export PATH=/home/880212l26111201/qe_code/qe-7.2/bin:$PATH
echo -e "using MPI: mpiexec is \n$(type -p mpiexec)"
#np=$(cat $PBS_NODEFILE |wc -l)
calcul=scf
name=MoS2

cat > pw.$name.$calcul.in << EOF
 &CONTROL
    calculation = '$calcul',
    prefix = '$name'
    outdir = './tmp',
    pseudo_dir  = './',
	!verbosity = 'high'
    tstress = .true.
    tprnfor = .true.
 /

 &system
    ibrav = 4, 
    celldm(1)=5.9329994115,
    celldm(3)=7.9627773219,
    nat= 3,
    ntyp = 2,
    ecutwfc = 120.0,
    !ecutrho = 600.0,
	assume_isolated = '2D',
	nosym = .true.
	noinv = .true.

    occupations =  'fixed',
	nbnd = 15
 /
 &electrons
    conv_thr =  1.0d-10
 /
ATOMIC_SPECIES
  Mo 95.942 Mo.pz-hgh.UPF
  S  32.065 S.pz-hgh.UPF
ATOMIC_POSITIONS (crystal)
   Mo  0.3333333333  0.6666666667  0.5000000000
   S   0.6666666667  0.3333333333  0.5624768914
   S   0.6666666667  0.3333333333  0.4375231086
K_POINTS (automatic)
   48 48 1 0 0 0
EOF
run="mpiexec pw.x -in pw.$name.$calcul.in > pw.$name.$calcul.out"  # type waht you mainly want to run here
eval $run 1> >(tee ${PBS_JOBID}.${PBS_JOBNAME}.out) 2> >(tee -a ${PBS_JOBID}.${PBS_JOBNAME}.out)

echo "scf done"

grep -A100 'Forces acting on atoms' pw.$name.$calcul.out > force.txt
