%% readtable_workflow.m — Excel/CSV lab data to report figure
% THE MATLAB MENTOR · Lab Workflows
% The full bridge: import -> inspect -> clean -> stats -> figure -> export.
% Practice data: sample_lab_data.csv (30 rows, deliberate missing values
% and one salinity typo: 350 instead of 35.0).

%% 1. Import
clc; clear all; close all;
T = readtable('sample_lab_data.csv');
head(T)                 % first rows: check headers and types look right
summary(T)              % per-variable stats + missing counts

%% 2. Clean — deliberately, not silently
% Missing values: find them, decide, document.
missingRows = any(ismissing(T), 2);
fprintf('Rows with missing values: %d\n', sum(missingRows));
Tclean = rmmissing(T);  % drop incomplete rows for this analysis

% Range check: catch typos before they poison your mean.
fprintf('Salinity range: %.1f to %.1f ppt\n', ...
    min(Tclean.Salinity_ppt), max(Tclean.Salinity_ppt));
% 350 ppt is not ocean water. Flag and remove impossible values:
Tclean(Tclean.Salinity_ppt > 45, :) = [];

%% 3. Analyze
% Group means (e.g., by station) and a simple linear fit.
groupMeans = groupsummary(Tclean, 'Station', 'mean', ...
    {'Temperature_C', 'Salinity_ppt', 'DissolvedOxygen_mgL'});
disp(groupMeans)

mdl = fitlm(Tclean, 'DissolvedOxygen_mgL ~ Temperature_C');
disp(mdl)               % slope, p-value, R^2 — report these, not just the line

%% 4. Figure that belongs in a report
figure('Color', 'w');
scatter(Tclean.Temperature_C, Tclean.DissolvedOxygen_mgL, 60, 'filled');
hold on;
xfit = linspace(min(Tclean.Temperature_C), max(Tclean.Temperature_C), 100);
plot(xfit, predict(mdl, xfit'), 'LineWidth', 1.5);
hold off;
xlabel('Temperature (°C)');
ylabel('Dissolved oxygen (mg/L)');
title('Dissolved Oxygen vs Temperature');
legend('Samples', 'Linear fit', 'Location', 'best');
grid on;

%% 5. Export at print quality
exportgraphics(gcf, 'do_vs_temperature.png', 'Resolution', 300);
fprintf('Saved do_vs_temperature.png at 300 dpi\n');
