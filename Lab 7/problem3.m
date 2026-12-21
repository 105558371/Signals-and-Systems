clc; clear; clf; close all;

syms t s

% Symbolic parts
H1_s = s^2 / (3*s^2 + 5*s + 10);
H2_s = s / (3*s^2 + 5*s + 10);

h1_t = ilaplace(H1_s, s, t);
h2_t = ilaplace(H2_s, s, t);
h2_shifted = subs(h2_t, t, t - 2) * heaviside(t - 2);
h_sym = h1_t * heaviside(t) + h2_shifted;

% a) Plot h(t)
num1 = [1 0 0];
num2 = [0 1 0];
den  = [3 5 10];

sys1 = tf(num1, den);
sys2 = tf(num2, den);

t_vec = 0:0.01:10;
[y1, t1] = impulse(sys1, t_vec);
[y2, t2] = impulse(sys2, t_vec);

% Time-shift y2 by 2 seconds
dt = t_vec(2) - t_vec(1);
shift_samples = round(2 / dt);
y2_shifted = [zeros(shift_samples, 1); y2(1:end-shift_samples)];
h_num = y1 + y2_shifted;

figure;
plot(t_vec, h_num, 'LineWidth', 1.5);
title('Problem 3a: Impulse Response h(t) = h_1(t) + h_2(t - 2)');
xlabel('Time t (s)');
ylabel('h(t)');
grid on;

% b) Plot step response of the system
% Using symbolic H(s) = (s^2 + s*exp(-2*s))/(3*s^2 + 5*s + 10)
Y_step_s = (H1_s + exp(-2*s)*H2_s) / s;
y_step_sym = ilaplace(Y_step_s, s, t);

% Numerical step response (combining step1(t) + step2(t - 2))
[s1, ~] = step(sys1, t_vec);
[s2, ~] = step(sys2, t_vec);
s2_shifted = [zeros(shift_samples, 1); s2(1:end-shift_samples)];
y_step_num = s1 + s2_shifted;

figure;
plot(t_vec, y_step_num, 'LineWidth', 1.5);
title('Problem 3b: Step Response of System');
xlabel('Time t (s)');
ylabel('y_{step}(t)');
grid on;