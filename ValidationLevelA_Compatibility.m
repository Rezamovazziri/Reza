function Result = ValidationLevelA_Compatibility(ReferenceOrbit)

% =========================================================
% Validation Level A
% Compatibility Validation
% =========================================================

Np      = ReferenceOrbit.Np;
Nd      = ReferenceOrbit.Nd;

Tomega  = ReferenceOrbit.Tomega;
TOmegaG = ReferenceOrbit.TOmegaG;

LeftSide  = Np*Tomega;
RightSide = Nd*TOmegaG;

Error = abs(LeftSide - RightSide);

Tolerance = 1e-6;

Pass = (Error < Tolerance);

Result = struct;

Result.Level = 'A';

Result.LeftSide  = LeftSide;
Result.RightSide = RightSide;

Result.Error = Error;

Result.Tolerance = Tolerance;

Result.Pass = Pass;

fprintf('\n');
disp('================================================');
disp(' VALIDATION LEVEL A');
disp(' COMPATIBILITY VALIDATION');
disp('================================================');

fprintf('Np*Tomega      = %.12f sec\n',LeftSide);
fprintf('Nd*TOmegaG     = %.12f sec\n',RightSide);

fprintf('\n');

fprintf('Compatibility Error = %.12e sec\n',Error);

fprintf('Tolerance          = %.12e sec\n',Tolerance);

fprintf('\n');

fprintf('PASS = %d\n',Pass);

disp('================================================');

end