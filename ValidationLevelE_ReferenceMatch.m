function Result = ValidationLevelE_ReferenceMatch( ...
    PetalData,...
    Np)

EstimatedPetals = ...
    PetalData.NumPetals;

PetalError = ...
    abs(EstimatedPetals-Np);

Pass = (PetalError == 0);

Score = ...
    max(0,100 - 25*PetalError);

fprintf('\n');
disp('========================================');
disp(' VALIDATION LEVEL E ');
disp(' REFERENCE MATCH ');
disp('========================================');

fprintf('Expected Petals = %d\n',Np);

fprintf('Estimated Petals = %d\n', ...
    EstimatedPetals);

fprintf('Petal Error = %d\n', ...
    PetalError);

fprintf('Score = %.2f\n', ...
    Score);

fprintf('PASS = %d\n',Pass);

disp('========================================');

Result.Level = 'E';

Result.ExpectedPetals = Np;

Result.EstimatedPetals = EstimatedPetals;

Result.PetalError = PetalError;

Result.Score = Score;

Result.Pass = Pass;

end