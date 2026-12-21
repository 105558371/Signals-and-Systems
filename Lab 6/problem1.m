clear; clc; close all;
syms t w

% Define signals
x = 4*(heaviside(t - 3.5) - heaviside(t - 6.5));
y = exp(-2*t)*heaviside(t - 4);

% 1.
a1 = 3; a2 = 4;
Le = a1*x + a2*y;
Left_lin = fourier(Le, w);

X = fourier(x, w);
Y = fourier(y, w);
Right_lin = a1*X + a2*Y;

fprintf('Linearity check: %s\n', char(simplify(Left_lin - Right_lin)))

% 2.
t0 = 2;
xt0 = subs(x, t, t - t0);
Left_tshift = fourier(xt0, w);
Right_tshift = exp(-j*w*t0)*X;

fprintf('Time shifting check for x(t): %s\n', char(simplify(Left_tshift - Right_tshift)))

yt0 = subs(y, t, t - t0);
Left_tshift_y = fourier(yt0, w);
Right_tshift_y = exp(-j*w*t0)*Y;

fprintf('Time shifting check for y(t): %s\n', char(simplify(Left_tshift_y - Right_tshift_y)))

% 3.
w0 = 3;
Le_fshift = exp(j*w0*t)*x;
Left_fshift = fourier(Le_fshift, w);
Right_fshift = subs(X, w, w - w0);

fprintf('Frequency shifting check for x(t): %s\n', char(simplify(Left_fshift - Right_fshift)))

Le_fshift_y = exp(j*w0*t)*y;
Left_fshift_y = fourier(Le_fshift_y, w);
Right_fshift_y = subs(Y, w, w - w0);

fprintf('Frequency shifting check for x(t): %s\n', char(simplify(Left_fshift_y - Right_fshift_y)))