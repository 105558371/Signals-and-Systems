clc; clear; clf; close all;

syms t s

R = 10;
L = 1;
C = 2;

Z = R + s*L + 1/(s*C);

% a) v(t) = 3*cos(2*pi*t)*u(t - 2)
va = 3*cos(2*pi*t)*heaviside(t - 2);
Va = laplace(va, s);
Ia = Va / Z;

VRa = vpa(ilaplace(R * Ia, t), 4)
VLa = vpa(ilaplace(s * L * Ia, t), 4)
VCa = vpa(ilaplace((1/(s*C)) * Ia, t), 4)

% b) v(t) = 3*exp(-2*t)*u(t)
vb = 3*exp(-2*t)*heaviside(t);
Vb = laplace(vb, s);
Ib = Vb / Z;

VRb = vpa(ilaplace(R * Ib, t), 4)
VLb = vpa(ilaplace(s * L * Ib, t), 4)
VCb = vpa(ilaplace((1/(s*C)) * Ib, t), 4)