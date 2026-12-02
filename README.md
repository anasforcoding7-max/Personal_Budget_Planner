# Personal_Budget_Planner

Computer Architecture project (**Project 10: Personal Budget Planner**) in C and x86-64 assembly.

## Files
- [budget_planner.c](file:///c:/Users/hammde21/Desktop/Personal_Budget_Planner/budget_planner.c) — Step 1: C budget planner using `calcTotal`, `showSummary`, and `main`, `for` / `do-while` loops, and `if-else` / `switch-case`.
- [budget_planner.s](file:///c:/Users/hammde21/Desktop/Personal_Budget_Planner/budget_planner.s) — Generated x86-64 assembly (`gcc -S -masm=intel -O0 -fno-asynchronous-unwind-tables`).
- [C_to_Assembly_Mapping.md](file:///c:/Users/hammde21/Desktop/Personal_Budget_Planner/C_to_Assembly_Mapping.md) — Step 2: General C-to-assembly mapping.
- [Register_Flag_Trace_Flowchart.md](file:///c:/Users/hammde21/Desktop/Personal_Budget_Planner/Register_Flag_Trace_Flowchart.md) — Step 3: Flowchart trace of registers and flags (`ZF`, `SF`, `CF`, `OF`).

## Compile & Run
```powershell
gcc -Wall -Wextra -std=c11 -O0 budget_planner.c -o budget_planner.exe
.\budget_planner.exe
```
