clc
clear
close all

Np = 4;
Nd = 1;

hp = 600;
inc = 63.4;
omega = 270;

ReferenceOrbit = RepeatOrbitSolver( ...
    Np,Nd,hp,inc,omega);

LevelB = ValidationLevelB_RepeatCycle( ...
    ReferenceOrbit);

disp(LevelB)

assert(LevelB.Pass == 1)

disp('LEVEL B TEST PASSED')