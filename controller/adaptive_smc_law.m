function [u, gainDot, sigma] = adaptive_smc_law(xhat, dhat, y, reference, referenceDot, gain, p)
%ADAPTIVE_SMC_LAW Command and switching-gain derivative.
% Vector inputs are columns, with y and reference expressed as deviations.
% Initialize gain at p.gainFloor. The caller integrates gainDot and applies
% the lower bound after updates, e.g. using a lower-limited integrator.
% The caller supplies the reference derivative for the chosen reference profile.

sigma = y - reference;
magnitude = norm(sigma,2);
gainUsed = max(p.gainFloor,gain);
estimatedStateForControl = p.S\[p.N.'*xhat; y];

switching = zeros(2,1);
if magnitude > 0
    switching = gainUsed*sigma/magnitude;
end

u = p.CB\(referenceDot-p.C*p.A*estimatedStateForControl-switching) - dhat;
gainDot = 0;
if magnitude > p.epsilon
    gainDot = magnitude/p.alpha;
elseif gain > p.gainFloor
    gainDot = -magnitude/p.alpha;
end
end
