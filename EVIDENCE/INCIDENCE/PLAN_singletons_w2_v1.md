# Computation plan — singleton expectation W2 v1

Status: proposed; do not execute before root registration confirmation.

Source: `EVIDENCE/INCIDENCE/singletons_w2_v1.cpp`.
Purpose: compute exact A3, A4, E Delta, and D for the all-singleton admissible partition. This is a finite auxiliary-bound test, not complete target coverage.

Method: enumerate all `3^7=2187` and `3^15=14348907` Fourier-coefficient vectors using exact integer weights 1,2,1 for each independent pair's coefficient -1,0,1. All 8 or 16 rows, including zero, are evaluated. This is mathematically equivalent to summing the 2^14 or 2^30 original singleton assignments, with paired constants accounted for by expectation. Output all leaf counts, weight totals, exact score numerators, reduced fractions, and runtime. No randomness or external data.

Predicted complexity: O(16*3^15) arithmetic operations with a constant factor from recursive row updates; O(16*15) memory. Predicted runtime 2–30 seconds on the local host, conservatively under 120 seconds. Explicit timeout: compile 30 seconds, execution 120 seconds. Total wall cap 150 seconds. Root should register both compilation and execution under this named plan.

Binary: `EVIDENCE/INCIDENCE/singletons_w2_v1.bin`.
Compilation log: `EVIDENCE/INCIDENCE/singletons_w2_v1.compile.log`.
Runtime log: `EVIDENCE/INCIDENCE/singletons_w2_v1.run.log`.
Exact output/witness certificate: `EVIDENCE/INCIDENCE/singletons_w2_v1.output.txt` (includes explicit partition, exact scores, normalization invariants).

Intended invocation uses the named source, compiled with a standard local C++17 compiler at optimization O3. A named saved runner will enforce these timeouts if the shell timeout utility is unavailable. No inline stdin program and no unregistered mathematical computation will be used.

Named runner: `EVIDENCE/INCIDENCE/run_singletons_w2_v1.py`; invocation `python3 EVIDENCE/INCIDENCE/run_singletons_w2_v1.py`. It enforces both timeouts and writes the prescribed logs.

Paper justification to audit before execution: with n nonzero frequencies and singleton class bits, write S(x)=K+(1/2)sum_a u_a chi_a(x), where u_a=e_(a,1)-e_(a,0) has law (-1,0,+1)=(1,2,1)/4 and E K=n/2. Hence A=n/2+(1/2)E max_x sum_a u_a chi_a(x). The code's numerator is the exact weighted max sum and its denominator is 4^n. Incidence then gives E Delta=15 A3-7 A4. Nonsharpness follows from fourteen local singleton classes versus at most six in the fixed sharp catalog.
