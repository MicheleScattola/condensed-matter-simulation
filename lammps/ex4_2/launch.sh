#!/bin/bash

module load mpi
LC_NUMERIC=C

rm *.dat *.out

mpiexec -n 6 lammps -in lammps_long.in | tee long.out
mpiexec -n 6 lammps -in lammps_short.in | tee short.out

awk '/Time\s+Step/{flag=1; print; next} /Loop time/{flag=0} flag && /^\s*[0-9]/' long.out > longdata.dat
awk '/Time\s+Step/{flag=1; print; next} /Loop time/{flag=0} flag && /^\s*[0-9]/' short.out > shortdata.dat

gnuplot plot.gnuplot