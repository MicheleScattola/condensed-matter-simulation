# diffusion of a water molecule deposited on gold
I valori ottenuti sono:
$$D_{MSD} = 1.66\times 10^{-9} m^2/s$$ 
$$D_{Einstein} = 2.31\times 10^{-8} m^2/s$$ 

Notare che per la stima tramite $D = k_B T / \gamma$ il fattore di damping di lammps è $1.0$ ps, ma per Langevin $\gamma_i = m_i / \text{damp}$.
Da cui $\gamma = M_{water}/\text{damp}$

Il drag viscoso $-\gamma v_i(t)$ nelle eq. di Langevin descrive un modello di forza random isotropica. La simmetria viene chiaramente rotta dalla presenza degli atomi di oro, peggiorando dunque la stima del parametro di diffusione.