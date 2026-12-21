clc; clear; clf; close all;
syms t s Y

% 4.1  y'' + y' + y = cos(2*pi*t), y(0)=1, y'(0)=-1
X  = laplace(cos(2*pi*t),s);
y0 = 1;  yd0 = -1;
Y1 = s*Y - y0;  Y2 = s*Y1 - yd0;
G  = Y2 + Y1 + Y - X;
Y  = solve(G,Y);
y41 = ilaplace(Y,t)
figure; 
ezplot(y41,[0 10]); 
title('Problem 4.1')

% 4.2  y'' - y = 2u(t), y(0)=1, y'(0)=-1
syms Y
X  = laplace(2*heaviside(t),s);
y0 = 1;  yd0 = -1;
Y1 = s*Y - y0;  Y2 = s*Y1 - yd0;
G  = Y2 - Y - X;
Y  = solve(G,Y);
y42 = ilaplace(Y,t)
figure; 
ezplot(y42,[0 10]); 
title('Problem 4.2')

% 4.3  2y'' + 3y' + y = x(t), y(0)=2, y'(0)=4
%      x(t) = -1 (0<t<1), 1 (t>=1)  ->  x = -u(t) + 2u(t-1)
syms Y
x  = -heaviside(t) + 2*heaviside(t-1);
X  = laplace(x,s);
y0 = 2;  yd0 = 4;
Y1 = s*Y - y0;  Y2 = s*Y1 - yd0;
G  = 2*Y2 + 3*Y1 + Y - X;
Y  = solve(G,Y);
y43 = ilaplace(Y,t)
figure; 
ezplot(y43,[0 10]); 
title('Problem 4.3')