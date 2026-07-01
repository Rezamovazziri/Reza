function E = KeplerEquation(M,e)

tol = 1e-12;
maxIter = 100;

E = M;

for k = 1:maxIter

    f  = E - e*sin(E) - M;
    fp = 1 - e*cos(E);

    dE = -f/fp;

    E = E + dE;

    if abs(dE) < tol
        break
    end

end

end