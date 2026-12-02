set term push
set term pdfcairo enhanced color rounded size 7,6 lw 1.5 font "Arial,28"
set border lw 1.5 front
set out "comparison.pdf"
set key box opaque
set style line 1 linecolor rgb "navy" lw 2
set style line 2 linecolor rgb "orange" lw 2
set style line 3 linecolor rgb "red" lw 2 dt 2


set title "Water droplet"
set xlabel "Time t [ps]"
set ylabel "Total energy [meV]" 
a = -500.0
f(x) = a
fit f(x) "shortdata.dat" u 1:7 via a
p "shortdata.dat" u 1:7 w l ls 2 t "Freestanding" , \
    f(x) w l ls 3 notitle, \
    "longdata.dat" u 1:7 w l ls 1 t "Periodic"

set out
set term pop
