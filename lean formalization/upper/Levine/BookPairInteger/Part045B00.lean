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

private theorem w1122_0000_piece0 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 0=true := by decide +kernel
private theorem w1122_0000_piece1 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 1=true := by decide +kernel
private theorem w1122_0000 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 0=true :=
  (join_windows (step := 48) (j := 0) w1122_0000_piece0 w1122_0000_piece1)

private theorem w1122_0001_piece2 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 2=true := by decide +kernel
private theorem w1122_0001_piece3 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 3=true := by decide +kernel
private theorem w1122_0001 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 1=true :=
  (join_windows (step := 48) (j := 1) w1122_0001_piece2 w1122_0001_piece3)

private theorem w1122_0002_piece4 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 4=true := by decide +kernel
private theorem w1122_0002_piece5 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 5=true := by decide +kernel
private theorem w1122_0002 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 2=true :=
  (join_windows (step := 48) (j := 2) w1122_0002_piece4 w1122_0002_piece5)

private theorem w1122_0003_piece6 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 6=true := by decide +kernel
private theorem w1122_0003_piece7 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 7=true := by decide +kernel
private theorem w1122_0003 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 3=true :=
  (join_windows (step := 48) (j := 3) w1122_0003_piece6 w1122_0003_piece7)

private theorem w1122_0004_piece8 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 8=true := by decide +kernel
private theorem w1122_0004_piece9 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 9=true := by decide +kernel
private theorem w1122_0004 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 4=true :=
  (join_windows (step := 48) (j := 4) w1122_0004_piece8 w1122_0004_piece9)

private theorem w1122_0005_piece10 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 10=true := by decide +kernel
private theorem w1122_0005_piece11 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 11=true := by decide +kernel
private theorem w1122_0005 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 5=true :=
  (join_windows (step := 48) (j := 5) w1122_0005_piece10 w1122_0005_piece11)

private theorem w1122_0006_piece12 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 12=true := by decide +kernel
private theorem w1122_0006_piece13 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 13=true := by decide +kernel
private theorem w1122_0006 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 6=true :=
  (join_windows (step := 48) (j := 6) w1122_0006_piece12 w1122_0006_piece13)

private theorem w1122_0007_piece14 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 14=true := by decide +kernel
private theorem w1122_0007_piece15 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 15=true := by decide +kernel
private theorem w1122_0007 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 7=true :=
  (join_windows (step := 48) (j := 7) w1122_0007_piece14 w1122_0007_piece15)

private theorem w1122_0008_piece16 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 16=true := by decide +kernel
private theorem w1122_0008_piece17 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 17=true := by decide +kernel
private theorem w1122_0008 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 8=true :=
  (join_windows (step := 48) (j := 8) w1122_0008_piece16 w1122_0008_piece17)

private theorem w1122_0009_piece18 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 18=true := by decide +kernel
private theorem w1122_0009_piece19 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 48 19=true := by decide +kernel
private theorem w1122_0009 : Machine.window 9 0 Numbers.base1122 PriceData.ledger1122 96 9=true :=
  (join_windows (step := 48) (j := 9) w1122_0009_piece18 w1122_0009_piece19)

theorem batch1122_0000 : Machine.batch 9 0 Numbers.base1122 PriceData.ledger1122 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1122_0000) w1122_0001) w1122_0002) w1122_0003) w1122_0004) w1122_0005) w1122_0006) w1122_0007) w1122_0008) w1122_0009)

private theorem w1044_0000_piece0 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 0=true := by decide +kernel
private theorem w1044_0000_piece1 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 1=true := by decide +kernel
private theorem w1044_0000 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 0=true :=
  (join_windows (step := 48) (j := 0) w1044_0000_piece0 w1044_0000_piece1)

private theorem w1044_0001_piece2 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 2=true := by decide +kernel
private theorem w1044_0001_piece3 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 3=true := by decide +kernel
private theorem w1044_0001 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 1=true :=
  (join_windows (step := 48) (j := 1) w1044_0001_piece2 w1044_0001_piece3)

private theorem w1044_0002_piece4 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 4=true := by decide +kernel
private theorem w1044_0002_piece5 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 5=true := by decide +kernel
private theorem w1044_0002 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 2=true :=
  (join_windows (step := 48) (j := 2) w1044_0002_piece4 w1044_0002_piece5)

private theorem w1044_0003_piece6 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 6=true := by decide +kernel
private theorem w1044_0003_piece7 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 7=true := by decide +kernel
private theorem w1044_0003 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 3=true :=
  (join_windows (step := 48) (j := 3) w1044_0003_piece6 w1044_0003_piece7)

private theorem w1044_0004_piece8 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 8=true := by decide +kernel
private theorem w1044_0004_piece9 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 9=true := by decide +kernel
private theorem w1044_0004 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 4=true :=
  (join_windows (step := 48) (j := 4) w1044_0004_piece8 w1044_0004_piece9)

private theorem w1044_0005_piece10 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 10=true := by decide +kernel
private theorem w1044_0005_piece11 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 11=true := by decide +kernel
private theorem w1044_0005 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 5=true :=
  (join_windows (step := 48) (j := 5) w1044_0005_piece10 w1044_0005_piece11)

private theorem w1044_0006_piece12 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 12=true := by decide +kernel
private theorem w1044_0006_piece13 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 13=true := by decide +kernel
private theorem w1044_0006 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 6=true :=
  (join_windows (step := 48) (j := 6) w1044_0006_piece12 w1044_0006_piece13)

private theorem w1044_0007_piece14 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 14=true := by decide +kernel
private theorem w1044_0007_piece15 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 15=true := by decide +kernel
private theorem w1044_0007 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 7=true :=
  (join_windows (step := 48) (j := 7) w1044_0007_piece14 w1044_0007_piece15)

private theorem w1044_0008_piece16 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 16=true := by decide +kernel
private theorem w1044_0008_piece17 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 17=true := by decide +kernel
private theorem w1044_0008 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 8=true :=
  (join_windows (step := 48) (j := 8) w1044_0008_piece16 w1044_0008_piece17)

private theorem w1044_0009_piece18 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 18=true := by decide +kernel
private theorem w1044_0009_piece19 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 48 19=true := by decide +kernel
private theorem w1044_0009 : Machine.window 10 0 Numbers.base1044 PriceData.ledger1044 96 9=true :=
  (join_windows (step := 48) (j := 9) w1044_0009_piece18 w1044_0009_piece19)

theorem batch1044_0000 : Machine.batch 10 0 Numbers.base1044 PriceData.ledger1044 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1044_0000) w1044_0001) w1044_0002) w1044_0003) w1044_0004) w1044_0005) w1044_0006) w1044_0007) w1044_0008) w1044_0009)

private theorem w1103_0000_piece0 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 0=true := by decide +kernel
private theorem w1103_0000_piece1 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 1=true := by decide +kernel
private theorem w1103_0000 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 0=true :=
  (join_windows (step := 48) (j := 0) w1103_0000_piece0 w1103_0000_piece1)

private theorem w1103_0001_piece2 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 2=true := by decide +kernel
private theorem w1103_0001_piece3 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 3=true := by decide +kernel
private theorem w1103_0001 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 1=true :=
  (join_windows (step := 48) (j := 1) w1103_0001_piece2 w1103_0001_piece3)

private theorem w1103_0002_piece4 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 4=true := by decide +kernel
private theorem w1103_0002_piece5 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 5=true := by decide +kernel
private theorem w1103_0002 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 2=true :=
  (join_windows (step := 48) (j := 2) w1103_0002_piece4 w1103_0002_piece5)

private theorem w1103_0003_piece6 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 6=true := by decide +kernel
private theorem w1103_0003_piece7 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 7=true := by decide +kernel
private theorem w1103_0003 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 3=true :=
  (join_windows (step := 48) (j := 3) w1103_0003_piece6 w1103_0003_piece7)

private theorem w1103_0004_piece8 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 8=true := by decide +kernel
private theorem w1103_0004_piece9 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 9=true := by decide +kernel
private theorem w1103_0004 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 4=true :=
  (join_windows (step := 48) (j := 4) w1103_0004_piece8 w1103_0004_piece9)

private theorem w1103_0005_piece10 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 10=true := by decide +kernel
private theorem w1103_0005_piece11 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 11=true := by decide +kernel
private theorem w1103_0005 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 5=true :=
  (join_windows (step := 48) (j := 5) w1103_0005_piece10 w1103_0005_piece11)

private theorem w1103_0006_piece12 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 12=true := by decide +kernel
private theorem w1103_0006_piece13 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 13=true := by decide +kernel
private theorem w1103_0006 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 6=true :=
  (join_windows (step := 48) (j := 6) w1103_0006_piece12 w1103_0006_piece13)

private theorem w1103_0007_piece14 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 14=true := by decide +kernel
private theorem w1103_0007_piece15 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 15=true := by decide +kernel
private theorem w1103_0007 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 7=true :=
  (join_windows (step := 48) (j := 7) w1103_0007_piece14 w1103_0007_piece15)

private theorem w1103_0008_piece16 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 16=true := by decide +kernel
private theorem w1103_0008_piece17 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 17=true := by decide +kernel
private theorem w1103_0008 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 8=true :=
  (join_windows (step := 48) (j := 8) w1103_0008_piece16 w1103_0008_piece17)

private theorem w1103_0009_piece18 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 18=true := by decide +kernel
private theorem w1103_0009_piece19 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 48 19=true := by decide +kernel
private theorem w1103_0009 : Machine.window 9 0 Numbers.base1103 PriceData.ledger1103 96 9=true :=
  (join_windows (step := 48) (j := 9) w1103_0009_piece18 w1103_0009_piece19)

theorem batch1103_0000 : Machine.batch 9 0 Numbers.base1103 PriceData.ledger1103 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1103_0000) w1103_0001) w1103_0002) w1103_0003) w1103_0004) w1103_0005) w1103_0006) w1103_0007) w1103_0008) w1103_0009)

private theorem w1094_0000_piece0 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 0=true := by decide +kernel
private theorem w1094_0000_piece1 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 1=true := by decide +kernel
private theorem w1094_0000 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 0=true :=
  (join_windows (step := 48) (j := 0) w1094_0000_piece0 w1094_0000_piece1)

private theorem w1094_0001_piece2 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 2=true := by decide +kernel
private theorem w1094_0001_piece3 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 3=true := by decide +kernel
private theorem w1094_0001 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 1=true :=
  (join_windows (step := 48) (j := 1) w1094_0001_piece2 w1094_0001_piece3)

private theorem w1094_0002_piece4 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 4=true := by decide +kernel
private theorem w1094_0002_piece5 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 5=true := by decide +kernel
private theorem w1094_0002 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 2=true :=
  (join_windows (step := 48) (j := 2) w1094_0002_piece4 w1094_0002_piece5)

private theorem w1094_0003_piece6 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 6=true := by decide +kernel
private theorem w1094_0003_piece7 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 7=true := by decide +kernel
private theorem w1094_0003 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 3=true :=
  (join_windows (step := 48) (j := 3) w1094_0003_piece6 w1094_0003_piece7)

private theorem w1094_0004_piece8 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 8=true := by decide +kernel
private theorem w1094_0004_piece9 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 9=true := by decide +kernel
private theorem w1094_0004 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 4=true :=
  (join_windows (step := 48) (j := 4) w1094_0004_piece8 w1094_0004_piece9)

private theorem w1094_0005_piece10 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 10=true := by decide +kernel
private theorem w1094_0005_piece11 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 11=true := by decide +kernel
private theorem w1094_0005 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 5=true :=
  (join_windows (step := 48) (j := 5) w1094_0005_piece10 w1094_0005_piece11)

private theorem w1094_0006_piece12 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 12=true := by decide +kernel
private theorem w1094_0006_piece13 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 13=true := by decide +kernel
private theorem w1094_0006 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 6=true :=
  (join_windows (step := 48) (j := 6) w1094_0006_piece12 w1094_0006_piece13)

private theorem w1094_0007_piece14 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 14=true := by decide +kernel
private theorem w1094_0007_piece15 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 15=true := by decide +kernel
private theorem w1094_0007 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 7=true :=
  (join_windows (step := 48) (j := 7) w1094_0007_piece14 w1094_0007_piece15)

private theorem w1094_0008_piece16 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 16=true := by decide +kernel
private theorem w1094_0008_piece17 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 17=true := by decide +kernel
private theorem w1094_0008 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 8=true :=
  (join_windows (step := 48) (j := 8) w1094_0008_piece16 w1094_0008_piece17)

private theorem w1094_0009_piece18 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 18=true := by decide +kernel
private theorem w1094_0009_piece19 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 19=true := by decide +kernel
private theorem w1094_0009 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 9=true :=
  (join_windows (step := 48) (j := 9) w1094_0009_piece18 w1094_0009_piece19)

private theorem w1094_0010_piece20 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 20=true := by decide +kernel
private theorem w1094_0010_piece21 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 48 21=true := by decide +kernel
private theorem w1094_0010 : Machine.window 9 0 Numbers.base1094 PriceData.ledger1094 96 10=true :=
  (join_windows (step := 48) (j := 10) w1094_0010_piece20 w1094_0010_piece21)

theorem batch1094_0000 : Machine.batch 9 0 Numbers.base1094 PriceData.ledger1094 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1094_0000) w1094_0001) w1094_0002) w1094_0003) w1094_0004) w1094_0005) w1094_0006) w1094_0007) w1094_0008) w1094_0009) w1094_0010)

private theorem w1131_0000_piece0 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 0=true := by decide +kernel
private theorem w1131_0000_piece1 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 1=true := by decide +kernel
private theorem w1131_0000 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 0=true :=
  (join_windows (step := 48) (j := 0) w1131_0000_piece0 w1131_0000_piece1)

private theorem w1131_0001_piece2 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 2=true := by decide +kernel
private theorem w1131_0001_piece3 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 3=true := by decide +kernel
private theorem w1131_0001 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 1=true :=
  (join_windows (step := 48) (j := 1) w1131_0001_piece2 w1131_0001_piece3)

private theorem w1131_0002_piece4 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 4=true := by decide +kernel
private theorem w1131_0002_piece5 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 5=true := by decide +kernel
private theorem w1131_0002 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 2=true :=
  (join_windows (step := 48) (j := 2) w1131_0002_piece4 w1131_0002_piece5)

private theorem w1131_0003_piece6 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 6=true := by decide +kernel
private theorem w1131_0003_piece7 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 7=true := by decide +kernel
private theorem w1131_0003 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 3=true :=
  (join_windows (step := 48) (j := 3) w1131_0003_piece6 w1131_0003_piece7)

private theorem w1131_0004_piece8 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 8=true := by decide +kernel
private theorem w1131_0004_piece9 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 9=true := by decide +kernel
private theorem w1131_0004 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 4=true :=
  (join_windows (step := 48) (j := 4) w1131_0004_piece8 w1131_0004_piece9)

private theorem w1131_0005_piece10 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 10=true := by decide +kernel
private theorem w1131_0005_piece11 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 11=true := by decide +kernel
private theorem w1131_0005 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 5=true :=
  (join_windows (step := 48) (j := 5) w1131_0005_piece10 w1131_0005_piece11)

private theorem w1131_0006_piece12 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 12=true := by decide +kernel
private theorem w1131_0006_piece13 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 13=true := by decide +kernel
private theorem w1131_0006 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 6=true :=
  (join_windows (step := 48) (j := 6) w1131_0006_piece12 w1131_0006_piece13)

private theorem w1131_0007_piece14 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 14=true := by decide +kernel
private theorem w1131_0007_piece15 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 15=true := by decide +kernel
private theorem w1131_0007 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 7=true :=
  (join_windows (step := 48) (j := 7) w1131_0007_piece14 w1131_0007_piece15)

private theorem w1131_0008_piece16 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 16=true := by decide +kernel
private theorem w1131_0008_piece17 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 17=true := by decide +kernel
private theorem w1131_0008 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 8=true :=
  (join_windows (step := 48) (j := 8) w1131_0008_piece16 w1131_0008_piece17)

private theorem w1131_0009_piece18 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 18=true := by decide +kernel
private theorem w1131_0009_piece19 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 19=true := by decide +kernel
private theorem w1131_0009 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 9=true :=
  (join_windows (step := 48) (j := 9) w1131_0009_piece18 w1131_0009_piece19)

private theorem w1131_0010_piece20 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 20=true := by decide +kernel
private theorem w1131_0010_piece21 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 48 21=true := by decide +kernel
private theorem w1131_0010 : Machine.window 9 0 Numbers.base1131 PriceData.ledger1131 96 10=true :=
  (join_windows (step := 48) (j := 10) w1131_0010_piece20 w1131_0010_piece21)

theorem batch1131_0000 : Machine.batch 9 0 Numbers.base1131 PriceData.ledger1131 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1131_0000) w1131_0001) w1131_0002) w1131_0003) w1131_0004) w1131_0005) w1131_0006) w1131_0007) w1131_0008) w1131_0009) w1131_0010)

private theorem w1093_0000_piece0 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 0=true := by decide +kernel
private theorem w1093_0000_piece1 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 1=true := by decide +kernel
private theorem w1093_0000 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 0=true :=
  (join_windows (step := 48) (j := 0) w1093_0000_piece0 w1093_0000_piece1)

private theorem w1093_0001_piece2 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 2=true := by decide +kernel
private theorem w1093_0001_piece3 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 3=true := by decide +kernel
private theorem w1093_0001 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 1=true :=
  (join_windows (step := 48) (j := 1) w1093_0001_piece2 w1093_0001_piece3)

private theorem w1093_0002_piece4 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 4=true := by decide +kernel
private theorem w1093_0002_piece5 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 5=true := by decide +kernel
private theorem w1093_0002 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 2=true :=
  (join_windows (step := 48) (j := 2) w1093_0002_piece4 w1093_0002_piece5)

private theorem w1093_0003_piece6 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 6=true := by decide +kernel
private theorem w1093_0003_piece7 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 7=true := by decide +kernel
private theorem w1093_0003 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 3=true :=
  (join_windows (step := 48) (j := 3) w1093_0003_piece6 w1093_0003_piece7)

private theorem w1093_0004_piece8 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 8=true := by decide +kernel
private theorem w1093_0004_piece9 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 9=true := by decide +kernel
private theorem w1093_0004 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 4=true :=
  (join_windows (step := 48) (j := 4) w1093_0004_piece8 w1093_0004_piece9)

private theorem w1093_0005_piece10 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 10=true := by decide +kernel
private theorem w1093_0005_piece11 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 11=true := by decide +kernel
private theorem w1093_0005 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 5=true :=
  (join_windows (step := 48) (j := 5) w1093_0005_piece10 w1093_0005_piece11)

private theorem w1093_0006_piece12 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 12=true := by decide +kernel
private theorem w1093_0006_piece13 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 13=true := by decide +kernel
private theorem w1093_0006 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 6=true :=
  (join_windows (step := 48) (j := 6) w1093_0006_piece12 w1093_0006_piece13)

private theorem w1093_0007_piece14 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 14=true := by decide +kernel
private theorem w1093_0007_piece15 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 15=true := by decide +kernel
private theorem w1093_0007 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 7=true :=
  (join_windows (step := 48) (j := 7) w1093_0007_piece14 w1093_0007_piece15)

private theorem w1093_0008_piece16 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 16=true := by decide +kernel
private theorem w1093_0008_piece17 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 17=true := by decide +kernel
private theorem w1093_0008 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 8=true :=
  (join_windows (step := 48) (j := 8) w1093_0008_piece16 w1093_0008_piece17)

private theorem w1093_0009_piece18 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 18=true := by decide +kernel
private theorem w1093_0009_piece19 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 19=true := by decide +kernel
private theorem w1093_0009 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 9=true :=
  (join_windows (step := 48) (j := 9) w1093_0009_piece18 w1093_0009_piece19)

private theorem w1093_0010_piece20 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 20=true := by decide +kernel
private theorem w1093_0010_piece21 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 21=true := by decide +kernel
private theorem w1093_0010 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 10=true :=
  (join_windows (step := 48) (j := 10) w1093_0010_piece20 w1093_0010_piece21)

private theorem w1093_0011_piece22 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 22=true := by decide +kernel
private theorem w1093_0011_piece23 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 48 23=true := by decide +kernel
private theorem w1093_0011 : Machine.window 9 0 Numbers.base1093 PriceData.ledger1093 96 11=true :=
  (join_windows (step := 48) (j := 11) w1093_0011_piece22 w1093_0011_piece23)

theorem batch1093_0000 : Machine.batch 9 0 Numbers.base1093 PriceData.ledger1093 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1093_0000) w1093_0001) w1093_0002) w1093_0003) w1093_0004) w1093_0005) w1093_0006) w1093_0007) w1093_0008) w1093_0009) w1093_0010) w1093_0011)

private theorem w1049_0000_piece0 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 0=true := by decide +kernel
private theorem w1049_0000_piece1 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 1=true := by decide +kernel
private theorem w1049_0000_piece2 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 2=true := by decide +kernel
private theorem w1049_0000_piece3 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 3=true := by decide +kernel
private theorem w1049_0000 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1049_0000_piece0 w1049_0000_piece1) (join_windows (step := 24) (j := 1) w1049_0000_piece2 w1049_0000_piece3))

private theorem w1049_0001_piece4 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 4=true := by decide +kernel
private theorem w1049_0001_piece5 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 5=true := by decide +kernel
private theorem w1049_0001_piece6 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 6=true := by decide +kernel
private theorem w1049_0001_piece7 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 7=true := by decide +kernel
private theorem w1049_0001 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1049_0001_piece4 w1049_0001_piece5) (join_windows (step := 24) (j := 3) w1049_0001_piece6 w1049_0001_piece7))

private theorem w1049_0002_piece8 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 8=true := by decide +kernel
private theorem w1049_0002_piece9 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 9=true := by decide +kernel
private theorem w1049_0002_piece10 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 10=true := by decide +kernel
private theorem w1049_0002_piece11 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 11=true := by decide +kernel
private theorem w1049_0002 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1049_0002_piece8 w1049_0002_piece9) (join_windows (step := 24) (j := 5) w1049_0002_piece10 w1049_0002_piece11))

private theorem w1049_0003_piece12 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 12=true := by decide +kernel
private theorem w1049_0003_piece13 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 13=true := by decide +kernel
private theorem w1049_0003_piece14 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 14=true := by decide +kernel
private theorem w1049_0003_piece15 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 15=true := by decide +kernel
private theorem w1049_0003 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1049_0003_piece12 w1049_0003_piece13) (join_windows (step := 24) (j := 7) w1049_0003_piece14 w1049_0003_piece15))

private theorem w1049_0004_piece16 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 16=true := by decide +kernel
private theorem w1049_0004_piece17 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 17=true := by decide +kernel
private theorem w1049_0004_piece18 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 18=true := by decide +kernel
private theorem w1049_0004_piece19 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 19=true := by decide +kernel
private theorem w1049_0004 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1049_0004_piece16 w1049_0004_piece17) (join_windows (step := 24) (j := 9) w1049_0004_piece18 w1049_0004_piece19))

private theorem w1049_0005_piece20 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 20=true := by decide +kernel
private theorem w1049_0005_piece21 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 21=true := by decide +kernel
private theorem w1049_0005_piece22 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 22=true := by decide +kernel
private theorem w1049_0005_piece23 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 23=true := by decide +kernel
private theorem w1049_0005 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1049_0005_piece20 w1049_0005_piece21) (join_windows (step := 24) (j := 11) w1049_0005_piece22 w1049_0005_piece23))

private theorem w1049_0006_piece24 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 24=true := by decide +kernel
private theorem w1049_0006_piece25 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 25=true := by decide +kernel
private theorem w1049_0006_piece26 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 26=true := by decide +kernel
private theorem w1049_0006_piece27 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 27=true := by decide +kernel
private theorem w1049_0006 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1049_0006_piece24 w1049_0006_piece25) (join_windows (step := 24) (j := 13) w1049_0006_piece26 w1049_0006_piece27))

private theorem w1049_0007_piece28 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 28=true := by decide +kernel
private theorem w1049_0007_piece29 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 29=true := by decide +kernel
private theorem w1049_0007_piece30 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 30=true := by decide +kernel
private theorem w1049_0007_piece31 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 31=true := by decide +kernel
private theorem w1049_0007 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1049_0007_piece28 w1049_0007_piece29) (join_windows (step := 24) (j := 15) w1049_0007_piece30 w1049_0007_piece31))

private theorem w1049_0008_piece32 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 32=true := by decide +kernel
private theorem w1049_0008_piece33 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 33=true := by decide +kernel
private theorem w1049_0008_piece34 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 34=true := by decide +kernel
private theorem w1049_0008_piece35 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 35=true := by decide +kernel
private theorem w1049_0008 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1049_0008_piece32 w1049_0008_piece33) (join_windows (step := 24) (j := 17) w1049_0008_piece34 w1049_0008_piece35))

private theorem w1049_0009_piece36 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 36=true := by decide +kernel
private theorem w1049_0009_piece37 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 37=true := by decide +kernel
private theorem w1049_0009_piece38 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 38=true := by decide +kernel
private theorem w1049_0009_piece39 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 39=true := by decide +kernel
private theorem w1049_0009 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1049_0009_piece36 w1049_0009_piece37) (join_windows (step := 24) (j := 19) w1049_0009_piece38 w1049_0009_piece39))

private theorem w1049_0010_piece40 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 40=true := by decide +kernel
private theorem w1049_0010_piece41 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 41=true := by decide +kernel
private theorem w1049_0010_piece42 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 42=true := by decide +kernel
private theorem w1049_0010_piece43 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 43=true := by decide +kernel
private theorem w1049_0010 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1049_0010_piece40 w1049_0010_piece41) (join_windows (step := 24) (j := 21) w1049_0010_piece42 w1049_0010_piece43))

private theorem w1049_0011_piece44 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 44=true := by decide +kernel
private theorem w1049_0011_piece45 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 45=true := by decide +kernel
private theorem w1049_0011_piece46 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 46=true := by decide +kernel
private theorem w1049_0011_piece47 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 24 47=true := by decide +kernel
private theorem w1049_0011 : Machine.window 11 0 Numbers.base1049 PriceData.ledger1049 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1049_0011_piece44 w1049_0011_piece45) (join_windows (step := 24) (j := 23) w1049_0011_piece46 w1049_0011_piece47))

theorem batch1049_0000 : Machine.batch 11 0 Numbers.base1049 PriceData.ledger1049 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1049_0000) w1049_0001) w1049_0002) w1049_0003) w1049_0004) w1049_0005) w1049_0006) w1049_0007) w1049_0008) w1049_0009) w1049_0010) w1049_0011)

end Levine.BookPair.IntegerChecks
