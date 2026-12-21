clc; clear; clf; close all;
syms s t

% a)
disp('Question a:')
num_a = [1 -1 2];
den_a = [1 -2 -5 6];
[R1, P1, K1] = residue(num_a, den_a);
X1 = R1(1)/(s - P1(1)) + R1(2)/(s - P1(2)) + R1(3)/(s - P1(3));
pretty(X1)
x1_t = ilaplace(X1, t);

% b)
disp('Question b:')
num_b = [1 -2 -5 6];
den_b = [1 -1 2];
[R2, P2, K2] = residue(num_b, den_b);
X2 = R2(1)/(s - P2(1)) + R2(2)/(s - P2(2)) + K2(1)*s + K2(2);
pretty(X2)
x2_t = ilaplace(X2, t);

% c)
disp('Question c:')
num_c = [1 -4 3];
den_c = [1 7 18 20 8];
[R3, P3, K3] = residue(num_c, den_c);
X3 = R3(1)/(s - P3(1)) + R3(2)/(s - P3(2)) + R3(3)/(s - P3(3)) + R3(4)/(s - P3(4));
pretty(X3)
x3_t = ilaplace(X3, t);

% d)
disp('Question d:')
num_d = [1 7 18 20 8];
den_d = [1 -4 3];
[R4, P4, K4] = residue(num_d, den_d);
X4 = R4(1)/(s - P4(1)) + R4(2)/(s - P4(2)) + K4(1)*s^2 + K4(2)*s + K4(3);
pretty(X4)
x4_t = ilaplace(X4, t);