function OrbitHistory = FlowerOrbitMapper(Flower, dt, tEnd)
% =========================================================
% FlowerOrbitMapper
%
% Converts Flower lattice → propagated orbit history
%
% OUTPUT:
% OrbitHistory.rECI  [N x 3 x Nsat]
% OrbitHistory.vECI  [N x 3 x Nsat]
% OrbitHistory.t     [N x 1]
% =========================================================

Np = Flower.Np;

t = 0:dt:tEnd;
N = length(t);

OrbitHistory.t = t;

OrbitHistory.rECI = zeros(N,3,Np);
OrbitHistory.vECI = zeros(N,3,Np);

for s = 1:Np

    RAAN  = Flower.sat(s).RAAN;
    M0    = Flower.sat(s).M0;
    omega = Flower.sat(s).omega;

    a = Flower.a;
    e = Flower.e;
    i = Flower.i;

    for k = 1:N

        [r,v] = OrbitPropagator( ...
            a,e,i,RAAN,omega,M0,t(k));

        OrbitHistory.rECI(k,:,s) = r';
        OrbitHistory.vECI(k,:,s) = v';

    end

end

end