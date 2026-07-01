function [rECI,vECI] = J2OrbitPropagator( ...
    a,e,inc,...
    RAAN0,omega0,M00,...
    OmegaDot,omegaDot,M0Dot,...
    t)

% ============================================================
% J2OrbitPropagator
%
% Secular J2 Flower Orbit Propagator
%
% Wilkins-Compatible Implementation
%
% Inputs
%
% a,e,inc
% RAAN0
% omega0
% M00
%
% OmegaDot
% omegaDot
% M0Dot
%
% t
%
% Outputs
%
% rECI [km]
% vECI [km/s]
%
% ============================================================

mu = 398600.4418;

t = t(:);

N = length(t);

rECI = zeros(N,3);
vECI = zeros(N,3);

n = sqrt(mu/a^3);

p = a*(1-e^2);

for k = 1:N

    tk = t(k);

    %% J2 secular element update

    RAAN  = RAAN0  + OmegaDot*tk;

    omega = omega0 + omegaDot*tk;

    M     = M00 + (n + M0Dot)*tk;

    M = mod(M,2*pi);

    %% Kepler equation

    E = KeplerEquation(M,e);

    %% True anomaly

    nu = 2*atan2( ...
        sqrt(1+e)*sin(E/2), ...
        sqrt(1-e)*cos(E/2));

    %% Radius

    r = p/(1 + e*cos(nu));

    %% PQW

    rPQW = [ ...
        r*cos(nu);
        r*sin(nu);
        0];

    vPQW = sqrt(mu/p)*[ ...
        -sin(nu);
         e + cos(nu);
         0];

    %% Rotation matrices

    R3W = [ ...
         cos(RAAN) -sin(RAAN) 0;
         sin(RAAN)  cos(RAAN) 0;
         0          0         1];

    R1i = [ ...
         1 0 0;
         0 cos(inc) -sin(inc);
         0 sin(inc)  cos(inc)];

    R3w = [ ...
         cos(omega) -sin(omega) 0;
         sin(omega)  cos(omega) 0;
         0           0          1];

    Q = R3W*R1i*R3w;

    rTemp = Q*rPQW;
    vTemp = Q*vPQW;

    rECI(k,:) = rTemp.';
    vECI(k,:) = vTemp.';

end

if N == 1

    rECI = rECI.';
    vECI = vECI.';

end

end