%% System 1 simulation
clc; 
clear all; 
close all;

%% Model Parameters (x1 = y, x2 = y')
A = [0 1; -35 -61];
B = [0; 1];
C = [1 0];
D = 0;

%% Simulation Setup
Ts = 0.001;      % Sample time [s]
Tend = 10;       % Simulation end time [s]
x0 = [1; 0];     % y(0) = 1, y'(0) = 0
sim('Sys1_model')

%% Plotting Routine
figure(1)

subplot(2,1,1)
plot(Time,u,'LineWidth',2)
grid on
xlabel('Time [s]'); ylabel('u')
title('System 1: Input')

subplot(2,1,2)
plot(Time,y,'LineWidth',2)
grid on
xlabel('Time [s]'); ylabel('y')
title('System 1: Output')