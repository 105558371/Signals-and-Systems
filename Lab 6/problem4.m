clear; clc; clf; close all;
syms t w real

x = exp(-0.1*t)*cos(t)*(heaviside(t - 1.5) - heaviside(t - 2.5));

% 1.
Et = int((abs(x))^2, t, -inf, inf);
fprintf('Energy in time domain (Et): %.4f\n', double(Et));

% 2. 
X = fourier(x, w);
Ew = (1/(2*pi))*vpaintegral(abs(X)^2, w, -inf, inf);
fprintf('Energy in frequency domain (Ew): %.4f\n', double(Ew));