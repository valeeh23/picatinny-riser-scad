# Fit guide

Printed parts rarely match nominal dimensions. Tune `clearance` before printing a full riser.

## Procedure

1. Print a short piece: `openscad -o test.stl -D slots=4 -D clearance=0.20 riser.scad`.
2. Try it on your rail.
   - Too tight: raise `clearance` by 0.05 and reprint.
   - Loose and rattles: lower it by 0.05, or rely on the set screws.
3. Print the full riser with the value that worked.

## Fit table (community-maintained)

Submit your results through the **Fit report** issue template. Verified entries get added here.

| Printer | Filament | Clearance | Host rail | Result |
|---|---|---|---|---|
| _no entries yet_ | | | | |
