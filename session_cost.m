function [c,n,kg] = session_cost(ext,kW,r)
%SESSION_COST  USD per car for one van working 8 h a day, 250 days a year (assumed prices).
a = chemistry(ext.chem); q = make_charger(kW,400,400); kg = ext.kwh/a.whkg*1000+q.kg;
byTime = 480./(r.min+10+30); byEnergy = 0.93*ext.kwh./max(r.used,1e-9); n = min(byTime,byEnergy);     % 10 min set-up, 30 min driving; battery refilled overnight
daily = 8*35+60; cyc = min(1,n.*r.used./ext.kwh); life = min(10,a.cycles./(cyc*250)); capex = (ext.kwh*a.cost./life+q.cost/10)*1.25/250;     % technician 35/h, van 60/day; 25 % for interest and housing
c = (daily+capex)./n+r.used/0.92*0.15; c(~r.ok|kg>1000) = NaN;                                          % overnight electricity 0.15 USD/kWh; van payload 1000 kg
end
