function CaseData = ValidationCase_4_1()
% =========================================================
% ValidationCase_4_1
%
% Wilkins Reference Case
%
% Np = 4
% Nd = 1
%
% =========================================================

CaseData = struct;

%% =========================================================
% Identification
%% =========================================================

CaseData.Name = 'Wilkins_4_1';

%% =========================================================
% Flower Parameters
%% =========================================================

CaseData.Np = 4;
CaseData.Nd = 1;

%% =========================================================
% Orbit Design Inputs
%% =========================================================

CaseData.hp = 600;      % km

CaseData.inc = 63.4;    % deg

CaseData.omega = 270;   % deg

%% =========================================================
% Reference Geometry
%% =========================================================

CaseData.ExpectedPetals = 4;

CaseData.ExpectedSymmetry_deg = 90;

%% =========================================================
% Validation Requirements
%% =========================================================

CaseData.RequireCompatibility = true;

CaseData.RequireRepeatCycle = true;

CaseData.RequirePetalClosure = true;

CaseData.RequireReferenceMatch = true;

end