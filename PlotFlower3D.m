function PlotFlower3D(Constellation,tVector)

figure

Re = 6378.137;

[X,Y,Z] = sphere(100);

surf(Re*X,Re*Y,Re*Z,...
    'EdgeColor','none',...
    'FaceAlpha',0.3)

hold on

axis equal
grid on

Ns = length(Constellation);

for s = 1:Ns

    N = length(tVector);

    rHist = zeros(3,N);

    for k = 1:N

        [rECI,~] = OrbitPropagator( ...
            Constellation(s).a,...
            Constellation(s).e,...
            Constellation(s).i,...
            Constellation(s).RAAN,...
            Constellation(s).omega,...
            Constellation(s).M0,...
            tVector(k));

        rHist(:,k) = rECI;

    end

    plot3( ...
        rHist(1,:),...
        rHist(2,:),...
        rHist(3,:),...
        'LineWidth',1.5)

    plot3( ...
        rHist(1,end),...
        rHist(2,end),...
        rHist(3,end),...
        'o',...
        'MarkerSize',8,...
        'MarkerFaceColor','r')

end

xlabel('X (km)')
ylabel('Y (km)')
zlabel('Z (km)')

title('Flower Constellation')

view(35,25)

end