%% System 2 simulation
clc; 
clear all; 
close all;

%% Model Parameters
num = conv([1 73],[1 43]);   % (s+73)(s+43)
den = [1 2 3 104];           % s^3 + 2s^2 + 3s + 104

%% Simulation Setup
Ts = 0.001;      % Sample time [s]
Tend = 10;       % Simulation end time [s]
sim('Sys2_model')

%% Plotting Routine
figure(1)

subplot(2,1,1)
plot(Time,u,'LineWidth',2)
grid on
xlabel('Time [s]'); ylabel('u')
title('System 2: Input (Unit Step)')

subplot(2,1,2)
plot(Time,y,'LineWidth',2)
grid on
xlabel('Time [s]'); ylabel('y')
title('System 2: Output')