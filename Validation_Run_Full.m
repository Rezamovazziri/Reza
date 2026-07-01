% ============================================================
% Validation_Run_Full.m
%
% Full Flower Constellation Validation Pipeline
%
% Levels:
%   A : Compatibility
%   B : Repeat Cycle
%   D : Petal Closure
%   E : Reference Match
%
% ============================================================

clc
clear
close all

fprintf('\n');
disp('========================================');
disp(' FULL VALIDATION PIPELINE ');
disp('========================================');

%% ==========================================================
% Reference Example 4/1
%% ==========================================================

Np = 4;
Nd = 1;

hp = 600;

inc = 63.4;

omega = 270;

%% ==========================================================
% Compatible Orbit Solution
%% ==========================================================

ReferenceOrbit = ...
    RepeatOrbitSolver( ...
    Np,...
    Nd,...
    hp,...
    inc,...
    omega);

%% ==========================================================
% Validation Level A - Compatibility
%% ==========================================================

LevelA = ...
    ValidationLevelA_Compatibility( ...
    ReferenceOrbit);

%% ==========================================================
% Validation Level B - Repeat Cycle
%% ==========================================================

LevelB = ...
    ValidationLevelB_RepeatCycle( ...
    ReferenceOrbit);

%% ==========================================================
% Flower Construction
%% ==========================================================

Flower = FlowerPetalConstructor( ...
    ReferenceOrbit.Np,...
    ReferenceOrbit.Nd,...
    ReferenceOrbit.a,...
    ReferenceOrbit.e,...
    ReferenceOrbit.i,...
    ReferenceOrbit.omega);

%% ==========================================================
% Repeat Cycle
%% ==========================================================

Trepeat = ...
    ReferenceOrbit.Np * ...
    ReferenceOrbit.Tomega;

%% ==========================================================
% Orbit Mapping
%% ==========================================================

dt = 60;

OrbitHistory = ...
    FlowerOrbitMapper( ...
    Flower,...
    dt,...
    Trepeat);

%% ==========================================================
% Flower Frame
%% ==========================================================

FlowerFrame = ...
    ECI2FlowerFrame( ...
    OrbitHistory);

%% ==========================================================
% Relative Orbit
%% ==========================================================

RelativeOrbit = ...
    RelativeOrbitBuilder( ...
    FlowerFrame);

%% ==========================================================
% Petal Extraction
%% ==========================================================

PetalData = ...
    TruePetalExtractor( ...
    RelativeOrbit);


%% ==========================================================
% Validation D
%% ==========================================================

LevelD = ...
    ValidationLevelD_PetalClosure( ...
    PetalData);

%% ==========================================================
% Validation E
%% ==========================================================

LevelE = ...
    ValidationLevelE_ReferenceMatch( ...
    PetalData,...
    Np);

%% ==========================================================
% Plot
%% ==========================================================

PlotFlowerGeometry( ...
    RelativeOrbit,...
    PetalData,...
    Np,...
    Nd);

%% ==========================================================
% Summary
%% ==========================================================

fprintf('\n');

disp('========================================');
disp(' FULL VALIDATION SUMMARY ');
disp('========================================');

fprintf('Level A = %d\n',LevelA.Pass);
fprintf('Level B = %d\n',LevelB.Pass);
fprintf('Level D = %d\n',LevelD.Pass);
fprintf('Level E = %d\n',LevelE.Pass);

Overall = ...
    LevelA.Pass && ...
    LevelB.Pass && ...
    LevelD.Pass && ...
    LevelE.Pass;

fprintf('\n');

fprintf('OVERALL = %d\n', ...
    Overall);

disp('========================================');

%% ==========================================================
% Save Results
%% ==========================================================

ValidationResults.LevelA = LevelA;
ValidationResults.LevelB = LevelB;
ValidationResults.LevelD = LevelD;
ValidationResults.LevelE = LevelE;

ValidationResults.Overall = Overall;

save ValidationResults.mat ValidationResults
