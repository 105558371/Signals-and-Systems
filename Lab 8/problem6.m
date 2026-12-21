clc; clear; clf; close all;
syms s t

% Component values from the circuit diagram
R1 = 1.5e3;      % 1.5 kOhm
R2 = 820e3;      % 820 kOhm (Note: change to 820 if 820 Ohm was intended)
L1 = 100e-3;     % 100 mH
C1 = 0.33e-6;    % 0.33 uF

% 1. Transfer function H(s)
num = R1;
den = [L1*R1*C1, (L1 + R1*R2*C1), (R1 + R2)];

H_tf = tf(num, den);
disp('1. Transfer Function H(s):');
H_tf

% Symbolic form of H(s)
H_sym = poly2sym(num, s) / poly2sym(den, s);

% 2. Unit ramp response
V_ramp_s = H_sym * (1 / s^2);
v_ramp_t = ilaplace(V_ramp_s, s, t);

fprintf('2. Unit Ramp Response v_o(t) =\n');
disp(vpa(simplify(v_ramp_t), 4));

% 3. Plot v_o(t) for v_i(t) = 5 * sin(2*pi*1200*t)
f = 1200;                     % Frequency = 1200 Hz
T = 1 / f;                    % Period (~0.833 ms)
t_vals = linspace(0, 5*T, 2000);
v_i = 5 * sin(2 * pi * f * t_vals);

% Compute system output using lsim
v_o = lsim(H_tf, v_i, t_vals);

figure();
plot(t_vals * 1e3, v_o);
title('Output voltage v_o(t) for v_i(t) = 5sin(2\pi \cdot 1200t) V');
xlabel('Time t (ms)');
ylabel('v_o(t) (V)');
grid on;