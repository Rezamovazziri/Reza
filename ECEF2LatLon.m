function [lat,lon] = ECEF2LatLon(rECEF)

x = rECEF(1);
y = rECEF(2);
z = rECEF(3);

lon = atan2(y,x);

lat = atan2(z,sqrt(x^2+y^2));

end