%% report_ready_plot.m — a figure that belongs in your lab report
% THE MATLAB MENTOR · Report-Ready Plotting
% Error bars, labels with units, legend, and a 300-dpi export.
% Replace the sample data with yours; keep the structure.

%% Sample data: mean measurement at 5 settings, 4 repeats each
clc; clear all; close all;
rng(7);
settings = [10 20 30 40 50];                 % e.g., temperature (°C)
repeats  = 2.1 + 0.05*settings + 0.15*randn(4, 5);
means    = mean(repeats);
sems     = std(repeats) ./ sqrt(size(repeats, 1));  % standard error

%% Plot
figure('Color', 'w');
errorbar(settings, means, sems, 'o-', 'LineWidth', 1.5, ...
    'MarkerFaceColor', 'auto', 'CapSize', 8);
xlabel('Temperature (°C)');
ylabel('Reaction rate (mmol/L/min)');
title('Reaction Rate vs Temperature (mean ± SEM, n = 4)');
grid on;
% Report checklist:
% [x] axis labels WITH units   [x] error bars defined in title/caption
% [x] sample size stated       [x] no chart junk, white background

%% Export at print quality (300 dpi, tight crop)
exportgraphics(gcf, 'report_figure.png', 'Resolution', 300);
fprintf('Saved report_figure.png\n');
% Tip: 'ContentType','vector' with a .pdf extension for LaTeX reports.
