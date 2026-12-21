clear; clc; close all;

%% NORMAL DISTRIBUTION
% a)
mu = 5;
var_target = 3;
sigma = sqrt(var_target);
v_normal = mu + sigma * randn(1, 5000);

% b)
figure(1);
histogram(v_normal, 40);
title('Normally distributed random samples');
xlabel('Sample value');
ylabel('Frequency');
grid on;

% c)
mean_normal = mean(v_normal);
var_normal = var(v_normal);
fprintf('--- Normal distribution sample ---\n');
fprintf('Calculated mean: %.4f\n', mean_normal, mu);
fprintf('Calculated variance: %.4f\n\n', var_normal, var_target);

%% UNIFORM DISTRIBUTION
% d)
lower = 1;
upper = 10;
v_uniform = lower + (upper - lower) * rand(1, 5000);

% e)
figure(2);
histogram(v_uniform, 20);
title('Uniformly distributed random samples [1, 10]');
xlabel('Sample value');
ylabel('Frequency');
grid on;

% f)
mean_uniform = mean(v_uniform);
var_uniform = var(v_uniform);
fprintf('--- Uniform distribution sample ---\n');
fprintf('Calculated mean: %.4f\n', mean_uniform);
fprintf('Calculated variance: %.4f\n', var_uniform);