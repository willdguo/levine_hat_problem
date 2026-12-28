import Levine.BookPairNumbers.Part045
import Levine.BookPairPriceData.Part045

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

private theorem w1086_0000_piece0 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 0=true := by decide +kernel
private theorem w1086_0000_piece1 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 1=true := by decide +kernel
private theorem w1086_0000 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 0=true :=
  (join_windows (step := 48) (j := 0) w1086_0000_piece0 w1086_0000_piece1)

private theorem w1086_0001_piece2 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 2=true := by decide +kernel
private theorem w1086_0001_piece3 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 3=true := by decide +kernel
private theorem w1086_0001 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 1=true :=
  (join_windows (step := 48) (j := 1) w1086_0001_piece2 w1086_0001_piece3)

private theorem w1086_0002_piece4 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 4=true := by decide +kernel
private theorem w1086_0002_piece5 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 5=true := by decide +kernel
private theorem w1086_0002 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 2=true :=
  (join_windows (step := 48) (j := 2) w1086_0002_piece4 w1086_0002_piece5)

private theorem w1086_0003_piece6 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 6=true := by decide +kernel
private theorem w1086_0003_piece7 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 7=true := by decide +kernel
private theorem w1086_0003 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 3=true :=
  (join_windows (step := 48) (j := 3) w1086_0003_piece6 w1086_0003_piece7)

private theorem w1086_0004_piece8 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 8=true := by decide +kernel
private theorem w1086_0004_piece9 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 9=true := by decide +kernel
private theorem w1086_0004 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 4=true :=
  (join_windows (step := 48) (j := 4) w1086_0004_piece8 w1086_0004_piece9)

private theorem w1086_0005_piece10 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 10=true := by decide +kernel
private theorem w1086_0005_piece11 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 11=true := by decide +kernel
private theorem w1086_0005 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 5=true :=
  (join_windows (step := 48) (j := 5) w1086_0005_piece10 w1086_0005_piece11)

private theorem w1086_0006_piece12 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 12=true := by decide +kernel
private theorem w1086_0006_piece13 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 13=true := by decide +kernel
private theorem w1086_0006 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 6=true :=
  (join_windows (step := 48) (j := 6) w1086_0006_piece12 w1086_0006_piece13)

private theorem w1086_0007_piece14 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 14=true := by decide +kernel
private theorem w1086_0007_piece15 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 15=true := by decide +kernel
private theorem w1086_0007 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 7=true :=
  (join_windows (step := 48) (j := 7) w1086_0007_piece14 w1086_0007_piece15)

private theorem w1086_0008_piece16 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 16=true := by decide +kernel
private theorem w1086_0008_piece17 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 17=true := by decide +kernel
private theorem w1086_0008 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 8=true :=
  (join_windows (step := 48) (j := 8) w1086_0008_piece16 w1086_0008_piece17)

private theorem w1086_0009_piece18 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 18=true := by decide +kernel
private theorem w1086_0009_piece19 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 19=true := by decide +kernel
private theorem w1086_0009 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 9=true :=
  (join_windows (step := 48) (j := 9) w1086_0009_piece18 w1086_0009_piece19)

private theorem w1086_0010_piece20 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 20=true := by decide +kernel
private theorem w1086_0010_piece21 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 21=true := by decide +kernel
private theorem w1086_0010 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 10=true :=
  (join_windows (step := 48) (j := 10) w1086_0010_piece20 w1086_0010_piece21)

private theorem w1086_0011_piece22 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 22=true := by decide +kernel
private theorem w1086_0011_piece23 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 48 23=true := by decide +kernel
private theorem w1086_0011 : Machine.window 9 0 Numbers.base1086 PriceData.ledger1086 96 11=true :=
  (join_windows (step := 48) (j := 11) w1086_0011_piece22 w1086_0011_piece23)

theorem batch1086_0000 : Machine.batch 9 0 Numbers.base1086 PriceData.ledger1086 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1086_0000) w1086_0001) w1086_0002) w1086_0003) w1086_0004) w1086_0005) w1086_0006) w1086_0007) w1086_0008) w1086_0009) w1086_0010) w1086_0011)

private theorem w1071_0000_piece0 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 0=true := by decide +kernel
private theorem w1071_0000_piece1 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 1=true := by decide +kernel
private theorem w1071_0000 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 0=true :=
  (join_windows (step := 48) (j := 0) w1071_0000_piece0 w1071_0000_piece1)

private theorem w1071_0001_piece2 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 2=true := by decide +kernel
private theorem w1071_0001_piece3 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 3=true := by decide +kernel
private theorem w1071_0001 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 1=true :=
  (join_windows (step := 48) (j := 1) w1071_0001_piece2 w1071_0001_piece3)

private theorem w1071_0002_piece4 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 4=true := by decide +kernel
private theorem w1071_0002_piece5 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 5=true := by decide +kernel
private theorem w1071_0002 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 2=true :=
  (join_windows (step := 48) (j := 2) w1071_0002_piece4 w1071_0002_piece5)

private theorem w1071_0003_piece6 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 6=true := by decide +kernel
private theorem w1071_0003_piece7 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 7=true := by decide +kernel
private theorem w1071_0003 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 3=true :=
  (join_windows (step := 48) (j := 3) w1071_0003_piece6 w1071_0003_piece7)

private theorem w1071_0004_piece8 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 8=true := by decide +kernel
private theorem w1071_0004_piece9 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 9=true := by decide +kernel
private theorem w1071_0004 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 4=true :=
  (join_windows (step := 48) (j := 4) w1071_0004_piece8 w1071_0004_piece9)

private theorem w1071_0005_piece10 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 10=true := by decide +kernel
private theorem w1071_0005_piece11 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 11=true := by decide +kernel
private theorem w1071_0005 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 5=true :=
  (join_windows (step := 48) (j := 5) w1071_0005_piece10 w1071_0005_piece11)

private theorem w1071_0006_piece12 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 12=true := by decide +kernel
private theorem w1071_0006_piece13 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 13=true := by decide +kernel
private theorem w1071_0006 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 6=true :=
  (join_windows (step := 48) (j := 6) w1071_0006_piece12 w1071_0006_piece13)

private theorem w1071_0007_piece14 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 14=true := by decide +kernel
private theorem w1071_0007_piece15 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 15=true := by decide +kernel
private theorem w1071_0007 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 7=true :=
  (join_windows (step := 48) (j := 7) w1071_0007_piece14 w1071_0007_piece15)

private theorem w1071_0008_piece16 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 16=true := by decide +kernel
private theorem w1071_0008_piece17 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 17=true := by decide +kernel
private theorem w1071_0008 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 8=true :=
  (join_windows (step := 48) (j := 8) w1071_0008_piece16 w1071_0008_piece17)

private theorem w1071_0009_piece18 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 18=true := by decide +kernel
private theorem w1071_0009_piece19 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 19=true := by decide +kernel
private theorem w1071_0009 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 9=true :=
  (join_windows (step := 48) (j := 9) w1071_0009_piece18 w1071_0009_piece19)

private theorem w1071_0010_piece20 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 20=true := by decide +kernel
private theorem w1071_0010_piece21 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 21=true := by decide +kernel
private theorem w1071_0010 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 10=true :=
  (join_windows (step := 48) (j := 10) w1071_0010_piece20 w1071_0010_piece21)

private theorem w1071_0011_piece22 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 22=true := by decide +kernel
private theorem w1071_0011_piece23 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 48 23=true := by decide +kernel
private theorem w1071_0011 : Machine.window 9 0 Numbers.base1071 PriceData.ledger1071 96 11=true :=
  (join_windows (step := 48) (j := 11) w1071_0011_piece22 w1071_0011_piece23)

theorem batch1071_0000 : Machine.batch 9 0 Numbers.base1071 PriceData.ledger1071 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1071_0000) w1071_0001) w1071_0002) w1071_0003) w1071_0004) w1071_0005) w1071_0006) w1071_0007) w1071_0008) w1071_0009) w1071_0010) w1071_0011)

private theorem w1042_0000_piece0 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 0=true := by decide +kernel
private theorem w1042_0000_piece1 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 1=true := by decide +kernel
private theorem w1042_0000_piece2 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 2=true := by decide +kernel
private theorem w1042_0000_piece3 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 3=true := by decide +kernel
private theorem w1042_0000 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1042_0000_piece0 w1042_0000_piece1) (join_windows (step := 24) (j := 1) w1042_0000_piece2 w1042_0000_piece3))

private theorem w1042_0001_piece4 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 4=true := by decide +kernel
private theorem w1042_0001_piece5 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 5=true := by decide +kernel
private theorem w1042_0001_piece6 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 6=true := by decide +kernel
private theorem w1042_0001_piece7 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 7=true := by decide +kernel
private theorem w1042_0001 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1042_0001_piece4 w1042_0001_piece5) (join_windows (step := 24) (j := 3) w1042_0001_piece6 w1042_0001_piece7))

private theorem w1042_0002_piece8 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 8=true := by decide +kernel
private theorem w1042_0002_piece9 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 9=true := by decide +kernel
private theorem w1042_0002_piece10 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 10=true := by decide +kernel
private theorem w1042_0002_piece11 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 11=true := by decide +kernel
private theorem w1042_0002 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1042_0002_piece8 w1042_0002_piece9) (join_windows (step := 24) (j := 5) w1042_0002_piece10 w1042_0002_piece11))

private theorem w1042_0003_piece12 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 12=true := by decide +kernel
private theorem w1042_0003_piece13 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 13=true := by decide +kernel
private theorem w1042_0003_piece14 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 14=true := by decide +kernel
private theorem w1042_0003_piece15 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 15=true := by decide +kernel
private theorem w1042_0003 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1042_0003_piece12 w1042_0003_piece13) (join_windows (step := 24) (j := 7) w1042_0003_piece14 w1042_0003_piece15))

private theorem w1042_0004_piece16 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 16=true := by decide +kernel
private theorem w1042_0004_piece17 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 17=true := by decide +kernel
private theorem w1042_0004_piece18 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 18=true := by decide +kernel
private theorem w1042_0004_piece19 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 19=true := by decide +kernel
private theorem w1042_0004 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1042_0004_piece16 w1042_0004_piece17) (join_windows (step := 24) (j := 9) w1042_0004_piece18 w1042_0004_piece19))

private theorem w1042_0005_piece20 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 20=true := by decide +kernel
private theorem w1042_0005_piece21 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 21=true := by decide +kernel
private theorem w1042_0005_piece22 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 22=true := by decide +kernel
private theorem w1042_0005_piece23 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 23=true := by decide +kernel
private theorem w1042_0005 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1042_0005_piece20 w1042_0005_piece21) (join_windows (step := 24) (j := 11) w1042_0005_piece22 w1042_0005_piece23))

private theorem w1042_0006_piece24 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 24=true := by decide +kernel
private theorem w1042_0006_piece25 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 25=true := by decide +kernel
private theorem w1042_0006_piece26 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 26=true := by decide +kernel
private theorem w1042_0006_piece27 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 27=true := by decide +kernel
private theorem w1042_0006 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1042_0006_piece24 w1042_0006_piece25) (join_windows (step := 24) (j := 13) w1042_0006_piece26 w1042_0006_piece27))

private theorem w1042_0007_piece28 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 28=true := by decide +kernel
private theorem w1042_0007_piece29 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 29=true := by decide +kernel
private theorem w1042_0007_piece30 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 30=true := by decide +kernel
private theorem w1042_0007_piece31 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 31=true := by decide +kernel
private theorem w1042_0007 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1042_0007_piece28 w1042_0007_piece29) (join_windows (step := 24) (j := 15) w1042_0007_piece30 w1042_0007_piece31))

private theorem w1042_0008_piece32 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 32=true := by decide +kernel
private theorem w1042_0008_piece33 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 33=true := by decide +kernel
private theorem w1042_0008_piece34 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 34=true := by decide +kernel
private theorem w1042_0008_piece35 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 35=true := by decide +kernel
private theorem w1042_0008 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1042_0008_piece32 w1042_0008_piece33) (join_windows (step := 24) (j := 17) w1042_0008_piece34 w1042_0008_piece35))

private theorem w1042_0009_piece36 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 36=true := by decide +kernel
private theorem w1042_0009_piece37 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 37=true := by decide +kernel
private theorem w1042_0009_piece38 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 38=true := by decide +kernel
private theorem w1042_0009_piece39 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 39=true := by decide +kernel
private theorem w1042_0009 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1042_0009_piece36 w1042_0009_piece37) (join_windows (step := 24) (j := 19) w1042_0009_piece38 w1042_0009_piece39))

private theorem w1042_0010_piece40 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 40=true := by decide +kernel
private theorem w1042_0010_piece41 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 41=true := by decide +kernel
private theorem w1042_0010_piece42 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 42=true := by decide +kernel
private theorem w1042_0010_piece43 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 43=true := by decide +kernel
private theorem w1042_0010 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1042_0010_piece40 w1042_0010_piece41) (join_windows (step := 24) (j := 21) w1042_0010_piece42 w1042_0010_piece43))

private theorem w1042_0011_piece44 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 44=true := by decide +kernel
private theorem w1042_0011_piece45 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 45=true := by decide +kernel
private theorem w1042_0011_piece46 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 46=true := by decide +kernel
private theorem w1042_0011_piece47 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 24 47=true := by decide +kernel
private theorem w1042_0011 : Machine.window 11 0 Numbers.base1042 PriceData.ledger1042 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1042_0011_piece44 w1042_0011_piece45) (join_windows (step := 24) (j := 23) w1042_0011_piece46 w1042_0011_piece47))

theorem batch1042_0000 : Machine.batch 11 0 Numbers.base1042 PriceData.ledger1042 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1042_0000) w1042_0001) w1042_0002) w1042_0003) w1042_0004) w1042_0005) w1042_0006) w1042_0007) w1042_0008) w1042_0009) w1042_0010) w1042_0011)

private theorem w1043_0000_piece0 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 0=true := by decide +kernel
private theorem w1043_0000_piece1 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 1=true := by decide +kernel
private theorem w1043_0000_piece2 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 2=true := by decide +kernel
private theorem w1043_0000_piece3 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 3=true := by decide +kernel
private theorem w1043_0000 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1043_0000_piece0 w1043_0000_piece1) (join_windows (step := 24) (j := 1) w1043_0000_piece2 w1043_0000_piece3))

private theorem w1043_0001_piece4 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 4=true := by decide +kernel
private theorem w1043_0001_piece5 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 5=true := by decide +kernel
private theorem w1043_0001_piece6 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 6=true := by decide +kernel
private theorem w1043_0001_piece7 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 7=true := by decide +kernel
private theorem w1043_0001 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1043_0001_piece4 w1043_0001_piece5) (join_windows (step := 24) (j := 3) w1043_0001_piece6 w1043_0001_piece7))

private theorem w1043_0002_piece8 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 8=true := by decide +kernel
private theorem w1043_0002_piece9 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 9=true := by decide +kernel
private theorem w1043_0002_piece10 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 10=true := by decide +kernel
private theorem w1043_0002_piece11 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 11=true := by decide +kernel
private theorem w1043_0002 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1043_0002_piece8 w1043_0002_piece9) (join_windows (step := 24) (j := 5) w1043_0002_piece10 w1043_0002_piece11))

private theorem w1043_0003_piece12 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 12=true := by decide +kernel
private theorem w1043_0003_piece13 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 13=true := by decide +kernel
private theorem w1043_0003_piece14 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 14=true := by decide +kernel
private theorem w1043_0003_piece15 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 15=true := by decide +kernel
private theorem w1043_0003 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1043_0003_piece12 w1043_0003_piece13) (join_windows (step := 24) (j := 7) w1043_0003_piece14 w1043_0003_piece15))

private theorem w1043_0004_piece16 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 16=true := by decide +kernel
private theorem w1043_0004_piece17 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 17=true := by decide +kernel
private theorem w1043_0004_piece18 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 18=true := by decide +kernel
private theorem w1043_0004_piece19 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 19=true := by decide +kernel
private theorem w1043_0004 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1043_0004_piece16 w1043_0004_piece17) (join_windows (step := 24) (j := 9) w1043_0004_piece18 w1043_0004_piece19))

private theorem w1043_0005_piece20 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 20=true := by decide +kernel
private theorem w1043_0005_piece21 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 21=true := by decide +kernel
private theorem w1043_0005_piece22 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 22=true := by decide +kernel
private theorem w1043_0005_piece23 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 23=true := by decide +kernel
private theorem w1043_0005 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1043_0005_piece20 w1043_0005_piece21) (join_windows (step := 24) (j := 11) w1043_0005_piece22 w1043_0005_piece23))

private theorem w1043_0006_piece24 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 24=true := by decide +kernel
private theorem w1043_0006_piece25 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 25=true := by decide +kernel
private theorem w1043_0006_piece26 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 26=true := by decide +kernel
private theorem w1043_0006_piece27 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 27=true := by decide +kernel
private theorem w1043_0006 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1043_0006_piece24 w1043_0006_piece25) (join_windows (step := 24) (j := 13) w1043_0006_piece26 w1043_0006_piece27))

private theorem w1043_0007_piece28 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 28=true := by decide +kernel
private theorem w1043_0007_piece29 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 29=true := by decide +kernel
private theorem w1043_0007_piece30 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 30=true := by decide +kernel
private theorem w1043_0007_piece31 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 31=true := by decide +kernel
private theorem w1043_0007 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1043_0007_piece28 w1043_0007_piece29) (join_windows (step := 24) (j := 15) w1043_0007_piece30 w1043_0007_piece31))

private theorem w1043_0008_piece32 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 32=true := by decide +kernel
private theorem w1043_0008_piece33 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 33=true := by decide +kernel
private theorem w1043_0008_piece34 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 34=true := by decide +kernel
private theorem w1043_0008_piece35 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 35=true := by decide +kernel
private theorem w1043_0008 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1043_0008_piece32 w1043_0008_piece33) (join_windows (step := 24) (j := 17) w1043_0008_piece34 w1043_0008_piece35))

private theorem w1043_0009_piece36 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 36=true := by decide +kernel
private theorem w1043_0009_piece37 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 37=true := by decide +kernel
private theorem w1043_0009_piece38 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 38=true := by decide +kernel
private theorem w1043_0009_piece39 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 39=true := by decide +kernel
private theorem w1043_0009 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1043_0009_piece36 w1043_0009_piece37) (join_windows (step := 24) (j := 19) w1043_0009_piece38 w1043_0009_piece39))

private theorem w1043_0010_piece40 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 40=true := by decide +kernel
private theorem w1043_0010_piece41 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 41=true := by decide +kernel
private theorem w1043_0010_piece42 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 42=true := by decide +kernel
private theorem w1043_0010_piece43 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 43=true := by decide +kernel
private theorem w1043_0010 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1043_0010_piece40 w1043_0010_piece41) (join_windows (step := 24) (j := 21) w1043_0010_piece42 w1043_0010_piece43))

private theorem w1043_0011_piece44 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 44=true := by decide +kernel
private theorem w1043_0011_piece45 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 45=true := by decide +kernel
private theorem w1043_0011_piece46 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 46=true := by decide +kernel
private theorem w1043_0011_piece47 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 24 47=true := by decide +kernel
private theorem w1043_0011 : Machine.window 11 0 Numbers.base1043 PriceData.ledger1043 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1043_0011_piece44 w1043_0011_piece45) (join_windows (step := 24) (j := 23) w1043_0011_piece46 w1043_0011_piece47))

theorem batch1043_0000 : Machine.batch 11 0 Numbers.base1043 PriceData.ledger1043 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1043_0000) w1043_0001) w1043_0002) w1043_0003) w1043_0004) w1043_0005) w1043_0006) w1043_0007) w1043_0008) w1043_0009) w1043_0010) w1043_0011)

private theorem w1046_0000_piece0 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 0=true := by decide +kernel
private theorem w1046_0000_piece1 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 1=true := by decide +kernel
private theorem w1046_0000_piece2 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 2=true := by decide +kernel
private theorem w1046_0000_piece3 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 3=true := by decide +kernel
private theorem w1046_0000 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1046_0000_piece0 w1046_0000_piece1) (join_windows (step := 24) (j := 1) w1046_0000_piece2 w1046_0000_piece3))

private theorem w1046_0001_piece4 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 4=true := by decide +kernel
private theorem w1046_0001_piece5 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 5=true := by decide +kernel
private theorem w1046_0001_piece6 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 6=true := by decide +kernel
private theorem w1046_0001_piece7 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 7=true := by decide +kernel
private theorem w1046_0001 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1046_0001_piece4 w1046_0001_piece5) (join_windows (step := 24) (j := 3) w1046_0001_piece6 w1046_0001_piece7))

private theorem w1046_0002_piece8 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 8=true := by decide +kernel
private theorem w1046_0002_piece9 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 9=true := by decide +kernel
private theorem w1046_0002_piece10 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 10=true := by decide +kernel
private theorem w1046_0002_piece11 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 11=true := by decide +kernel
private theorem w1046_0002 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1046_0002_piece8 w1046_0002_piece9) (join_windows (step := 24) (j := 5) w1046_0002_piece10 w1046_0002_piece11))

private theorem w1046_0003_piece12 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 12=true := by decide +kernel
private theorem w1046_0003_piece13 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 13=true := by decide +kernel
private theorem w1046_0003_piece14 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 14=true := by decide +kernel
private theorem w1046_0003_piece15 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 15=true := by decide +kernel
private theorem w1046_0003 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1046_0003_piece12 w1046_0003_piece13) (join_windows (step := 24) (j := 7) w1046_0003_piece14 w1046_0003_piece15))

private theorem w1046_0004_piece16 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 16=true := by decide +kernel
private theorem w1046_0004_piece17 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 17=true := by decide +kernel
private theorem w1046_0004_piece18 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 18=true := by decide +kernel
private theorem w1046_0004_piece19 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 19=true := by decide +kernel
private theorem w1046_0004 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1046_0004_piece16 w1046_0004_piece17) (join_windows (step := 24) (j := 9) w1046_0004_piece18 w1046_0004_piece19))

private theorem w1046_0005_piece20 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 20=true := by decide +kernel
private theorem w1046_0005_piece21 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 21=true := by decide +kernel
private theorem w1046_0005_piece22 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 22=true := by decide +kernel
private theorem w1046_0005_piece23 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 23=true := by decide +kernel
private theorem w1046_0005 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1046_0005_piece20 w1046_0005_piece21) (join_windows (step := 24) (j := 11) w1046_0005_piece22 w1046_0005_piece23))

private theorem w1046_0006_piece24 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 24=true := by decide +kernel
private theorem w1046_0006_piece25 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 25=true := by decide +kernel
private theorem w1046_0006_piece26 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 26=true := by decide +kernel
private theorem w1046_0006_piece27 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 27=true := by decide +kernel
private theorem w1046_0006 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1046_0006_piece24 w1046_0006_piece25) (join_windows (step := 24) (j := 13) w1046_0006_piece26 w1046_0006_piece27))

private theorem w1046_0007_piece28 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 28=true := by decide +kernel
private theorem w1046_0007_piece29 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 29=true := by decide +kernel
private theorem w1046_0007_piece30 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 30=true := by decide +kernel
private theorem w1046_0007_piece31 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 31=true := by decide +kernel
private theorem w1046_0007 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1046_0007_piece28 w1046_0007_piece29) (join_windows (step := 24) (j := 15) w1046_0007_piece30 w1046_0007_piece31))

private theorem w1046_0008_piece32 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 32=true := by decide +kernel
private theorem w1046_0008_piece33 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 33=true := by decide +kernel
private theorem w1046_0008_piece34 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 34=true := by decide +kernel
private theorem w1046_0008_piece35 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 35=true := by decide +kernel
private theorem w1046_0008 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1046_0008_piece32 w1046_0008_piece33) (join_windows (step := 24) (j := 17) w1046_0008_piece34 w1046_0008_piece35))

private theorem w1046_0009_piece36 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 36=true := by decide +kernel
private theorem w1046_0009_piece37 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 37=true := by decide +kernel
private theorem w1046_0009_piece38 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 38=true := by decide +kernel
private theorem w1046_0009_piece39 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 39=true := by decide +kernel
private theorem w1046_0009 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1046_0009_piece36 w1046_0009_piece37) (join_windows (step := 24) (j := 19) w1046_0009_piece38 w1046_0009_piece39))

private theorem w1046_0010_piece40 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 40=true := by decide +kernel
private theorem w1046_0010_piece41 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 41=true := by decide +kernel
private theorem w1046_0010_piece42 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 42=true := by decide +kernel
private theorem w1046_0010_piece43 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 43=true := by decide +kernel
private theorem w1046_0010 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1046_0010_piece40 w1046_0010_piece41) (join_windows (step := 24) (j := 21) w1046_0010_piece42 w1046_0010_piece43))

private theorem w1046_0011_piece44 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 44=true := by decide +kernel
private theorem w1046_0011_piece45 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 45=true := by decide +kernel
private theorem w1046_0011_piece46 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 46=true := by decide +kernel
private theorem w1046_0011_piece47 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 24 47=true := by decide +kernel
private theorem w1046_0011 : Machine.window 11 0 Numbers.base1046 PriceData.ledger1046 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1046_0011_piece44 w1046_0011_piece45) (join_windows (step := 24) (j := 23) w1046_0011_piece46 w1046_0011_piece47))

theorem batch1046_0000 : Machine.batch 11 0 Numbers.base1046 PriceData.ledger1046 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1046_0000) w1046_0001) w1046_0002) w1046_0003) w1046_0004) w1046_0005) w1046_0006) w1046_0007) w1046_0008) w1046_0009) w1046_0010) w1046_0011)

private theorem w1125_0000_piece0 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 0=true := by decide +kernel
private theorem w1125_0000_piece1 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 1=true := by decide +kernel
private theorem w1125_0000 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 0=true :=
  (join_windows (step := 48) (j := 0) w1125_0000_piece0 w1125_0000_piece1)

private theorem w1125_0001_piece2 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 2=true := by decide +kernel
private theorem w1125_0001_piece3 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 3=true := by decide +kernel
private theorem w1125_0001 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 1=true :=
  (join_windows (step := 48) (j := 1) w1125_0001_piece2 w1125_0001_piece3)

private theorem w1125_0002_piece4 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 4=true := by decide +kernel
private theorem w1125_0002_piece5 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 5=true := by decide +kernel
private theorem w1125_0002 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 2=true :=
  (join_windows (step := 48) (j := 2) w1125_0002_piece4 w1125_0002_piece5)

private theorem w1125_0003_piece6 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 6=true := by decide +kernel
private theorem w1125_0003_piece7 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 7=true := by decide +kernel
private theorem w1125_0003 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 3=true :=
  (join_windows (step := 48) (j := 3) w1125_0003_piece6 w1125_0003_piece7)

private theorem w1125_0004_piece8 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 8=true := by decide +kernel
private theorem w1125_0004_piece9 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 9=true := by decide +kernel
private theorem w1125_0004 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 4=true :=
  (join_windows (step := 48) (j := 4) w1125_0004_piece8 w1125_0004_piece9)

private theorem w1125_0005_piece10 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 10=true := by decide +kernel
private theorem w1125_0005_piece11 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 11=true := by decide +kernel
private theorem w1125_0005 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 5=true :=
  (join_windows (step := 48) (j := 5) w1125_0005_piece10 w1125_0005_piece11)

private theorem w1125_0006_piece12 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 12=true := by decide +kernel
private theorem w1125_0006_piece13 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 13=true := by decide +kernel
private theorem w1125_0006 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 6=true :=
  (join_windows (step := 48) (j := 6) w1125_0006_piece12 w1125_0006_piece13)

private theorem w1125_0007_piece14 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 14=true := by decide +kernel
private theorem w1125_0007_piece15 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 15=true := by decide +kernel
private theorem w1125_0007 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 7=true :=
  (join_windows (step := 48) (j := 7) w1125_0007_piece14 w1125_0007_piece15)

private theorem w1125_0008_piece16 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 16=true := by decide +kernel
private theorem w1125_0008_piece17 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 17=true := by decide +kernel
private theorem w1125_0008 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 8=true :=
  (join_windows (step := 48) (j := 8) w1125_0008_piece16 w1125_0008_piece17)

private theorem w1125_0009_piece18 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 18=true := by decide +kernel
private theorem w1125_0009_piece19 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 19=true := by decide +kernel
private theorem w1125_0009 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 9=true :=
  (join_windows (step := 48) (j := 9) w1125_0009_piece18 w1125_0009_piece19)

private theorem w1125_0010_piece20 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 20=true := by decide +kernel
private theorem w1125_0010_piece21 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 21=true := by decide +kernel
private theorem w1125_0010 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 10=true :=
  (join_windows (step := 48) (j := 10) w1125_0010_piece20 w1125_0010_piece21)

private theorem w1125_0011_piece22 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 22=true := by decide +kernel
private theorem w1125_0011_piece23 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 23=true := by decide +kernel
private theorem w1125_0011 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 11=true :=
  (join_windows (step := 48) (j := 11) w1125_0011_piece22 w1125_0011_piece23)

private theorem w1125_0012_piece24 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 24=true := by decide +kernel
private theorem w1125_0012_piece25 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 48 25=true := by decide +kernel
private theorem w1125_0012 : Machine.window 10 0 Numbers.base1125 PriceData.ledger1125 96 12=true :=
  (join_windows (step := 48) (j := 12) w1125_0012_piece24 w1125_0012_piece25)

theorem batch1125_0000 : Machine.batch 10 0 Numbers.base1125 PriceData.ledger1125 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1125_0000) w1125_0001) w1125_0002) w1125_0003) w1125_0004) w1125_0005) w1125_0006) w1125_0007) w1125_0008) w1125_0009) w1125_0010) w1125_0011) w1125_0012)

end Levine.BookPair.IntegerChecks
