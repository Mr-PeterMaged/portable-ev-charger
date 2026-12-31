function c = chemistry(name)
%CHEMISTRY  Cell data for the portable battery and the cars (assumed, typical published levels).
c.name = name; c.soc = [0 .05 .1 .2 .3 .4 .5 .6 .7 .8 .9 .95 1];
switch name
    case 'LFP', c.ocv = [2.60 3.05 3.18 3.24 3.27 3.29 3.295 3.30 3.32 3.33 3.335 3.345 3.45]; c.vmax = 3.60; c.vmin = 2.6; c.vn = 3.25; c.R = 0.030; c.cost = 130; c.whkg = 125; c.cycles = 4000; c.cdis = 2;
    case 'NMC', c.ocv = [3.00 3.35 3.45 3.55 3.60 3.64 3.68 3.76 3.87 3.97 4.07 4.12 4.19]; c.vmax = 4.20; c.vmin = 3.0; c.vn = 3.70; c.R = 0.030; c.cost = 170; c.whkg = 170; c.cycles = 1500; c.cdis = 3;
    case 'LTO', c.ocv = [1.90 2.10 2.14 2.18 2.20 2.23 2.26 2.30 2.35 2.41 2.49 2.55 2.65]; c.vmax = 2.75; c.vmin = 1.8; c.vn = 2.30; c.R = 0.013; c.cost = 420; c.whkg = 65; c.cycles = 15000; c.cdis = 6;
end
c.Ea = 2500; c.tau = 60; c.Rfast = 0.6;                          % R: voltage drop at 1C as a share of nominal, 25 C, after minutes; K; s; share of R that is instant
end
