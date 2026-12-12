%% lab_report_template.m — sectioned skeleton for lab analysis
% THE MATLAB MENTOR · Templates
% Copy this file, rename it, fill each section. Run with Ctrl+Enter
% section by section while developing; Run All for the final pass.

%% 0. Setup
clc; clear all; close all;
rng(42);

%% 1. Import
% T = readtable('your_data.csv');
% head(T); summary(T);

%% 2. Clean
% - missing values: ismissing / rmmissing / fillmissing (decide + document)
% - range checks: min/max per column catches typos
% - units: convert once, here, and note it in a comment

%% 3. Analyze
% - groupsummary for group means
% - fitlm for linear models (report slope, p, R^2)
% - anova1 / ttest2 for group comparisons (check assumptions)

%% 4. Figure
% figure('Color','w'); plot(...);
% xlabel('... (units)'); ylabel('... (units)'); title('...');
% legend(...); grid on;

%% 5. Export
% exportgraphics(gcf, 'figure1.png', 'Resolution', 300);
% writetable(resultsTable, 'results.csv');

%% 6. Conclusions (write them here, in comments, while it's fresh)
% - What did the data say? Effect size + uncertainty, not just p < 0.05.
% - What would you do differently next lab?
