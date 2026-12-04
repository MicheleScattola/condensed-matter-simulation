#!/bin/bash

# grep last x y z configuration
tail -n 1717 traj.dump > final_pos.dat

# plot final configuration
gnuplot plot.gnuplot