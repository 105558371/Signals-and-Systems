clc; clear; clf; close all;

syms t s

R1 = 1.2e3;     % 1.2 kOhm
R2 = 1.2e3;     % 1.2 kOhm
C  = 0.1e-6;    % 0.1 uF
L  = 100e-3;    % 100 mH

t_sin = linspace(0, 5e-3, 5000);   % 5 ms (5 periods of 1 kHz)
vi_t  = 3*sin(2*pi*1000*t_sin);

% Case 1: Switch open 
% H_open(s) = R2 / (s*L + R1 + R2)
H_open = vpa(R2 / (s*L + R1 + R2), 4)
y_step_open = vpa(ilaplace(H_open / s, s, t) * heaviside(t), 4)

sys_open = tf(R2, [L (R1 + R2)]);
vo_open  = lsim(sys_open, vi_t, t_sin);

figure(1);
subplot(2,1,1);
step(sys_open);
title('Switch open: Step response');
grid on;

subplot(2,1,2);
plot(t_sin*1e3, vo_open, 'LineWidth', 1.5);
title('Switch open: v_o(t) for v_i(t) = 3sin(2\pi\cdot 1000t) V');
xlabel('Time t (ms)'); 
ylabel('v_o(t) [V]');
grid on;

% Case 2: Switch closed
% H_closed(s) = R2 / (R1*L*C*s^2 + (L + R1*R2*C)*s + (R1 + R2))
H_closed = vpa(R2 / (R1*L*C*s^2 + (L + R1*R2*C)*s + (R1 + R2)), 4)
y_step_closed = vpa(ilaplace(H_closed / s, s, t) * heaviside(t), 4)

sys_closed = tf(R2, [R1*L*C (L + R1*R2*C) (R1 + R2)]);
vo_closed  = lsim(sys_closed, vi_t, t_sin);

figure(2);
subplot(2,1,1);
step(sys_closed);
title('Switch closed: Step response');
grid on;

subplot(2,1,2);
plot(t_sin*1e3, vo_closed, 'LineWidth', 1.5);
title('Switch Closed: v_o(t) for v_i(t) = 3sin(2\pi\cdot 1000t) V');
xlabel('Time t (ms)'); ylabel('v_o(t) [V]');
grid on;