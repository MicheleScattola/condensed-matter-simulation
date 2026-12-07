set term push
set term pdfcairo enhanced color rounded size 7,6 lw 1.5 font "Arial,25"
set border lw 1.5 front
set key box opaque top right

set out "traj.pdf"
set style line 1 linecolor rgb "orange" lw 2
set palette rgbformulae 7,5,15

set title "Center of mass trajectory"
set xlabel "X [Å]"
set ylabel "Y [Å]" 
set cblabel "Time [ns]" rotate by 0 offset -4.5, 10.0
p "xy.dat" u 2:3:($1/1000) w l ls 1 lc palette t "x-y trajectory"

set out "msd.pdf"
set style line 1 linecolor rgb "web-green" lw 2
set style line 2 linecolor rgb "red" lw 2 dt 4


set title "Mean squared displacement"
set xlabel "Time lag [ns]"
set ylabel "MSD [nm²]" 
set key top left box opaque

a=50.0
f(x)=a*x
fit f(x) "msd.dat" u ($1/1000):($2/100) via a
# a is the fitted slope in nm²/ns; 1 nm²/ns = 1e-9 m²/s.
# For a 2D MSD, MSD = 4 D t.
D = a/4.0 * 1e-9
# Water mass: one type-1 oxygen and two type-2 hydrogens, in amu.
Mwater = 15.9994 + 2.0*1.00794
# Einstein relation with gamma = Mwater/damp; convert all quantities to SI.
kB = 1.380649e-23       # J/K
amu = 1.66053906660e-27 # kg
damp = 1.0e-12          # 1.0 ps from fix langevin
D_einstein = kB*50.0*damp/(Mwater*amu) # m²/s
set label 1 sprintf("D (2D fit) = %.3g m²/s\nD (Einstein) = %.3g m²/s",D,D_einstein) at graph 0.85,0.15 right front boxed
p "msd.dat" u ($1/1000):($2/100) w l ls 1 t "MSD", \
  f(x) w l ls 2 t sprintf("Fit: %.2f t",a)

set out
set term pop
