function [rECI,vECI] = OrbitPropagator( ...
    a,e,i,RAAN,omega,M0,t)

mu = 398600.4418;

n = sqrt(mu/a^3);

t = t(:);
N = length(t);

M = mod(M0 + n*t,2*pi);

E = zeros(N,1);

for k = 1:N
    E(k) = KeplerEquation(M(k),e);
end

nu = 2*atan2( ...
    sqrt(1+e).*sin(E/2), ...
    sqrt(1-e).*cos(E/2));

p = a*(1-e^2);

R3W = [ cos(RAAN) -sin(RAAN) 0;
        sin(RAAN)  cos(RAAN) 0;
        0          0          1];

R1i = [ 1 0 0;
        0 cos(i) -sin(i);
        0 sin(i)  cos(i)];

R3w = [ cos(omega) -sin(omega) 0;
        sin(omega)  cos(omega) 0;
        0           0           1];

Q = R3W*R1i*R3w;

rECI = zeros(N,3);
vECI = zeros(N,3);

for k = 1:N

    rk = p/(1 + e*cos(nu(k)));

    rPQW = [rk*cos(nu(k));
            rk*sin(nu(k));
            0];

    vPQW = sqrt(mu/p)*[-sin(nu(k));
                        e+cos(nu(k));
                        0];

    rECI(k,:) = (Q*rPQW).';
    vECI(k,:) = (Q*vPQW).';

end

if N == 1
    rECI = rECI.';
    vECI = vECI.';
end

end