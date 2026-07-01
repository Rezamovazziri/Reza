function ReferenceOrbit = RepeatOrbitSolver( ...
    Np, ...
    Nd, ...
    hp, ...
    incDeg, ...
    omegaDeg)

% ============================================================
% RepeatOrbitSolver
%
% Wilkins Equation (1.9) Based Solver
%
% INPUTS
% ------------------------------------------------------------
% Np        Number of petals
% Nd        Number of repeat days
% hp        Perigee altitude [km]
% incDeg    Inclination [deg]
% omegaDeg  Argument of perigee [deg]
%
% OUTPUT
% ------------------------------------------------------------
% ReferenceOrbit structure
%
% Theory:
% Wilkins Flower Constellation Thesis
%
% Unknown:
% Semi-major axis a
%
% Solved using:
% Compatible Orbit Equation
% Including J2 secular perturbations
%
% ============================================================

%% ==========================================================
% CONSTANTS
%% ==========================================================

mu      = 398600.4418;
Re      = 6378.137;
J2      = 1.08262668e-3;

omegaE  = 7.2921158553e-5;
TE      = 86164.0905;

%% ==========================================================
% INPUTS
%% ==========================================================

i       = deg2rad(incDeg);
omega   = deg2rad(omegaDeg);

rp      = Re + hp;

tau     = Nd/Np;

%% ==========================================================
% ROOT SEARCH INTERVAL
%% ==========================================================

aMin = rp + 10;

aMax = 100000;

%% ==========================================================
% ROOT SOLVER
%% ==========================================================

fun = @(a) CompatibleOrbitResidual( ...
                a,...
                rp,...
                i,...
                Np,...
                Nd,...
                omegaE,...
                mu,...
                Re,...
                J2);

F1 = fun(aMin);
F2 = fun(aMax);

if sign(F1)*sign(F2) > 0

    error(['Root not bracketed. ' ...
           'Increase search interval.']);

end

a = fzero(fun,[aMin aMax]);

%% ==========================================================
% ECCENTRICITY
%% ==========================================================

e = 1 - rp/a;

if e <= 0 || e >= 1

    error('Invalid eccentricity generated.')

end

%% ==========================================================
% GEOMETRY
%% ==========================================================

ra = a*(1+e);

ha = ra - Re;

p = a*(1-e^2);

%% ==========================================================
% MEAN MOTION
%% ==========================================================

n = sqrt(mu/a^3);

%% ==========================================================
% XI PARAMETER
%% ==========================================================

xi = (3*Re^2*J2)/(4*p^2);

%% ==========================================================
% J2 SECULAR RATES
%% ==========================================================

OmegaDot = ...
    -2*xi*n*cos(i);

omegaDot = ...
     xi*n*(4 - 5*sin(i)^2);

M0Dot = ...
     xi*n*sqrt(1-e^2) ...
     *(3*sin(i)^2 - 2);

%% ==========================================================
% PERIODS
%% ==========================================================

Tk = 2*pi/n;

Tomega = ...
    2*pi/(n + M0Dot + omegaDot);

TOmegaG = ...
    2*pi/(omegaE - OmegaDot);

Trepeat = Np*Tomega;

%% ==========================================================
% COMPATIBILITY ERROR
%% ==========================================================

CompatibilityError = ...
    abs(Np*Tomega - Nd*TOmegaG);

%% ==========================================================
% OUTPUT STRUCTURE
%% ==========================================================

ReferenceOrbit = struct;

ReferenceOrbit.Np = Np;
ReferenceOrbit.Nd = Nd;

ReferenceOrbit.tau = tau;

ReferenceOrbit.a = a;
ReferenceOrbit.e = e;

ReferenceOrbit.i = i;
ReferenceOrbit.omega = omega;

ReferenceOrbit.rp = rp;
ReferenceOrbit.ra = ra;

ReferenceOrbit.hp = hp;
ReferenceOrbit.ha = ha;

ReferenceOrbit.p = p;

ReferenceOrbit.n = n;

ReferenceOrbit.xi = xi;

ReferenceOrbit.OmegaDot = OmegaDot;
ReferenceOrbit.omegaDot = omegaDot;
ReferenceOrbit.M0Dot = M0Dot;

ReferenceOrbit.Tk = Tk;

ReferenceOrbit.Tomega = Tomega;
ReferenceOrbit.TOmegaG = TOmegaG;

ReferenceOrbit.Trepeat = Trepeat;

ReferenceOrbit.CompatibilityError = ...
    CompatibilityError;

%% ==========================================================
% DISPLAY
%% ==========================================================

fprintf('\n');
disp('================================================');
disp(' WILKINS REFERENCE ORBIT SOLUTION ');
disp('================================================');

fprintf('Np                = %d\n',Np);
fprintf('Nd                = %d\n',Nd);

fprintf('\n');

fprintf('a                 = %.6f km\n',a);
fprintf('e                 = %.10f\n',e);

fprintf('\n');

fprintf('rp                = %.6f km\n',rp);
fprintf('ra                = %.6f km\n',ra);

fprintf('hp                = %.6f km\n',hp);
fprintf('ha                = %.6f km\n',ha);

fprintf('\n');

fprintf('Tk                = %.6f min\n',Tk/60);

fprintf('Tomega            = %.6f min\n', ...
    Tomega/60);

fprintf('TOmegaG           = %.6f min\n', ...
    TOmegaG/60);

fprintf('\n');

fprintf('OmegaDot          = %.12e rad/s\n', ...
    OmegaDot);

fprintf('omegaDot          = %.12e rad/s\n', ...
    omegaDot);

fprintf('M0Dot             = %.12e rad/s\n', ...
    M0Dot);

fprintf('\n');

fprintf('Compatibility Err = %.12e sec\n', ...
    CompatibilityError);

disp('================================================');

end

% ============================================================
% COMPATIBLE ORBIT RESIDUAL
% ============================================================

function F = CompatibleOrbitResidual( ...
                a,...
                rp,...
                i,...
                Np,...
                Nd,...
                omegaE,...
                mu,...
                Re,...
                J2)

e = 1 - rp/a;

if e <= 0 || e >= 1

    F = 1e20;
    return

end

p = a*(1-e^2);

n = sqrt(mu/a^3);

xi = (3*Re^2*J2)/(4*p^2);

OmegaDot = ...
    -2*xi*n*cos(i);

omegaDot = ...
     xi*n*(4 - 5*sin(i)^2);

M0Dot = ...
     xi*n*sqrt(1-e^2) ...
     *(3*sin(i)^2 - 2);

Tomega = ...
    2*pi/(n + M0Dot + omegaDot);

TOmegaG = ...
    2*pi/(omegaE - OmegaDot);

F = Np*Tomega - Nd*TOmegaG;

end