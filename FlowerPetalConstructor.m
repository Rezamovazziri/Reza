function Flower = FlowerPetalConstructor(Np,Nd,a,e,i,omega)
% =========================================================
% FlowerPetalConstructor (FINAL CONSISTENT VERSION)
%
% Builds Flower constellation lattice (Wilkins-consistent)
%
% Outputs only structural initial conditions:
% RAAN, M0 phasing, symmetry lattice
% =========================================================

mu = 398600.4418;

n = sqrt(mu/a^3);
T = 2*pi/n;

dOmega = 2*pi/Np;
dM0    = 2*pi/Np;

tau = Nd / Np;
phaseShift = 2*pi*tau;

Flower.Np = Np;
Flower.Nd = Nd;

Flower.a = a;
Flower.e = e;
Flower.i = i;
Flower.omega = omega;

Flower.n = n;
Flower.T = T;

Flower.dOmega = dOmega;
Flower.dM0 = dM0;
Flower.tau = tau;
Flower.phaseShift = phaseShift;

Flower.sat = struct([]);

for k = 1:Np

    RAAN_k = (k-1)*dOmega;
    M0_k   = (k-1)*dM0 + phaseShift;

    Flower.sat(k).RAAN = wrapTo2Pi(RAAN_k);
    Flower.sat(k).M0   = wrapTo2Pi(M0_k);
    Flower.sat(k).omega = omega;

end

end