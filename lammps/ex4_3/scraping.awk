#!/usr/bin/awk -f

# Average positions for one LAMMPS atom type over the constant-temperature part.
# The dump has columns: id type x y z c_coord, so whole-molecule centers
# cannot be reconstructed from this file alone.
#
# Usage:
#   awk -v atom_type=1 -f scraping.awk traj.dump > oxygen_average.dat
#   awk -v atom_type=2 -f scraping.awk traj.dump > hydrogen_average.dat
#   awk -v atom_type=3 -f scraping.awk traj.dump > gold_average.dat
# Frames at or before anneal_end are skipped because timestep 300000 is
# emitted at the end of the cooling run, before the constant-T fixes begin.

BEGIN {
    if (atom_type == "") atom_type = 1
    if (anneal_end == "") anneal_end = 300000
    if (final_step == "") final_step = 400000
    print "# atom_id x_mean y_mean z_mean mean_coord samples"
}

/^ITEM: TIMESTEP$/ {
    getline
    timestep = $1 + 0
    next
}

/^ITEM: NUMBER OF ATOMS$/ {
    getline
    natoms = $1 + 0
    next
}

/^ITEM: BOX BOUNDS/ {
    # Consume the three bounds lines. Coordinates are averaged as written;
    # this assumes the droplet stays away from periodic box boundaries.
    getline
    getline
    getline
    next
}

/^ITEM: ATOMS/ {
    id_col = type_col = x_col = y_col = z_col = coord_col = 0
    for (i = 3; i <= NF; i++) {
        if ($i == "id") id_col = i - 2
        else if ($i == "type") type_col = i - 2
        else if ($i == "x") x_col = i - 2
        else if ($i == "y") y_col = i - 2
        else if ($i == "z") z_col = i - 2
        else if ($i == "c_coord") coord_col = i - 2
    }

    if (timestep > anneal_end && timestep <= final_step) {
        if (!id_col || !type_col || !x_col || !y_col || !z_col) {
            print "ERROR: dump needs id, type, x, y, and z columns" > "/dev/stderr"
            exit 2
        }
        for (row = 1; row <= natoms; row++) {
            getline
            if ($type_col == atom_type) {
                id = $id_col
                sx[id] += $x_col
                sy[id] += $y_col
                sz[id] += $z_col
                if (coord_col) scoord[id] += $coord_col
                if (!samples[id]) particle_count++
                samples[id]++
                if (id > maxid) maxid = id
            }
        }
        frames++
    } else {
        for (row = 1; row <= natoms; row++) getline
    }
    next
}

END {
    if (frames == 0) {
        print "ERROR: no frames found in selected timestep range" > "/dev/stderr"
        exit 1
    }
    for (id = 1; id <= maxid; id++) {
        if (!samples[id]) continue
        n = samples[id]
        if (coord_col) mean_coord = scoord[id] / n
        else mean_coord = "NA"
        printf "%d %.8f %.8f %.8f %.6f %d\n", id, sx[id]/n, sy[id]/n, sz[id]/n, mean_coord, n
    }
    printf "# averaged %d frames (steps %d..%d); %d atoms of type %d\n", frames, anneal_end+1, final_step, particle_count, atom_type > "/dev/stderr"
}
