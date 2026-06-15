clc
clear all
T=[2 -1 -1; -1 2 -1; -1 -1 2];
fp=1000;
Vdc=300
Pn   = 10e3;
Vsn  = 200;
Isn  = 22.5;
f_nom = 50;

p  = 1;
Rs = 0.69;

Ld  = 41.5e-3;
Lq  = 29.8e-3;
Lmd = 28.9e-3;

Vf = 60;
Rf = 1;
Lf = 45e-3;
if0 = 60;

J  = 0.095;
fr = 0.0016;

Vdc = 600;