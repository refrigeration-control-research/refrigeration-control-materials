function [xhatDot, dhatDot, innovation] = dob_observer_rhs(xhat, dhat, u, y, p)
%DOB_OBSERVER_RHS State and matched-disturbance estimate derivatives.
% The caller integrates xhatDot and dhatDot.
% Inputs are column vectors: xhat (5), dhat (2), u (2), y (2).
% y and u are deviations about the manuscript nominal point.

innovation = y - p.C*xhat;
xhatDot = p.A*xhat + p.B*u + p.L*innovation;
dhatDot = (p.Bplus*p.L*innovation - dhat)/p.filterTime;
end
