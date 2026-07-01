function PetalData = TruePetalExtractor(RelativeOrbit)

% =========================================================
% TruePetalExtractor
%
% Extract Petal Geometry
%
% =========================================================

Ns = length(RelativeOrbit);

BestPetals = 0;
BestIndex = 2;

for s = 2:Ns

    R = RelativeOrbit(s).Trajectory;

    rho = sqrt(sum(R.^2,2));

    [~,locs] = findpeaks(rho);

    if length(locs) > BestPetals

        BestPetals = length(locs);
        BestIndex = s;

    end

end

R = RelativeOrbit(BestIndex).Trajectory;

rho = sqrt(sum(R.^2,2));

[pks,locs] = findpeaks(rho);

PetalData.SatelliteID = BestIndex;

PetalData.NumPetals = length(locs);

PetalData.PeakIndex = locs;

PetalData.PeakRadius = pks;

PetalData.Trajectory = R;

PetalData.RadiusHistory = rho;

end