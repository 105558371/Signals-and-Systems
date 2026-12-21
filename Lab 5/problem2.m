clear; clc; close all;

step = 0.01;

% a)

% Define input signal x1(t).
t1 = -2:step:4;

x1 = zeros(size(t1));
x1(t1 >= -2 & t1 <= 1) = 2;
x1(t1 > 1 & t1 <= 4) = -2;

% Define input signal x2(t).
t2 = -2:step:2-step;
x2 = 3*ones(size(t2));

% Define impulse response h1(t).
th1 = 0:step:15;
h1 = 3*exp(-th1/3).*(th1 >= 3);

% Response to x1(t).
y1 = conv(x1,h1)*step;
ty1 = t1(1)+th1(1):step:t1(end)+th1(end);

figure;

subplot(2,1,1);
plot(t1,x1);
grid on;
xlabel('Time (s)');
ylabel('x_1(t)');
title('Input signal x_1(t)');

subplot(2,1,2);
plot(ty1,y1);
grid on;
xlabel('Time (s)');
ylabel('y_1(t)');
title('Response to x_1(t) using h_1(t)');

% Response to x2(t).
y2 = conv(x2,h1)*step;
ty2 = t2(1)+th1(1):step:t2(end)+th1(end);

figure;

subplot(2,1,1);
plot(t2,x2);
grid on;
xlabel('Time (s)');
ylabel('x_2(t)');
title('Input signal x_2(t)');

subplot(2,1,2);
plot(ty2,y2);
grid on;
xlabel('Time (s)');
ylabel('y_2(t)');
title('Response to x_2(t) using h_1(t)');

% b)

% Define impulse response h2(t).
th2 = -2:step:2-step;
h2 = th2.*exp(-2*th2);

% Response to x1(t).
y3 = conv(x1,h2)*step;
ty3 = t1(1)+th2(1):step:t1(end)+th2(end);

figure;

subplot(2,1,1);
plot(th2,h2);
grid on;
xlabel('Time (s)');
ylabel('h_2(t)');
title('Impulse response h_2(t)');

subplot(2,1,2);
plot(ty3,y3);
grid on;
xlabel('Time (s)');
ylabel('y_3(t)');
title('Response to x_1(t) using h_2(t)');

% Response to x2(t).
y4 = conv(x2,h2)*step;
ty4 = t2(1)+th2(1):step:t2(end)+th2(end);

figure;

subplot(2,1,1);
plot(t2,x2);
grid on;
xlabel('Time (s)');
ylabel('x_2(t)');
title('Input signal x_2(t)');

subplot(2,1,2);
plot(ty4,y4);
grid on;
xlabel('Time (s)');
ylabel('y_4(t)');
title('Response to x_2(t) using h_2(t)');