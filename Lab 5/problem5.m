clear; clc; close all;

syms t

h1 = exp(-3*t);
h2 = t*exp(-2*t);

% Both impulse responses are zero for t < 0.
% Check the absolute integrals over the complete time range.
I1 = int(abs(h1),t,0,inf);
I2 = int(abs(h2),t,0,inf);
I_total = I1 + I2;

disp('BIBO stability');
disp('Integral of |h1(t)|:');
disp(I1);
disp('Integral of |h2(t)|:');
disp(I2);
disp('Integral of |h1(t)+h2(t)| is finite:');
disp(I_total);

% Plot the impulse responses and the overall impulse response.
tt = 0:0.01:5;
h1_plot = exp(-3*tt);
h2_plot = tt.*exp(-2*tt);
h_plot = h1_plot + h2_plot;

figure;
plot(tt,h1_plot,'LineWidth',1.5);
hold on;
plot(tt,h2_plot,'--','LineWidth',1.5);
plot(tt,h_plot,'k','LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Parallel system impulse responses');
legend('h_1(t)','h_2(t)','h(t)');