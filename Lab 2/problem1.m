clear; clc; close all;

t = sym('t');

figure(1);

% a)
x_a = (4/pi)*(sin(pi*t));
dx_a = diff(x_a);

subplot(2, 3, 1); 
fplot(x_a, [0, 4]);
title('a) $x = \frac{4}{\pi} \sin(\pi t)$', 'Interpreter', 'latex');
xlabel('t');
ylabel('x(t)');
grid on;

subplot(2, 3, 4); 
fplot(dx_a, [0, 4]);
title('a) $x = 4cos(\pi t)$', 'Interpreter', 'latex');
xlabel('t');
ylabel('dx/dt');
grid on;

% b)
x_b = sin(pi*t)/(pi*t);
dx_b = diff(x_b, t);

subplot(2, 3, 2);
fplot(x_b, [-4, 4]);
title('b) $x(t) = \frac{\sin(\pi t)}{\pi t}$', 'Interpreter', 'latex');
xlabel('t'); 
ylabel('x(t)');
grid on;

subplot(2, 3, 5);
fplot(dx_b, [-4, 4]);
title('b) $\frac{dx}{dt} = \frac{\pi t\cos(\pi t) - \sin(\pi t)}{\pi t^2}$', 'Interpreter', 'latex');
xlabel('t'); 
ylabel('dx/dt');
grid on;

% c)
x_c = sin(pi*t) * (heaviside(t) - heaviside(t-4));
int_c = int(x_c, -inf, t);

subplot(2, 3, 3);
fplot(x_c, [0, 4]);
title('c) $x(t) = \sin(\pi t)$', 'Interpreter', 'latex');
xlabel('t'); 
ylabel('x(t)');
grid on;

subplot(2, 3, 6);
fplot(int_c, [0, 4]);
grid on;
title('c) $\int_{-\infty}^{t} x(\tau)d\tau = \frac{1}{\pi}(\cos(\pi t))$', 'Interpreter', 'latex');
xlabel('t'); 
ylabel('x(t)');
grid on;