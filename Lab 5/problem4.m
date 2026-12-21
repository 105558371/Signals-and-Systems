clear; clc; close all;

step = 0.01;

tx = 0:step:4;
x = zeros(size(tx));
x(tx >= 0 & tx <= 2) = tx(tx >= 0 & tx <= 2);
x(tx > 2 & tx <= 4) = 4 - tx(tx > 2 & tx <= 4);

th = 0:step:12;
h = th.*exp(-th);

% Compute the system response.
y = conv(x,h)*step;
ty = tx(1) + th(1):step:tx(end) + th(end);

figure;
subplot(3,1,1);
plot(tx,x,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('x(t)');
title('Input signal');

subplot(3,1,2);
plot(th,h,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('h(t)');
title('Impulse response');

subplot(3,1,3);
plot(ty,y,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('y(t)');
title('System response');