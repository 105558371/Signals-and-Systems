clc; clear; clf; close all;
syms s t

% a)
disp('Question a:')
R = [3 2];  P = [-4 1];  K = [];
[n,d] = residue(R,P,K)
Xa = poly2sym(n,s)/poly2sym(d,s)
xa = ilaplace(Xa,t)

% b)
disp('Question b:')
R = [1 2 3];  P = [1 1 1];  K = [];
[n,d] = residue(R,P,K)
Xb = poly2sym(n,s)/poly2sym(d,s)
xb = ilaplace(Xb,t)

% c)
disp('Question c:')
R = [3 2];  P = [-4 1];  K = [1 2 6];
[n,d] = residue(R,P,K)
Xc = poly2sym(n,s)/poly2sym(d,s)
xc = ilaplace(Xc,t)