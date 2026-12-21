clear; clc; close all;

syms T real
figure(1);

% a) x1(t) = (2t^2+3)rect((t-5)/6)
t = -2:.01:12;
x = (2*t.^2+3).*((t>=2)&(t<=8));

subplot(2,2,1);
plot(t, x);
title('x_1(t) = (2t^2+3)rect((t-5)/6)');
xlabel('t');
ylabel('x_1(t)');
grid on;

syms t real
x1 = 2*t^2+3;
E1 = int(x1^2, t, 2, 8);
P1 = limit((1/(2*T))*E1, T, inf);
fprintf('a)\n')
fprintf('Energy: %s\n', char(E1));
fprintf('Power: %s\n', char(P1));

% b) Periodic, T0 = 20, x2(t) = 3e^{-t} - 2, -10 <= t <= 10
t = -10:.1:9.9;
x = 3*exp(-t)-2;
xp = repmat(x, 1, 3);
tp = -30:.1:29.9;

subplot(2,2,2);
plot(tp, xp);
title('x_2(t) = 3e^{-t} - 2,  -10 <= t <= 10,  T_0 = 20');
xlabel('t');
ylabel('x_2(t)');
grid on;

syms t real
x2 = 3*exp(-t)-2;
T0 = 20;
P2 = (1/T0)*int(x2^2, t, -10, 10);
fprintf('b)\n')
fprintf('Energy: Inf\n');
fprintf('Power: %.4e\n', double(P2));

% c) x3(t) = (u(t) - u(t-4))sin(4*pi*t)
t = -2:.001:6;
x = ((t>=0)&(t<4)).*sin(4*pi*t);

subplot(2,2,3);
plot(t, x);
title('x_3(t) = (u(t) - u(t-4))sin(4\pi t)');
xlabel('t');
ylabel('x_3(t)');
grid on;

syms t real
x3 = sin(4*pi*t);
E3 = int(x3^2, t, 0, 4);
P3 = limit((1/(2*T))*E3, T, inf);
fprintf('c)\n')
fprintf('Energy: %s\n', char(E3));
fprintf('Power: %s\n', char(P3));

% d) x4(t) = 3rect(t)sin^2(4 pi t + pi/3)
t = -2:.001:2;
x = 3*((t>=-0.5)&(t<=0.5)).*sin(4*pi*t+pi/3).^2;

subplot(2,2,4);
plot(t, x);
title('x_4(t) = 3rect(t)sin^2(4\pi t + \pi/3)');
xlabel('t');
ylabel('x_4(t)');
grid on;

syms t real
x4 = 3*sin(4*pi*t+pi/3)^2;
E4 = int(x4^2, t, -1/2, 1/2);
P4 = limit((1/(2*T))*E4, T, inf);
fprintf('d)\n')
fprintf('Energy: %s\n', char(E4));
fprintf('Power: %s\n', char(P4));