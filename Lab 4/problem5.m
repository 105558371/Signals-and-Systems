clear; clc; close all;
syms t

T = 4;
w = 2*pi/T;
terms_list = [5, 10, 50];

% a)
% Period T = 4, defined on [1, 5]
t0_a = 1;
x_a = (0.5*t + 0.5)*(heaviside(t-1) - heaviside(t-3));
Px_a = double((1/T) * int(abs(x_a)^2, t, t0_a, t0_a+T));

figure(1);
for i = 1:length(terms_list)
    K = terms_list(i);
    k_vec = -K:K;
    ak = sym(zeros(size(k_vec)));
    for idx = 1:length(k_vec)
        ak(idx) = (1/T) * int(x_a * exp(-1j*k_vec(idx)*w*t), t, t0_a, t0_a+T);
    end
    xx_a = sum(ak .* exp(1j*k_vec*w*t));

    ak_num = double(ak);
    pct = (sum(abs(ak_num).^2) / Px_a) * 100;
    fprintf('5a) (K = %d): Approximate percentage = %.2f%%\n', K, pct);

    subplot(3,1,i);
    ezplot(xx_a, [-3, -3 + 3*T]); % Plots 3 full periods starting at t = -3
    title(sprintf('a) Signal approximate with K = %d (power: %.2f%%)', K, pct)); 
    grid on;
end

% Plot Coefficients & Line Spectra for Signal (a) using K = 10
k_spec = -10:10;
wk = k_spec * w;
ak_spec = double(arrayfun(@(kv) (1/T)*int(x_a*exp(-1j*kv*w*t), t, t0_a, t0_a+T), k_spec));

figure(2);

subplot(2,2,1); 
stem(k_spec, abs(ak_spec), 'filled'); 
title('Coefficients |a_k| vs k'); 
xlabel('k'); 
ylabel('|a_k|')
grid on;

subplot(2,2,2); 
stem(k_spec, angle(ak_spec), 'filled'); 
title('Coefficients \angle a_k vs k'); 
xlabel('k'); 
ylabel('\angle a_k')
grid on;

subplot(2,2,3); stem(wk, abs(ak_spec), 'filled'); 
title('Line magnitude spectrum'); 
xlabel('\Omega (rad/s)'); 
grid on;

subplot(2,2,4); stem(wk, angle(ak_spec)*180/pi, 'filled'); 
title('Line Phase Spectrum'); 
xlabel('\Omega (rad/s)'); 
ylabel('Degrees'); 
grid on;


% b)
% Period T = 4, defined on [1, 5]
t0_b = 1;
x_b = 1*(heaviside(t-1) - heaviside(t-2)) + (0.5*t)*(heaviside(t-2) - heaviside(t-4));
Px_b = double((1/T) * int(abs(x_b)^2, t, t0_b, t0_b+T));

figure(3);
for i = 1:length(terms_list)
    K = terms_list(i);
    k_vec = -K:K;
    ak = sym(zeros(size(k_vec)));
    for idx = 1:length(k_vec)
        ak(idx) = (1/T) * int(x_b * exp(-1j*k_vec(idx)*w*t), t, t0_b, t0_b+T);
    end
    xx_b = sum(ak .* exp(1j*k_vec*w*t));

    ak_num = double(ak);
    pct = (sum(abs(ak_num).^2) / Px_b) * 100;
    fprintf('5b) (K = %d): Approximate percentage = %.2f%%\n', K, pct);

    subplot(3,1,i);
    ezplot(xx_b, [-4, -4 + 3*T]); % Plots 3 full periods starting at t = -4
    title(sprintf('b) Signal approximate with K = %d (power: %.2f%%)', K, pct)); 
    grid on;
end

% Plot coefficients & line spectra for signal (b) using K = 10
ak_spec_b = double(arrayfun(@(kv) (1/T)*int(x_b*exp(-1j*kv*w*t), t, t0_b, t0_b+T), k_spec));

figure(4);

subplot(2,2,1); 
stem(k_spec, abs(ak_spec_b), 'filled'); 
title('Coefficients |a_k| vs k'); 
xlabel('k'); 
ylabel('|a_k|')
grid on;

subplot(2,2,2); 
stem(k_spec, angle(ak_spec_b), 'filled'); 
title('Coefficients \angle a_k vs k'); 
xlabel('k'); 
ylabel('\angle a_k')
grid on;

subplot(2,2,3); stem(wk, abs(ak_spec_b), 'filled'); 
title('Line magnitude spectrum'); 
xlabel('\Omega (rad/s)'); 
grid on;

subplot(2,2,4); stem(wk, angle(ak_spec_b)*180/pi, 'filled'); 
title('Line phase spectrum'); 
xlabel('\Omega (rad/s)'); 
ylabel('Degrees'); 
grid on;