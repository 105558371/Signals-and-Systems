clc; clear; clf; close all;

syms t s

% a) X(s) = (s - 1) / (2*s^3 - 9)
num_a = [1 -1];
den_a = [2 0 0 -9];

Xa = (s - 1) / (2*s^3 - 9);
xa = vpa(ilaplace(Xa, s, t) * heaviside(t), 4)

figure(1);

subplot(2,1,1);
ezplot(xa, [0 5]);
title('Problem 2a: x_a(t)');
xlabel('t'); 
ylabel('x_a(t)');
grid on;

subplot(2,1,2);
pfeLaplace(num_a, den_a);
title('Problem 2a: Pole-Zero Plot');

% b) X(s) = s / ((s - 1)*(s + 3)^2)
% (s - 1)*(s + 3)^2 = s^3 + 5*s^2 + 3*s - 9
num_b = [1 0];
den_b = [1 5 3 -9];

Xb = s / ((s - 1)*(s + 3)^2);
xb_matlab = vpa(ilaplace(Xb, s, t) * heaviside(t), 4)
xb_hand   = vpa((1/16*exp(t) - 1/16*exp(-3*t) + 3/4*t*exp(-3*t)) * heaviside(t), 4)

figure(2);

subplot(2,1,1);
ezplot(xb_matlab, [0 3]);
title('Problem 2b: x_b(t)');
xlabel('t'); 
ylabel('x_b(t)');
grid on;

subplot(2,1,2);
pfeLaplace(num_b, den_b);
title('Problem 2b: Pole-Zero Plot');