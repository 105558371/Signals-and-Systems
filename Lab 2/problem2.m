clear; clc; close all;

t = sym('t');

v = piecewise(...
    t <= -3, 3, ...
    t > -3 & t <= -2, -2*t - 3, ...
    t > -2 & t <= -1, 1, ...
    t > -1 & t <= 3, t + 2, ...
    t > 3 & t <= 5, -0.75*t + 7.25, ...
    t > 5, 3.5*exp(1 - t/5));

dv = diff(v);

figure(1);

subplot(2, 1, 1);
fplot(v, [-4, 10]);
title('v(t)');
xlabel('t');
ylabel('v(t)');
grid on;

subplot(2, 1, 2);
fplot(dv, [-4, 10]);
title('dv/dt');
xlabel('t');
ylabel('dv/dt');
grid on;