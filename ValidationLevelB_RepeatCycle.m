function Result = ValidationLevelB_RepeatCycle(ReferenceOrbit)

% =========================================================
% Validation Level B
% Repeat Cycle Validation
% =========================================================

Np      = ReferenceOrbit.Np;
Nd      = ReferenceOrbit.Nd;

Tomega  = ReferenceOrbit.Tomega;
TOmegaG = ReferenceOrbit.TOmegaG;

Trepeat = ReferenceOrbit.Trepeat;

Tr1 = Np*Tomega;

Tr2 = Nd*TOmegaG;

Error1 = abs(Trepeat - Tr1);

Error2 = abs(Trepeat - Tr2);

Error = max([Error1 Error2]);

Tolerance = 1e-6;

Pass = (Error < Tolerance);

Result = struct;

Result.Level = 'B';

Result.Trepeat = Trepeat;

Result.Tr_FromTomega  = Tr1;
Result.Tr_FromTOmegaG = Tr2;

Result.Error1 = Error1;
Result.Error2 = Error2;

Result.Error = Error;

Result.Tolerance = Tolerance;

Result.Pass = Pass;

fprintf('\n');
disp('================================================');
disp(' VALIDATION LEVEL B');
disp(' REPEAT CYCLE VALIDATION');
disp('================================================');

fprintf('Trepeat          = %.12f sec\n',Trepeat);

fprintf('Np*Tomega        = %.12f sec\n',Tr1);

fprintf('Nd*TOmegaG       = %.12f sec\n',Tr2);

fprintf('\n');

fprintf('Error #1         = %.12e sec\n',Error1);

fprintf('Error #2         = %.12e sec\n',Error2);

fprintf('\n');

fprintf('PASS = %d\n',Pass);

disp('================================================');

end