function PlotFlowerGeometry( ...
    RelativeOrbit,...
    PetalData,...
    Np,...
    Nd)

% ============================================================
% PlotFlowerGeometry
%
% Visualize Relative Flower Geometry
%
% ============================================================

figure

hold on

grid on

axis equal

%% ==========================================================
% Plot All Relative Orbits
%% ==========================================================

Ns = length(RelativeOrbit);

for s = 1:Ns

    R = ...
        RelativeOrbit(s).Trajectory;

    plot3( ...
        R(:,1),...
        R(:,2),...
        R(:,3),...
        'LineWidth',1.2);

end

%% ==========================================================
% Petal Peaks
%% ==========================================================

R = PetalData.Trajectory;

idx = PetalData.PeakIndex;

if ~isempty(idx)

    plot3( ...
        R(idx,1),...
        R(idx,2),...
        R(idx,3),...
        'ro',...
        'MarkerSize',8,...
        'LineWidth',2);

end

%% ==========================================================
% Labels
%% ==========================================================

xlabel('X_{rel} [km]')

ylabel('Y_{rel} [km]')

zlabel('Z_{rel} [km]')

title( ...
    sprintf( ...
    'Flower Geometry (Np=%d , Nd=%d)', ...
    Np,...
    Nd));

view(3)

legend( ...
    'Relative Orbits',...
    'Petal Peaks');

hold off

%% ==========================================================
% Console
%% ==========================================================

fprintf('\n');

disp('========================================');
disp(' FLOWER GEOMETRY PLOT ');
disp('========================================');

fprintf('Petals Detected = %d\n', ...
    PetalData.NumPetals);

disp('========================================');

end