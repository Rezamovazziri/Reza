function RelativeOrbit = FlowerRelativeOrbitGenerator( ...
                OrbitHistory,...
                ReferenceIndex)

% =========================================================
% FlowerRelativeOrbitGenerator
%
% Generates Relative Orbit Coordinates
%
% INPUTS
%
% OrbitHistory.rECI   [Nx3]
% OrbitHistory.vECI   [Nx3]
%
% ReferenceIndex
%
% OUTPUT
%
% RelativeOrbit.x
% RelativeOrbit.y
% RelativeOrbit.z
%
% RelativeOrbit.t
%
% =========================================================

N = size(OrbitHistory.rECI,1);

rRef = OrbitHistory.rECI(ReferenceIndex,:)';
vRef = OrbitHistory.vECI(ReferenceIndex,:)';

er = rRef/norm(rRef);

eh = cross(rRef,vRef);
eh = eh/norm(eh);

et = cross(eh,er);

Q = [er et eh];

RelativeOrbit.x = zeros(N,1);
RelativeOrbit.y = zeros(N,1);
RelativeOrbit.z = zeros(N,1);

for k = 1:N

    r = OrbitHistory.rECI(k,:)';

    dr = r - rRef;

    rRel = Q*dr;

    RelativeOrbit.x(k) = rRel(1);
    RelativeOrbit.y(k) = rRel(2);
    RelativeOrbit.z(k) = rRel(3);

end

if isfield(OrbitHistory,'t')

    RelativeOrbit.t = OrbitHistory.t;

else

    RelativeOrbit.t = [];

end

RelativeOrbit.ReferenceIndex = ...
    ReferenceIndex;

RelativeOrbit.ReferencePosition = ...
    rRef;

RelativeOrbit.ReferenceVelocity = ...
    vRef;

end