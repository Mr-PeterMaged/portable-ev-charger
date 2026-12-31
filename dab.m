function r = dab(P,V1,V2,q)
%DAB  Dual active bridge with phase shift control: current, losses and soft switching.
% P: power into the car side (W). q: converter data from make_charger. Arrays allowed.
%#codegen
v2 = V2./q.n; x = min(0.25,max(0,P./(V1.*v2)*2*q.fs.*q.L)); phi = 0.5-sqrt(max(0,0.25-x)); Th = 0.5/q.fs;           % P = V1*V2'*phi*(1-phi)/(2*fs*L)
i0 = -Th./(2*q.L).*(V1+v2.*(2*phi-1)); i1 = i0+(V1+v2).*phi.*Th./q.L; irms = sqrt(max(0,phi.*(i0.^2+i0.*i1+i1.^2)+(1-phi).*(i1.^2-i1.*i0+i0.^2))/3);
hard = double(i0>0)+double(i1<0); on = double(P>0);
loss = on.*(q.k0.*q.P+q.R.*irms.^2+0.5*q.fs.*q.koff.*(abs(i0).*V1+abs(i1).*v2)*4+hard.*q.khard.*q.P);
r = struct('irms',irms,'i0',i0,'phi',phi,'hard',hard,'Pmax',V1.*v2./(8*q.fs.*q.L),'loss',loss,'eff',P./max(P+loss,1e-9));
end
