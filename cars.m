function C = cars()
%CARS  Approximate public figures: usable kWh, nominal V, peak DC kW, kWh/km, chemistry.
C = struct('name',{'Nissan Leaf 40','Tesla Model 3 RWD','VW ID.4','Hyundai Ioniq 5'},'kwh',{39 57.5 77 74},'V',{350 340 350 697},'pmax',{46 170 135 230},'use',{0.165 0.142 0.18 0.177},'chem',{'NMC','LFP','NMC','NMC'},'kgkwh',{6.5 7 6 6});
end
