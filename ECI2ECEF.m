function rECEF = ECI2ECEF(rECI,t)
% =========================================================
% ECI2ECEF
%
% Converts ECI position vector to ECEF frame
%
% INPUTS:
%   rECI  [3x1] km
%   t     [sec]
%
% OUTPUT:
%   rECEF [3x1] km
%
% =========================================================

omegaE = 7.2921158553e-5;

thetaG = omegaE*t;

R3 = [ ...
     cos(thetaG)  sin(thetaG) 0;
    -sin(thetaG)  cos(thetaG) 0;
          0            0      1];

rECEF = R3*rECI;

end