clear; clc; close all;

% x(t) = sin(6*pi*t - pi/3) + cos(8*pi*t)
% Calculate the fundamental period
T1 = sym((2*pi)/(6*pi));
T2 = sym((2*pi)/(8*pi));
T = lcm(T1, T2);

t = -T:0.0001:T;
x = sin(6*pi*t - pi/3) + cos(8*pi*t);

% Plot 2 periods of x(t)
figure(1);
plot(t, x);
title('x(t) = sin(6\pit - \pi/3) + cos(8\pit)')
xlabel('t');
ylabel('x(t)');
grid on;

% Energy and power of x(t)
syms t
x_sym = sin(6*pi*t - pi/3) + cos(8*pi*t);
E = int(abs(x_sym).^2, t, -T, T);
P = (1/T) * int(abs(x_sym).^2, t, -T/2, T/2);
fprintf('Energy of x(t) = %s\n', char(E));
fprintf('Power of x(t) = %s\n', char(P));