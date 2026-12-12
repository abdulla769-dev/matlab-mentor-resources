%% monte_carlo_futures.m — 10,000 futures, not one misleading curve
% THE MATLAB MENTOR · MATLAB for Finance
% A single compound-growth line assumes the same return every year.
% Real returns bounce. Simulate the bounce and look at the spread.
% Education about modeling, not financial advice.

%% Assumptions (edit these)
clc; clear all; close all;
rng(42);                    % reproducible while you experiment
initial    = 1000;          % starting amount ($)
yearlyAdd  = 500;           % added at the end of each year ($)
meanReturn = 0.07;          % average annual return
volatility = 0.16;          % standard deviation of annual returns
years      = 30;
nSims      = 10000;

%% Simulate
% Annual returns ~ Normal(mean, volatility). A simplification — real
% returns have fatter tails — but it teaches the core idea: spread matters.
returns = meanReturn + volatility * randn(nSims, years);
balances = zeros(nSims, years + 1);
balances(:, 1) = initial;
for y = 1:years
    balances(:, y+1) = balances(:, y) .* (1 + returns(:, y)) + yearlyAdd;
end

final = balances(:, end);
fprintf('Median outcome:        $%.0f\n', median(final));
fprintf('Unlucky 10th pctile:   $%.0f\n', prctile(final, 10));
fprintf('Lucky 90th pctile:     $%.0f\n', prctile(final, 90));
fprintf('Chance of ending below contributions ($%d): %.1f%%\n', ...
    initial + yearlyAdd*years, 100*mean(final < initial + yearlyAdd*years));

%% Fan chart: median + 10-90% band
figure('Color', 'w');
x = 0:years;
p10 = prctile(balances, 10);  p50 = prctile(balances, 50);
p90 = prctile(balances, 90);
fill([x fliplr(x)], [p90 fliplr(p10)], [0.7 0.85 1], 'EdgeColor', 'none');
hold on;
plot(x, p50, 'b', 'LineWidth', 2);
hold off;
xlabel('Years'); ylabel('Balance ($)');
title('10,000 simulated futures: median and 10–90% band');
legend('10–90% of futures', 'Median', 'Location', 'northwest');
grid on;
