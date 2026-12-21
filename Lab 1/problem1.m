clear; clc; close all;

x = linspace(0, 2*pi, 500);
fx = x.*exp(-x);
yx = 2.^cos(x);

figure(1)
plot(x, fx , 'b', x , yx, 'r')
title('f(x) = xe^{-x} and y(x) = 2^{cos(x)} on [0; 2\pi]');
xlabel('x');
ylabel('f(x), y(x)');
legend('f(x) = xe^{-x}', 'y(x) = 2^{cos(x)}');
grid on;

figure(2);
% Top subplot: f(x)
subplot(2, 1, 1); 
plot(x, fx, 'b');
title('Figure 1: f(x) = xe^{-x} on [0; 2\pi]');
xlabel('x');
ylabel('f(x)');
grid on;
% Bottom subplot: y(x)
subplot(2, 1, 2); 
plot(x, yx, 'r');
title('Figure 2: y(x) = 2^{cos(x)} on [0; 2\pi]');
xlabel('x');
ylabel('y(x)');
grid on;