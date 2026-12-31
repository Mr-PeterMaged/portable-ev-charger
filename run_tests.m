function run_tests()
%RUN_TESTS  Converter formulas, energy balance and Simscape comparison.
q = make_charger(50,400,350); P = [5 20 50]*1e3; d = dab(P,400,350,q); report('phase shift gives the asked power',max(abs(400*(350/q.n)*d.phi.*(1-d.phi)/(2*q.fs*q.L)./P-1)),1e-9,'');
C = cars(); o = struct('soc0',0.1,'km',100,'Ta',25,'keep',true); r = simulate_transfer(struct('chem','LFP','kwh',80),50,C(1),o); L = r.log; report('session energy balance: battery out = car in + losses',100*abs(sum(L(:,3).*L(:,4))/sum(L(:,2)+L(:,12))-1),0.05,'%'); report('car voltage above its limit',max(L(:,5))-C(1).V/3.7*4.2,0.5,'V'); report('power above car limit',max(L(:,2))-C(1).pmax*1000,1,'W');
s = simulate_transfer(struct('chem','LFP','kwh',[80 5]),[50 50],C(1),o); report('batch equals single run',abs(s.min(1)-r.min),1e-9,'min'); report('too small a battery is flagged',double(s.ok(2)),0,'');
x = verify_simscape(); report('Simscape session time',abs(x.time),1.5,'%'); report('final charge of both batteries',x.soc,0.5,'points'); report('voltages, RMS',x.volt,0.5,'%'); report('peak battery temperatures',x.temp,0.5,'C'); report('switched converter power',abs(x.power),2,'%'); report('switched converter RMS current',abs(x.irms),2,'%');
end
function report(n,v,lim,u), s = {'FAIL','PASS'}; fprintf('%s %s: %.3g %s (limit %g)\n',s{(v<=lim)+1},n,v,u,lim); assert(v<=lim,'%s',n); end
