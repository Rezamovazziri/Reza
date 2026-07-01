function Petal = PetalGeometryGenerator( ...
                    RelativeOrbit)

% =========================================================
% PetalGeometryGenerator
%
% Extracts Geometric Properties
%
% =========================================================

x = RelativeOrbit.x;
y = RelativeOrbit.y;
z = RelativeOrbit.z;

rho = sqrt(x.^2 + y.^2);

%% ============================================
% Maximum Radius
%% ============================================

Petal.MaxRadius = max(rho);

Petal.MinRadius = min(rho);

%% ============================================
% Bounding Box
%% ============================================

Petal.Xmax = max(x);
Petal.Xmin = min(x);

Petal.Ymax = max(y);
Petal.Ymin = min(y);

Petal.Zmax = max(z);
Petal.Zmin = min(z);

%% ============================================
% Closure Error
%% ============================================

r0 = [x(1);y(1);z(1)];

rf = [x(end);y(end);z(end)];

Petal.ClosureError = ...
    norm(rf-r0);

%% ============================================
% Arc Length
%% ============================================

L = 0;

for k = 1:length(x)-1

    ds = sqrt( ...
        (x(k+1)-x(k))^2 + ...
        (y(k+1)-y(k))^2 + ...
        (z(k+1)-z(k))^2);

    L = L + ds;

end

Petal.ArcLength = L;

end