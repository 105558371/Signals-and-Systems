clear all; close all; clc;

% (a) Use residuez to express X(z) in the form of Eq. 10.31
% X(z) = (2 - 3*z^-1 + 4*z^-2 + z^-3) / (1 - 0.1*z^-1 - 0.3*z^-2)
b = [2 -3 4 1];
a = [1 -1/10 -3/10];
[r, p, k] = residuez(b, a);
disp('Part (a) residuez output r, p, k:');
disp('r ='); disp(r);
disp('p ='); disp(p);
disp('k ='); disp(k);

% (b) Verify by returning to rational form with [num, den] = residuez(r, p, k)
[num, den] = residuez(r, p, k);
disp('Part (b) Recovered num and den:');
disp('num ='); disp(num);
disp('den ='); disp(den);

% (c) Find causal x[n] and compare first 6 samples with filter()
syms n z
X_sym = (2 - 3*z^(-1) + 4*z^(-2) + z^(-3)) / (1 - (1/10)*z^(-1) - (3/10)*z^(-2));
x_sym = iztrans(X_sym, n);
disp('Part (c) Symbolic causal x[n]:');
pretty(x_sym)

% Evaluate x[n] for n = 0:5
n_vals = 0:5;
x_first6 = double(subs(x_sym, n, n_vals));

% Compare with filter(num, den, [1 zeros(1,5)])
imp = [1 zeros(1, 5)];
y_filter = filter(num, den, imp);

disp('First 6 samples from iztrans x[n]:');
disp(x_first6)
disp('First 6 samples from filter():');
disp(y_filter)
