%% error_fixes_demo.m — "Inner matrix dimensions must agree"
% THE MATLAB MENTOR · Assignment Survival
% The error means two shapes don't fit. Three causes cover almost every case.
% Run section by section (Ctrl+Enter). Lines marked % ERROR will throw —
% uncomment one at a time to see it, then run the fix.

%% Setup
clc; clear all; close all;

%% Cause 1: you wanted element-wise, MATLAB did matrix
a = [1 2 3];
b = [4 5 6];
% a * b        % ERROR: 1x3 times 1x3 doesn't fit
a .* b         % element-wise: [4 10 18]  <- the dot is the whole fix
a * b'         % matrix: 1x3 times 3x1 = scalar 32

%% Cause 2: row where a column was expected
x = linspace(0, 10, 5);   % 1x5 row vector
A = magic(5);             % 5x5
% A * x      % ERROR: 5x5 times 1x5 doesn't fit
A * x'        % 5x5 times 5x1 = 5x1  <- transpose fixes it
% Note: .' is transpose. ' alone is conjugate transpose (matters for complex).

%% Cause 3: reshape with the wrong count
v = 1:12;
M = reshape(v, 3, 4);     % 12 elements -> 3x4 works
% reshape(v, 3, 5)        % ERROR: 12 elements can't fill 15 slots
size(M)                   % always check: [3 4]

%% The 10-second habit
% Before any multiplication that errors, ask MATLAB the shapes:
%   size(A)   size(B)
% Matrix multiply A*B needs: columns of A == rows of B.
% If you meant element-by-element, you wanted .* ./ .^ instead.
