clear all; close all; clc;

syms n z Y

% Difference equation: y[n] - (3/4)*y[n-1] + (1/8)*y[n-2] = x[n] + x[n-1]
% Input: x[n] = (4/5)^n * u[n]

% (a) Zero initial conditions (y[-1] = 0, y[-2] = 0)
x_n = (4/5)^n;
X = ztrans(x_n, z);
% Since x[-1] = 0 for causal x[n] = (4/5)^n * u[n], Z{x[n-1]} = z^(-1) * X(z)
X1 = z^(-1) * X;

Y1 = z^(-1) * Y;
Y2 = z^(-2) * Y;

G_a = Y - (3/4)*Y1 + (1/8)*Y2 - (X + X1);
SOL_a = solve(G_a, Y);
y_a = iztrans(SOL_a, n);
disp('Part (a) Solution y[n] with zero initial conditions:');
pretty(y_a)

% Plot y[n] for 0 <= n <= 20
n1 = 0:20;
y_n = subs(y_a, n, n1);
figure;
stem(n1, y_n)
legend('y[n]')
xlabel('n'); ylabel('y[n]');
title('Problem 8(a): Zero-State Response y[n] for 0 <= n <= 20');
xlim([-.5 20.5])

% Confirm by inserting y[n] into the difference equation (for n >= 2)
yn1 = subs(y_a, n, n - 1);
yn2 = subs(y_a, n, n - 2);
xn1 = subs(x_n, n, n - 1);
test = y_a - (3/4)*yn1 + (1/8)*yn2 - (x_n + xn1);
test = simplify(test);
disp('Part (a) Difference equation verification (test = 0):');
disp(test)

% (b) Non-zero initial conditions: y[-1] = 1, y[-2] = 2
% Using Eq. (10.8) and (10.9):
% Z{y[n-1]} = z^(-1)*Y + y[-1]
% Z{y[n-2]} = z^(-2)*Y + y[-2] + z^(-1)*y[-1]
yminus1 = 1;
yminus2 = 2;

Y1_ic = z^(-1)*Y + yminus1;
Y2_ic = z^(-2)*Y + yminus2 + z^(-1)*yminus1;

G_b = Y - (3/4)*Y1_ic + (1/8)*Y2_ic - (X + X1);
SOL_b = solve(G_b, Y);
y_b = iztrans(SOL_b, n);
disp('Part (b) Solution y[n] with y[-1]=1, y[-2]=2:');
pretty(y_b)

% (c) Verify result of (b) with filtic and filter
b_coef = [1 1];           % Coefficients of x[n], x[n-1]
a_coef = [1 -3/4 1/8];    % Coefficients of y[n], y[n-1], y[n-2]

% Past outputs [y[-1], y[-2]] = [1, 2]; past input [x[-1]] = [0]
zic = filtic(b_coef, a_coef, [1 2], [0]);

n_vec = 0:20;
x_vec = (4/5).^n_vec;
y_filter = filter(b_coef, a_coef, x_vec, zic);
y_sym_eval = double(subs(y_b, n, n_vec));

disp('Part (c) Max absolute difference between symbolic y[n] and filter():');
disp(max(abs(y_sym_eval - y_filter)))
