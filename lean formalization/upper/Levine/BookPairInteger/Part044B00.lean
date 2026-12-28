import Levine.BookPairNumbers.Part044
import Levine.BookPairPriceData.Part044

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

private theorem w1030_0000_piece0 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 0=true := by decide +kernel
private theorem w1030_0000_piece1 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 1=true := by decide +kernel
private theorem w1030_0000 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 0=true :=
  (join_windows (step := 48) (j := 0) w1030_0000_piece0 w1030_0000_piece1)

private theorem w1030_0001_piece2 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 2=true := by decide +kernel
private theorem w1030_0001_piece3 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 3=true := by decide +kernel
private theorem w1030_0001 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 1=true :=
  (join_windows (step := 48) (j := 1) w1030_0001_piece2 w1030_0001_piece3)

private theorem w1030_0002_piece4 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 4=true := by decide +kernel
private theorem w1030_0002_piece5 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 5=true := by decide +kernel
private theorem w1030_0002 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 2=true :=
  (join_windows (step := 48) (j := 2) w1030_0002_piece4 w1030_0002_piece5)

private theorem w1030_0003_piece6 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 6=true := by decide +kernel
private theorem w1030_0003_piece7 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 7=true := by decide +kernel
private theorem w1030_0003 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 3=true :=
  (join_windows (step := 48) (j := 3) w1030_0003_piece6 w1030_0003_piece7)

private theorem w1030_0004_piece8 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 8=true := by decide +kernel
private theorem w1030_0004_piece9 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 9=true := by decide +kernel
private theorem w1030_0004 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 4=true :=
  (join_windows (step := 48) (j := 4) w1030_0004_piece8 w1030_0004_piece9)

private theorem w1030_0005_piece10 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 10=true := by decide +kernel
private theorem w1030_0005_piece11 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 11=true := by decide +kernel
private theorem w1030_0005 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 5=true :=
  (join_windows (step := 48) (j := 5) w1030_0005_piece10 w1030_0005_piece11)

private theorem w1030_0006_piece12 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 12=true := by decide +kernel
private theorem w1030_0006_piece13 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 13=true := by decide +kernel
private theorem w1030_0006 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 6=true :=
  (join_windows (step := 48) (j := 6) w1030_0006_piece12 w1030_0006_piece13)

private theorem w1030_0007_piece14 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 14=true := by decide +kernel
private theorem w1030_0007_piece15 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 15=true := by decide +kernel
private theorem w1030_0007 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 7=true :=
  (join_windows (step := 48) (j := 7) w1030_0007_piece14 w1030_0007_piece15)

private theorem w1030_0008_piece16 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 16=true := by decide +kernel
private theorem w1030_0008_piece17 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 17=true := by decide +kernel
private theorem w1030_0008 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 8=true :=
  (join_windows (step := 48) (j := 8) w1030_0008_piece16 w1030_0008_piece17)

private theorem w1030_0009_piece18 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 18=true := by decide +kernel
private theorem w1030_0009_piece19 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 48 19=true := by decide +kernel
private theorem w1030_0009 : Machine.window 10 0 Numbers.base1030 PriceData.ledger1030 96 9=true :=
  (join_windows (step := 48) (j := 9) w1030_0009_piece18 w1030_0009_piece19)

theorem batch1030_0000 : Machine.batch 10 0 Numbers.base1030 PriceData.ledger1030 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1030_0000) w1030_0001) w1030_0002) w1030_0003) w1030_0004) w1030_0005) w1030_0006) w1030_0007) w1030_0008) w1030_0009)

private theorem w1038_0000_piece0 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 0=true := by decide +kernel
private theorem w1038_0000_piece1 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 1=true := by decide +kernel
private theorem w1038_0000 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 0=true :=
  (join_windows (step := 48) (j := 0) w1038_0000_piece0 w1038_0000_piece1)

private theorem w1038_0001_piece2 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 2=true := by decide +kernel
private theorem w1038_0001_piece3 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 3=true := by decide +kernel
private theorem w1038_0001 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 1=true :=
  (join_windows (step := 48) (j := 1) w1038_0001_piece2 w1038_0001_piece3)

private theorem w1038_0002_piece4 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 4=true := by decide +kernel
private theorem w1038_0002_piece5 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 5=true := by decide +kernel
private theorem w1038_0002 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 2=true :=
  (join_windows (step := 48) (j := 2) w1038_0002_piece4 w1038_0002_piece5)

private theorem w1038_0003_piece6 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 6=true := by decide +kernel
private theorem w1038_0003_piece7 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 7=true := by decide +kernel
private theorem w1038_0003 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 3=true :=
  (join_windows (step := 48) (j := 3) w1038_0003_piece6 w1038_0003_piece7)

private theorem w1038_0004_piece8 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 8=true := by decide +kernel
private theorem w1038_0004_piece9 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 9=true := by decide +kernel
private theorem w1038_0004 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 4=true :=
  (join_windows (step := 48) (j := 4) w1038_0004_piece8 w1038_0004_piece9)

private theorem w1038_0005_piece10 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 10=true := by decide +kernel
private theorem w1038_0005_piece11 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 11=true := by decide +kernel
private theorem w1038_0005 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 5=true :=
  (join_windows (step := 48) (j := 5) w1038_0005_piece10 w1038_0005_piece11)

private theorem w1038_0006_piece12 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 12=true := by decide +kernel
private theorem w1038_0006_piece13 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 13=true := by decide +kernel
private theorem w1038_0006 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 6=true :=
  (join_windows (step := 48) (j := 6) w1038_0006_piece12 w1038_0006_piece13)

private theorem w1038_0007_piece14 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 14=true := by decide +kernel
private theorem w1038_0007_piece15 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 15=true := by decide +kernel
private theorem w1038_0007 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 7=true :=
  (join_windows (step := 48) (j := 7) w1038_0007_piece14 w1038_0007_piece15)

private theorem w1038_0008_piece16 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 16=true := by decide +kernel
private theorem w1038_0008_piece17 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 17=true := by decide +kernel
private theorem w1038_0008 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 8=true :=
  (join_windows (step := 48) (j := 8) w1038_0008_piece16 w1038_0008_piece17)

private theorem w1038_0009_piece18 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 18=true := by decide +kernel
private theorem w1038_0009_piece19 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 48 19=true := by decide +kernel
private theorem w1038_0009 : Machine.window 10 0 Numbers.base1038 PriceData.ledger1038 96 9=true :=
  (join_windows (step := 48) (j := 9) w1038_0009_piece18 w1038_0009_piece19)

theorem batch1038_0000 : Machine.batch 10 0 Numbers.base1038 PriceData.ledger1038 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1038_0000) w1038_0001) w1038_0002) w1038_0003) w1038_0004) w1038_0005) w1038_0006) w1038_0007) w1038_0008) w1038_0009)

private theorem w1033_0000_piece0 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 0=true := by decide +kernel
private theorem w1033_0000_piece1 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 1=true := by decide +kernel
private theorem w1033_0000 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 0=true :=
  (join_windows (step := 48) (j := 0) w1033_0000_piece0 w1033_0000_piece1)

private theorem w1033_0001_piece2 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 2=true := by decide +kernel
private theorem w1033_0001_piece3 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 3=true := by decide +kernel
private theorem w1033_0001 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 1=true :=
  (join_windows (step := 48) (j := 1) w1033_0001_piece2 w1033_0001_piece3)

private theorem w1033_0002_piece4 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 4=true := by decide +kernel
private theorem w1033_0002_piece5 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 5=true := by decide +kernel
private theorem w1033_0002 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 2=true :=
  (join_windows (step := 48) (j := 2) w1033_0002_piece4 w1033_0002_piece5)

private theorem w1033_0003_piece6 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 6=true := by decide +kernel
private theorem w1033_0003_piece7 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 7=true := by decide +kernel
private theorem w1033_0003 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 3=true :=
  (join_windows (step := 48) (j := 3) w1033_0003_piece6 w1033_0003_piece7)

private theorem w1033_0004_piece8 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 8=true := by decide +kernel
private theorem w1033_0004_piece9 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 9=true := by decide +kernel
private theorem w1033_0004 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 4=true :=
  (join_windows (step := 48) (j := 4) w1033_0004_piece8 w1033_0004_piece9)

private theorem w1033_0005_piece10 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 10=true := by decide +kernel
private theorem w1033_0005_piece11 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 11=true := by decide +kernel
private theorem w1033_0005 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 5=true :=
  (join_windows (step := 48) (j := 5) w1033_0005_piece10 w1033_0005_piece11)

private theorem w1033_0006_piece12 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 12=true := by decide +kernel
private theorem w1033_0006_piece13 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 13=true := by decide +kernel
private theorem w1033_0006 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 6=true :=
  (join_windows (step := 48) (j := 6) w1033_0006_piece12 w1033_0006_piece13)

private theorem w1033_0007_piece14 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 14=true := by decide +kernel
private theorem w1033_0007_piece15 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 15=true := by decide +kernel
private theorem w1033_0007 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 7=true :=
  (join_windows (step := 48) (j := 7) w1033_0007_piece14 w1033_0007_piece15)

private theorem w1033_0008_piece16 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 16=true := by decide +kernel
private theorem w1033_0008_piece17 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 17=true := by decide +kernel
private theorem w1033_0008 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 8=true :=
  (join_windows (step := 48) (j := 8) w1033_0008_piece16 w1033_0008_piece17)

private theorem w1033_0009_piece18 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 18=true := by decide +kernel
private theorem w1033_0009_piece19 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 48 19=true := by decide +kernel
private theorem w1033_0009 : Machine.window 10 0 Numbers.base1033 PriceData.ledger1033 96 9=true :=
  (join_windows (step := 48) (j := 9) w1033_0009_piece18 w1033_0009_piece19)

theorem batch1033_0000 : Machine.batch 10 0 Numbers.base1033 PriceData.ledger1033 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1033_0000) w1033_0001) w1033_0002) w1033_0003) w1033_0004) w1033_0005) w1033_0006) w1033_0007) w1033_0008) w1033_0009)

private theorem w1031_0000_piece0 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 0=true := by decide +kernel
private theorem w1031_0000_piece1 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 1=true := by decide +kernel
private theorem w1031_0000 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 0=true :=
  (join_windows (step := 48) (j := 0) w1031_0000_piece0 w1031_0000_piece1)

private theorem w1031_0001_piece2 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 2=true := by decide +kernel
private theorem w1031_0001_piece3 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 3=true := by decide +kernel
private theorem w1031_0001 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 1=true :=
  (join_windows (step := 48) (j := 1) w1031_0001_piece2 w1031_0001_piece3)

private theorem w1031_0002_piece4 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 4=true := by decide +kernel
private theorem w1031_0002_piece5 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 5=true := by decide +kernel
private theorem w1031_0002 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 2=true :=
  (join_windows (step := 48) (j := 2) w1031_0002_piece4 w1031_0002_piece5)

private theorem w1031_0003_piece6 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 6=true := by decide +kernel
private theorem w1031_0003_piece7 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 7=true := by decide +kernel
private theorem w1031_0003 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 3=true :=
  (join_windows (step := 48) (j := 3) w1031_0003_piece6 w1031_0003_piece7)

private theorem w1031_0004_piece8 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 8=true := by decide +kernel
private theorem w1031_0004_piece9 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 9=true := by decide +kernel
private theorem w1031_0004 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 4=true :=
  (join_windows (step := 48) (j := 4) w1031_0004_piece8 w1031_0004_piece9)

private theorem w1031_0005_piece10 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 10=true := by decide +kernel
private theorem w1031_0005_piece11 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 11=true := by decide +kernel
private theorem w1031_0005 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 5=true :=
  (join_windows (step := 48) (j := 5) w1031_0005_piece10 w1031_0005_piece11)

private theorem w1031_0006_piece12 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 12=true := by decide +kernel
private theorem w1031_0006_piece13 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 13=true := by decide +kernel
private theorem w1031_0006 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 6=true :=
  (join_windows (step := 48) (j := 6) w1031_0006_piece12 w1031_0006_piece13)

private theorem w1031_0007_piece14 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 14=true := by decide +kernel
private theorem w1031_0007_piece15 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 15=true := by decide +kernel
private theorem w1031_0007 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 7=true :=
  (join_windows (step := 48) (j := 7) w1031_0007_piece14 w1031_0007_piece15)

private theorem w1031_0008_piece16 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 16=true := by decide +kernel
private theorem w1031_0008_piece17 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 17=true := by decide +kernel
private theorem w1031_0008 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 8=true :=
  (join_windows (step := 48) (j := 8) w1031_0008_piece16 w1031_0008_piece17)

private theorem w1031_0009_piece18 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 18=true := by decide +kernel
private theorem w1031_0009_piece19 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 48 19=true := by decide +kernel
private theorem w1031_0009 : Machine.window 10 0 Numbers.base1031 PriceData.ledger1031 96 9=true :=
  (join_windows (step := 48) (j := 9) w1031_0009_piece18 w1031_0009_piece19)

theorem batch1031_0000 : Machine.batch 10 0 Numbers.base1031 PriceData.ledger1031 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1031_0000) w1031_0001) w1031_0002) w1031_0003) w1031_0004) w1031_0005) w1031_0006) w1031_0007) w1031_0008) w1031_0009)

private theorem w1039_0000_piece0 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 0=true := by decide +kernel
private theorem w1039_0000_piece1 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 1=true := by decide +kernel
private theorem w1039_0000 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 0=true :=
  (join_windows (step := 48) (j := 0) w1039_0000_piece0 w1039_0000_piece1)

private theorem w1039_0001_piece2 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 2=true := by decide +kernel
private theorem w1039_0001_piece3 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 3=true := by decide +kernel
private theorem w1039_0001 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 1=true :=
  (join_windows (step := 48) (j := 1) w1039_0001_piece2 w1039_0001_piece3)

private theorem w1039_0002_piece4 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 4=true := by decide +kernel
private theorem w1039_0002_piece5 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 5=true := by decide +kernel
private theorem w1039_0002 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 2=true :=
  (join_windows (step := 48) (j := 2) w1039_0002_piece4 w1039_0002_piece5)

private theorem w1039_0003_piece6 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 6=true := by decide +kernel
private theorem w1039_0003_piece7 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 7=true := by decide +kernel
private theorem w1039_0003 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 3=true :=
  (join_windows (step := 48) (j := 3) w1039_0003_piece6 w1039_0003_piece7)

private theorem w1039_0004_piece8 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 8=true := by decide +kernel
private theorem w1039_0004_piece9 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 9=true := by decide +kernel
private theorem w1039_0004 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 4=true :=
  (join_windows (step := 48) (j := 4) w1039_0004_piece8 w1039_0004_piece9)

private theorem w1039_0005_piece10 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 10=true := by decide +kernel
private theorem w1039_0005_piece11 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 11=true := by decide +kernel
private theorem w1039_0005 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 5=true :=
  (join_windows (step := 48) (j := 5) w1039_0005_piece10 w1039_0005_piece11)

private theorem w1039_0006_piece12 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 12=true := by decide +kernel
private theorem w1039_0006_piece13 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 13=true := by decide +kernel
private theorem w1039_0006 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 6=true :=
  (join_windows (step := 48) (j := 6) w1039_0006_piece12 w1039_0006_piece13)

private theorem w1039_0007_piece14 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 14=true := by decide +kernel
private theorem w1039_0007_piece15 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 15=true := by decide +kernel
private theorem w1039_0007 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 7=true :=
  (join_windows (step := 48) (j := 7) w1039_0007_piece14 w1039_0007_piece15)

private theorem w1039_0008_piece16 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 16=true := by decide +kernel
private theorem w1039_0008_piece17 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 17=true := by decide +kernel
private theorem w1039_0008 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 8=true :=
  (join_windows (step := 48) (j := 8) w1039_0008_piece16 w1039_0008_piece17)

private theorem w1039_0009_piece18 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 18=true := by decide +kernel
private theorem w1039_0009_piece19 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 48 19=true := by decide +kernel
private theorem w1039_0009 : Machine.window 10 0 Numbers.base1039 PriceData.ledger1039 96 9=true :=
  (join_windows (step := 48) (j := 9) w1039_0009_piece18 w1039_0009_piece19)

theorem batch1039_0000 : Machine.batch 10 0 Numbers.base1039 PriceData.ledger1039 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1039_0000) w1039_0001) w1039_0002) w1039_0003) w1039_0004) w1039_0005) w1039_0006) w1039_0007) w1039_0008) w1039_0009)

private theorem w1023_0000_piece0 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 0=true := by decide +kernel
private theorem w1023_0000_piece1 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 1=true := by decide +kernel
private theorem w1023_0000 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 0=true :=
  (join_windows (step := 48) (j := 0) w1023_0000_piece0 w1023_0000_piece1)

private theorem w1023_0001_piece2 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 2=true := by decide +kernel
private theorem w1023_0001_piece3 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 3=true := by decide +kernel
private theorem w1023_0001 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 1=true :=
  (join_windows (step := 48) (j := 1) w1023_0001_piece2 w1023_0001_piece3)

private theorem w1023_0002_piece4 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 4=true := by decide +kernel
private theorem w1023_0002_piece5 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 5=true := by decide +kernel
private theorem w1023_0002 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 2=true :=
  (join_windows (step := 48) (j := 2) w1023_0002_piece4 w1023_0002_piece5)

private theorem w1023_0003_piece6 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 6=true := by decide +kernel
private theorem w1023_0003_piece7 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 7=true := by decide +kernel
private theorem w1023_0003 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 3=true :=
  (join_windows (step := 48) (j := 3) w1023_0003_piece6 w1023_0003_piece7)

private theorem w1023_0004_piece8 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 8=true := by decide +kernel
private theorem w1023_0004_piece9 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 9=true := by decide +kernel
private theorem w1023_0004 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 4=true :=
  (join_windows (step := 48) (j := 4) w1023_0004_piece8 w1023_0004_piece9)

private theorem w1023_0005_piece10 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 10=true := by decide +kernel
private theorem w1023_0005_piece11 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 11=true := by decide +kernel
private theorem w1023_0005 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 5=true :=
  (join_windows (step := 48) (j := 5) w1023_0005_piece10 w1023_0005_piece11)

private theorem w1023_0006_piece12 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 12=true := by decide +kernel
private theorem w1023_0006_piece13 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 13=true := by decide +kernel
private theorem w1023_0006 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 6=true :=
  (join_windows (step := 48) (j := 6) w1023_0006_piece12 w1023_0006_piece13)

private theorem w1023_0007_piece14 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 14=true := by decide +kernel
private theorem w1023_0007_piece15 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 15=true := by decide +kernel
private theorem w1023_0007 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 7=true :=
  (join_windows (step := 48) (j := 7) w1023_0007_piece14 w1023_0007_piece15)

private theorem w1023_0008_piece16 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 16=true := by decide +kernel
private theorem w1023_0008_piece17 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 17=true := by decide +kernel
private theorem w1023_0008 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 8=true :=
  (join_windows (step := 48) (j := 8) w1023_0008_piece16 w1023_0008_piece17)

private theorem w1023_0009_piece18 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 18=true := by decide +kernel
private theorem w1023_0009_piece19 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 19=true := by decide +kernel
private theorem w1023_0009 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 9=true :=
  (join_windows (step := 48) (j := 9) w1023_0009_piece18 w1023_0009_piece19)

private theorem w1023_0010_piece20 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 20=true := by decide +kernel
private theorem w1023_0010_piece21 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 48 21=true := by decide +kernel
private theorem w1023_0010 : Machine.window 10 0 Numbers.base1023 PriceData.ledger1023 96 10=true :=
  (join_windows (step := 48) (j := 10) w1023_0010_piece20 w1023_0010_piece21)

theorem batch1023_0000 : Machine.batch 10 0 Numbers.base1023 PriceData.ledger1023 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1023_0000) w1023_0001) w1023_0002) w1023_0003) w1023_0004) w1023_0005) w1023_0006) w1023_0007) w1023_0008) w1023_0009) w1023_0010)

private theorem w1036_0000_piece0 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 0=true := by decide +kernel
private theorem w1036_0000_piece1 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 1=true := by decide +kernel
private theorem w1036_0000_piece2 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 2=true := by decide +kernel
private theorem w1036_0000_piece3 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 3=true := by decide +kernel
private theorem w1036_0000 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1036_0000_piece0 w1036_0000_piece1) (join_windows (step := 24) (j := 1) w1036_0000_piece2 w1036_0000_piece3))

private theorem w1036_0001_piece4 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 4=true := by decide +kernel
private theorem w1036_0001_piece5 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 5=true := by decide +kernel
private theorem w1036_0001_piece6 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 6=true := by decide +kernel
private theorem w1036_0001_piece7 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 7=true := by decide +kernel
private theorem w1036_0001 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1036_0001_piece4 w1036_0001_piece5) (join_windows (step := 24) (j := 3) w1036_0001_piece6 w1036_0001_piece7))

private theorem w1036_0002_piece8 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 8=true := by decide +kernel
private theorem w1036_0002_piece9 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 9=true := by decide +kernel
private theorem w1036_0002_piece10 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 10=true := by decide +kernel
private theorem w1036_0002_piece11 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 11=true := by decide +kernel
private theorem w1036_0002 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1036_0002_piece8 w1036_0002_piece9) (join_windows (step := 24) (j := 5) w1036_0002_piece10 w1036_0002_piece11))

private theorem w1036_0003_piece12 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 12=true := by decide +kernel
private theorem w1036_0003_piece13 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 13=true := by decide +kernel
private theorem w1036_0003_piece14 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 14=true := by decide +kernel
private theorem w1036_0003_piece15 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 15=true := by decide +kernel
private theorem w1036_0003 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1036_0003_piece12 w1036_0003_piece13) (join_windows (step := 24) (j := 7) w1036_0003_piece14 w1036_0003_piece15))

private theorem w1036_0004_piece16 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 16=true := by decide +kernel
private theorem w1036_0004_piece17 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 17=true := by decide +kernel
private theorem w1036_0004_piece18 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 18=true := by decide +kernel
private theorem w1036_0004_piece19 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 19=true := by decide +kernel
private theorem w1036_0004 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1036_0004_piece16 w1036_0004_piece17) (join_windows (step := 24) (j := 9) w1036_0004_piece18 w1036_0004_piece19))

private theorem w1036_0005_piece20 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 20=true := by decide +kernel
private theorem w1036_0005_piece21 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 21=true := by decide +kernel
private theorem w1036_0005_piece22 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 22=true := by decide +kernel
private theorem w1036_0005_piece23 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 23=true := by decide +kernel
private theorem w1036_0005 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1036_0005_piece20 w1036_0005_piece21) (join_windows (step := 24) (j := 11) w1036_0005_piece22 w1036_0005_piece23))

private theorem w1036_0006_piece24 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 24=true := by decide +kernel
private theorem w1036_0006_piece25 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 25=true := by decide +kernel
private theorem w1036_0006_piece26 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 26=true := by decide +kernel
private theorem w1036_0006_piece27 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 27=true := by decide +kernel
private theorem w1036_0006 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1036_0006_piece24 w1036_0006_piece25) (join_windows (step := 24) (j := 13) w1036_0006_piece26 w1036_0006_piece27))

private theorem w1036_0007_piece28 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 28=true := by decide +kernel
private theorem w1036_0007_piece29 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 29=true := by decide +kernel
private theorem w1036_0007_piece30 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 30=true := by decide +kernel
private theorem w1036_0007_piece31 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 31=true := by decide +kernel
private theorem w1036_0007 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1036_0007_piece28 w1036_0007_piece29) (join_windows (step := 24) (j := 15) w1036_0007_piece30 w1036_0007_piece31))

private theorem w1036_0008_piece32 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 32=true := by decide +kernel
private theorem w1036_0008_piece33 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 33=true := by decide +kernel
private theorem w1036_0008_piece34 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 34=true := by decide +kernel
private theorem w1036_0008_piece35 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 35=true := by decide +kernel
private theorem w1036_0008 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1036_0008_piece32 w1036_0008_piece33) (join_windows (step := 24) (j := 17) w1036_0008_piece34 w1036_0008_piece35))

private theorem w1036_0009_piece36 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 36=true := by decide +kernel
private theorem w1036_0009_piece37 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 37=true := by decide +kernel
private theorem w1036_0009_piece38 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 38=true := by decide +kernel
private theorem w1036_0009_piece39 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 39=true := by decide +kernel
private theorem w1036_0009 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1036_0009_piece36 w1036_0009_piece37) (join_windows (step := 24) (j := 19) w1036_0009_piece38 w1036_0009_piece39))

private theorem w1036_0010_piece40 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 40=true := by decide +kernel
private theorem w1036_0010_piece41 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 41=true := by decide +kernel
private theorem w1036_0010_piece42 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 42=true := by decide +kernel
private theorem w1036_0010_piece43 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 43=true := by decide +kernel
private theorem w1036_0010 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1036_0010_piece40 w1036_0010_piece41) (join_windows (step := 24) (j := 21) w1036_0010_piece42 w1036_0010_piece43))

private theorem w1036_0011_piece44 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 44=true := by decide +kernel
private theorem w1036_0011_piece45 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 45=true := by decide +kernel
private theorem w1036_0011_piece46 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 46=true := by decide +kernel
private theorem w1036_0011_piece47 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 24 47=true := by decide +kernel
private theorem w1036_0011 : Machine.window 11 0 Numbers.base1036 PriceData.ledger1036 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1036_0011_piece44 w1036_0011_piece45) (join_windows (step := 24) (j := 23) w1036_0011_piece46 w1036_0011_piece47))

theorem batch1036_0000 : Machine.batch 11 0 Numbers.base1036 PriceData.ledger1036 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1036_0000) w1036_0001) w1036_0002) w1036_0003) w1036_0004) w1036_0005) w1036_0006) w1036_0007) w1036_0008) w1036_0009) w1036_0010) w1036_0011)

end Levine.BookPair.IntegerChecks
