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

LevelA = ValidationLevelA_Compatibility( ...
    ReferenceOrbit);

disp(LevelA)

assert(LevelA.Pass == 1)

disp('LEVEL A TEST PASSED')