# Fit an upper spherical surface to oxygen_average.dat.
# Run: gnuplot fit.gnuplot
# Set skin=5.0 below for a 5 A skin instead of 3 A.
skin = 3.0
z_sub = 3.0

system(sprintf("awk -v skin=%.8g -f fit_skin.awk oxygen_average.dat > oxygen_skin.dat", skin))

stats "oxygen_average.dat" using 2 nooutput
x0 = STATS_mean
stats "oxygen_average.dat" using 3 nooutput
y0 = STATS_mean
stats "oxygen_average.dat" using 4 nooutput
zmean = STATS_mean
stats "oxygen_skin.dat" using 4 nooutput
R = STATS_max
z0 = zmean - 0.25*R

# Upper hemisphere; fitted parameters are center x0,y0,z0 and radius R.
q(x,y) = R**2 - (x-x0)**2 - (y-y0)**2
safesqrt(v) = sqrt(v > 0 ? v : 0)
h(x,y) = safesqrt(q(x,y)) + z0
fit h(x,y) "oxygen_skin.dat" using 1:2:3 via x0,y0,R,z0
hplot(x,y) = q(x,y) >= 0 ? h(x,y) : 1/0

theta = acos((z_sub-z0)/R) * 180.0/pi
contact_radius = sqrt(R**2 - (z_sub-z0)**2)
print sprintf("Sphere fit: center=(%.4f, %.4f, %.4f) A; R=%.4f A", x0,y0,z0,R)
print sprintf("Assuming gold plane z=%.4f A: contact radius=%.4f A, contact angle=%.2f degrees", z_sub,contact_radius,theta)

set xrange [x0-R-2:x0+R+2]
set yrange [y0-R-2:y0+R+2]
set zrange [3:z0+R+2]
set view equal xyz
set xlabel "X [Å]"
set ylabel "Y [Å]"
set zlabel "Z [Å]"
set title sprintf("Water droplet fit, contact angle %.1f deg", theta)
set view equal xyz
set key top right box opaque
set samples 50
set isosamples 30

set term push
set term pdfcairo enhanced color rounded size 5,5
set out "droplet_fit_3d.pdf"
splot "gold_average.dat" using 2:3:4 w p pt 7 ps 0.7 lc rgb "gold" title "Au", \
      "oxygen_average.dat" using 2:3:4 w p pt 7 ps 0.5 lc rgb "red" title "All averaged O", \
      "oxygen_skin.dat" using 1:2:3 w p pt 7 ps 0.5 lc rgb "web-green" title "Fitted skin", \
      hplot(x,y) w l dt 2 lc rgb "turquoise" title "Upper-hemisphere fit"
set out
set term pop

set term push
set term pdfcairo enhanced color rounded size 7,6
set out "droplet_fit_xz.pdf"
set xlabel "X [Å]"
set ylabel "Z [Å]"
set size ratio -1
set xrange [x0-R-2:x0+R+2]
set yrange [z_sub-1:z0+R+2]
plot "gold_average.dat" using 2:4 w p pt 7 ps 0.7 lc rgb "gold" title "Au", \
     "oxygen_average.dat" using 2:4 w p pt 7 ps 0.5 lc rgb "red" title "All averaged O", \
     "oxygen_skin.dat" using 1:3 w p pt 7 ps 0.5 lc rgb "web-green" title "Fitted skin", \
     hplot(x,y0) w l lw 3 dt 2 lc rgb "turquoise" title "Upper-hemisphere fit"
set out
set term pop
