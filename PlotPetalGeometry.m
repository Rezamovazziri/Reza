function PlotPetalGeometry(RelativeOrbit)

% =========================================================
% PlotPetalGeometry
% =========================================================

figure

plot3( ...
    RelativeOrbit.x,...
    RelativeOrbit.y,...
    RelativeOrbit.z,...
    'LineWidth',1.5)

grid on
axis equal

xlabel('Radial [km]')
ylabel('Along Track [km]')
zlabel('Cross Track [km]')

title('Flower Relative Orbit Geometry')

end