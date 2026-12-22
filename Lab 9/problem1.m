clear all; close all; clc;

syms z

% (a) Sequence f1[n] = [2, 4, -1, 3, 5] for -2 <= n <= 2
f1 = [2 4 -1 3 5];
n1 = [-2 -1 0 1 2];
F1 = sum(f1 .* (z .^ -n1));
disp('Part (a) F1(z):');
pretty(F1)

% (b) Sequence f2[n] = [2, 4, -1, 3, 5] for 0 <= n <= 4
f2 = [2 4 -1 3 5];
n2 = [0 1 2 3 4];
F2 = sum(f2 .* (z .^ -n2));
disp('Part (b) F2(z):');
pretty(F2)

% (c) Causality and Region of Convergence (ROC)
% f2[n] is causal because f2[n] = 0 for all n < 0.
% f1[n] is non-causal (two-sided) because it has non-zero samples at n = -2, -1.
% ROC of F1(z): All z except z = 0 and z = infinity (0 < |z| < inf)
% ROC of F2(z): All z except z = 0 (|z| > 0)

% Plot f1[n] and f2[n] to verify causality
% Pad with zeros on [-4, 5] so both graphs show n < 0 clearly
n_axis = -4:5;
f1_plot = [0 0  2 4 -1 3 5  0 0 0];   % Non-zero at n = -2, -1, 0, 1, 2
f2_plot = [0 0 0 0  2 4 -1 3 5  0];   % Non-zero only at n = 0, 1, 2, 3, 4

figure;
subplot(2, 1, 1);
stem(n_axis, f1_plot);
grid on;
title('f_1[n]: Non-Causal (has non-zero samples at n = -2, -1)');
xlabel('n'); ylabel('f_1[n]');
ylim([-2 6]);

subplot(2, 1, 2);
stem(n_axis, f2_plot);
grid on;
title('f_2[n]: Causal (all samples for n < 0 are zero)');
xlabel('n'); ylabel('f_2[n]');
ylim([-2 6]);
