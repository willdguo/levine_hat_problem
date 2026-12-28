import Levine.BookPairNumbers.Part023
import Levine.BookPairPriceData.Part023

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

private theorem w0138_0000_piece0 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 0=true := by decide +kernel
private theorem w0138_0000_piece1 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 1=true := by decide +kernel
private theorem w0138_0000 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 0=true :=
  (join_windows (step := 48) (j := 0) w0138_0000_piece0 w0138_0000_piece1)

private theorem w0138_0001_piece2 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 2=true := by decide +kernel
private theorem w0138_0001_piece3 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 3=true := by decide +kernel
private theorem w0138_0001 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 1=true :=
  (join_windows (step := 48) (j := 1) w0138_0001_piece2 w0138_0001_piece3)

private theorem w0138_0002_piece4 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 4=true := by decide +kernel
private theorem w0138_0002_piece5 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 5=true := by decide +kernel
private theorem w0138_0002 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 2=true :=
  (join_windows (step := 48) (j := 2) w0138_0002_piece4 w0138_0002_piece5)

private theorem w0138_0003_piece6 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 6=true := by decide +kernel
private theorem w0138_0003_piece7 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 7=true := by decide +kernel
private theorem w0138_0003 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 3=true :=
  (join_windows (step := 48) (j := 3) w0138_0003_piece6 w0138_0003_piece7)

private theorem w0138_0004_piece8 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 8=true := by decide +kernel
private theorem w0138_0004_piece9 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 9=true := by decide +kernel
private theorem w0138_0004 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 4=true :=
  (join_windows (step := 48) (j := 4) w0138_0004_piece8 w0138_0004_piece9)

private theorem w0138_0005_piece10 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 10=true := by decide +kernel
private theorem w0138_0005_piece11 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 11=true := by decide +kernel
private theorem w0138_0005 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 5=true :=
  (join_windows (step := 48) (j := 5) w0138_0005_piece10 w0138_0005_piece11)

private theorem w0138_0006_piece12 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 12=true := by decide +kernel
private theorem w0138_0006_piece13 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 13=true := by decide +kernel
private theorem w0138_0006 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 6=true :=
  (join_windows (step := 48) (j := 6) w0138_0006_piece12 w0138_0006_piece13)

private theorem w0138_0007_piece14 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 14=true := by decide +kernel
private theorem w0138_0007_piece15 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 15=true := by decide +kernel
private theorem w0138_0007 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 7=true :=
  (join_windows (step := 48) (j := 7) w0138_0007_piece14 w0138_0007_piece15)

private theorem w0138_0008_piece16 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 16=true := by decide +kernel
private theorem w0138_0008_piece17 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 17=true := by decide +kernel
private theorem w0138_0008 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 8=true :=
  (join_windows (step := 48) (j := 8) w0138_0008_piece16 w0138_0008_piece17)

private theorem w0138_0009_piece18 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 18=true := by decide +kernel
private theorem w0138_0009_piece19 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 48 19=true := by decide +kernel
private theorem w0138_0009 : Machine.window 10 0 Numbers.base0138 PriceData.ledger0138 96 9=true :=
  (join_windows (step := 48) (j := 9) w0138_0009_piece18 w0138_0009_piece19)

theorem batch0138_0000 : Machine.batch 10 0 Numbers.base0138 PriceData.ledger0138 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0138_0000) w0138_0001) w0138_0002) w0138_0003) w0138_0004) w0138_0005) w0138_0006) w0138_0007) w0138_0008) w0138_0009)

private theorem w0136_0000_piece0 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 0=true := by decide +kernel
private theorem w0136_0000_piece1 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 1=true := by decide +kernel
private theorem w0136_0000 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 0=true :=
  (join_windows (step := 48) (j := 0) w0136_0000_piece0 w0136_0000_piece1)

private theorem w0136_0001_piece2 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 2=true := by decide +kernel
private theorem w0136_0001_piece3 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 3=true := by decide +kernel
private theorem w0136_0001 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 1=true :=
  (join_windows (step := 48) (j := 1) w0136_0001_piece2 w0136_0001_piece3)

private theorem w0136_0002_piece4 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 4=true := by decide +kernel
private theorem w0136_0002_piece5 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 5=true := by decide +kernel
private theorem w0136_0002 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 2=true :=
  (join_windows (step := 48) (j := 2) w0136_0002_piece4 w0136_0002_piece5)

private theorem w0136_0003_piece6 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 6=true := by decide +kernel
private theorem w0136_0003_piece7 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 7=true := by decide +kernel
private theorem w0136_0003 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 3=true :=
  (join_windows (step := 48) (j := 3) w0136_0003_piece6 w0136_0003_piece7)

private theorem w0136_0004_piece8 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 8=true := by decide +kernel
private theorem w0136_0004_piece9 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 9=true := by decide +kernel
private theorem w0136_0004 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 4=true :=
  (join_windows (step := 48) (j := 4) w0136_0004_piece8 w0136_0004_piece9)

private theorem w0136_0005_piece10 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 10=true := by decide +kernel
private theorem w0136_0005_piece11 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 11=true := by decide +kernel
private theorem w0136_0005 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 5=true :=
  (join_windows (step := 48) (j := 5) w0136_0005_piece10 w0136_0005_piece11)

private theorem w0136_0006_piece12 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 12=true := by decide +kernel
private theorem w0136_0006_piece13 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 13=true := by decide +kernel
private theorem w0136_0006 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 6=true :=
  (join_windows (step := 48) (j := 6) w0136_0006_piece12 w0136_0006_piece13)

private theorem w0136_0007_piece14 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 14=true := by decide +kernel
private theorem w0136_0007_piece15 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 15=true := by decide +kernel
private theorem w0136_0007 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 7=true :=
  (join_windows (step := 48) (j := 7) w0136_0007_piece14 w0136_0007_piece15)

private theorem w0136_0008_piece16 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 16=true := by decide +kernel
private theorem w0136_0008_piece17 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 17=true := by decide +kernel
private theorem w0136_0008 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 8=true :=
  (join_windows (step := 48) (j := 8) w0136_0008_piece16 w0136_0008_piece17)

private theorem w0136_0009_piece18 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 18=true := by decide +kernel
private theorem w0136_0009_piece19 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 48 19=true := by decide +kernel
private theorem w0136_0009 : Machine.window 10 0 Numbers.base0136 PriceData.ledger0136 96 9=true :=
  (join_windows (step := 48) (j := 9) w0136_0009_piece18 w0136_0009_piece19)

theorem batch0136_0000 : Machine.batch 10 0 Numbers.base0136 PriceData.ledger0136 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0136_0000) w0136_0001) w0136_0002) w0136_0003) w0136_0004) w0136_0005) w0136_0006) w0136_0007) w0136_0008) w0136_0009)

private theorem w0143_0000_piece0 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 0=true := by decide +kernel
private theorem w0143_0000_piece1 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 1=true := by decide +kernel
private theorem w0143_0000 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 0=true :=
  (join_windows (step := 48) (j := 0) w0143_0000_piece0 w0143_0000_piece1)

private theorem w0143_0001_piece2 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 2=true := by decide +kernel
private theorem w0143_0001_piece3 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 3=true := by decide +kernel
private theorem w0143_0001 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 1=true :=
  (join_windows (step := 48) (j := 1) w0143_0001_piece2 w0143_0001_piece3)

private theorem w0143_0002_piece4 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 4=true := by decide +kernel
private theorem w0143_0002_piece5 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 5=true := by decide +kernel
private theorem w0143_0002 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 2=true :=
  (join_windows (step := 48) (j := 2) w0143_0002_piece4 w0143_0002_piece5)

private theorem w0143_0003_piece6 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 6=true := by decide +kernel
private theorem w0143_0003_piece7 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 7=true := by decide +kernel
private theorem w0143_0003 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 3=true :=
  (join_windows (step := 48) (j := 3) w0143_0003_piece6 w0143_0003_piece7)

private theorem w0143_0004_piece8 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 8=true := by decide +kernel
private theorem w0143_0004_piece9 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 9=true := by decide +kernel
private theorem w0143_0004 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 4=true :=
  (join_windows (step := 48) (j := 4) w0143_0004_piece8 w0143_0004_piece9)

private theorem w0143_0005_piece10 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 10=true := by decide +kernel
private theorem w0143_0005_piece11 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 11=true := by decide +kernel
private theorem w0143_0005 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 5=true :=
  (join_windows (step := 48) (j := 5) w0143_0005_piece10 w0143_0005_piece11)

private theorem w0143_0006_piece12 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 12=true := by decide +kernel
private theorem w0143_0006_piece13 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 13=true := by decide +kernel
private theorem w0143_0006 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 6=true :=
  (join_windows (step := 48) (j := 6) w0143_0006_piece12 w0143_0006_piece13)

private theorem w0143_0007_piece14 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 14=true := by decide +kernel
private theorem w0143_0007_piece15 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 15=true := by decide +kernel
private theorem w0143_0007 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 7=true :=
  (join_windows (step := 48) (j := 7) w0143_0007_piece14 w0143_0007_piece15)

private theorem w0143_0008_piece16 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 16=true := by decide +kernel
private theorem w0143_0008_piece17 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 17=true := by decide +kernel
private theorem w0143_0008 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 8=true :=
  (join_windows (step := 48) (j := 8) w0143_0008_piece16 w0143_0008_piece17)

private theorem w0143_0009_piece18 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 18=true := by decide +kernel
private theorem w0143_0009_piece19 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 19=true := by decide +kernel
private theorem w0143_0009 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 9=true :=
  (join_windows (step := 48) (j := 9) w0143_0009_piece18 w0143_0009_piece19)

private theorem w0143_0010_piece20 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 20=true := by decide +kernel
private theorem w0143_0010_piece21 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 48 21=true := by decide +kernel
private theorem w0143_0010 : Machine.window 10 0 Numbers.base0143 PriceData.ledger0143 96 10=true :=
  (join_windows (step := 48) (j := 10) w0143_0010_piece20 w0143_0010_piece21)

theorem batch0143_0000 : Machine.batch 10 0 Numbers.base0143 PriceData.ledger0143 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0143_0000) w0143_0001) w0143_0002) w0143_0003) w0143_0004) w0143_0005) w0143_0006) w0143_0007) w0143_0008) w0143_0009) w0143_0010)

private theorem w0140_0000_piece0 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 0=true := by decide +kernel
private theorem w0140_0000_piece1 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 1=true := by decide +kernel
private theorem w0140_0000 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 0=true :=
  (join_windows (step := 48) (j := 0) w0140_0000_piece0 w0140_0000_piece1)

private theorem w0140_0001_piece2 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 2=true := by decide +kernel
private theorem w0140_0001_piece3 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 3=true := by decide +kernel
private theorem w0140_0001 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 1=true :=
  (join_windows (step := 48) (j := 1) w0140_0001_piece2 w0140_0001_piece3)

private theorem w0140_0002_piece4 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 4=true := by decide +kernel
private theorem w0140_0002_piece5 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 5=true := by decide +kernel
private theorem w0140_0002 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 2=true :=
  (join_windows (step := 48) (j := 2) w0140_0002_piece4 w0140_0002_piece5)

private theorem w0140_0003_piece6 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 6=true := by decide +kernel
private theorem w0140_0003_piece7 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 7=true := by decide +kernel
private theorem w0140_0003 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 3=true :=
  (join_windows (step := 48) (j := 3) w0140_0003_piece6 w0140_0003_piece7)

private theorem w0140_0004_piece8 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 8=true := by decide +kernel
private theorem w0140_0004_piece9 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 9=true := by decide +kernel
private theorem w0140_0004 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 4=true :=
  (join_windows (step := 48) (j := 4) w0140_0004_piece8 w0140_0004_piece9)

private theorem w0140_0005_piece10 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 10=true := by decide +kernel
private theorem w0140_0005_piece11 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 11=true := by decide +kernel
private theorem w0140_0005 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 5=true :=
  (join_windows (step := 48) (j := 5) w0140_0005_piece10 w0140_0005_piece11)

private theorem w0140_0006_piece12 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 12=true := by decide +kernel
private theorem w0140_0006_piece13 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 13=true := by decide +kernel
private theorem w0140_0006 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 6=true :=
  (join_windows (step := 48) (j := 6) w0140_0006_piece12 w0140_0006_piece13)

private theorem w0140_0007_piece14 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 14=true := by decide +kernel
private theorem w0140_0007_piece15 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 15=true := by decide +kernel
private theorem w0140_0007 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 7=true :=
  (join_windows (step := 48) (j := 7) w0140_0007_piece14 w0140_0007_piece15)

private theorem w0140_0008_piece16 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 16=true := by decide +kernel
private theorem w0140_0008_piece17 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 17=true := by decide +kernel
private theorem w0140_0008 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 8=true :=
  (join_windows (step := 48) (j := 8) w0140_0008_piece16 w0140_0008_piece17)

private theorem w0140_0009_piece18 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 18=true := by decide +kernel
private theorem w0140_0009_piece19 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 19=true := by decide +kernel
private theorem w0140_0009 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 9=true :=
  (join_windows (step := 48) (j := 9) w0140_0009_piece18 w0140_0009_piece19)

private theorem w0140_0010_piece20 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 20=true := by decide +kernel
private theorem w0140_0010_piece21 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 48 21=true := by decide +kernel
private theorem w0140_0010 : Machine.window 10 0 Numbers.base0140 PriceData.ledger0140 96 10=true :=
  (join_windows (step := 48) (j := 10) w0140_0010_piece20 w0140_0010_piece21)

theorem batch0140_0000 : Machine.batch 10 0 Numbers.base0140 PriceData.ledger0140 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0140_0000) w0140_0001) w0140_0002) w0140_0003) w0140_0004) w0140_0005) w0140_0006) w0140_0007) w0140_0008) w0140_0009) w0140_0010)

private theorem w0147_0000_piece0 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 0=true := by decide +kernel
private theorem w0147_0000_piece1 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 1=true := by decide +kernel
private theorem w0147_0000 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 0=true :=
  (join_windows (step := 48) (j := 0) w0147_0000_piece0 w0147_0000_piece1)

private theorem w0147_0001_piece2 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 2=true := by decide +kernel
private theorem w0147_0001_piece3 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 3=true := by decide +kernel
private theorem w0147_0001 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 1=true :=
  (join_windows (step := 48) (j := 1) w0147_0001_piece2 w0147_0001_piece3)

private theorem w0147_0002_piece4 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 4=true := by decide +kernel
private theorem w0147_0002_piece5 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 5=true := by decide +kernel
private theorem w0147_0002 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 2=true :=
  (join_windows (step := 48) (j := 2) w0147_0002_piece4 w0147_0002_piece5)

private theorem w0147_0003_piece6 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 6=true := by decide +kernel
private theorem w0147_0003_piece7 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 7=true := by decide +kernel
private theorem w0147_0003 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 3=true :=
  (join_windows (step := 48) (j := 3) w0147_0003_piece6 w0147_0003_piece7)

private theorem w0147_0004_piece8 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 8=true := by decide +kernel
private theorem w0147_0004_piece9 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 9=true := by decide +kernel
private theorem w0147_0004 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 4=true :=
  (join_windows (step := 48) (j := 4) w0147_0004_piece8 w0147_0004_piece9)

private theorem w0147_0005_piece10 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 10=true := by decide +kernel
private theorem w0147_0005_piece11 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 11=true := by decide +kernel
private theorem w0147_0005 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 5=true :=
  (join_windows (step := 48) (j := 5) w0147_0005_piece10 w0147_0005_piece11)

private theorem w0147_0006_piece12 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 12=true := by decide +kernel
private theorem w0147_0006_piece13 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 13=true := by decide +kernel
private theorem w0147_0006 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 6=true :=
  (join_windows (step := 48) (j := 6) w0147_0006_piece12 w0147_0006_piece13)

private theorem w0147_0007_piece14 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 14=true := by decide +kernel
private theorem w0147_0007_piece15 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 15=true := by decide +kernel
private theorem w0147_0007 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 7=true :=
  (join_windows (step := 48) (j := 7) w0147_0007_piece14 w0147_0007_piece15)

private theorem w0147_0008_piece16 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 16=true := by decide +kernel
private theorem w0147_0008_piece17 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 17=true := by decide +kernel
private theorem w0147_0008 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 8=true :=
  (join_windows (step := 48) (j := 8) w0147_0008_piece16 w0147_0008_piece17)

private theorem w0147_0009_piece18 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 18=true := by decide +kernel
private theorem w0147_0009_piece19 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 19=true := by decide +kernel
private theorem w0147_0009 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 9=true :=
  (join_windows (step := 48) (j := 9) w0147_0009_piece18 w0147_0009_piece19)

private theorem w0147_0010_piece20 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 20=true := by decide +kernel
private theorem w0147_0010_piece21 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 21=true := by decide +kernel
private theorem w0147_0010 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 10=true :=
  (join_windows (step := 48) (j := 10) w0147_0010_piece20 w0147_0010_piece21)

private theorem w0147_0011_piece22 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 22=true := by decide +kernel
private theorem w0147_0011_piece23 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 48 23=true := by decide +kernel
private theorem w0147_0011 : Machine.window 10 0 Numbers.base0147 PriceData.ledger0147 96 11=true :=
  (join_windows (step := 48) (j := 11) w0147_0011_piece22 w0147_0011_piece23)

theorem batch0147_0000 : Machine.batch 10 0 Numbers.base0147 PriceData.ledger0147 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0147_0000) w0147_0001) w0147_0002) w0147_0003) w0147_0004) w0147_0005) w0147_0006) w0147_0007) w0147_0008) w0147_0009) w0147_0010) w0147_0011)

private theorem w0141_0000_piece0 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 0=true := by decide +kernel
private theorem w0141_0000_piece1 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 1=true := by decide +kernel
private theorem w0141_0000_piece2 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 2=true := by decide +kernel
private theorem w0141_0000_piece3 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 3=true := by decide +kernel
private theorem w0141_0000 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0141_0000_piece0 w0141_0000_piece1) (join_windows (step := 24) (j := 1) w0141_0000_piece2 w0141_0000_piece3))

private theorem w0141_0001_piece4 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 4=true := by decide +kernel
private theorem w0141_0001_piece5 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 5=true := by decide +kernel
private theorem w0141_0001_piece6 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 6=true := by decide +kernel
private theorem w0141_0001_piece7 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 7=true := by decide +kernel
private theorem w0141_0001 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0141_0001_piece4 w0141_0001_piece5) (join_windows (step := 24) (j := 3) w0141_0001_piece6 w0141_0001_piece7))

private theorem w0141_0002_piece8 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 8=true := by decide +kernel
private theorem w0141_0002_piece9 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 9=true := by decide +kernel
private theorem w0141_0002_piece10 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 10=true := by decide +kernel
private theorem w0141_0002_piece11 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 11=true := by decide +kernel
private theorem w0141_0002 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0141_0002_piece8 w0141_0002_piece9) (join_windows (step := 24) (j := 5) w0141_0002_piece10 w0141_0002_piece11))

private theorem w0141_0003_piece12 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 12=true := by decide +kernel
private theorem w0141_0003_piece13 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 13=true := by decide +kernel
private theorem w0141_0003_piece14 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 14=true := by decide +kernel
private theorem w0141_0003_piece15 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 15=true := by decide +kernel
private theorem w0141_0003 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0141_0003_piece12 w0141_0003_piece13) (join_windows (step := 24) (j := 7) w0141_0003_piece14 w0141_0003_piece15))

private theorem w0141_0004_piece16 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 16=true := by decide +kernel
private theorem w0141_0004_piece17 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 17=true := by decide +kernel
private theorem w0141_0004_piece18 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 18=true := by decide +kernel
private theorem w0141_0004_piece19 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 19=true := by decide +kernel
private theorem w0141_0004 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0141_0004_piece16 w0141_0004_piece17) (join_windows (step := 24) (j := 9) w0141_0004_piece18 w0141_0004_piece19))

private theorem w0141_0005_piece20 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 20=true := by decide +kernel
private theorem w0141_0005_piece21 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 21=true := by decide +kernel
private theorem w0141_0005_piece22 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 22=true := by decide +kernel
private theorem w0141_0005_piece23 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 23=true := by decide +kernel
private theorem w0141_0005 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0141_0005_piece20 w0141_0005_piece21) (join_windows (step := 24) (j := 11) w0141_0005_piece22 w0141_0005_piece23))

private theorem w0141_0006_piece24 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 24=true := by decide +kernel
private theorem w0141_0006_piece25 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 25=true := by decide +kernel
private theorem w0141_0006_piece26 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 26=true := by decide +kernel
private theorem w0141_0006_piece27 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 27=true := by decide +kernel
private theorem w0141_0006 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0141_0006_piece24 w0141_0006_piece25) (join_windows (step := 24) (j := 13) w0141_0006_piece26 w0141_0006_piece27))

private theorem w0141_0007_piece28 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 28=true := by decide +kernel
private theorem w0141_0007_piece29 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 29=true := by decide +kernel
private theorem w0141_0007_piece30 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 30=true := by decide +kernel
private theorem w0141_0007_piece31 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 31=true := by decide +kernel
private theorem w0141_0007 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0141_0007_piece28 w0141_0007_piece29) (join_windows (step := 24) (j := 15) w0141_0007_piece30 w0141_0007_piece31))

private theorem w0141_0008_piece32 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 32=true := by decide +kernel
private theorem w0141_0008_piece33 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 33=true := by decide +kernel
private theorem w0141_0008_piece34 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 34=true := by decide +kernel
private theorem w0141_0008_piece35 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 35=true := by decide +kernel
private theorem w0141_0008 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0141_0008_piece32 w0141_0008_piece33) (join_windows (step := 24) (j := 17) w0141_0008_piece34 w0141_0008_piece35))

private theorem w0141_0009_piece36 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 36=true := by decide +kernel
private theorem w0141_0009_piece37 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 37=true := by decide +kernel
private theorem w0141_0009_piece38 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 38=true := by decide +kernel
private theorem w0141_0009_piece39 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 39=true := by decide +kernel
private theorem w0141_0009 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0141_0009_piece36 w0141_0009_piece37) (join_windows (step := 24) (j := 19) w0141_0009_piece38 w0141_0009_piece39))

private theorem w0141_0010_piece40 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 40=true := by decide +kernel
private theorem w0141_0010_piece41 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 41=true := by decide +kernel
private theorem w0141_0010_piece42 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 42=true := by decide +kernel
private theorem w0141_0010_piece43 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 43=true := by decide +kernel
private theorem w0141_0010 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0141_0010_piece40 w0141_0010_piece41) (join_windows (step := 24) (j := 21) w0141_0010_piece42 w0141_0010_piece43))

private theorem w0141_0011_piece44 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 44=true := by decide +kernel
private theorem w0141_0011_piece45 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 45=true := by decide +kernel
private theorem w0141_0011_piece46 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 46=true := by decide +kernel
private theorem w0141_0011_piece47 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 24 47=true := by decide +kernel
private theorem w0141_0011 : Machine.window 11 0 Numbers.base0141 PriceData.ledger0141 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0141_0011_piece44 w0141_0011_piece45) (join_windows (step := 24) (j := 23) w0141_0011_piece46 w0141_0011_piece47))

theorem batch0141_0000 : Machine.batch 11 0 Numbers.base0141 PriceData.ledger0141 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0141_0000) w0141_0001) w0141_0002) w0141_0003) w0141_0004) w0141_0005) w0141_0006) w0141_0007) w0141_0008) w0141_0009) w0141_0010) w0141_0011)

end Levine.BookPair.IntegerChecks
