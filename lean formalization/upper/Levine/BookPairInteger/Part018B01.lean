import Levine.BookPairNumbers.Part018
import Levine.BookPairPriceData.Part018

namespace Levine.BookPair.IntegerChecks
set_option maxHeartbeats 360000000
set_option maxRecDepth 65536


private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Machine.window n a b L step (2*j) = true)
    (y : Machine.window n a b L step (2*j+1) = true) :
    Machine.window n a b L (2*step) j = true := by
  simp only [Machine.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)

private theorem w0076_0000_piece0 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 0=true := by decide +kernel
private theorem w0076_0000_piece1 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 1=true := by decide +kernel
private theorem w0076_0000 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 0=true :=
  (join_windows (step := 48) (j := 0) w0076_0000_piece0 w0076_0000_piece1)

private theorem w0076_0001_piece2 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 2=true := by decide +kernel
private theorem w0076_0001_piece3 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 3=true := by decide +kernel
private theorem w0076_0001 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 1=true :=
  (join_windows (step := 48) (j := 1) w0076_0001_piece2 w0076_0001_piece3)

private theorem w0076_0002_piece4 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 4=true := by decide +kernel
private theorem w0076_0002_piece5 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 5=true := by decide +kernel
private theorem w0076_0002 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 2=true :=
  (join_windows (step := 48) (j := 2) w0076_0002_piece4 w0076_0002_piece5)

private theorem w0076_0003_piece6 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 6=true := by decide +kernel
private theorem w0076_0003_piece7 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 7=true := by decide +kernel
private theorem w0076_0003 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 3=true :=
  (join_windows (step := 48) (j := 3) w0076_0003_piece6 w0076_0003_piece7)

private theorem w0076_0004_piece8 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 8=true := by decide +kernel
private theorem w0076_0004_piece9 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 9=true := by decide +kernel
private theorem w0076_0004 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 4=true :=
  (join_windows (step := 48) (j := 4) w0076_0004_piece8 w0076_0004_piece9)

private theorem w0076_0005_piece10 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 10=true := by decide +kernel
private theorem w0076_0005_piece11 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 11=true := by decide +kernel
private theorem w0076_0005 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 5=true :=
  (join_windows (step := 48) (j := 5) w0076_0005_piece10 w0076_0005_piece11)

private theorem w0076_0006_piece12 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 12=true := by decide +kernel
private theorem w0076_0006_piece13 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 13=true := by decide +kernel
private theorem w0076_0006 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 6=true :=
  (join_windows (step := 48) (j := 6) w0076_0006_piece12 w0076_0006_piece13)

private theorem w0076_0007_piece14 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 14=true := by decide +kernel
private theorem w0076_0007_piece15 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 15=true := by decide +kernel
private theorem w0076_0007 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 7=true :=
  (join_windows (step := 48) (j := 7) w0076_0007_piece14 w0076_0007_piece15)

private theorem w0076_0008_piece16 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 16=true := by decide +kernel
private theorem w0076_0008_piece17 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 17=true := by decide +kernel
private theorem w0076_0008 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 8=true :=
  (join_windows (step := 48) (j := 8) w0076_0008_piece16 w0076_0008_piece17)

private theorem w0076_0009_piece18 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 18=true := by decide +kernel
private theorem w0076_0009_piece19 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 19=true := by decide +kernel
private theorem w0076_0009 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 9=true :=
  (join_windows (step := 48) (j := 9) w0076_0009_piece18 w0076_0009_piece19)

private theorem w0076_0010_piece20 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 20=true := by decide +kernel
private theorem w0076_0010_piece21 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 48 21=true := by decide +kernel
private theorem w0076_0010 : Machine.window 10 0 Numbers.base0076 PriceData.ledger0076 96 10=true :=
  (join_windows (step := 48) (j := 10) w0076_0010_piece20 w0076_0010_piece21)

theorem batch0076_0000 : Machine.batch 10 0 Numbers.base0076 PriceData.ledger0076 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0076_0000) w0076_0001) w0076_0002) w0076_0003) w0076_0004) w0076_0005) w0076_0006) w0076_0007) w0076_0008) w0076_0009) w0076_0010)

private theorem w0083_0000_piece0 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 0=true := by decide +kernel
private theorem w0083_0000_piece1 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 1=true := by decide +kernel
private theorem w0083_0000 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 0=true :=
  (join_windows (step := 48) (j := 0) w0083_0000_piece0 w0083_0000_piece1)

private theorem w0083_0001_piece2 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 2=true := by decide +kernel
private theorem w0083_0001_piece3 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 3=true := by decide +kernel
private theorem w0083_0001 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 1=true :=
  (join_windows (step := 48) (j := 1) w0083_0001_piece2 w0083_0001_piece3)

private theorem w0083_0002_piece4 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 4=true := by decide +kernel
private theorem w0083_0002_piece5 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 5=true := by decide +kernel
private theorem w0083_0002 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 2=true :=
  (join_windows (step := 48) (j := 2) w0083_0002_piece4 w0083_0002_piece5)

private theorem w0083_0003_piece6 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 6=true := by decide +kernel
private theorem w0083_0003_piece7 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 7=true := by decide +kernel
private theorem w0083_0003 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 3=true :=
  (join_windows (step := 48) (j := 3) w0083_0003_piece6 w0083_0003_piece7)

private theorem w0083_0004_piece8 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 8=true := by decide +kernel
private theorem w0083_0004_piece9 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 9=true := by decide +kernel
private theorem w0083_0004 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 4=true :=
  (join_windows (step := 48) (j := 4) w0083_0004_piece8 w0083_0004_piece9)

private theorem w0083_0005_piece10 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 10=true := by decide +kernel
private theorem w0083_0005_piece11 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 11=true := by decide +kernel
private theorem w0083_0005 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 5=true :=
  (join_windows (step := 48) (j := 5) w0083_0005_piece10 w0083_0005_piece11)

private theorem w0083_0006_piece12 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 12=true := by decide +kernel
private theorem w0083_0006_piece13 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 13=true := by decide +kernel
private theorem w0083_0006 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 6=true :=
  (join_windows (step := 48) (j := 6) w0083_0006_piece12 w0083_0006_piece13)

private theorem w0083_0007_piece14 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 14=true := by decide +kernel
private theorem w0083_0007_piece15 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 15=true := by decide +kernel
private theorem w0083_0007 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 7=true :=
  (join_windows (step := 48) (j := 7) w0083_0007_piece14 w0083_0007_piece15)

private theorem w0083_0008_piece16 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 16=true := by decide +kernel
private theorem w0083_0008_piece17 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 17=true := by decide +kernel
private theorem w0083_0008 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 8=true :=
  (join_windows (step := 48) (j := 8) w0083_0008_piece16 w0083_0008_piece17)

private theorem w0083_0009_piece18 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 18=true := by decide +kernel
private theorem w0083_0009_piece19 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 19=true := by decide +kernel
private theorem w0083_0009 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 9=true :=
  (join_windows (step := 48) (j := 9) w0083_0009_piece18 w0083_0009_piece19)

private theorem w0083_0010_piece20 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 20=true := by decide +kernel
private theorem w0083_0010_piece21 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 48 21=true := by decide +kernel
private theorem w0083_0010 : Machine.window 10 0 Numbers.base0083 PriceData.ledger0083 96 10=true :=
  (join_windows (step := 48) (j := 10) w0083_0010_piece20 w0083_0010_piece21)

theorem batch0083_0000 : Machine.batch 10 0 Numbers.base0083 PriceData.ledger0083 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0083_0000) w0083_0001) w0083_0002) w0083_0003) w0083_0004) w0083_0005) w0083_0006) w0083_0007) w0083_0008) w0083_0009) w0083_0010)

private theorem w0077_0000_piece0 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 0=true := by decide +kernel
private theorem w0077_0000_piece1 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 1=true := by decide +kernel
private theorem w0077_0000_piece2 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 2=true := by decide +kernel
private theorem w0077_0000_piece3 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 3=true := by decide +kernel
private theorem w0077_0000 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0077_0000_piece0 w0077_0000_piece1) (join_windows (step := 24) (j := 1) w0077_0000_piece2 w0077_0000_piece3))

private theorem w0077_0001_piece4 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 4=true := by decide +kernel
private theorem w0077_0001_piece5 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 5=true := by decide +kernel
private theorem w0077_0001_piece6 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 6=true := by decide +kernel
private theorem w0077_0001_piece7 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 7=true := by decide +kernel
private theorem w0077_0001 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0077_0001_piece4 w0077_0001_piece5) (join_windows (step := 24) (j := 3) w0077_0001_piece6 w0077_0001_piece7))

private theorem w0077_0002_piece8 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 8=true := by decide +kernel
private theorem w0077_0002_piece9 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 9=true := by decide +kernel
private theorem w0077_0002_piece10 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 10=true := by decide +kernel
private theorem w0077_0002_piece11 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 11=true := by decide +kernel
private theorem w0077_0002 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0077_0002_piece8 w0077_0002_piece9) (join_windows (step := 24) (j := 5) w0077_0002_piece10 w0077_0002_piece11))

private theorem w0077_0003_piece12 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 12=true := by decide +kernel
private theorem w0077_0003_piece13 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 13=true := by decide +kernel
private theorem w0077_0003_piece14 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 14=true := by decide +kernel
private theorem w0077_0003_piece15 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 15=true := by decide +kernel
private theorem w0077_0003 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0077_0003_piece12 w0077_0003_piece13) (join_windows (step := 24) (j := 7) w0077_0003_piece14 w0077_0003_piece15))

private theorem w0077_0004_piece16 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 16=true := by decide +kernel
private theorem w0077_0004_piece17 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 17=true := by decide +kernel
private theorem w0077_0004_piece18 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 18=true := by decide +kernel
private theorem w0077_0004_piece19 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 19=true := by decide +kernel
private theorem w0077_0004 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0077_0004_piece16 w0077_0004_piece17) (join_windows (step := 24) (j := 9) w0077_0004_piece18 w0077_0004_piece19))

private theorem w0077_0005_piece20 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 20=true := by decide +kernel
private theorem w0077_0005_piece21 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 21=true := by decide +kernel
private theorem w0077_0005_piece22 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 22=true := by decide +kernel
private theorem w0077_0005_piece23 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 23=true := by decide +kernel
private theorem w0077_0005 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0077_0005_piece20 w0077_0005_piece21) (join_windows (step := 24) (j := 11) w0077_0005_piece22 w0077_0005_piece23))

private theorem w0077_0006_piece24 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 24=true := by decide +kernel
private theorem w0077_0006_piece25 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 25=true := by decide +kernel
private theorem w0077_0006_piece26 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 26=true := by decide +kernel
private theorem w0077_0006_piece27 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 27=true := by decide +kernel
private theorem w0077_0006 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0077_0006_piece24 w0077_0006_piece25) (join_windows (step := 24) (j := 13) w0077_0006_piece26 w0077_0006_piece27))

private theorem w0077_0007_piece28 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 28=true := by decide +kernel
private theorem w0077_0007_piece29 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 29=true := by decide +kernel
private theorem w0077_0007_piece30 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 30=true := by decide +kernel
private theorem w0077_0007_piece31 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 31=true := by decide +kernel
private theorem w0077_0007 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0077_0007_piece28 w0077_0007_piece29) (join_windows (step := 24) (j := 15) w0077_0007_piece30 w0077_0007_piece31))

private theorem w0077_0008_piece32 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 32=true := by decide +kernel
private theorem w0077_0008_piece33 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 33=true := by decide +kernel
private theorem w0077_0008_piece34 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 34=true := by decide +kernel
private theorem w0077_0008_piece35 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 35=true := by decide +kernel
private theorem w0077_0008 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0077_0008_piece32 w0077_0008_piece33) (join_windows (step := 24) (j := 17) w0077_0008_piece34 w0077_0008_piece35))

private theorem w0077_0009_piece36 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 36=true := by decide +kernel
private theorem w0077_0009_piece37 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 37=true := by decide +kernel
private theorem w0077_0009_piece38 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 38=true := by decide +kernel
private theorem w0077_0009_piece39 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 39=true := by decide +kernel
private theorem w0077_0009 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0077_0009_piece36 w0077_0009_piece37) (join_windows (step := 24) (j := 19) w0077_0009_piece38 w0077_0009_piece39))

private theorem w0077_0010_piece40 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 40=true := by decide +kernel
private theorem w0077_0010_piece41 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 41=true := by decide +kernel
private theorem w0077_0010_piece42 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 42=true := by decide +kernel
private theorem w0077_0010_piece43 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 43=true := by decide +kernel
private theorem w0077_0010 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0077_0010_piece40 w0077_0010_piece41) (join_windows (step := 24) (j := 21) w0077_0010_piece42 w0077_0010_piece43))

private theorem w0077_0011_piece44 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 44=true := by decide +kernel
private theorem w0077_0011_piece45 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 45=true := by decide +kernel
private theorem w0077_0011_piece46 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 46=true := by decide +kernel
private theorem w0077_0011_piece47 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 24 47=true := by decide +kernel
private theorem w0077_0011 : Machine.window 11 0 Numbers.base0077 PriceData.ledger0077 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0077_0011_piece44 w0077_0011_piece45) (join_windows (step := 24) (j := 23) w0077_0011_piece46 w0077_0011_piece47))

theorem batch0077_0000 : Machine.batch 11 0 Numbers.base0077 PriceData.ledger0077 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0077_0000) w0077_0001) w0077_0002) w0077_0003) w0077_0004) w0077_0005) w0077_0006) w0077_0007) w0077_0008) w0077_0009) w0077_0010) w0077_0011)

private theorem w0084_0000_piece0 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 0=true := by decide +kernel
private theorem w0084_0000_piece1 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 1=true := by decide +kernel
private theorem w0084_0000_piece2 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 2=true := by decide +kernel
private theorem w0084_0000_piece3 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 3=true := by decide +kernel
private theorem w0084_0000 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0084_0000_piece0 w0084_0000_piece1) (join_windows (step := 24) (j := 1) w0084_0000_piece2 w0084_0000_piece3))

private theorem w0084_0001_piece4 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 4=true := by decide +kernel
private theorem w0084_0001_piece5 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 5=true := by decide +kernel
private theorem w0084_0001_piece6 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 6=true := by decide +kernel
private theorem w0084_0001_piece7 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 7=true := by decide +kernel
private theorem w0084_0001 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0084_0001_piece4 w0084_0001_piece5) (join_windows (step := 24) (j := 3) w0084_0001_piece6 w0084_0001_piece7))

private theorem w0084_0002_piece8 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 8=true := by decide +kernel
private theorem w0084_0002_piece9 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 9=true := by decide +kernel
private theorem w0084_0002_piece10 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 10=true := by decide +kernel
private theorem w0084_0002_piece11 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 11=true := by decide +kernel
private theorem w0084_0002 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0084_0002_piece8 w0084_0002_piece9) (join_windows (step := 24) (j := 5) w0084_0002_piece10 w0084_0002_piece11))

private theorem w0084_0003_piece12 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 12=true := by decide +kernel
private theorem w0084_0003_piece13 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 13=true := by decide +kernel
private theorem w0084_0003_piece14 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 14=true := by decide +kernel
private theorem w0084_0003_piece15 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 15=true := by decide +kernel
private theorem w0084_0003 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0084_0003_piece12 w0084_0003_piece13) (join_windows (step := 24) (j := 7) w0084_0003_piece14 w0084_0003_piece15))

private theorem w0084_0004_piece16 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 16=true := by decide +kernel
private theorem w0084_0004_piece17 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 17=true := by decide +kernel
private theorem w0084_0004_piece18 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 18=true := by decide +kernel
private theorem w0084_0004_piece19 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 19=true := by decide +kernel
private theorem w0084_0004 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0084_0004_piece16 w0084_0004_piece17) (join_windows (step := 24) (j := 9) w0084_0004_piece18 w0084_0004_piece19))

private theorem w0084_0005_piece20 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 20=true := by decide +kernel
private theorem w0084_0005_piece21 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 21=true := by decide +kernel
private theorem w0084_0005_piece22 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 22=true := by decide +kernel
private theorem w0084_0005_piece23 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 23=true := by decide +kernel
private theorem w0084_0005 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0084_0005_piece20 w0084_0005_piece21) (join_windows (step := 24) (j := 11) w0084_0005_piece22 w0084_0005_piece23))

private theorem w0084_0006_piece24 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 24=true := by decide +kernel
private theorem w0084_0006_piece25 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 25=true := by decide +kernel
private theorem w0084_0006_piece26 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 26=true := by decide +kernel
private theorem w0084_0006_piece27 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 27=true := by decide +kernel
private theorem w0084_0006 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0084_0006_piece24 w0084_0006_piece25) (join_windows (step := 24) (j := 13) w0084_0006_piece26 w0084_0006_piece27))

private theorem w0084_0007_piece28 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 28=true := by decide +kernel
private theorem w0084_0007_piece29 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 29=true := by decide +kernel
private theorem w0084_0007_piece30 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 30=true := by decide +kernel
private theorem w0084_0007_piece31 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 31=true := by decide +kernel
private theorem w0084_0007 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0084_0007_piece28 w0084_0007_piece29) (join_windows (step := 24) (j := 15) w0084_0007_piece30 w0084_0007_piece31))

private theorem w0084_0008_piece32 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 32=true := by decide +kernel
private theorem w0084_0008_piece33 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 33=true := by decide +kernel
private theorem w0084_0008_piece34 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 34=true := by decide +kernel
private theorem w0084_0008_piece35 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 35=true := by decide +kernel
private theorem w0084_0008 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0084_0008_piece32 w0084_0008_piece33) (join_windows (step := 24) (j := 17) w0084_0008_piece34 w0084_0008_piece35))

private theorem w0084_0009_piece36 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 36=true := by decide +kernel
private theorem w0084_0009_piece37 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 37=true := by decide +kernel
private theorem w0084_0009_piece38 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 38=true := by decide +kernel
private theorem w0084_0009_piece39 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 39=true := by decide +kernel
private theorem w0084_0009 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0084_0009_piece36 w0084_0009_piece37) (join_windows (step := 24) (j := 19) w0084_0009_piece38 w0084_0009_piece39))

private theorem w0084_0010_piece40 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 40=true := by decide +kernel
private theorem w0084_0010_piece41 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 41=true := by decide +kernel
private theorem w0084_0010_piece42 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 42=true := by decide +kernel
private theorem w0084_0010_piece43 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 43=true := by decide +kernel
private theorem w0084_0010 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0084_0010_piece40 w0084_0010_piece41) (join_windows (step := 24) (j := 21) w0084_0010_piece42 w0084_0010_piece43))

private theorem w0084_0011_piece44 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 44=true := by decide +kernel
private theorem w0084_0011_piece45 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 45=true := by decide +kernel
private theorem w0084_0011_piece46 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 46=true := by decide +kernel
private theorem w0084_0011_piece47 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 24 47=true := by decide +kernel
private theorem w0084_0011 : Machine.window 11 0 Numbers.base0084 PriceData.ledger0084 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0084_0011_piece44 w0084_0011_piece45) (join_windows (step := 24) (j := 23) w0084_0011_piece46 w0084_0011_piece47))

theorem batch0084_0000 : Machine.batch 11 0 Numbers.base0084 PriceData.ledger0084 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0084_0000) w0084_0001) w0084_0002) w0084_0003) w0084_0004) w0084_0005) w0084_0006) w0084_0007) w0084_0008) w0084_0009) w0084_0010) w0084_0011)

private theorem w0069_0000_piece0 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 0=true := by decide +kernel
private theorem w0069_0000_piece1 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 1=true := by decide +kernel
private theorem w0069_0000 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 0=true :=
  (join_windows (step := 48) (j := 0) w0069_0000_piece0 w0069_0000_piece1)

private theorem w0069_0001_piece2 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 2=true := by decide +kernel
private theorem w0069_0001_piece3 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 3=true := by decide +kernel
private theorem w0069_0001 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 1=true :=
  (join_windows (step := 48) (j := 1) w0069_0001_piece2 w0069_0001_piece3)

private theorem w0069_0002_piece4 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 4=true := by decide +kernel
private theorem w0069_0002_piece5 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 5=true := by decide +kernel
private theorem w0069_0002 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 2=true :=
  (join_windows (step := 48) (j := 2) w0069_0002_piece4 w0069_0002_piece5)

private theorem w0069_0003_piece6 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 6=true := by decide +kernel
private theorem w0069_0003_piece7 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 7=true := by decide +kernel
private theorem w0069_0003 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 3=true :=
  (join_windows (step := 48) (j := 3) w0069_0003_piece6 w0069_0003_piece7)

private theorem w0069_0004_piece8 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 8=true := by decide +kernel
private theorem w0069_0004_piece9 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 9=true := by decide +kernel
private theorem w0069_0004 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 4=true :=
  (join_windows (step := 48) (j := 4) w0069_0004_piece8 w0069_0004_piece9)

private theorem w0069_0005_piece10 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 10=true := by decide +kernel
private theorem w0069_0005_piece11 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 11=true := by decide +kernel
private theorem w0069_0005 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 5=true :=
  (join_windows (step := 48) (j := 5) w0069_0005_piece10 w0069_0005_piece11)

private theorem w0069_0006_piece12 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 12=true := by decide +kernel
private theorem w0069_0006_piece13 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 13=true := by decide +kernel
private theorem w0069_0006 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 6=true :=
  (join_windows (step := 48) (j := 6) w0069_0006_piece12 w0069_0006_piece13)

private theorem w0069_0007_piece14 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 14=true := by decide +kernel
private theorem w0069_0007_piece15 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 15=true := by decide +kernel
private theorem w0069_0007 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 7=true :=
  (join_windows (step := 48) (j := 7) w0069_0007_piece14 w0069_0007_piece15)

private theorem w0069_0008_piece16 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 16=true := by decide +kernel
private theorem w0069_0008_piece17 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 17=true := by decide +kernel
private theorem w0069_0008 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 8=true :=
  (join_windows (step := 48) (j := 8) w0069_0008_piece16 w0069_0008_piece17)

private theorem w0069_0009_piece18 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 18=true := by decide +kernel
private theorem w0069_0009_piece19 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 19=true := by decide +kernel
private theorem w0069_0009 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 9=true :=
  (join_windows (step := 48) (j := 9) w0069_0009_piece18 w0069_0009_piece19)

private theorem w0069_0010_piece20 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 20=true := by decide +kernel
private theorem w0069_0010_piece21 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 21=true := by decide +kernel
private theorem w0069_0010 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 10=true :=
  (join_windows (step := 48) (j := 10) w0069_0010_piece20 w0069_0010_piece21)

private theorem w0069_0011_piece22 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 22=true := by decide +kernel
private theorem w0069_0011_piece23 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 48 23=true := by decide +kernel
private theorem w0069_0011 : Machine.window 10 0 Numbers.base0069 PriceData.ledger0069 96 11=true :=
  (join_windows (step := 48) (j := 11) w0069_0011_piece22 w0069_0011_piece23)

theorem batch0069_0000 : Machine.batch 10 0 Numbers.base0069 PriceData.ledger0069 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0069_0000) w0069_0001) w0069_0002) w0069_0003) w0069_0004) w0069_0005) w0069_0006) w0069_0007) w0069_0008) w0069_0009) w0069_0010) w0069_0011)

private theorem w0082_0000_piece0 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 0=true := by decide +kernel
private theorem w0082_0000_piece1 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 1=true := by decide +kernel
private theorem w0082_0000_piece2 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 2=true := by decide +kernel
private theorem w0082_0000_piece3 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 3=true := by decide +kernel
private theorem w0082_0000 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0082_0000_piece0 w0082_0000_piece1) (join_windows (step := 24) (j := 1) w0082_0000_piece2 w0082_0000_piece3))

private theorem w0082_0001_piece4 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 4=true := by decide +kernel
private theorem w0082_0001_piece5 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 5=true := by decide +kernel
private theorem w0082_0001_piece6 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 6=true := by decide +kernel
private theorem w0082_0001_piece7 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 7=true := by decide +kernel
private theorem w0082_0001 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0082_0001_piece4 w0082_0001_piece5) (join_windows (step := 24) (j := 3) w0082_0001_piece6 w0082_0001_piece7))

private theorem w0082_0002_piece8 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 8=true := by decide +kernel
private theorem w0082_0002_piece9 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 9=true := by decide +kernel
private theorem w0082_0002_piece10 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 10=true := by decide +kernel
private theorem w0082_0002_piece11 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 11=true := by decide +kernel
private theorem w0082_0002 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0082_0002_piece8 w0082_0002_piece9) (join_windows (step := 24) (j := 5) w0082_0002_piece10 w0082_0002_piece11))

private theorem w0082_0003_piece12 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 12=true := by decide +kernel
private theorem w0082_0003_piece13 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 13=true := by decide +kernel
private theorem w0082_0003_piece14 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 14=true := by decide +kernel
private theorem w0082_0003_piece15 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 15=true := by decide +kernel
private theorem w0082_0003 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0082_0003_piece12 w0082_0003_piece13) (join_windows (step := 24) (j := 7) w0082_0003_piece14 w0082_0003_piece15))

private theorem w0082_0004_piece16 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 16=true := by decide +kernel
private theorem w0082_0004_piece17 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 17=true := by decide +kernel
private theorem w0082_0004_piece18 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 18=true := by decide +kernel
private theorem w0082_0004_piece19 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 19=true := by decide +kernel
private theorem w0082_0004 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0082_0004_piece16 w0082_0004_piece17) (join_windows (step := 24) (j := 9) w0082_0004_piece18 w0082_0004_piece19))

private theorem w0082_0005_piece20 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 20=true := by decide +kernel
private theorem w0082_0005_piece21 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 21=true := by decide +kernel
private theorem w0082_0005_piece22 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 22=true := by decide +kernel
private theorem w0082_0005_piece23 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 23=true := by decide +kernel
private theorem w0082_0005 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0082_0005_piece20 w0082_0005_piece21) (join_windows (step := 24) (j := 11) w0082_0005_piece22 w0082_0005_piece23))

private theorem w0082_0006_piece24 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 24=true := by decide +kernel
private theorem w0082_0006_piece25 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 25=true := by decide +kernel
private theorem w0082_0006_piece26 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 26=true := by decide +kernel
private theorem w0082_0006_piece27 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 27=true := by decide +kernel
private theorem w0082_0006 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0082_0006_piece24 w0082_0006_piece25) (join_windows (step := 24) (j := 13) w0082_0006_piece26 w0082_0006_piece27))

private theorem w0082_0007_piece28 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 28=true := by decide +kernel
private theorem w0082_0007_piece29 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 29=true := by decide +kernel
private theorem w0082_0007_piece30 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 30=true := by decide +kernel
private theorem w0082_0007_piece31 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 31=true := by decide +kernel
private theorem w0082_0007 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0082_0007_piece28 w0082_0007_piece29) (join_windows (step := 24) (j := 15) w0082_0007_piece30 w0082_0007_piece31))

private theorem w0082_0008_piece32 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 32=true := by decide +kernel
private theorem w0082_0008_piece33 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 33=true := by decide +kernel
private theorem w0082_0008_piece34 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 34=true := by decide +kernel
private theorem w0082_0008_piece35 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 35=true := by decide +kernel
private theorem w0082_0008 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0082_0008_piece32 w0082_0008_piece33) (join_windows (step := 24) (j := 17) w0082_0008_piece34 w0082_0008_piece35))

private theorem w0082_0009_piece36 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 36=true := by decide +kernel
private theorem w0082_0009_piece37 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 37=true := by decide +kernel
private theorem w0082_0009_piece38 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 38=true := by decide +kernel
private theorem w0082_0009_piece39 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 39=true := by decide +kernel
private theorem w0082_0009 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0082_0009_piece36 w0082_0009_piece37) (join_windows (step := 24) (j := 19) w0082_0009_piece38 w0082_0009_piece39))

private theorem w0082_0010_piece40 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 40=true := by decide +kernel
private theorem w0082_0010_piece41 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 41=true := by decide +kernel
private theorem w0082_0010_piece42 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 42=true := by decide +kernel
private theorem w0082_0010_piece43 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 43=true := by decide +kernel
private theorem w0082_0010 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0082_0010_piece40 w0082_0010_piece41) (join_windows (step := 24) (j := 21) w0082_0010_piece42 w0082_0010_piece43))

private theorem w0082_0011_piece44 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 44=true := by decide +kernel
private theorem w0082_0011_piece45 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 45=true := by decide +kernel
private theorem w0082_0011_piece46 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 46=true := by decide +kernel
private theorem w0082_0011_piece47 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 24 47=true := by decide +kernel
private theorem w0082_0011 : Machine.window 11 0 Numbers.base0082 PriceData.ledger0082 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0082_0011_piece44 w0082_0011_piece45) (join_windows (step := 24) (j := 23) w0082_0011_piece46 w0082_0011_piece47))

theorem batch0082_0000 : Machine.batch 11 0 Numbers.base0082 PriceData.ledger0082 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0082_0000) w0082_0001) w0082_0002) w0082_0003) w0082_0004) w0082_0005) w0082_0006) w0082_0007) w0082_0008) w0082_0009) w0082_0010) w0082_0011)

end Levine.BookPair.IntegerChecks
