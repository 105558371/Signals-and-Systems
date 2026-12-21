clear; clc; close all;

t = -3:0.0001:3;
x = zeros(size(t));
x(t >= -2 & t < 0) = 2;
x(t >= 0 & t < 2) = t(t >= 0 & t < 2) - 2;

figure(1);

% a)
subplot(3,1,1);
plot(t, x);
xlim([-3, 3]);
ylim([-3, 3]); 
title('Plot x(t)');
xlabel('t');
ylabel('x(t)');
grid on;

% b)
subplot(3,1,2);
plot(t+3, 2*x);
xlim([0, 6]);
ylim([-5, 5]); 
title('Plot 2x(t - 3)');
xlabel('t');
ylabel('2x(t - 3)');
grid on;

% c)
subplot(3,1,3);
plot(2*(t-1), x);
xlim([-8, 4]);
ylim([-3, 3]); 
title('Plot x(0.5t + 1)');
xlabel('t');
ylabel('x(0.5t + 1)');
grid on;

% d)
syms t
x1 = 2;
x2 = t - 2;
E = int(abs(x1).^2, t, -2, 0) + int(abs(x2)^2, t, 0, 2);
fprintf('Energy of x(t) = %s\n', char(E));
