clear; clc; close all;

t = linspace(-5, 6, 1000);

% x(t)
xt = zeros(size(t));
xt(t >= -5 & t <= 1) = 2 * t(t >= -5 & t <= 1).^2;
xt(t > 1 & t < 3) = 1 + t(t > 1 & t < 3);
xt(t >= 3 & t <= 5) = 3 * t(t >= 3 & t <= 5) - 6;

% y(t) = x(t - 1)
ty = t - 1;
yt = zeros(size(t));
yt(ty >= -5 & ty <= 1) = 2 * ty(ty >= -5 & ty <= 1).^2;
yt(ty > 1 & ty < 3) = 1 + ty(ty > 1 & ty < 3);
yt(ty >= 3 & ty <= 5) = 3 * ty(ty >= 3 & ty <= 5) - 6;

n = -3 : 7; 

% x(n)
xn = zeros(size(n));
xn(n < 2) = n(n < 2);
xn(n >= 2 & n < 4) = 2 * n(n >= 2 & n < 4).^2 - 4;
xn(n >= 4) = 4 - n(n >= 4);

% y(n) = x(n + 1)
ny = n + 1;
yn = zeros(size(n));
yn(ny < 2) = ny(ny < 2);
yn(ny >= 2 & ny < 4) = 2 * ny(ny >= 2 & ny < 4).^2 - 4;
yn(ny >= 4) = 4 - ny(ny >= 4);

figure(1);

% Left plot: x(t) and y(t)
subplot(1, 2, 1);
plot(t, xt, 'b', t, yt, 'r');
xlim([-6, 7]);
ylim([-5, 55]);
axis([-6, 7, -5, 55]);
title('Continuous Signals: x(t) and y(t)');
xlabel('t');
ylabel('x(t), y(t)');
legend('x(t)', 'y(t) = x(t-1)');
text(-3, 48, 'Shifted right by 1 unit (delay)');
grid on;

% Right plot: x(n) and y(n)
subplot(1, 2, 2);
stem(n, xn, 'b', 'filled'); 
hold on;
stem(n, yn, 'r', 'filled'); 
hold off;
xlim([-4, 8]);
ylim([-15, 30]);
axis([-4, 8, -15, 30]);
title('Discrete Signals: x(n) and y(n)');
xlabel('n');
ylabel('x(n), y(n)');
legend('x(n)', 'y(n) = x(n+1)');
text(-2, 22, 'Shifted left by 1 unit (advance)');
grid on;