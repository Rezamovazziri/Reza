function Result = ValidationLevelC_PhaseClosure(ReferenceOrbit)

% =========================================================
% Validation Level C
% True Flower Phase Closure
% =========================================================

n        = ReferenceOrbit.n;

OmegaDot = ReferenceOrbit.OmegaDot;

omegaDot = ReferenceOrbit.omegaDot;

M0Dot    = ReferenceOrbit.M0Dot;

Trepeat  = ReferenceOrbit.Trepeat;

LambdaDot = ...
      n ...
    + M0Dot ...
    + omegaDot ...
    + OmegaDot;

DeltaLambda = LambdaDot*Trepeat;

PhaseError = mod(DeltaLambda,2*pi);

PhaseError = min( ...
    PhaseError,...
    abs(2*pi - PhaseError));

Tolerance = 1e-6;

Pass = (PhaseError < Tolerance);

EquivalentCycles = ...
    DeltaLambda/(2*pi);

Result = struct;

Result.Level = 'C';

Result.DeltaLambda = DeltaLambda;

Result.EquivalentCycles = ...
    EquivalentCycles;

Result.PhaseError = ...
    PhaseError;

Result.Tolerance = ...
    Tolerance;

Result.Pass = Pass;

fprintf('\n');

disp('================================================');
disp(' VALIDATION LEVEL C');
disp(' TRUE FLOWER PHASE CLOSURE');
disp('================================================');

fprintf('Delta Lambda = %.12f rad\n', ...
    DeltaLambda);

fprintf('Equivalent Cycles = %.12f\n', ...
    EquivalentCycles);

fprintf('\n');

fprintf('Phase Error = %.12e rad\n', ...
    PhaseError);

fprintf('Tolerance   = %.12e rad\n', ...
    Tolerance);

fprintf('\n');

fprintf('PASS = %d\n', ...
    Pass);

disp('================================================');

end