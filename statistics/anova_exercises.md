# ANOVA in MATLAB — 5 Exercises: Run It, Then Write What It Means

Companion to the ANOVA interpretation video on **THE MATLAB MENTOR**
(Long 5, MATLAB for Engineering Students / statistics labs).
The hard part of ANOVA in a lab report is rarely the button — it is
choosing the right function for your design and writing one honest
sentence about the result. This set trains both.

Work each exercise before opening
[`anova_exercises_solutions.m`](anova_exercises_solutions.m).
Run the solutions section by section (`Ctrl+Enter`).

> **Toolbox note:** `anova1`, `anova2`, `anovan`, and `multcompare` are in
> the Statistics and Machine Learning Toolbox. Exercise 1 also shows the
> F-statistic computed by hand from sums of squares, which needs only
> base MATLAB — useful for checking what the toolbox is doing.

## 1. One factor, three groups — and check it by hand
Three fertilizer treatments, plant height (cm) after 4 weeks, 5 plants each:

```matlab
A = [12 14 13 15 12];
B = [16 18 17 19 16];
C = [13 12 14 13 14];
```

Run a one-way ANOVA. Then compute the F-statistic yourself from the
between-group and within-group sums of squares and confirm they match.
**Check:** state the null hypothesis in words, for *this* experiment —
not "the means are equal" in the abstract.

## 2. Write the lab-report sentence
Using Exercise 1's result, write the sentence you would put in a report:
test name, F with both degrees of freedom, p-value, and what it means
for the treatments. Then write the sentence you must **not** write
(hint: anything claiming *which* treatment beat which — ANOVA alone
does not say that).
**Check:** if p < 0.05, what is the next analysis, and why?

## 3. The non-result
```matlab
A = [20 22 21 23 20];
B = [21 20 22 21 22];
C = [20 21 20 22 21];
```
Run the ANOVA and write the report sentence.
**Check:** "no significant difference" is not "the treatments are the
same." What would you need (sample size? effect size?) before claiming
the treatments are equivalent in practice?

## 4. Unequal group sizes — reshape your thinking, not just your data
```matlab
A = [5 6 5 7];       % n = 4
B = [9 10 9];        % n = 3
C = [6 7 6 7 6];     % n = 5
```
`anova1` on a matrix assumes each column is a group, so unequal `n`
breaks the matrix layout. Stack the values into one vector with a
grouping vector and run it that way.
**Check:** why does padding the short groups with zeros or `NaN`-free
filler corrupt the result, while the grouping-vector form does not?

## 5. Which ANOVA function? (the design decides)
For each design, name the function — `anova1`, `anova2`, `anovan`, or
"none of these, it's repeated-measures" — and say why in one line:

a. One factor (treatment), different subjects in each group.
b. Two factors (treatment × temperature), different subjects per cell.
c. Same 10 subjects measured before, during, and after an intervention.
d. Three factors (treatment × temperature × batch), unbalanced cells.

**Check:** what goes wrong if you run `anova1` three times (once per
factor) on design (b) instead of one two-way model?

## Common mistakes this set is designed to catch
- Reporting p without F and degrees of freedom — or the reverse.
- "ANOVA proved B is best": the omnibus test only says *some* means
  differ; pairwise claims need a post-hoc test (e.g. `multcompare`).
- Reading p > 0.05 as proof of no effect.
- Padding unequal groups to force a rectangular matrix.
- Picking the function by habit instead of by experimental design —
  between-subjects vs. repeated-measures is the fork that matters most.
- Forgetting to look at the data: plot group means with spread
  (`boxchart` or error bars) before quoting any test.
