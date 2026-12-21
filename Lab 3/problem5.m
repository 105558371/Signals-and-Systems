clear; clc; close all;

t_per = 0:0.01:5;
ramp_up   = 3 * (t_per - 1) .* (heaviside(t_per - 1) - heaviside(t_per - 2));
flat_top  = 2 * (heaviside(t_per - 2) - heaviside(t_per - 3));
ramp_down = (5 - t_per) .* (heaviside(t_per - 3) - heaviside(t_per - 5));
x_per = ramp_up + flat_top + ramp_down;

% Original: x(t)
x_periodic = repmat(x_per, 1, 3);
t_periodic = linspace(-5, 10, length(x_periodic)); % Center around original axes

% Transformation: 2*x(2t - 1)
t_transformed = (t_periodic + 1) / 2; 
x_transformed = 2 * x_periodic;

% Original signal x(t)
subplot(1,2,1);
plot(t_periodic, x_periodic);
title('Original Periodic Signal x(t)');
xlabel('t'); 
ylabel('x(t)');
xlim([-5, 10]); 
ylim([-0.5, 4]); 
grid on;

% Transformed signal 2x(2t-1)
subplot(1,2,2);
plot(t_transformed, x_transformed);
title('Transformed Signal 2x(2t-1)');
xlabel('t'); 
ylabel('2x(2t-1)');
xlim([-2, 6]); 
ylim([-0.5, 7]); 
grid on;

% Average power
dt = t_per(2) - t_per(1);
E_period = sum(x_per.^2) * dt;
P_avg = E_period / 5;
fprintf('The average signal power P_x is: %.4f W\n', P_avg);