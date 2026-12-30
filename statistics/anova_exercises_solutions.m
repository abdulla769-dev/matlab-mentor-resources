%% anova_exercises_solutions.m — worked solutions
% THE MATLAB MENTOR · ANOVA interpretation for lab reports
% Companion to anova_exercises.md. Run section by section (Ctrl+Enter).
% anova1 / multcompare need the Statistics and Machine Learning Toolbox;
% the by-hand F in Exercise 1 needs only base MATLAB.

%% Setup
clc; clear all; close all;

%% Exercise 1 — one-way ANOVA, checked by hand
A = [12 14 13 15 12];
B = [16 18 17 19 16];
C = [13 12 14 13 14];
data = [A' B' C'];                 % columns = groups (equal n only)

% Toolbox route (opens the ANOVA table + box plot by default):
%   [p, tbl, stats] = anova1(data, {'A','B','C'});
% Expected: F(2,12) = 19.51, p = 0.00017.

% By-hand route (base MATLAB): F = MS_between / MS_within
groups = {A, B, C};
k = numel(groups);                 % number of groups
n = cellfun(@numel, groups);       % n per group
means = cellfun(@mean, groups);
grand = mean([A B C]);
ssBetween = sum(n .* (means - grand).^2);
ssWithin = 0;
for g = 1:k
    ssWithin = ssWithin + sum((groups{g} - means(g)).^2);
end
dfBetween = k - 1;
dfWithin = sum(n) - k;
F = (ssBetween / dfBetween) / (ssWithin / dfWithin);
fprintf('Ex1  F(%d,%d) = %.2f\n', dfBetween, dfWithin, F);
% Null hypothesis, in words: the three fertilizer treatments produce the
% same mean plant height in the population; the observed group-mean
% differences are consistent with plant-to-plant variation alone.
% p (toolbox): p = 1 - fcdf(F, dfBetween, dfWithin)  -> 0.00017.

figure('Color', 'w');
errorbar(1:k, means, cellfun(@std, groups) ./ sqrt(n), 'o', ...
    'LineWidth', 1.5, 'MarkerFaceColor', 'auto');
xticks(1:k); xticklabels({'A','B','C'}); xlim([0.5 k + 0.5]);
ylabel('Height (cm), mean +/- SE'); grid on;
title('Look at the data before quoting the test');

%% Exercise 2 — the report sentence
% Write: "A one-way ANOVA showed a significant effect of fertilizer
% treatment on plant height, F(2,12) = 19.51, p < 0.001."
% Do NOT write: "Treatment B significantly outperformed A and C" — the
% omnibus test does not identify which pairs differ. Next step is a
% post-hoc pairwise comparison, e.g. (toolbox):
%   [~, ~, stats] = anova1(data, {'A','B','C'}, 'off');
%   multcompare(stats);   % Tukey HSD by default

%% Exercise 3 — the non-result
A2 = [20 22 21 23 20];
B2 = [21 20 22 21 22];
C2 = [20 21 20 22 21];
% [p2, ~, ~] = anova1([A2' B2' C2'], {'A','B','C'}, 'off');
% Expected: F(2,12) = 0.26, p = 0.78.
% Report: "No significant effect of treatment was detected,
% F(2,12) = 0.26, p = 0.78." That is absence of evidence, not evidence
% of equivalence: with n = 5 per group, only a large effect could have
% been detected. Claiming practical equivalence needs a power/effect-
% size argument (or an equivalence test), not just p > 0.05.

%% Exercise 4 — unequal group sizes via a grouping vector
A4 = [5 6 5 7];                    % n = 4
B4 = [9 10 9];                     % n = 3
C4 = [6 7 6 7 6];                  % n = 5
y = [A4 B4 C4]';                   % one stacked column of values
g = [repmat({'A'}, 1, numel(A4)), ...
     repmat({'B'}, 1, numel(B4)), ...
     repmat({'C'}, 1, numel(C4))]';
% [p4, ~, ~] = anova1(y, g, 'off');
% Expected: F(2,9) = 23.69, p = 0.00026.
% Padding short groups with zeros invents fake observations at 0, which
% drags that group's mean down and inflates within-group variance. The
% grouping-vector form uses exactly the observations you measured.

%% Exercise 5 — which function?
% a. anova1  — one between-subjects factor.
% b. anova2  — two between-subjects factors (balanced cells; use
%    anovan if cell sizes are unequal).
% c. None of these — same subjects measured repeatedly is a
%    repeated-measures design: fitrm / ranova (toolbox), because the
%    observations are not independent.
% d. anovan  — N-way ANOVA, handles unbalanced designs.
% Running anova1 once per factor on (b) misses the interaction effect
% (does the treatment effect depend on temperature?) and inflates the
% family-wise error rate with multiple uncorrected tests.
