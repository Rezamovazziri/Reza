function GroundTrack = ...
    GroundTrackGenerator(Constellation,tVector)

Ns = length(Constellation);

GroundTrack = struct([]);

for s = 1:Ns

    N = length(tVector);

    latArray = zeros(N,1);
    lonArray = zeros(N,1);

    for k = 1:N

        t = tVector(k);

        [rECI,~] = OrbitPropagator( ...
            Constellation(s).a,...
            Constellation(s).e,...
            Constellation(s).i,...
            Constellation(s).RAAN,...
            Constellation(s).omega,...
            Constellation(s).M0,...
            t);

        rECEF = ECI2ECEF(rECI,t);

        [lat,lon] = ECEF2LatLon(rECEF);

        latArray(k) = rad2deg(lat);

        lonArray(k) = rad2deg(lon);

    end

    lonArray = mod(lonArray+180,360)-180;

    GroundTrack(s).Lat = latArray;
    GroundTrack(s).Lon = lonArray;

end

end