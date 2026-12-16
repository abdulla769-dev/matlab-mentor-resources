# Fix the Error — 6 MATLAB Exercises (with solutions)

Companion to THE MATLAB MENTOR Week 1: the error-fix long video and the
Excel/`readtable` workflow video. Try each exercise before opening the
solution. Runnable solutions: [`error_exercises_solutions.m`](error_exercises_solutions.m)
(run section by section with Ctrl+Enter; erroring lines are commented).

The habit behind all six: **ask MATLAB the shapes** — `size(A)`, `size(B)` —
before guessing. Matrix multiplication `A*B` needs columns of A = rows of B.
Element-by-element work wants the dot: `.*  ./  .^`.

## 1. `*` vs `.*`
```matlab
a = [1 2 3]; b = [4 5 6];
c = a * b;   % errors: 1x3 times 1x3
```
Fix two ways: element-wise product, and a scalar dot product.
**Solution:** `a .* b` → `[4 10 18]`; `a * b.'` → `32`.

## 2. Row where a column was expected
```matlab
x = linspace(0, 10, 5);   % 1x5
A = magic(5);             % 5x5
y = A * x;                % errors
```
**Solution:** `A * x.'` (5x5 times 5x1 = 5x1). Use `.'` for transpose;
`'` alone is conjugate transpose, which differs for complex numbers.

## 3. Index exceeds array bounds
```matlab
v = [10 20 30];
v(4)          % errors — and v(0) errors too: MATLAB counts from 1
```
**Solution:** guard with `numel(v)` / `size(v)`, e.g. loop `for i = 1:numel(v)`.
Remember an imported range is re-based: rows 607:1947 of a sheet arrive as
rows 1:1341 of your array.

## 4. Reshape with the wrong count
```matlab
reshape(1:12, 3, 5)   % errors: 12 elements cannot fill 15 slots
```
**Solution:** `reshape(1:12, 3, 4)`. Note column-major filling:
`reshape(1:6, 2, 3)` → `[1 3 5; 2 4 6]`, not row-by-row.

## 5. Shadowing a built-in
```matlab
mean = [1 2 3];
mean([4 5 6])   % now indexing a variable, not calling the function
```
**Solution:** never name variables `mean`, `sum`, `text`, `plot`, `size`…
Rename to `meanVal`, and `clear mean` to get the function back.

## 6. `readtable` ate your rows (Excel workflow)
Your sheet has 8,763 rows; `readtable` returns far fewer, and indexing the
missing rows throws "Row index exceeds table dimensions."
**Cause:** stray content above the data makes MATLAB guess the header/data
start row wrong. **Solution:** inspect, then state it explicitly:
```matlab
opts = detectImportOptions('data.xlsx');
opts.DataRange = 'A4';            % where data actually starts
opts.VariableNamesRange = 'A3';   % where headers actually are
T = readtable('data.xlsx', opts);
size(T)                           % verify before you analyze
```
Then clean deliberately (`summary(T)`, `ismissing`, range checks) — see
[`../lab-workflows/readtable_workflow.m`](../lab-workflows/readtable_workflow.m).

---
*Free under MIT. More: [THE MATLAB MENTOR](https://youtube.com/@matlab_mentor) — Assignment Survival playlist.*
