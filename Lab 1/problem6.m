clear; clc; close all;

v_D = -1 : 0.1 : 0.6;         
I_0 = 2e-6;     % Leakage current
q = 1.602e-19;      % Electron charge
k = 1.38e-23;     % Boltzmann's constant 
T_F = [75, 100, 125];
T_K = (T_F - 32) * 5/9 + 273.15;    % Fahrenheit to Kelvin

figure(1);
% Loop through each temperature to calculate current and plot its curve
for i = 1 : length(T_K)
    i_D = I_0 * (exp((q * v_D) / (k * T_K(i))) - 1);
    plot(v_D, i_D); 
    hold on;
end

xlim([-1.1, 0.7]);
axis([-1.1, 0.7, -3e-6, 1.5e-5]);
title('Diode current vs. Applied voltage');
xlabel('Applied voltage v_D (V)');
ylabel('Diode current i_D (A)');
legend('75^{\circ}F', '100^{\circ}F', '125^{\circ}F');
text(-4, 1e-5, 'Semiconductor diode characteristics');
grid on;
hold off;