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
h(x,y) = sqrt(r**2 - (x-x0)**2 - (y-yo)**2) + z0

set title "Water droplet on gold"
set xlabel "X [\U+00C5]"
set ylabel "Y [\U+00C5]" 
set zlabel "Z [\U+00C5]"

set view equal xyz

splot "final_pos.dat" u 3:4:($2==3 ? $5 : 1/0) w p pt 7 ps 0.7 lc rgb "gold" title "Au", \
    "" u 3:4:($2==1 ? $5 : 1/0) w p pt 7 ps 0.5 lc rgb "red"  title "O", \
    "" u 3:4:($2==2 ? $5 : 1/0) w p pt 7 ps 0.3 lc rgb "blue" title "H", \
    [x0-r:x0+r][y0-r:y0+r] h(x,y)

set out
set term pop

# XZ plane view
set term push
set term pdfcairo enhanced color rounded size 7,6 lw 1.5 font "Arial,28"
set border lw 1.5 front
set out "droplet_xz.pdf"
set key top right box opaque

set title "Water droplet on gold (XZ plane)"
set xlabel "X [\U+00C5]"
set ylabel "Z [\U+00C5]"

set size ratio -1

plot "final_pos.dat" u 3:($2==3 ? $5 : 1/0) w p pt 7 ps 0.7 lc rgb "gold" title "Au", \
     ""              u 3:($2==1 ? $5 : 1/0) w p pt 7 ps 0.5 lc rgb "red"  title "O", \
     ""              u 3:($2==2 ? $5 : 1/0) w p pt 7 ps 0.3 lc rgb "blue" title "H"

set out
set term pop
