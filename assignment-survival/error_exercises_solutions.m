%% error_exercises_solutions.m — Fix the Error: 6 exercises, worked
% THE MATLAB MENTOR · Assignment Survival (Common MATLAB Programming Mistakes)
% Companion to error_exercises.md. Run section by section (Ctrl+Enter).
% Lines marked % ERROR throw on purpose — uncomment one at a time, read
% the message, then run the fix below it.

%% Setup
clc; clear all; close all;

%% 1. * vs .*  ("Inner matrix dimensions must agree")
a = [1 2 3];
b = [4 5 6];
% a * b          % ERROR: 1x3 times 1x3 does not fit
a .* b           % element-wise: [4 10 18]
a * b.'          % matrix: 1x3 times 3x1 = scalar 32

%% 2. Row where a column was expected
x = linspace(0, 10, 5);   % 1x5 row vector
A = magic(5);             % 5x5
% A * x          % ERROR: 5x5 times 1x5 does not fit
A * x.'          % 5x5 times 5x1 = 5x1
% .' is transpose; ' alone is conjugate transpose (complex numbers differ).

%% 3. Index exceeds array bounds (MATLAB counts from 1)
v = [10 20 30];
% v(4)           % ERROR: only 3 elements
% v(0)           % ERROR: indices start at 1, not 0
for i = 1:numel(v)        % guard loops with numel/size, not a guessed count
    fprintf('v(%d) = %d\n', i, v(i));
end

%% 4. Reshape with the wrong count (column-major filling)
% reshape(1:12, 3, 5)   % ERROR: 12 elements cannot fill 15 slots
reshape(1:12, 3, 4)     % works: 12 = 3*4
reshape(1:6, 2, 3)      % [1 3 5; 2 4 6] — fills down columns first

%% 5. Shadowing a built-in function
meanVal = [1 2 3];      % do NOT name this "mean"
mean([4 5 6])           % function still callable: 5
% If you already shadowed it:  clear mean   (then rename the variable)

%% 6. readtable guessed the header row wrong (Excel workflow)
% Symptom: far fewer rows than the sheet has; indexing the rest throws
% "Row index exceeds table dimensions." Stray content above the data is
% the usual cause. Inspect the guess, then state the ranges explicitly:
%   opts = detectImportOptions('data.xlsx');
%   opts.DataRange = 'A4';           % where data actually starts
%   opts.VariableNamesRange = 'A3';  % where headers actually are
%   T = readtable('data.xlsx', opts);
%   size(T)                          % verify before you analyze
% Full clean -> stats -> figure workflow: ../lab-workflows/readtable_workflow.m

%% The 10-second habit
% Before any line that errors on shapes, ask MATLAB:
%   size(A)   size(B)
% A*B needs columns(A) == rows(B). Element-by-element wants .* ./ .^
