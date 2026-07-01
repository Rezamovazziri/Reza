function FlowerFrame = ECI2FlowerFrame(OrbitHistory)
% =========================================================
% ECI2FlowerFrame
%
% Convert ECI histories to Flower-relative frame
%
% Reference Satellite = Satellite #1
%
% Input:
%   OrbitHistory.rECI (N x 3 x Ns)
%
% Output:
%   FlowerFrame.rRel (N x 3 x Ns)
%
% =========================================================

rECI = OrbitHistory.rECI;

[N,~,Ns] = size(rECI);

FlowerFrame.t = OrbitHistory.t;

FlowerFrame.rRel = zeros(N,3,Ns);

Reference = rECI(:,:,1);

for s = 1:Ns

    FlowerFrame.rRel(:,:,s) = ...
        rECI(:,:,s) - Reference;

end

end