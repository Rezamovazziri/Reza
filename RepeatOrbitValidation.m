function Validation = RepeatOrbitValidation(ReferenceOrbit)
% ============================================================
% RepeatOrbitValidation
% ============================================================

%% Constants

Re      = 6378.137;
omegaE  = 7.2921158553e-5;

%% Extract Orbit

a       = ReferenceOrbit.a;
e       = ReferenceOrbit.e;

inc     = ReferenceOrbit.i;
omega   = ReferenceOrbit.omega;

Np      = ReferenceOrbit.Np;
Nd      = ReferenceOrbit.Nd;

%% Initial Conditions

RAAN    = 0;
M0      = 0;

%% Simulation Time

TE      = 86164.0905;

tf      = Nd*TE;

dt      = 30;

tspan   = 0:dt:tf;

%% Orbit Propagation

[rECI,~] = J2OrbitPropagator( ...
                a,...
                e,...
                inc,...
                RAAN,...
                omega,...
                M0,...
                ReferenceOrbit.OmegaDot,...
                ReferenceOrbit.omegaDot,...
                ReferenceOrbit.M0Dot,...
                tspan);

%% ECI -> ECEF

N = length(tspan);

lat = zeros(N,1);
lon = zeros(N,1);

for k = 1:N

    r = rECI(k,:)';

    thetaG = omegaE*tspan(k);

    R3 = [ ...
         cos(thetaG)  sin(thetaG) 0;
        -sin(thetaG)  cos(thetaG) 0;
               0            0     1];

    rECEF = R3*r;

    x = rECEF(1);
    y = rECEF(2);
    z = rECEF(3);

    lon(k) = atan2(y,x);

    lat(k) = atan2( ...
                  z,...
                  sqrt(x^2+y^2));

end

%% Degrees

latDeg = rad2deg(lat);
lonDeg = rad2deg(lon);

lonDeg = mod(lonDeg + 180,360) - 180;

%% Closure Error

lat0 = latDeg(1);
lon0 = lonDeg(1);

latF = latDeg(end);
lonF = lonDeg(end);

dLat = latF - lat0;
dLon = lonF - lon0;

if dLon > 180
    dLon = dLon - 360;
end

if dLon < -180
    dLon = dLon + 360;
end

%% Great Circle Distance

lat1 = deg2rad(lat0);
lat2 = deg2rad(latF);

lon1 = deg2rad(lon0);
lon2 = deg2rad(lonF);

arg = sin(lat1)*sin(lat2) + ...
      cos(lat1)*cos(lat2)*cos(lon2-lon1);

arg = max(min(arg,1),-1);

dSigma = acos(arg);

GroundTrackError_km = Re*dSigma;

%% Validation

PassLatitude  = abs(dLat) < 0.1;
PassLongitude = abs(dLon) < 0.1;

PassOverall = ...
    PassLatitude && ...
    PassLongitude;

%% Output Structure

Validation = struct;

Validation.Np = Np;
Validation.Nd = Nd;

Validation.StartLatitude  = lat0;
Validation.StartLongitude = lon0;

Validation.EndLatitude    = latF;
Validation.EndLongitude   = lonF;

Validation.LatitudeError_deg  = dLat;
Validation.LongitudeError_deg = dLon;

Validation.GroundTrackError_km = ...
    GroundTrackError_km;

Validation.PassLatitude = ...
    PassLatitude;

Validation.PassLongitude = ...
    PassLongitude;

Validation.PassOverall = ...
    PassOverall;

%% Plot

figure

plot(lonDeg,latDeg,'LineWidth',1.5)

grid on

xlabel('Longitude [deg]')
ylabel('Latitude [deg]')

title('Repeat Orbit Validation Ground Track')

xlim([-180 180])
ylim([-90 90])

%% Console Output

fprintf('\n');

disp('================================================');
disp(' REPEAT ORBIT VALIDATION ');
disp('================================================');

fprintf('Np = %d\n',Np);
fprintf('Nd = %d\n',Nd);

fprintf('\n');

fprintf('Start Lat = %.6f deg\n',lat0);
fprintf('Start Lon = %.6f deg\n',lon0);

fprintf('\n');

fprintf('End Lat   = %.6f deg\n',latF);
fprintf('End Lon   = %.6f deg\n',lonF);

fprintf('\n');

fprintf('Latitude Error  = %.8f deg\n',dLat);
fprintf('Longitude Error = %.8f deg\n',dLon);

fprintf('\n');

fprintf('Ground Track Error = %.6f km\n', ...
        GroundTrackError_km);

fprintf('\n');

fprintf('Pass Latitude  = %d\n',PassLatitude);
fprintf('Pass Longitude = %d\n',PassLongitude);
fprintf('Pass Overall   = %d\n',PassOverall);

fprintf('\n');

disp('================================================');

end