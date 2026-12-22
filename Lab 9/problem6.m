clear all; close all; clc;

% (a) Find roots of denominator and identify repeated root
A = [1 0 -3 2];
rt = roots(A);
disp('Part (a) Roots of denominator (lambda = 1 is repeated r = 2 times):');
disp(rt)

% (b) Express X(z) in partial fraction form using Eq. 10.29
syms z n
X = (z^2 + z + 2) / (z^3 - 3*z + 2);

% Distinct root lambda_3 = -2 (rt(1))
c1 = limit((z - rt(1))*X, z, rt(1));

% Repeated root lambda_1 = 1 with multiplicity r = 2
r = 2;
f = ((z - 1)^r) * X;

% Coefficient for 1/(z - 1) -> i = 1
di = diff(f, z, r - 1);
fact = 1 / factorial(r - 1);
c2 = limit(fact * di, z, 1);

% Coefficient for 1/(z - 1)^2 -> i = 2
di = diff(f, z, r - 2);
fact = 1 / factorial(r - 2);
c3 = limit(fact * di, z, 1);

disp('Part (b) Coefficients c1 (for z+2), c2 (for z-1), c3 (for (z-1)^2):');
disp([c1, c2, c3])

% (c) Confirm with residue and find inverse Z-transform x[n]
num = [1 1 2];
den = [1 0 -3 2];
[R, P, K] = residue(num, den);
disp('Part (c) residue confirmation R, P, K:');
disp(R); disp(P); disp(K);

x = iztrans(X, n);
disp('Part (c) Inverse Z-transform x[n]:');
pretty(x)
