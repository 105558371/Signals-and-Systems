clear; clc; clf; close all;
syms t w

% Define x1(t) and x3(t)
x1 = heaviside(-t) - heaviside(-t + 3);
x3 = 5*cos(6*pi*t)*(heaviside(t - 2) - heaviside(t - 6));

% Compute Fourier transforms
X1 = simplify(fourier(x1, w));
X3 = simplify(fourier(x3, w));

% Frequency grid (avoid w = 0 to prevent division by zero in X1)
ww = [-30:0.1:-0.1, 0.1:0.1:30];

% Evaluate X1(w) numerically
X1w = double(subs(X1, w, ww));
mag_X1 = sqrt(real(X1w).^2 + imag(X1w).^2);
phase_X1 = imag(log(X1w));

% Evaluate X3(w) numerically
X3w = double(subs(X3, w, ww));
mag_X3 = sqrt(real(X3w).^2 + imag(X3w).^2);
phase_X3 = imag(log(X3w));

% Plot x1(t) spectra
figure(1)
subplot(211)
plot(ww, mag_X1); 
title('Magnitude Spectrum of x_1(t)');
xlabel('\Omega (rad/s)'); 
ylabel('|X_1(\Omega)|');
grid on;

subplot(212)
plot(ww, phase_X1); 
title('Phase Spectrum of x_1(t)');
xlabel('\Omega (rad/s)'); 
ylabel('\angle X_1(\Omega) (rad)');
grid on;

% Plot x3(t) spectra
figure(2)
subplot(211)
plot(ww, mag_X3);
title('Magnitude Spectrum of x_3(t)');
xlabel('\Omega (rad/s)'); 
ylabel('|X_3(\Omega)|');
grid on;

subplot(212)
plot(ww, phase_X3); 
title('Phase Spectrum of x_3(t)');
xlabel('\Omega (rad/s)'); 
ylabel('\angle X_3(\Omega) (rad)');
grid on;
