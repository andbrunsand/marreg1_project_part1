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

simulationNum = 1; % choose 1-4
sim2 = 0; %for switch case in simulink

switch simulationNum
    case 1
        V_c = 0.5;
        psi_c = deg2rad(90); %flows towards N/E
        V_wind = 10;
        psi_w = deg2rad(180);
    case 2
        V_c = 0.5;
        psi_c = deg2rad(90); %flows towards N/E
        V_wind = 0;
        psi_w = 0;
        sim2 = 1;
    case 3
        V_c = 0;
        psi_c = 0;
        V_wind = 0;
        psi_w = 0;
    case 4
        V_c = 0;
        psi_c = 0;
        V_wind = 0;
        psi_w = 0;
end


% Current (North - East)
mu1 = 0.00001; w1 = 0.00000005;
mu2 = 0.000001; w2 = 0.0000005;

% Wind
Ubar_10 = 10;
kappa_wind = 0.003;
z0 = 10*exp(-2/(5*sqrt(kappa_wind)));
z = 3; %unsure about this param
Ubar = Ubar_10 * (5/2) * sqrt(kappa_wind) * log(z/z0);
mu3 = 0.001; w3 = 0.001;
mu4 = 0.001; w4 = 0.0001;