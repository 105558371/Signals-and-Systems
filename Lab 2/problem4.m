clear; clc; close all;

R = 1000;                  % 1 kOhm
C = 1000e-6;               % 1000 uF
t0_vals = [1, 3, 5, 10];
t = linspace(0, 15, 2000); % Time vector 0-15s

% a)
tau_a = R*C; 

figure(1);

for i = 1:length(t0_vals)
    t0 = t0_vals(i);

    % Initialize vectors
    vc_a = zeros(size(t));
    ic_a = zeros(size(t));

    % 0 <= t < t0 (charge to 5V)
    idx1 = (t >= 0) & (t < t0);
    vc_a(idx1) = 5*(1 - exp(-t(idx1)/tau_a));
    ic_a(idx1) = (5/R)*exp(-t(idx1)/tau_a);

    % t >= t0 (discharge to 0V)
    vc_t0_a = 5*(1 - exp(-t0/tau_a)); 
    idx2 = (t >= t0);
    vc_a(idx2) = vc_t0_a*exp(-(t(idx2) - t0)/tau_a);
    ic_a(idx2) = -(vc_t0_a/R)*exp(-(t(idx2) - t0)/tau_a);

    subplot(2, 1, 1);
    plot(t, vc_a);
    hold on;
    title('a) Capacitor voltage v_c(t)');
    xlabel('s'); 
    ylabel('V');
    grid on;

    subplot(2, 1, 2);
    plot(t, ic_a * 1000);
    hold on;
    title('a) Capacitor current i_c(t)');
    xlabel('s'); 
    ylabel('mA');
    grid on;
end

subplot(2,1,1); 
legend(arrayfun(@(x) sprintf('t_0 = %d s', x), t0_vals, 'UniformOutput', false));
subplot(2,1,2); 
legend(arrayfun(@(x) sprintf('t_0 = %d s', x), t0_vals, 'UniformOutput', false));

% b)
R1 = 1000;                  % 1 kOhm
V_th_max = 5*(R1/(R + R1)); % 2.5 V max
R_th = (R*R1)/(R + R1);     % 500 Ohms
tau_b = R_th*C;             % Time constant = 0.5s

figure(2);

for i = 1:length(t0_vals)
    t0 = t0_vals(i);

    % Initialize vectors
    vc_b = zeros(size(t));
    ic_b = zeros(size(t));

    % 0 <= t < t0 (charge V_th_max)
    idx1 = (t >= 0) & (t < t0);
    vc_b(idx1) = V_th_max*(1 - exp(-t(idx1)/tau_b));
    ic_b(idx1) = C*(V_th_max/tau_b)*exp(-t(idx1)/tau_b);

    % t >= t0 (discharge to 0V)
    vc_t0_b = V_th_max*(1 - exp(-t0/tau_b));
    idx2 = (t >= t0);
    vc_b(idx2) = vc_t0_b*exp(-(t(idx2) - t0)/tau_b);
    ic_b(idx2) = C*(-vc_t0_b/tau_b)*exp(-(t(idx2) - t0)/tau_b);

    subplot(2, 1, 1);
    plot(t, vc_b); 
    hold on;
    title('b) Capacitor voltage v_c(t)');
    xlabel('s'); 
    ylabel('V');
    grid on;

    subplot(2, 1, 2);
    plot(t, ic_b*1000); 
    hold on; 
    title('b) Capacitor current i_c(t)');
    xlabel('s'); 
    ylabel('mA');
    grid on;
end

subplot(2,1,1); 
legend(arrayfun(@(x) sprintf('t_0 = %d s', x), t0_vals, 'UniformOutput', false));
subplot(2,1,2); 
legend(arrayfun(@(x) sprintf('t_0 = %d s', x), t0_vals, 'UniformOutput', false));
