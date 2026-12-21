clear; clc; close all;

% a)
t2 = -5:0.0001:5;
g1 = t2 .* exp(-2*t2);        % g(t)
g1_neg = -t2 .* exp(-2*-t2);  % g(-t)
ge1 = (g1 + g1_neg)/2;        % g_e(t)
go1 = (g1 - g1_neg)/2;        % g_o(t)

figure(1);

subplot(3,1,1); 
plot(t2, g1); 
title('g_1(t) = t e^{-2t}');
xlabel('t');
ylabel('g_1(t)');
grid on;

subplot(3,1,2); 
plot(t2, ge1); 
title('Even part of g_1(t)'); 
xlabel('t');
ylabel('g_1(t)');
grid on;

subplot(3,1,3); 
plot(t2, go1); 
title('Odd part of g_1(t)'); 
xlabel('t');
ylabel('g_1(t)');
grid on;

% b)
t2 = -2:0.0001:2;
g2 = t2.^2 - 4;         % g(t)
g2_neg = -t2.^2 - 4;    % g(-t)
ge2 = (g2 + g2_neg)/2;  % g_e(t)
go2 = (g2 - g2_neg)/2;  % g_o(t)

figure(2);

subplot(3,1,1); 
plot(t2, g2); 
title('g_2(t) = t^2 - 4'); 
xlabel('t');
ylabel('g_2(t)');
grid on;

subplot(3,1,2); 
plot(t2, ge2); 
title('Even part of g_2(t)'); 
xlabel('t');
ylabel('g_2(t)');
grid on;

subplot(3,1,3); 
plot(t2, go2); 
title('Odd part of g_2(t)'); 
xlabel('t');
ylabel('g_2(t)');
grid on;