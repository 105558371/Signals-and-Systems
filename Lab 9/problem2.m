clear all; close all; clc;

syms n z

% (a) Using Table 2 pairs and linearity property:
% x[n] = 3*(1/2)^n * u[n] + n*(9/10)^n * u[n]
% Pair 5: a^n * u[n] <-> 1 / (1 - a*z^-1) = z / (z - a)
% Pair 7: n * a^n * u[n] <-> (a*z^-1) / (1 - a*z^-1)^2 = (a*z) / (z - a)^2
X1_table = 3 * (1 / (1 - (1/2)*z^(-1)));
X2_table = ((9/10)*z^(-1)) / (1 - (9/10)*z^(-1))^2;
X_table = simplify(X1_table + X2_table);
disp('Part (a) X(z) from Table 2 and linearity:');
pretty(X_table)

% (b) Region of Convergence (ROC):
% First term ROC: |z| > 1/2
% Second term ROC: |z| > 9/10
% Combined ROC (intersection): |z| > 9/10

% (c) Confirm with ztrans and iztrans
x = 3*(1/2)^n + n*(9/10)^n;
X_matlab = ztrans(x, z);
X_matlab = simplify(X_matlab);
disp('Part (c) Confirmed X(z) using ztrans:');
pretty(X_matlab)

% Verify difference is zero
diff_check = simplify(X_table - X_matlab);
disp('Difference between table method and ztrans:');
disp(diff_check)

% Recover x[n] using iztrans
x_recovered = iztrans(X_matlab, n);
disp('Part (c) Inverse Z-transform x[n] using iztrans:');
pretty(x_recovered)
