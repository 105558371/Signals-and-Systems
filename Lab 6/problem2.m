clear; clc; clf; close all;
syms t w

x = 5*exp(-t)*heaviside(t - 4);
X = fourier(x, w)

ww = -15:0.1:15;
Xw = double(subs(X, w, ww));

subplot(221)
plot(ww, abs(Xw)); 
title('Magnitude spectrum');
xlabel('\Omega (rad/s)'); 
ylabel('|X(\Omega)|');
grid on;

subplot(222)
plot(ww, angle(Xw)); 
title('Phase (angle) spectrum');
xlabel('\Omega (rad/s)'); 
ylabel('\angle X(\Omega) (rad)');
grid on;

subplot(223)
plot(ww, real(Xw));
title('Real part');
xlabel('\Omega (rad/s)'); 
ylabel('Re\{X(\Omega)\}');
grid on;

subplot(224)
plot(ww, imag(Xw)); 
title('Imaginary part');
xlabel('\Omega (rad/s)'); 
ylabel('Im\{X(\Omega)\}');
grid on;