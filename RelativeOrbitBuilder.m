function RelativeOrbit = RelativeOrbitBuilder(FlowerFrame)

% =========================================================
% RelativeOrbitBuilder
%
% FlowerFrame → Relative Orbit Structure
%
% Input:
%   FlowerFrame.rRel
%
% Output:
%   RelativeOrbit(k).Trajectory
%
% =========================================================

rRel = FlowerFrame.rRel;

[~,~,Ns] = size(rRel);

RelativeOrbit = struct([]);

for s = 1:Ns

    RelativeOrbit(s).ID = s;

    RelativeOrbit(s).Trajectory = ...
        squeeze(rRel(:,:,s));

end

end