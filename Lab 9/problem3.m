clear all; close all; clc;

syms n z

x = (3/5)^n * heaviside(n);
X = ztrans(x, z);
X = simplify(X);

% (a) Right shift of a causal signal: Z{x[n-2]u[n-2]} = z^(-2) * X(z) (Eq. 10.7)
m = 2;
x_right = (3/5)^(n - m) * heaviside(n - m);
Left_a = ztrans(x_right, z);
Left_a = simplify(Left_a);

Right_a = (z^(-m)) * X;
Right_a = simplify(Right_a);
disp('Part (a) Right shift Left vs Right:');
disp([Left_a, Right_a])

% (b) Left shift: Z{x[n+1]} = z*X(z) - x[0]*z (Eq. 10.11)
x0 = (3/5)^0;
xn1 = (3/5)^(n + 1);
Left_b = ztrans(xn1, z);
Left_b = simplify(Left_b);

x_unilateral = (3/5)^n;
X_uni = ztrans(x_unilateral, z);
Right_b = z * X_uni - x0 * z;
Right_b = simplify(Right_b);
disp('Part (b) Left shift Left vs Right:');
disp([Left_b, Right_b])

% (c) Differentiation in the z-domain: Z{n * x[n]} = -z * dX(z)/dz (Eq. 10.18)
Left_c = ztrans(n * x_unilateral, z);
Left_c = simplify(Left_c);

d = diff(X_uni, z);
Right_c = -z * d;
Right_c = simplify(Right_c);
disp('Part (c) Differentiation Left vs Right:');
disp([Left_c, Right_c])
