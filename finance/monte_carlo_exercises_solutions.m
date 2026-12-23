%% monte_carlo_exercises_solutions.m — worked solutions
% THE MATLAB MENTOR · MATLAB Financial Modeling
% Companion to monte_carlo_exercises.md. Run section by section.
% Education about modeling, not financial advice.
% Timing assumption throughout: growth first, contribution at year end.

%% Setup
clc; clear all; close all;
rng(42);
initial = 1000; yearlyAdd = 500; years = 30; nSims = 10000;

%% Exercise 1 — one future vs. many
onePath = zeros(1, years + 1); onePath(1) = initial;
for y = 1:years
    r = 0.07 + 0.16 * randn;
    onePath(y + 1) = onePath(y) * (1 + r) + yearlyAdd;
end
figure('Color', 'w'); plot(0:years, onePath, 'LineWidth', 2);
xlabel('Years'); ylabel('Balance ($)');
title('One simulated future — possible, but not typical'); grid on;
% A single path hides the spread: rerun and the story changes completely.

%% Helper used below (as a local function at the end of the file):
%   balances = simulate(initial, yearlyAdd, meanReturn, volatility, years, nSims, crashProb, crashReturn)

%% Exercise 2 — read the spread
bal = simulate(initial, yearlyAdd, 0.07, 0.16, years, nSims, 0, 0);
final = bal(:, end);
fprintf('Ex2  p10 $%.0f · median $%.0f · p90 $%.0f · mean $%.0f\n', ...
    prctile(final, 10), median(final), prctile(final, 90), mean(final));
fprintf('Ex2  P(below $16,000 contributed) = %.1f%%\n', ...
    100 * mean(final < initial + yearlyAdd * years));
% The mean sits well above the median: lucky paths skew it upward.

%% Exercise 3 — volatility drag
for vol = [0, 0.16, 0.30]
    b = simulate(initial, yearlyAdd, 0.07, vol, years, nSims, 0, 0);
    fprintf('Ex3  volatility %.0f%% -> median $%.0f\n', ...
        100 * vol, median(b(:, end)));
end
% Same mean return, lower median as volatility rises: losses compound
% asymmetrically (-50% needs +100% to recover).

%% Exercise 4 — savings rate vs. return chasing
a = simulate(initial, 500, 0.07, 0.16, years, nSims, 0, 0);
b = simulate(initial, 1000, 0.05, 0.16, years, nSims, 0, 0);
fprintf('Ex4  $500/yr @7%%: median $%.0f, p10 $%.0f\n', ...
    median(a(:, end)), prctile(a(:, end), 10));
fprintf('Ex4  $1000/yr @5%%: median $%.0f, p10 $%.0f\n', ...
    median(b(:, end)), prctile(b(:, end), 10));
% Saving more lifts the unlucky outcome directly; a higher assumed
% return mostly lifts the lucky tail. You control the savings rate.

%% Exercise 5 — break the model: crash years
c = simulate(initial, yearlyAdd, 0.07, 0.16, years, nSims, 0.05, -0.35);
fprintf('Ex5  with 1-in-20 crash years: median $%.0f, p10 $%.0f\n', ...
    median(c(:, end)), prctile(c(:, end), 10));
% Both drop, and the 10th percentile ends near/below contributions:
% fat tails hit hardest exactly where planning matters — bad outcomes.

%% Local function
function balances = simulate(initial, yearlyAdd, meanReturn, volatility, ...
        years, nSims, crashProb, crashReturn)
    returns = meanReturn + volatility * randn(nSims, years);
    if crashProb > 0
        crash = rand(nSims, years) < crashProb;
        returns(crash) = crashReturn;
    end
    balances = zeros(nSims, years + 1);
    balances(:, 1) = initial;
    for y = 1:years
        balances(:, y + 1) = balances(:, y) .* (1 + returns(:, y)) + yearlyAdd;
    end
end
