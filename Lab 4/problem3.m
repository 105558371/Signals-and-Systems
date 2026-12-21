clear; clc; close all;
syms t

% a) Piecewise signal x(t), T = 6
T_a = 6;
w_a = 2*pi/T_a;
x_a = 1*(heaviside(t) - heaviside(t-2)) + (4-t)*(heaviside(t-2) - heaviside(t-5));
Px_a = double((1/T_a) * int(abs(x_a)^2, t, 0, T_a));

figure(1);
subplot(3,1,1); 
ezplot(x_a, [0, T_a]); 
title('Original signal x(t)'); 
grid on;

n_cases = [3, 10];
for i = 1:length(n_cases)
    N = n_cases(i);
    k_vec = -N:N;
    ak = sym(zeros(size(k_vec)));
    for idx = 1:length(k_vec)
        ak(idx) = (1/T_a) * int(x_a * exp(-1j*k_vec(idx)*w_a*t), t, 0, T_a);
    end
    xx_a = sum(ak .* exp(1j*k_vec*w_a*t));

    % Power percentage calculation
    Pa_approx = sum(abs(double(ak)).^2);
    pct_a = (Pa_approx / Px_a) * 100;
    fprintf('3a) (n = %d): Approximate percentage = %.2f%%\n', N, pct_a);

    subplot(3,1,i+1);
    ezplot(xx_a, [0, T_a]);
    title(sprintf('Approximation n = %d (power: %.2f%%)', N, pct_a)); 
    grid on;
end

% b) Half-wave rectified sine y(t), T = 1
T_b = 1;
w_b = 2*pi/T_b;
y_b = 2*sin(2*pi*t)*(heaviside(t) - heaviside(t-0.5));
Py_b = double((1/T_b) * int(abs(y_b)^2, t, 0, T_b));

figure(2);
subplot(3,1,1); 
ezplot(y_b, [0, T_b]); 
title('Original signal y(t)'); 
grid on;

for i = 1:length(n_cases)
    N = n_cases(i);
    k_vec = -N:N;
    ak = sym(zeros(size(k_vec)));
    for idx = 1:length(k_vec)
        ak(idx) = (1/T_b) * int(y_b * exp(-1j*k_vec(idx)*w_b*t), t, 0, T_b);
    end
    yy_b = sum(ak .* exp(1j*k_vec*w_b*t));

    % Power percentage calculation
    Pb_approx = sum(abs(double(ak)).^2);
    pct_b = (Pb_approx / Py_b) * 100;
    fprintf('3b) (n = %d): Approximate percentage = %.2f%%\n', N, pct_b);

    subplot(3,1,i+1);
    ezplot(yy_b, [0, T_b]);
    title(sprintf('Approximation n = %d (power: %.2f%%)', N, pct_b)); 
    grid on;
end