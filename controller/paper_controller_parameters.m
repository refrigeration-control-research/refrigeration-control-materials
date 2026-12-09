function p = paper_controller_parameters(A, B, C)
p.A = A;
p.B = B;
p.C = C;
p.observerPoles = [-2-1i,-3,-2+1i,-5,-10];
p.L = place(p.A.',p.C.',p.observerPoles).';
p.Bplus = pinv(p.B);
p.filterTime = 0.02;
p.N = null(p.B.');
p.S = [p.N.';p.C];
p.CB = p.C*p.B;
p.epsilon = 0.05;
p.alpha = 10;
p.gainFloor = 0.01;
end
