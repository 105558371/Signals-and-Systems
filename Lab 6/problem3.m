clear; clc; clf; close all;
syms t w

% Define x(t) from the triangular plot and h(t)
x = (t + 1)*(heaviside(t + 1) - heaviside(t)) + (-t + 1)*(heaviside(t) - heaviside(t - 1));
h = 5*exp(-2*t)*heaviside(t - 2);

% Compute Fourier transforms
X = fourier(x, w);
H = fourier(h, w);

% Convolution via inverse Fourier transform and simplify
y = ifourier(X*H, t);
y = simplify(rewrite(y, 'heaviside'))

ezplot(y, [0 8]);
title('Convolution y(t) = x(t) * h(t)');
xlabel('t'); 
ylabel('y(t)'); 
grid on;