function Result = ValidationLevelD_PetalClosure(PetalData)

R = PetalData.Trajectory;

StartPoint = R(1,:);

EndPoint = R(end,:);

ClosureError = norm(EndPoint-StartPoint);

Scale = max(vecnorm(R,2,2));

Tolerance = 1e-3*Scale;

Pass = ClosureError < Tolerance;

fprintf('\n');
disp('========================================');
disp(' VALIDATION LEVEL D ');
disp(' PETAL CLOSURE ');
disp('========================================');

fprintf('Closure Error = %.6f km\n', ...
    ClosureError);

fprintf('Tolerance     = %.6f km\n', ...
    Tolerance);

fprintf('PASS = %d\n',Pass);

disp('========================================');

Result.Level = 'D';

Result.ClosureError = ClosureError;

Result.Tolerance = Tolerance;

Result.Pass = Pass;

end