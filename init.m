%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% init()                                                                  %
%                                                                         %              
% Set initial parameters for part1.slx and part2.slx                      %
%                                                                         %
% Created:      2018.07.12	Jon Bjørnø                                    %
%                                                                         %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear all;

load('thrusters_sup.mat');
load('supply.mat');
load('supplyABC.mat');
init_wind;

% Initial position x, y, z, phi, theta, psi
eta0 = [0,0,0,0,0,0]';
% Initial velocity u, v, w, p, q, r
nu0 = [0,0,0,0,0,0]';

% params for sim1
V_c = 0.5;
psi_c = deg2rad(90); %flows towards N/E
psi_w = deg2rad(180);
V_wind = 10;

% Current (North - East)
mu1 = 0.00001; w1 = 0.00000005;
mu2 = 0.000001; w2 = 0.0000005;

% Wind
% mean wind velocity
Ubar_10 = 10;
kappa_wind = 0.003;
z0 = 10*exp(-2/(5*sqrt(kappa_wind)));
z = 3; %unsure about this param
Ubar = Ubar_10 * (5/2) * sqrt(kappa_wind) * log(z/z0);
mu3 = 0.001; w3 = 0.001;
mu4 = 0.001; w4 = 0.0001;

% gust
kappa_gust = 0.003;
L = 1800;
Fs = 50;
Nf = 400;
T = 300;
fmax = 2;

S = @(f) (4 * kappa_gust * L * Ubar_10) ./ (2 + (L.*f./Ubar_10).^2).^(5/6);

f = linspace(0, fmax, Nf+1);
f = f(2:end);                    
df = f(2)-f(1);    

rng(1);
phi = 2*pi*rand(Nf,1);
t  = (0:1/Fs:T).';

A = sqrt(2 * S(f) * df);
C = 2*pi*(t * f) + phi.';
%U_gust = sum(A.' .* cos(C), 2);
U_gust = sum(A .* cos(C), 2);