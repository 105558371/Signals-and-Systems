clc; clear; clf; close all;
syms s t I1 I2

% Circuit parameters
R1 = 5;
R2 = 3;
L1 = 2;
L2 = 2;
C1 = 1;
C2 = 3;

% Laplace transforms of input sources
V1 = 10/s;
V2 = 3/s;

% Mesh impedances
Z11 = R1 + s*L1 + R2 + 1/(s*C1);
Z12 = -(R2 + 1/(s*C1));
Z21 = Z12;
Z22 = R2 + 1/(s*C1) + 1/(s*C2) + s*L2;

% a) Zero initial conditions
iL1_0 = 0; iL2_0 = 0; UC1_0 = 0; UC2_0 = 0;

eq1_a = Z11*I1 + Z12*I2 == V1 + L1*iL1_0 - UC1_0/s;
eq2_a = Z21*I1 + Z22*I2 == V2 + L2*iL2_0 + UC1_0/s - UC2_0/s;

sol_a = solve([eq1_a, eq2_a], [I1, I2]);
V_R2_a = R2 * (sol_a.I1 - sol_a.I2);
v_R2_a = ilaplace(V_R2_a, s, t);

fprintf('a) v_R2(t) =\n');
disp(vpa(simplify(v_R2_a), 4));

% b) Non-zero initial conditions
iL1_0 = 1; iL2_0 = 1; UC1_0 = 2; UC2_0 = 2;

eq1_b = Z11*I1 + Z12*I2 == V1 + L1*iL1_0 - UC1_0/s;
eq2_b = Z21*I1 + Z22*I2 == V2 + L2*iL2_0 + UC1_0/s - UC2_0/s;

sol_b = solve([eq1_b, eq2_b], [I1, I2]);
V_R2_b = R2 * (sol_b.I1 - sol_b.I2);
v_R2_b = ilaplace(V_R2_b, s, t);

fprintf('b) v_R2(t) =\n');
disp(vpa(simplify(v_R2_b), 4));

% Plotting v_R2(t) for both parts
t_vals = 0:0.05:25;
y_a = double(subs(v_R2_a, t, t_vals));
y_b = double(subs(v_R2_b, t, t_vals));

figure();
subplot(2, 1, 1);
plot(t_vals, y_a, 'b');
title('a) v_{R2}(t) with zero initial conditions');
xlabel('Time t (s)');
ylabel('v_{R2}(t) (V)');
grid on;

subplot(2, 1, 2);
plot(t_vals, y_b, 'r');
title('b) v_{R2}(t) with non-zero initial conditions');
xlabel('Time t (s)');
ylabel('v_{R2}(t) (V)');
grid on;