clear; clc; close all;

n_h = -3:4;
h = 2*n_h.^2;

n1 = 5:15;
x1 = 3*ones(size(n1));

% Discrete-time unit-step sequence difference:
% x2[n] = 1 for -2 <= n <= 1, and 0 otherwise.
n2 = -2:1;
x2 = ones(size(n2));

% Plot h[n] and x1[n].
figure;
subplot(2,1,1);
stem(n_h,h,'filled');
grid on;
xlabel('n');
ylabel('h[n]');
title('Impulse response h[n]');

subplot(2,1,2);
stem(n1,x1,'filled');
grid on;
xlabel('n');
ylabel('x_1[n]');
title('Input x_1[n]');

% Convolution of x1[n] and h[n].
y1 = conv(x1,h);
ny1 = n1(1) + n_h(1):n1(end) + n_h(end);

figure;
stem(ny1,y1,'filled');
grid on;
xlabel('n');
ylabel('y_1[n]');
title('Response to x_1[n]');

% Plot x2[n].
figure;
stem(n2,x2,'filled');
grid on;
xlabel('n');
ylabel('x_2[n]');
title('Input x_2[n]');

% Convolution of x2[n] and h[n].
y2 = conv(x2,h);
ny2 = n2(1) + n_h(1):n2(end) + n_h(end);

figure;
stem(ny2,y2,'filled');
grid on;
xlabel('n');
ylabel('y_2[n]');
title('Response to x_2[n]');
