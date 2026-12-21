clc; clear; clf; close all;
syms t s Y

x  = exp(0.1*t)*(heaviside(t)-heaviside(t-1)) + 1.1*heaviside(t-1);
X  = laplace(x,s);
y0 = 0;  yd0 = -1;
Y1 = s*Y - y0;
Y2 = s*Y1 - yd0;
G  = 2*Y2 - Y1 - X;
Y  = solve(G,Y);
y  = ilaplace(Y,t)
ezplot(y,[0 10]); 
title('Problem 3: y(t)');