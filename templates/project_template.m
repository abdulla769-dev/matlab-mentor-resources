%% project_template.m — general MATLAB project skeleton
% THE MATLAB MENTOR · Templates
% Parameters up top, functions at the bottom, sections throughout.
% Future-you (and your grader) will thank present-you.

%% Parameters (every magic number lives here, named)
clc; clear all; close all;
rng(42);
params.dt       = 0.01;    % time step (s)
params.duration = 10;      % simulation length (s)
params.g        = 9.81;    % gravity (m/s^2)

%% Main
t = 0:params.dt:params.duration;
y = simulate(t, params);

figure('Color', 'w');
plot(t, y, 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('Response');
title('Project Simulation');
grid on;

%% Local functions (keep main script readable)
function y = simulate(t, p)
    % Replace with your model. One job per function, comment the physics.
    y = exp(-0.3*t) .* cos(2*pi*0.5*t);
end
