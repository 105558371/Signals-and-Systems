clear; clc; close all;

% For S1, the absolute sum is a geometric series:
% sum from n=0 to infinity of 0.9^n = 1/(1-0.9) = 10.
sum_h1 = 1/(1-0.9);

% For S2, the impulse response has only three nonzero samples.
h2 = [0.1 -0.5 1];
sum_h2 = sum(abs(h2));

disp('BIBO stability');
disp('Absolute sum of h1[n]:');
disp(sum_h1);
disp('Absolute sum of h2[n]:');
disp(sum_h2);

% Plot the impulse responses.
n = 0:20;
h1 = 0.9.^n;

figure;
subplot(2,1,1);
stem(n,h1,'filled');
grid on;
xlabel('n');
ylabel('h_1[n]');
title('System S1 impulse response');

subplot(2,1,2);
stem(0:2,h2,'filled');
grid on;
xlabel('n');
ylabel('h_2[n]');
title('System S2 impulse response');