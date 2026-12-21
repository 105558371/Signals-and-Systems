clear; clc; close all;
syms t

t0 = 0;
T = 2;
w = 2*pi/T;
N = 10; % Number of harmonics (2N + 1 = 21 terms)

% Piecewise definition using heaviside step functions
y = sin(pi*t)*(heaviside(t) - heaviside(t-1)) - 2*sin(pi*t)*(heaviside(t-1) - heaviside(t-2));

% 1. Complex exponential form 
k_exp = -N:N;
ak = sym(zeros(size(k_exp)));
for idx = 1:length(k_exp)
    k_val = k_exp(idx);
    ak(idx) = (1/T) * int(y * exp(-1j*k_val*w*t), t, t0, t0+T);
end
yy_exp = sum(ak .* exp(1j*k_exp*w*t));

% Trigonometric form 
a0 = (1/T) * int(y, t, t0, t0+T);
bn = sym(zeros(1, N));
cn = sym(zeros(1, N));
for n_val = 1:N
    bn(n_val) = (2/T) * int(y * cos(n_val*w*t), t, t0, t0+T);
    cn(n_val) = (2/T) * int(y * sin(n_val*w*t), t, t0, t0+T);
end
n_vec = 1:N;
yy_trig = a0 + sum(bn .* cos(n_vec*w*t)) + sum(cn .* sin(n_vec*w*t));

% 3. Cosine with phase form 
bn_num = double(bn);
cn_num = double(cn);
An = sqrt(bn_num.^2 + cn_num.^2);
thetan = atan2(-cn_num, bn_num);
yy_cos = double(a0) + sum(An .* cos(n_vec*w*t + thetan));

% Plot approximations over 5 periods (0 to 10)
figure(1);

subplot(3,1,1); 
ezplot(yy_exp, [0, 5*T]); 
title('Complex exponential form (21 terms)'); 
grid on;

subplot(3,1,2); 
ezplot(yy_trig, [0, 5*T]); 
title('Trigonometric form (21 terms)'); 
grid on;

subplot(3,1,3); 
ezplot(yy_cos, [0, 5*T]); 
title('Cosine with phase form (21 terms)'); 
grid on;

% Plot Coefficients
ak_num = double(ak);
figure(2);

subplot(2,2,1); 
stem(k_exp, abs(ak_num), 'filled'); 
title('|a_k|'); 
xlabel('k'); 
grid on;

subplot(2,2,2); 
stem(k_exp, angle(ak_num), 'filled'); 
title('\angle a_k'); 
xlabel('k'); 
grid on;

subplot(2,2,3); 
stem(n_vec, An, 'filled'); 
title('Amplitude A_n'); 
xlabel('n'); 
grid on;

subplot(2,2,4); 
stem(n_vec, thetan, 'filled'); 
title('Phase \theta_n'); 
xlabel('n'); 
grid on;