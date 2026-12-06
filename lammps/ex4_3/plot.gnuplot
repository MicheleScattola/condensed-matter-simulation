set term push
set term pdfcairo enhanced color rounded size 7,6 lw 1.5 font "Arial,28"
set border lw 1.5 front
set out "droplet.pdf"
set key top right box opaque

set linetype 1 lc rgb "red"  pt 7 ps 0.3
set linetype 2 lc rgb "blue" pt 7 ps 0.3
set linetype 3 lc rgb "gold" pt 7 ps 0.3

r=15.0
x0=15.0
y0=15.0
z0=15.0
h(x,y) = sqrt(r**2 - (x-x0)**2 - (y-y0)**2) + z0

set title "Water droplet on gold"
set xlabel "X [Å]"
set ylabel "Y [Å]" 
set zlabel "Z [Å]"

set view equal xyz

splot "gold_average.dat" u 2:3:4 w p pt 7 ps 0.7 lc rgb "gold" title "Au", \
    "oxygen_average.dat" u 2:3:4 w p pt 7 ps 0.5 lc rgb "red"  title "O", \
    "hydrogen_average.dat" u 2:3:4 w p pt 7 ps 0.3 lc rgb "blue" title "H"

set out
set term pop

# XZ plane view
set term push
set term pdfcairo enhanced color rounded size 7,6 lw 1.5 font "Arial,28"
set border lw 1.5 front
set out "droplet_xz.pdf"
set key top right box opaque

set title "Water droplet on gold (XZ plane)"
set xlabel "X [Å]"
set ylabel "Z [Å]"

set size ratio -1

plot "gold_average.dat" u 2:4 w p pt 7 ps 0.7 lc rgb "gold" title "Au", \
    "oxygen_average.dat" u 2:4 w p pt 7 ps 0.5 lc rgb "red"  title "O", \
    "hydrogen_average.dat" u 2:4 w p pt 7 ps 0.3 lc rgb "blue" title "H"

set out
set term pop
