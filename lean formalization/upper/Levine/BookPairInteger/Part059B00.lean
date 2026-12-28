import Levine.BookPairNumbers.Part059
import Levine.BookPairPriceData.Part059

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

private theorem w3774_0000_piece0 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 0=true := by decide +kernel
private theorem w3774_0000_piece1 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 1=true := by decide +kernel
private theorem w3774_0000 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 0=true :=
  (join_windows (step := 48) (j := 0) w3774_0000_piece0 w3774_0000_piece1)

private theorem w3774_0001_piece2 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 2=true := by decide +kernel
private theorem w3774_0001_piece3 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 3=true := by decide +kernel
private theorem w3774_0001 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 1=true :=
  (join_windows (step := 48) (j := 1) w3774_0001_piece2 w3774_0001_piece3)

private theorem w3774_0002_piece4 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 4=true := by decide +kernel
private theorem w3774_0002_piece5 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 5=true := by decide +kernel
private theorem w3774_0002 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 2=true :=
  (join_windows (step := 48) (j := 2) w3774_0002_piece4 w3774_0002_piece5)

private theorem w3774_0003_piece6 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 6=true := by decide +kernel
private theorem w3774_0003_piece7 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 7=true := by decide +kernel
private theorem w3774_0003 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 3=true :=
  (join_windows (step := 48) (j := 3) w3774_0003_piece6 w3774_0003_piece7)

private theorem w3774_0004_piece8 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 8=true := by decide +kernel
private theorem w3774_0004_piece9 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 9=true := by decide +kernel
private theorem w3774_0004 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 4=true :=
  (join_windows (step := 48) (j := 4) w3774_0004_piece8 w3774_0004_piece9)

private theorem w3774_0005_piece10 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 10=true := by decide +kernel
private theorem w3774_0005_piece11 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 11=true := by decide +kernel
private theorem w3774_0005 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 5=true :=
  (join_windows (step := 48) (j := 5) w3774_0005_piece10 w3774_0005_piece11)

private theorem w3774_0006_piece12 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 12=true := by decide +kernel
private theorem w3774_0006_piece13 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 13=true := by decide +kernel
private theorem w3774_0006 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 6=true :=
  (join_windows (step := 48) (j := 6) w3774_0006_piece12 w3774_0006_piece13)

private theorem w3774_0007_piece14 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 14=true := by decide +kernel
private theorem w3774_0007_piece15 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 48 15=true := by decide +kernel
private theorem w3774_0007 : Machine.window 9 0 Numbers.base3774 PriceData.ledger3774 96 7=true :=
  (join_windows (step := 48) (j := 7) w3774_0007_piece14 w3774_0007_piece15)

theorem batch3774_0000 : Machine.batch 9 0 Numbers.base3774 PriceData.ledger3774 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3774_0000) w3774_0001) w3774_0002) w3774_0003) w3774_0004) w3774_0005) w3774_0006) w3774_0007)

private theorem w4770_0000_piece0 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 0=true := by decide +kernel
private theorem w4770_0000_piece1 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 1=true := by decide +kernel
private theorem w4770_0000 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 0=true :=
  (join_windows (step := 48) (j := 0) w4770_0000_piece0 w4770_0000_piece1)

private theorem w4770_0001_piece2 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 2=true := by decide +kernel
private theorem w4770_0001_piece3 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 3=true := by decide +kernel
private theorem w4770_0001 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 1=true :=
  (join_windows (step := 48) (j := 1) w4770_0001_piece2 w4770_0001_piece3)

private theorem w4770_0002_piece4 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 4=true := by decide +kernel
private theorem w4770_0002_piece5 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 5=true := by decide +kernel
private theorem w4770_0002 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 2=true :=
  (join_windows (step := 48) (j := 2) w4770_0002_piece4 w4770_0002_piece5)

private theorem w4770_0003_piece6 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 6=true := by decide +kernel
private theorem w4770_0003_piece7 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 7=true := by decide +kernel
private theorem w4770_0003 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 3=true :=
  (join_windows (step := 48) (j := 3) w4770_0003_piece6 w4770_0003_piece7)

private theorem w4770_0004_piece8 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 8=true := by decide +kernel
private theorem w4770_0004_piece9 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 9=true := by decide +kernel
private theorem w4770_0004 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 4=true :=
  (join_windows (step := 48) (j := 4) w4770_0004_piece8 w4770_0004_piece9)

private theorem w4770_0005_piece10 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 10=true := by decide +kernel
private theorem w4770_0005_piece11 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 11=true := by decide +kernel
private theorem w4770_0005 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 5=true :=
  (join_windows (step := 48) (j := 5) w4770_0005_piece10 w4770_0005_piece11)

private theorem w4770_0006_piece12 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 12=true := by decide +kernel
private theorem w4770_0006_piece13 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 13=true := by decide +kernel
private theorem w4770_0006 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 6=true :=
  (join_windows (step := 48) (j := 6) w4770_0006_piece12 w4770_0006_piece13)

private theorem w4770_0007_piece14 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 14=true := by decide +kernel
private theorem w4770_0007_piece15 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 48 15=true := by decide +kernel
private theorem w4770_0007 : Machine.window 9 0 Numbers.base4770 PriceData.ledger4770 96 7=true :=
  (join_windows (step := 48) (j := 7) w4770_0007_piece14 w4770_0007_piece15)

theorem batch4770_0000 : Machine.batch 9 0 Numbers.base4770 PriceData.ledger4770 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4770_0000) w4770_0001) w4770_0002) w4770_0003) w4770_0004) w4770_0005) w4770_0006) w4770_0007)

private theorem w4537_0000_piece0 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 0=true := by decide +kernel
private theorem w4537_0000_piece1 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 1=true := by decide +kernel
private theorem w4537_0000 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 0=true :=
  (join_windows (step := 48) (j := 0) w4537_0000_piece0 w4537_0000_piece1)

private theorem w4537_0001_piece2 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 2=true := by decide +kernel
private theorem w4537_0001_piece3 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 3=true := by decide +kernel
private theorem w4537_0001 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 1=true :=
  (join_windows (step := 48) (j := 1) w4537_0001_piece2 w4537_0001_piece3)

private theorem w4537_0002_piece4 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 4=true := by decide +kernel
private theorem w4537_0002_piece5 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 5=true := by decide +kernel
private theorem w4537_0002 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 2=true :=
  (join_windows (step := 48) (j := 2) w4537_0002_piece4 w4537_0002_piece5)

private theorem w4537_0003_piece6 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 6=true := by decide +kernel
private theorem w4537_0003_piece7 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 7=true := by decide +kernel
private theorem w4537_0003 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 3=true :=
  (join_windows (step := 48) (j := 3) w4537_0003_piece6 w4537_0003_piece7)

private theorem w4537_0004_piece8 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 8=true := by decide +kernel
private theorem w4537_0004_piece9 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 9=true := by decide +kernel
private theorem w4537_0004 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 4=true :=
  (join_windows (step := 48) (j := 4) w4537_0004_piece8 w4537_0004_piece9)

private theorem w4537_0005_piece10 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 10=true := by decide +kernel
private theorem w4537_0005_piece11 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 11=true := by decide +kernel
private theorem w4537_0005 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 5=true :=
  (join_windows (step := 48) (j := 5) w4537_0005_piece10 w4537_0005_piece11)

private theorem w4537_0006_piece12 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 12=true := by decide +kernel
private theorem w4537_0006_piece13 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 13=true := by decide +kernel
private theorem w4537_0006 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 6=true :=
  (join_windows (step := 48) (j := 6) w4537_0006_piece12 w4537_0006_piece13)

private theorem w4537_0007_piece14 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 14=true := by decide +kernel
private theorem w4537_0007_piece15 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 48 15=true := by decide +kernel
private theorem w4537_0007 : Machine.window 9 0 Numbers.base4537 PriceData.ledger4537 96 7=true :=
  (join_windows (step := 48) (j := 7) w4537_0007_piece14 w4537_0007_piece15)

theorem batch4537_0000 : Machine.batch 9 0 Numbers.base4537 PriceData.ledger4537 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4537_0000) w4537_0001) w4537_0002) w4537_0003) w4537_0004) w4537_0005) w4537_0006) w4537_0007)

private theorem w3734_0000_piece0 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 0=true := by decide +kernel
private theorem w3734_0000_piece1 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 1=true := by decide +kernel
private theorem w3734_0000 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 0=true :=
  (join_windows (step := 48) (j := 0) w3734_0000_piece0 w3734_0000_piece1)

private theorem w3734_0001_piece2 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 2=true := by decide +kernel
private theorem w3734_0001_piece3 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 3=true := by decide +kernel
private theorem w3734_0001 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 1=true :=
  (join_windows (step := 48) (j := 1) w3734_0001_piece2 w3734_0001_piece3)

private theorem w3734_0002_piece4 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 4=true := by decide +kernel
private theorem w3734_0002_piece5 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 5=true := by decide +kernel
private theorem w3734_0002 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 2=true :=
  (join_windows (step := 48) (j := 2) w3734_0002_piece4 w3734_0002_piece5)

private theorem w3734_0003_piece6 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 6=true := by decide +kernel
private theorem w3734_0003_piece7 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 7=true := by decide +kernel
private theorem w3734_0003 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 3=true :=
  (join_windows (step := 48) (j := 3) w3734_0003_piece6 w3734_0003_piece7)

private theorem w3734_0004_piece8 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 8=true := by decide +kernel
private theorem w3734_0004_piece9 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 9=true := by decide +kernel
private theorem w3734_0004 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 4=true :=
  (join_windows (step := 48) (j := 4) w3734_0004_piece8 w3734_0004_piece9)

private theorem w3734_0005_piece10 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 10=true := by decide +kernel
private theorem w3734_0005_piece11 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 11=true := by decide +kernel
private theorem w3734_0005 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 5=true :=
  (join_windows (step := 48) (j := 5) w3734_0005_piece10 w3734_0005_piece11)

private theorem w3734_0006_piece12 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 12=true := by decide +kernel
private theorem w3734_0006_piece13 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 13=true := by decide +kernel
private theorem w3734_0006 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 6=true :=
  (join_windows (step := 48) (j := 6) w3734_0006_piece12 w3734_0006_piece13)

private theorem w3734_0007_piece14 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 14=true := by decide +kernel
private theorem w3734_0007_piece15 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 48 15=true := by decide +kernel
private theorem w3734_0007 : Machine.window 9 0 Numbers.base3734 PriceData.ledger3734 96 7=true :=
  (join_windows (step := 48) (j := 7) w3734_0007_piece14 w3734_0007_piece15)

theorem batch3734_0000 : Machine.batch 9 0 Numbers.base3734 PriceData.ledger3734 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3734_0000) w3734_0001) w3734_0002) w3734_0003) w3734_0004) w3734_0005) w3734_0006) w3734_0007)

private theorem w4652_0000_piece0 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 0=true := by decide +kernel
private theorem w4652_0000_piece1 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 1=true := by decide +kernel
private theorem w4652_0000 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 0=true :=
  (join_windows (step := 48) (j := 0) w4652_0000_piece0 w4652_0000_piece1)

private theorem w4652_0001_piece2 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 2=true := by decide +kernel
private theorem w4652_0001_piece3 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 3=true := by decide +kernel
private theorem w4652_0001 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 1=true :=
  (join_windows (step := 48) (j := 1) w4652_0001_piece2 w4652_0001_piece3)

private theorem w4652_0002_piece4 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 4=true := by decide +kernel
private theorem w4652_0002_piece5 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 5=true := by decide +kernel
private theorem w4652_0002 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 2=true :=
  (join_windows (step := 48) (j := 2) w4652_0002_piece4 w4652_0002_piece5)

private theorem w4652_0003_piece6 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 6=true := by decide +kernel
private theorem w4652_0003_piece7 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 7=true := by decide +kernel
private theorem w4652_0003 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 3=true :=
  (join_windows (step := 48) (j := 3) w4652_0003_piece6 w4652_0003_piece7)

private theorem w4652_0004_piece8 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 8=true := by decide +kernel
private theorem w4652_0004_piece9 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 9=true := by decide +kernel
private theorem w4652_0004 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 4=true :=
  (join_windows (step := 48) (j := 4) w4652_0004_piece8 w4652_0004_piece9)

private theorem w4652_0005_piece10 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 10=true := by decide +kernel
private theorem w4652_0005_piece11 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 11=true := by decide +kernel
private theorem w4652_0005 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 5=true :=
  (join_windows (step := 48) (j := 5) w4652_0005_piece10 w4652_0005_piece11)

private theorem w4652_0006_piece12 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 12=true := by decide +kernel
private theorem w4652_0006_piece13 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 13=true := by decide +kernel
private theorem w4652_0006 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 6=true :=
  (join_windows (step := 48) (j := 6) w4652_0006_piece12 w4652_0006_piece13)

private theorem w4652_0007_piece14 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 14=true := by decide +kernel
private theorem w4652_0007_piece15 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 48 15=true := by decide +kernel
private theorem w4652_0007 : Machine.window 9 0 Numbers.base4652 PriceData.ledger4652 96 7=true :=
  (join_windows (step := 48) (j := 7) w4652_0007_piece14 w4652_0007_piece15)

theorem batch4652_0000 : Machine.batch 9 0 Numbers.base4652 PriceData.ledger4652 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4652_0000) w4652_0001) w4652_0002) w4652_0003) w4652_0004) w4652_0005) w4652_0006) w4652_0007)

private theorem w3740_0000_piece0 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 0=true := by decide +kernel
private theorem w3740_0000_piece1 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 1=true := by decide +kernel
private theorem w3740_0000 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 0=true :=
  (join_windows (step := 48) (j := 0) w3740_0000_piece0 w3740_0000_piece1)

private theorem w3740_0001_piece2 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 2=true := by decide +kernel
private theorem w3740_0001_piece3 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 3=true := by decide +kernel
private theorem w3740_0001 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 1=true :=
  (join_windows (step := 48) (j := 1) w3740_0001_piece2 w3740_0001_piece3)

private theorem w3740_0002_piece4 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 4=true := by decide +kernel
private theorem w3740_0002_piece5 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 5=true := by decide +kernel
private theorem w3740_0002 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 2=true :=
  (join_windows (step := 48) (j := 2) w3740_0002_piece4 w3740_0002_piece5)

private theorem w3740_0003_piece6 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 6=true := by decide +kernel
private theorem w3740_0003_piece7 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 7=true := by decide +kernel
private theorem w3740_0003 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 3=true :=
  (join_windows (step := 48) (j := 3) w3740_0003_piece6 w3740_0003_piece7)

private theorem w3740_0004_piece8 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 8=true := by decide +kernel
private theorem w3740_0004_piece9 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 9=true := by decide +kernel
private theorem w3740_0004 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 4=true :=
  (join_windows (step := 48) (j := 4) w3740_0004_piece8 w3740_0004_piece9)

private theorem w3740_0005_piece10 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 10=true := by decide +kernel
private theorem w3740_0005_piece11 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 11=true := by decide +kernel
private theorem w3740_0005 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 5=true :=
  (join_windows (step := 48) (j := 5) w3740_0005_piece10 w3740_0005_piece11)

private theorem w3740_0006_piece12 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 12=true := by decide +kernel
private theorem w3740_0006_piece13 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 13=true := by decide +kernel
private theorem w3740_0006 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 6=true :=
  (join_windows (step := 48) (j := 6) w3740_0006_piece12 w3740_0006_piece13)

private theorem w3740_0007_piece14 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 14=true := by decide +kernel
private theorem w3740_0007_piece15 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 48 15=true := by decide +kernel
private theorem w3740_0007 : Machine.window 9 0 Numbers.base3740 PriceData.ledger3740 96 7=true :=
  (join_windows (step := 48) (j := 7) w3740_0007_piece14 w3740_0007_piece15)

theorem batch3740_0000 : Machine.batch 9 0 Numbers.base3740 PriceData.ledger3740 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3740_0000) w3740_0001) w3740_0002) w3740_0003) w3740_0004) w3740_0005) w3740_0006) w3740_0007)

private theorem w4734_0000_piece0 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 0=true := by decide +kernel
private theorem w4734_0000_piece1 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 1=true := by decide +kernel
private theorem w4734_0000 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 0=true :=
  (join_windows (step := 48) (j := 0) w4734_0000_piece0 w4734_0000_piece1)

private theorem w4734_0001_piece2 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 2=true := by decide +kernel
private theorem w4734_0001_piece3 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 3=true := by decide +kernel
private theorem w4734_0001 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 1=true :=
  (join_windows (step := 48) (j := 1) w4734_0001_piece2 w4734_0001_piece3)

private theorem w4734_0002_piece4 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 4=true := by decide +kernel
private theorem w4734_0002_piece5 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 5=true := by decide +kernel
private theorem w4734_0002 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 2=true :=
  (join_windows (step := 48) (j := 2) w4734_0002_piece4 w4734_0002_piece5)

private theorem w4734_0003_piece6 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 6=true := by decide +kernel
private theorem w4734_0003_piece7 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 7=true := by decide +kernel
private theorem w4734_0003 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 3=true :=
  (join_windows (step := 48) (j := 3) w4734_0003_piece6 w4734_0003_piece7)

private theorem w4734_0004_piece8 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 8=true := by decide +kernel
private theorem w4734_0004_piece9 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 9=true := by decide +kernel
private theorem w4734_0004 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 4=true :=
  (join_windows (step := 48) (j := 4) w4734_0004_piece8 w4734_0004_piece9)

private theorem w4734_0005_piece10 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 10=true := by decide +kernel
private theorem w4734_0005_piece11 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 11=true := by decide +kernel
private theorem w4734_0005 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 5=true :=
  (join_windows (step := 48) (j := 5) w4734_0005_piece10 w4734_0005_piece11)

private theorem w4734_0006_piece12 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 12=true := by decide +kernel
private theorem w4734_0006_piece13 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 13=true := by decide +kernel
private theorem w4734_0006 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 6=true :=
  (join_windows (step := 48) (j := 6) w4734_0006_piece12 w4734_0006_piece13)

private theorem w4734_0007_piece14 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 14=true := by decide +kernel
private theorem w4734_0007_piece15 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 48 15=true := by decide +kernel
private theorem w4734_0007 : Machine.window 9 0 Numbers.base4734 PriceData.ledger4734 96 7=true :=
  (join_windows (step := 48) (j := 7) w4734_0007_piece14 w4734_0007_piece15)

theorem batch4734_0000 : Machine.batch 9 0 Numbers.base4734 PriceData.ledger4734 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4734_0000) w4734_0001) w4734_0002) w4734_0003) w4734_0004) w4734_0005) w4734_0006) w4734_0007)

private theorem w3742_0000_piece0 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 0=true := by decide +kernel
private theorem w3742_0000_piece1 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 1=true := by decide +kernel
private theorem w3742_0000 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 0=true :=
  (join_windows (step := 48) (j := 0) w3742_0000_piece0 w3742_0000_piece1)

private theorem w3742_0001_piece2 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 2=true := by decide +kernel
private theorem w3742_0001_piece3 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 3=true := by decide +kernel
private theorem w3742_0001 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 1=true :=
  (join_windows (step := 48) (j := 1) w3742_0001_piece2 w3742_0001_piece3)

private theorem w3742_0002_piece4 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 4=true := by decide +kernel
private theorem w3742_0002_piece5 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 5=true := by decide +kernel
private theorem w3742_0002 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 2=true :=
  (join_windows (step := 48) (j := 2) w3742_0002_piece4 w3742_0002_piece5)

private theorem w3742_0003_piece6 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 6=true := by decide +kernel
private theorem w3742_0003_piece7 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 7=true := by decide +kernel
private theorem w3742_0003 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 3=true :=
  (join_windows (step := 48) (j := 3) w3742_0003_piece6 w3742_0003_piece7)

private theorem w3742_0004_piece8 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 8=true := by decide +kernel
private theorem w3742_0004_piece9 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 9=true := by decide +kernel
private theorem w3742_0004 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 4=true :=
  (join_windows (step := 48) (j := 4) w3742_0004_piece8 w3742_0004_piece9)

private theorem w3742_0005_piece10 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 10=true := by decide +kernel
private theorem w3742_0005_piece11 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 11=true := by decide +kernel
private theorem w3742_0005 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 5=true :=
  (join_windows (step := 48) (j := 5) w3742_0005_piece10 w3742_0005_piece11)

private theorem w3742_0006_piece12 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 12=true := by decide +kernel
private theorem w3742_0006_piece13 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 13=true := by decide +kernel
private theorem w3742_0006 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 6=true :=
  (join_windows (step := 48) (j := 6) w3742_0006_piece12 w3742_0006_piece13)

private theorem w3742_0007_piece14 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 14=true := by decide +kernel
private theorem w3742_0007_piece15 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 15=true := by decide +kernel
private theorem w3742_0007 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 7=true :=
  (join_windows (step := 48) (j := 7) w3742_0007_piece14 w3742_0007_piece15)

private theorem w3742_0008_piece16 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 16=true := by decide +kernel
private theorem w3742_0008_piece17 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 48 17=true := by decide +kernel
private theorem w3742_0008 : Machine.window 9 0 Numbers.base3742 PriceData.ledger3742 96 8=true :=
  (join_windows (step := 48) (j := 8) w3742_0008_piece16 w3742_0008_piece17)

theorem batch3742_0000 : Machine.batch 9 0 Numbers.base3742 PriceData.ledger3742 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3742_0000) w3742_0001) w3742_0002) w3742_0003) w3742_0004) w3742_0005) w3742_0006) w3742_0007) w3742_0008)

private theorem w4591_0000_piece0 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 0=true := by decide +kernel
private theorem w4591_0000_piece1 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 1=true := by decide +kernel
private theorem w4591_0000 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 0=true :=
  (join_windows (step := 48) (j := 0) w4591_0000_piece0 w4591_0000_piece1)

private theorem w4591_0001_piece2 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 2=true := by decide +kernel
private theorem w4591_0001_piece3 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 3=true := by decide +kernel
private theorem w4591_0001 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 1=true :=
  (join_windows (step := 48) (j := 1) w4591_0001_piece2 w4591_0001_piece3)

private theorem w4591_0002_piece4 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 4=true := by decide +kernel
private theorem w4591_0002_piece5 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 5=true := by decide +kernel
private theorem w4591_0002 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 2=true :=
  (join_windows (step := 48) (j := 2) w4591_0002_piece4 w4591_0002_piece5)

private theorem w4591_0003_piece6 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 6=true := by decide +kernel
private theorem w4591_0003_piece7 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 7=true := by decide +kernel
private theorem w4591_0003 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 3=true :=
  (join_windows (step := 48) (j := 3) w4591_0003_piece6 w4591_0003_piece7)

private theorem w4591_0004_piece8 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 8=true := by decide +kernel
private theorem w4591_0004_piece9 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 9=true := by decide +kernel
private theorem w4591_0004 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 4=true :=
  (join_windows (step := 48) (j := 4) w4591_0004_piece8 w4591_0004_piece9)

private theorem w4591_0005_piece10 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 10=true := by decide +kernel
private theorem w4591_0005_piece11 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 11=true := by decide +kernel
private theorem w4591_0005 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 5=true :=
  (join_windows (step := 48) (j := 5) w4591_0005_piece10 w4591_0005_piece11)

private theorem w4591_0006_piece12 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 12=true := by decide +kernel
private theorem w4591_0006_piece13 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 13=true := by decide +kernel
private theorem w4591_0006 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 6=true :=
  (join_windows (step := 48) (j := 6) w4591_0006_piece12 w4591_0006_piece13)

private theorem w4591_0007_piece14 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 14=true := by decide +kernel
private theorem w4591_0007_piece15 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 15=true := by decide +kernel
private theorem w4591_0007 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 7=true :=
  (join_windows (step := 48) (j := 7) w4591_0007_piece14 w4591_0007_piece15)

private theorem w4591_0008_piece16 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 16=true := by decide +kernel
private theorem w4591_0008_piece17 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 48 17=true := by decide +kernel
private theorem w4591_0008 : Machine.window 9 0 Numbers.base4591 PriceData.ledger4591 96 8=true :=
  (join_windows (step := 48) (j := 8) w4591_0008_piece16 w4591_0008_piece17)

theorem batch4591_0000 : Machine.batch 9 0 Numbers.base4591 PriceData.ledger4591 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4591_0000) w4591_0001) w4591_0002) w4591_0003) w4591_0004) w4591_0005) w4591_0006) w4591_0007) w4591_0008)

end Levine.BookPair.IntegerChecks
