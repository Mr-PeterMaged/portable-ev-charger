function r = simulate_transfer(ext,kW,ev,o)
%SIMULATE_TRANSFER  Portable battery to car, 5 s steps, many designs at once.
% ext: struct chem, kwh (1 x n); kW: charger ratings (1 x n); ev: one car; o: soc0, km, Ta, keep.
a = chemistry(ext.chem); b = chemistry(ev.chem); dt = 5; V1n = 400; n1 = V1n/a.vn; n2 = ev.V/b.vn; Q1 = ext.kwh*1000/V1n; Q2 = ev.kwh*1000/ev.V; q = make_charger(kW,V1n,ev.V); need = o.km*ev.use*1000; O = 0*kW;
R1 = n1*a.R*a.vn./Q1; R2 = n2*b.R*b.vn./Q2+O; C1 = ext.kwh/a.whkg*1000*950; C2 = ev.kwh*ev.kgkwh*950; s1 = O+0.98; s2 = O+o.soc0; T1 = O+o.Ta; T2 = T1; Tc = T1; u1 = O; u2 = O; E = O; Eout = O; t = O; act = true(size(O)); r.log = []; r.soft = O; r.T = [T1;T2;Tc];
for k = 1:4320
    o1 = n1*interp1(a.soc,a.ocv,s1); o2 = n2*interp1(b.soc,b.ocv,min(1,s2)); f1 = exp(a.Ea*(1./(T1+273.15)-1/298.15)); f2 = exp(b.Ea*(1./(T2+273.15)-1/298.15)); r1 = R1.*f1*a.Rfast; r2 = R2.*f2*b.Rfast;
    taper = max(0.12,min(1,1.55-1.35*s2)).*max(0,min(1,(50-T2)/5)); P = min(kW*1000.*max(0,min(1,(q.Tmax-Tc)/8)),ev.pmax*1000*taper);                 % car and heat-sink limits
    v2 = o2+u2; i2 = min((sqrt(v2.^2+4*r2.*P)-v2)./(2*r2),(n2*b.vmax-v2)./r2); i2 = max(0,i2); V2 = o2+u2+r2.*i2; P = V2.*i2; v0 = o1-u1;                                              % constant power, then constant voltage
    cap = min(a.cdis*Q1.*n1*a.vn,0.9*(v0.^2)./(4*r1)); P = min(P,0.96*cap).*max(0,min(1,(55-T1)/5)); V1 = v0; for j = 1:3, d = dab(P,V1,V2,q); Pin = P+d.loss; i1 = (v0-sqrt(max(0,v0.^2-4*r1.*Pin)))./(2*r1); V1 = v0-r1.*i1; end, i2 = P./V2;
    act = act&s1>0.05&E<need&V1>n1*a.vmin&s2<0.995; P = P.*act; i1 = i1.*act; i2 = i2.*act; L = d.loss.*act; if isfield(o,'keep')&&o.keep, r.log(end+1,:) = [t P V1 i1 V2 i2 s1 s2 T1 T2 Tc L u1 u2]; end, if ~any(act), break, end
    x = exp(-dt./a.tau); u1 = u1*x+R1.*f1*(1-a.Rfast).*i1*(1-x); u2 = u2*x+R2.*f2*(1-b.Rfast).*i2*(1-x); s1 = s1-i1*dt/3600./Q1; s2 = s2+i2*dt/3600./Q2;
    h1 = i1.^2.*r1+u1.^2./(R1.*f1*(1-a.Rfast)); h2 = i2.^2.*r2+u2.^2./(R2.*f2*(1-b.Rfast)); T1 = T1+dt*(h1-(0.4*ext.kwh+4).*(T1-o.Ta))./C1; T2 = T2+dt*(h2-60*(T2-o.Ta))./C2; Tc = o.Ta+(L.*q.Rth)+(Tc-o.Ta-L.*q.Rth).*exp(-dt./(q.Rth.*q.Cth));
    E = E+o2.*i2*dt/3600; Eout = Eout+(o1.*i1)*dt/3600; t = t+dt*act; r.T = max(r.T,[T1;T2;Tc]); r.soft = r.soft+(d.hard==0)*dt.*act;
end
r.min = t/60; r.km = E/1000/ev.use; r.ok = r.km>=0.99*o.km; r.eff = E./max(Eout,1e-9); r.s1 = s1; r.used = Eout/1000; r.soft = r.soft./max(t,1); r.R = {R1,R2,n1,n2,Q1,Q2,C1,C2}; r.q = q;
end
