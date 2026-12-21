clear; clc; close all;

step = 0.01;

% a)
tau = -2:step:5;

% Define the input signal x(tau).
x = zeros(size(tau));
x(tau >= -1 & tau <= 0.5) = 0.6;
x(tau > 0.5 & tau <= 3) = 0.3;

% Select time instants representing different overlap stages.
t_stage = [-2 -0.5 1 4 6];

figure(1);

for k = 1:length(t_stage)

    t = t_stage(k);

    % Define the flipped and shifted impulse response h(t-tau).
    h_shift = zeros(size(tau));
    index = (t-tau) >= 0;
    h_shift(index) = exp(-(t-tau(index)));

    subplot(3,2,k);

    plot(tau,x,'k','LineWidth',1.5);
    hold on;
    plot(tau,h_shift,'r--','LineWidth',1.5);

    grid on;
    xlabel('\tau');
    ylabel('Amplitude');
    title(['Convolution at t = ',num2str(t)]);
    legend('x(\tau)','h(t-\tau)');

end

% b)
% Define the input signal x(t).
tx = -1:step:3;

x = zeros(size(tx));
x(tx >= -1 & tx <= 0.5) = 0.6;
x(tx > 0.5 & tx <= 3) = 0.3;

% Define the impulse response h(t).
th = 0:step:12;
h = exp(-th);

% Compute the convolution.
y = conv(x,h)*step;

% Define the time vector for the output.
ty = tx(1) + th(1):step:tx(end) + th(end);

% Plot the system response.
figure(2);
plot(ty,y,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('y(t)');
title('Problem 1(b): System response using convolution');