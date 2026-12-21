% problem6.m
clear; clc; clf; close all;
syms t w s

x = (cos(2*t) - 3*cos(6*t) + sin(12*t))*heaviside(t); % input signal
X = fourier(x, w);

N = 3; 
Whp = 5; % Change to Whp = 8 for the second part
[b, a] = butter(N, Whp, 's'); % coefficients of designed filter

% Frequency response of filter
W = 0:0.01:30;
Hm = abs(freqs(b, a, W));

figure(1)
subplot(121)
splane(b, a)
title(['Pole-Zero Plot (\Omega_{hp} = ', num2str(Whp), ')'])

subplot(122)
plot(W, Hm); 
title(['Magnitude Response (\Omega_{hp} = ', num2str(Whp), ')'])
xlabel('\Omega'); 
ylabel('|H(j\Omega)|')
grid on; 

% Filter output
Xs = laplace(cos(2*t) - 3*cos(6*t) + sin(12*t), t, s);
n = N:-1:0;
U = s.^n;
num = sym(b)*U.';
den = sym(a)*U.';
H = num/den;
Y = Xs*H;
y = vpa(ilaplace(Y, s, t), 5);

figure(2)

subplot(211)
fplot(x, [0, 20]); 
axis([0 20 -6 6]);
title('Input Signal x(t)'); 
xlabel('t');
ylabel('x(t)');
grid on;

subplot(212)
fplot(real(y), [0, 20]); 
axis([0 20 -3 3]); 
title(['Output Signal y(t) (\Omega_{hp} = ', num2str(Whp), ')']);
xlabel('t');
ylabel('y(t)');  
grid on;