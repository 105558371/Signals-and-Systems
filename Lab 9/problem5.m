clear all; close all; clc;

% (a) Find roots and compute coefficients ci using Eq. 10.27
A = [1 -2 -5 6];
ro = roots(A);
disp('Denominator roots:');
disp(ro)

syms z n
X = (z^2 + 4*z - 3) / (z^3 - 2*z^2 - 5*z + 6);
c1 = limit((z - ro(1))*X, z, ro(1));
c2 = limit((z - ro(2))*X, z, ro(2));
c3 = limit((z - ro(3))*X, z, ro(3));
disp('Part (a) Coefficients [c1, c2, c3]:');
disp([c1, c2, c3])

% (b) Confirm with residue and recover rational form with reverse syntax
num = [1 4 -3];
den = [1 -2 -5 6];
[R, P, K] = residue(num, den);
disp('Part (b) residue output R, P, K:');
disp(R); disp(P); disp(K);

[B, A_rec] = residue(R, P, K);
disp('Part (b) Recovered numerator B and denominator A:');
disp(B); disp(A_rec);

% (c) Inverse Z-transform x[n] (causal)
% Note: Because c_i/(z - p_i) = c_i * z^(-1) / (1 - p_i * z^(-1)),
% its causal inverse is c_i * (p_i)^(n-1) * u[n-1], or computed directly via iztrans:
x = iztrans(X, n);
disp('Part (c) Causal inverse Z-transform x[n]:');
pretty(x)
