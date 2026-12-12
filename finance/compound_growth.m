%% compound_growth.m — what $1,000 + $500/year becomes
% THE MATLAB MENTOR · MATLAB for Finance
% Education about modeling, not financial advice. Assumptions are stated
% in the code and on the plot — change them and watch the answer move.

%% Assumptions (edit these)
clc; clear all; close all;
initial     = 1000;   % starting amount ($)
yearlyAdd   = 500;    % added at the end of each year ($)
annualRate  = 0.07;   % assumed average annual return (7%)
years       = 30;

%% Simulate year by year
balance = zeros(1, years + 1);
balance(1) = initial;
for y = 1:years
    balance(y+1) = balance(y) * (1 + annualRate) + yearlyAdd;
end

fprintf('After %d years at %.0f%%: $%.2f\n', years, annualRate*100, balance(end));
fprintf('You put in: $%.2f · Growth did the rest: $%.2f\n', ...
    initial + yearlyAdd*years, balance(end) - initial - yearlyAdd*years);

%% Plot with assumptions on the figure (honest charts label themselves)
figure('Color', 'w');
plot(0:years, balance, 'LineWidth', 2);
xlabel('Years'); ylabel('Balance ($)');
title(sprintf('$%d + $%d/year at %.0f%% for %d years', ...
    initial, yearlyAdd, annualRate*100, years));
grid on;
% Try it: set annualRate = 0.04, then 0.10. The assumption IS the answer —
% which is why the next script simulates thousands of futures instead.
