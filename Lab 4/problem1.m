clear; clc; close all;
syms t

t0 = 0;
T = 10;
w = 2*pi/T;
x = t^2 + 1j*2*pi*t;

% 1. Complex exponential coefficients (k = -20:20)
k_vec = -20:20;
ak = zeros(size(k_vec));

for idx = 1:length(k_vec)
    kv = k_vec(idx);
    % Plug the numerical index kv directly into the integrand 
    % to prevent symbolic division-by-zero errors at k = 0
    integrand = x * exp(-1j * kv * w * t);
    ak(idx) = double((1/T) * int(integrand, t, t0, t0+T));
end

figure(1);

subplot(2,1,1);
stem(k_vec, abs(ak), 'filled');
title('Magnitude |a_k|'); 
xlabel('k'); 
ylabel('|a_k|');
grid on;

subplot(2,1,2);
stem(k_vec, angle(ak), 'filled');
title('Phase \angle a_k (radians)'); 
xlabel('k');
ylabel('rad');
grid on;

% 2. Trigonometric coefficients (n = 1:20)
a0 = double((1/T) * int(x, t, t0, t0+T));
n_vec = 1:20;
bn = zeros(size(n_vec));
cn = zeros(size(n_vec));

for idx = 1:length(n_vec)
    nv = n_vec(idx);
    bn(idx) = double((2/T) * int(x * cos(nv*w*t), t, t0, t0+T));
    cn(idx) = double((2/T) * int(x * sin(nv*w*t), t, t0, t0+T));
end

figure(2);
subplot(2,1,1);
stem(n_vec, abs(bn), 'filled');
title('Magnitude of b_n'); 
xlabel('n'); 
ylabel('|b_n|');
grid on;

subplot(2,1,2);
stem(n_vec, abs(cn), 'filled');
title('Magnitude of c_n'); 
xlabel('n');
ylabel('|c_n|');
grid on;