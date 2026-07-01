function Constellation = FlowerGenerator( ...
    Np,Nd,Ns,Fn,Fd,...
    a,e,inc,omega)

Constellation = struct([]);

RAAN_planes = (0:Fd-1)*(2*pi/Fd);

for k = 1:Ns

    planeID = mod(k-1,Fd)+1;

    RAAN = RAAN_planes(planeID);

    M0 = RAAN;

    Constellation(k).a      = a;
    Constellation(k).e      = e;
    Constellation(k).i      = inc;
    Constellation(k).RAAN   = RAAN;
    Constellation(k).omega  = omega;
    Constellation(k).M0     = M0;

    Constellation(k).Np     = Np;
    Constellation(k).Nd     = Nd;
    Constellation(k).Ns     = Ns;
    Constellation(k).Fn     = Fn;
    Constellation(k).Fd     = Fd;

    Constellation(k).planeID = planeID;
    Constellation(k).satID   = k;

end

end