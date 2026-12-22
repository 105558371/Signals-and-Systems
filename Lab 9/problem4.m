clear all; close all; clc;

syms n z

X = (2*z^2 + 2*z) / (2*z^2 - 3*z + 1);

% (a) Initial value theorem (Eq. 10.23)
x0 = limit(X, z, inf);
x1 = limit(z*X - z*x0, z, inf);
x2 = limit((z^2)*X - (z^2)*x0 - z*x1, z, inf);
disp('Part (a) Initial values x[0], x[1], x[2]:');
disp([x0, x1, x2])

% (b) Final value theorem (Eq. 10.24)
% Poles of (z - 1)*X(z) are at z = 1/2 (inside unit circle), so limit exists.
x_inf = limit((z - 1)*X, z, 1);
disp('Part (b) Final value lim_{n->inf} x[n]:');
disp(x_inf)

% (c) Find x[n] with iztrans and confirm (a) and (b)
x = iztrans(X, n);
disp('Part (c) x[n] via iztrans:');
pretty(x)

% Confirm initial values x[0], x[1], x[2]
x_check = subs(x, n, [0 1 2]);
disp('Confirmed [x[0], x[1], x[2]] from x[n]:');
disp(x_check)

% Confirm final value as n -> inf
x_inf_check = limit(x, n, inf);
disp('Confirmed limit as n -> inf from x[n]:');
disp(x_inf_check)
