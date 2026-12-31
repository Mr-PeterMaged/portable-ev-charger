function q = make_charger(kW,V1n,V2n)
%MAKE_CHARGER  Size an isolated 50 kHz SiC converter for a power rating and nominal voltages.
q.P = kW*1000; q.fs = 50e3; q.n = V2n./V1n; q.L = 0.78*0.80*V1n.^2.*0.25*0.75./(2*q.fs*q.P);       % rated power at a phase shift of 0.25 with both batteries low
q.R = 0.012*V1n.^2./q.P; q.k0 = 0.004; q.koff = 18e-9; q.khard = 0.01;                             % winding and switch resistance; core and gate; turn-off time s; loss of soft switching
q.Rth = 0.055*20./kW; q.Cth = 60*kW; q.Tmax = 85; q.cost = 400+110*kW; q.kg = 4+0.9*kW;             % heat sink K/W and J/K (limit at sink); USD; kg
end
