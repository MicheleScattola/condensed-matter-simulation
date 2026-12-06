#!/usr/bin/awk -f
BEGIN { if (skin == "") skin = 3.0 }
$1 !~ /^#/ && NF >= 4 {
    n++; x[n]=$2+0; y[n]=$3+0; z[n]=$4+0
    sx+=x[n]; sy+=y[n]; sz+=z[n]
}
END {
    if (!n) { print "ERROR: no oxygen coordinate rows found" > "/dev/stderr"; exit 1 }
    x0=sx/n; y0=sy/n; z0=sz/n
    for (i=1; i<=n; i++) {
        dx=x[i]-x0; dy=y[i]-y0; dz=z[i]-z0
        d[i]=sqrt(dx*dx+dy*dy+dz*dz)
        if (d[i]>rmax) rmax=d[i]
    }
    print "# x y z distance_from_centroid"
    for (i=1; i<=n; i++) if (d[i]>=rmax-skin && z[i]>=z0) {
        printf "%.8f %.8f %.8f %.8f\n", x[i],y[i],z[i],d[i]
        selected++
    }
    printf "Selected %d points in %.3f A skin; centroid %.4f %.4f %.4f; Rmax %.4f A\n", selected,skin,x0,y0,z0,rmax > "/dev/stderr"
}
