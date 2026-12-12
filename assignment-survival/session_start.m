%% session_start.m — start every MATLAB session clean
% THE MATLAB MENTOR · Assignment Survival
% Half of "MATLAB gives weird results" is stale state from the last run:
% yesterday's variables, yesterday's figures. Three commands fix it.
% Put them at the top of every script.

clc;        % clear the Command Window (readable output)
clear all;  % wipe workspace variables (no ghost values)
close all;  % close figures (no plotting onto last run's axes)

%% Then set your parameters in one visible place
rng(42);            % reproducible random numbers while developing
format compact;     % less whitespace in output
