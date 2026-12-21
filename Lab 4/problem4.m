clear; clc; close all;
syms t

t0 = 0;
T = 2;
w = 2*pi/T;
t1 = 0.5;
k_vec = -5:5;

x = sin(pi*t/2);

% 1. Compute original coefficients a_k and multiply by shift factor
a_orig = sym(zeros(size(k_vec)));
for idx = 1:length(k_vec)
    a_orig(idx) = (1/T) * int(x * exp(-1j*k_vec(idx)*w*t), t, t0, t0+T);
end
right_side = double(a_orig .* exp(-1j*k_vec*w*t1));

% 2. Directly compute coefficients of shifted signal x(t - t1)
x_shifted = subs(x, t, t - t1);
left_side = sym(zeros(size(k_vec)));
for idx = 1:length(k_vec)
    left_side(idx) = (1/T) * int(x_shifted * exp(-1j*k_vec(idx)*w*t), t, t0+t1, t0+T+t1);
end
left_side = double(left_side);

% Display comparison for k = 5
fprintf('For k = 5:\n');
fprintf('Direct shifted coefficient: %.6f %+.6fj\n', real(left_side(end)), imag(left_side(end)));
fprintf('Property RHS coefficient: %.6f %+.6fj\n', real(right_side(end)), imag(right_side(end)));

% Plot comparison
figure(1);
subplot(2,2,1); stem(k_vec, abs(left_side), 'filled'); 
title('LHS magnitude: Fourier series (x(t-t_1))'); 
grid on;

subplot(2,2,2); stem(k_vec, abs(right_side), 'filled'); 
title('RHS magnitude: a_k e^{-jk\Omega_0 t_1}'); 
grid on;

subplot(2,2,3); stem(k_vec, angle(left_side), 'filled'); 
title('LHS phase'); 
grid on;

subplot(2,2,4); stem(k_vec, angle(right_side), 'filled'); 
title('RHS phase'); 
grid on;