clear; clc; close all;

t = sym('t');

v_a = piecewise(...
    t >= 0 & t < 2, 20*exp(-2*t), ...
    t >= 2 & t < 3, 10*t - 30, ...
    t >= 3 & t < 5, -10*t + 50, ...
    t >= 5 & t <= 7, 10*t - 70, ...
    0);

dv_a = diff(v_a, t);
int_v_a = int(v_a, t, 0, t);

v_b = piecewise(...
    t >= 0 & t < 1, 2*t + 1, ...
    t >= 1 & t < 2, 3, ...
    t >= 2 & t <= 3, -t + 3, ...
    0);

dv_b = diff(v_b, t);
int_v_b = int(v_b, t, 0, t);

figure(1);

subplot(3, 1, 1);
fplot(v_a, [0, 8]);
title('v(t)');
xlabel('t');
ylabel('v(t)');
grid on;

subplot(3, 1, 2);
fplot(dv_a, [0, 8]);
title('dv/dt');
xlabel('t');
ylabel('dv/dt');
grid on;

subplot(3, 1, 3);
fplot(int_v_a, [0, 8]);
title('\int_{0}^{t} v(t)dt');
xlabel('t');
ylabel('\int_{0}^{t} v(t)dt');
grid on;

figure(2);

subplot(3, 1, 1);
fplot(v_b, [0, 4]);
title('$v(t)$', 'Interpreter', 'latex');
xlabel('t');
ylabel('v(t)');
grid on;

subplot(3, 1, 2);
fplot(dv_b, [0, 4]);
title('$\frac{dv}{dt}$', 'Interpreter', 'latex');
xlabel('t');
ylabel('dv/dt');
grid on;

subplot(3, 1, 3);
fplot(int_v_b, [0, 4]);
title('$\int_{0}^{t} v(\tau)d\tau$', 'Interpreter', 'latex');
xlabel('t');
ylabel('x(t)');
grid on;

