import Levine.BookPairNumbers.Part052
import Levine.BookPairPriceData.Part052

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

private theorem w1473_0000_piece0 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 0=true := by decide +kernel
private theorem w1473_0000_piece1 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 1=true := by decide +kernel
private theorem w1473_0000 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 0=true :=
  (join_windows (step := 48) (j := 0) w1473_0000_piece0 w1473_0000_piece1)

private theorem w1473_0001_piece2 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 2=true := by decide +kernel
private theorem w1473_0001_piece3 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 3=true := by decide +kernel
private theorem w1473_0001 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 1=true :=
  (join_windows (step := 48) (j := 1) w1473_0001_piece2 w1473_0001_piece3)

private theorem w1473_0002_piece4 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 4=true := by decide +kernel
private theorem w1473_0002_piece5 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 5=true := by decide +kernel
private theorem w1473_0002 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 2=true :=
  (join_windows (step := 48) (j := 2) w1473_0002_piece4 w1473_0002_piece5)

private theorem w1473_0003_piece6 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 6=true := by decide +kernel
private theorem w1473_0003_piece7 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 7=true := by decide +kernel
private theorem w1473_0003 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 3=true :=
  (join_windows (step := 48) (j := 3) w1473_0003_piece6 w1473_0003_piece7)

private theorem w1473_0004_piece8 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 8=true := by decide +kernel
private theorem w1473_0004_piece9 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 9=true := by decide +kernel
private theorem w1473_0004 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 4=true :=
  (join_windows (step := 48) (j := 4) w1473_0004_piece8 w1473_0004_piece9)

private theorem w1473_0005_piece10 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 10=true := by decide +kernel
private theorem w1473_0005_piece11 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 11=true := by decide +kernel
private theorem w1473_0005 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 5=true :=
  (join_windows (step := 48) (j := 5) w1473_0005_piece10 w1473_0005_piece11)

private theorem w1473_0006_piece12 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 12=true := by decide +kernel
private theorem w1473_0006_piece13 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 13=true := by decide +kernel
private theorem w1473_0006 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 6=true :=
  (join_windows (step := 48) (j := 6) w1473_0006_piece12 w1473_0006_piece13)

private theorem w1473_0007_piece14 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 14=true := by decide +kernel
private theorem w1473_0007_piece15 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 15=true := by decide +kernel
private theorem w1473_0007 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 7=true :=
  (join_windows (step := 48) (j := 7) w1473_0007_piece14 w1473_0007_piece15)

private theorem w1473_0008_piece16 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 16=true := by decide +kernel
private theorem w1473_0008_piece17 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 17=true := by decide +kernel
private theorem w1473_0008 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 8=true :=
  (join_windows (step := 48) (j := 8) w1473_0008_piece16 w1473_0008_piece17)

private theorem w1473_0009_piece18 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 18=true := by decide +kernel
private theorem w1473_0009_piece19 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 48 19=true := by decide +kernel
private theorem w1473_0009 : Machine.window 10 0 Numbers.base1473 PriceData.ledger1473 96 9=true :=
  (join_windows (step := 48) (j := 9) w1473_0009_piece18 w1473_0009_piece19)

theorem batch1473_0000 : Machine.batch 10 0 Numbers.base1473 PriceData.ledger1473 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1473_0000) w1473_0001) w1473_0002) w1473_0003) w1473_0004) w1473_0005) w1473_0006) w1473_0007) w1473_0008) w1473_0009)

private theorem w1780_0000_piece0 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 0=true := by decide +kernel
private theorem w1780_0000_piece1 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 1=true := by decide +kernel
private theorem w1780_0000 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 0=true :=
  (join_windows (step := 48) (j := 0) w1780_0000_piece0 w1780_0000_piece1)

private theorem w1780_0001_piece2 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 2=true := by decide +kernel
private theorem w1780_0001_piece3 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 3=true := by decide +kernel
private theorem w1780_0001 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 1=true :=
  (join_windows (step := 48) (j := 1) w1780_0001_piece2 w1780_0001_piece3)

private theorem w1780_0002_piece4 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 4=true := by decide +kernel
private theorem w1780_0002_piece5 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 5=true := by decide +kernel
private theorem w1780_0002 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 2=true :=
  (join_windows (step := 48) (j := 2) w1780_0002_piece4 w1780_0002_piece5)

private theorem w1780_0003_piece6 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 6=true := by decide +kernel
private theorem w1780_0003_piece7 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 7=true := by decide +kernel
private theorem w1780_0003 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 3=true :=
  (join_windows (step := 48) (j := 3) w1780_0003_piece6 w1780_0003_piece7)

private theorem w1780_0004_piece8 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 8=true := by decide +kernel
private theorem w1780_0004_piece9 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 9=true := by decide +kernel
private theorem w1780_0004 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 4=true :=
  (join_windows (step := 48) (j := 4) w1780_0004_piece8 w1780_0004_piece9)

private theorem w1780_0005_piece10 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 10=true := by decide +kernel
private theorem w1780_0005_piece11 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 11=true := by decide +kernel
private theorem w1780_0005 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 5=true :=
  (join_windows (step := 48) (j := 5) w1780_0005_piece10 w1780_0005_piece11)

private theorem w1780_0006_piece12 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 12=true := by decide +kernel
private theorem w1780_0006_piece13 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 13=true := by decide +kernel
private theorem w1780_0006 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 6=true :=
  (join_windows (step := 48) (j := 6) w1780_0006_piece12 w1780_0006_piece13)

private theorem w1780_0007_piece14 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 14=true := by decide +kernel
private theorem w1780_0007_piece15 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 15=true := by decide +kernel
private theorem w1780_0007 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 7=true :=
  (join_windows (step := 48) (j := 7) w1780_0007_piece14 w1780_0007_piece15)

private theorem w1780_0008_piece16 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 16=true := by decide +kernel
private theorem w1780_0008_piece17 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 17=true := by decide +kernel
private theorem w1780_0008 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 8=true :=
  (join_windows (step := 48) (j := 8) w1780_0008_piece16 w1780_0008_piece17)

private theorem w1780_0009_piece18 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 18=true := by decide +kernel
private theorem w1780_0009_piece19 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 19=true := by decide +kernel
private theorem w1780_0009 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 9=true :=
  (join_windows (step := 48) (j := 9) w1780_0009_piece18 w1780_0009_piece19)

private theorem w1780_0010_piece20 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 20=true := by decide +kernel
private theorem w1780_0010_piece21 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 48 21=true := by decide +kernel
private theorem w1780_0010 : Machine.window 10 0 Numbers.base1780 PriceData.ledger1780 96 10=true :=
  (join_windows (step := 48) (j := 10) w1780_0010_piece20 w1780_0010_piece21)

theorem batch1780_0000 : Machine.batch 10 0 Numbers.base1780 PriceData.ledger1780 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1780_0000) w1780_0001) w1780_0002) w1780_0003) w1780_0004) w1780_0005) w1780_0006) w1780_0007) w1780_0008) w1780_0009) w1780_0010)

private theorem w1694_0000_piece0 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 0=true := by decide +kernel
private theorem w1694_0000_piece1 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 1=true := by decide +kernel
private theorem w1694_0000 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 0=true :=
  (join_windows (step := 48) (j := 0) w1694_0000_piece0 w1694_0000_piece1)

private theorem w1694_0001_piece2 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 2=true := by decide +kernel
private theorem w1694_0001_piece3 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 3=true := by decide +kernel
private theorem w1694_0001 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 1=true :=
  (join_windows (step := 48) (j := 1) w1694_0001_piece2 w1694_0001_piece3)

private theorem w1694_0002_piece4 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 4=true := by decide +kernel
private theorem w1694_0002_piece5 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 5=true := by decide +kernel
private theorem w1694_0002 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 2=true :=
  (join_windows (step := 48) (j := 2) w1694_0002_piece4 w1694_0002_piece5)

private theorem w1694_0003_piece6 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 6=true := by decide +kernel
private theorem w1694_0003_piece7 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 7=true := by decide +kernel
private theorem w1694_0003 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 3=true :=
  (join_windows (step := 48) (j := 3) w1694_0003_piece6 w1694_0003_piece7)

private theorem w1694_0004_piece8 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 8=true := by decide +kernel
private theorem w1694_0004_piece9 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 9=true := by decide +kernel
private theorem w1694_0004 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 4=true :=
  (join_windows (step := 48) (j := 4) w1694_0004_piece8 w1694_0004_piece9)

private theorem w1694_0005_piece10 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 10=true := by decide +kernel
private theorem w1694_0005_piece11 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 11=true := by decide +kernel
private theorem w1694_0005 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 5=true :=
  (join_windows (step := 48) (j := 5) w1694_0005_piece10 w1694_0005_piece11)

private theorem w1694_0006_piece12 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 12=true := by decide +kernel
private theorem w1694_0006_piece13 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 13=true := by decide +kernel
private theorem w1694_0006 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 6=true :=
  (join_windows (step := 48) (j := 6) w1694_0006_piece12 w1694_0006_piece13)

private theorem w1694_0007_piece14 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 14=true := by decide +kernel
private theorem w1694_0007_piece15 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 15=true := by decide +kernel
private theorem w1694_0007 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 7=true :=
  (join_windows (step := 48) (j := 7) w1694_0007_piece14 w1694_0007_piece15)

private theorem w1694_0008_piece16 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 16=true := by decide +kernel
private theorem w1694_0008_piece17 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 17=true := by decide +kernel
private theorem w1694_0008 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 8=true :=
  (join_windows (step := 48) (j := 8) w1694_0008_piece16 w1694_0008_piece17)

private theorem w1694_0009_piece18 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 18=true := by decide +kernel
private theorem w1694_0009_piece19 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 19=true := by decide +kernel
private theorem w1694_0009 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 9=true :=
  (join_windows (step := 48) (j := 9) w1694_0009_piece18 w1694_0009_piece19)

private theorem w1694_0010_piece20 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 20=true := by decide +kernel
private theorem w1694_0010_piece21 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 48 21=true := by decide +kernel
private theorem w1694_0010 : Machine.window 10 0 Numbers.base1694 PriceData.ledger1694 96 10=true :=
  (join_windows (step := 48) (j := 10) w1694_0010_piece20 w1694_0010_piece21)

theorem batch1694_0000 : Machine.batch 10 0 Numbers.base1694 PriceData.ledger1694 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1694_0000) w1694_0001) w1694_0002) w1694_0003) w1694_0004) w1694_0005) w1694_0006) w1694_0007) w1694_0008) w1694_0009) w1694_0010)

private theorem w1695_0000_piece0 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 0=true := by decide +kernel
private theorem w1695_0000_piece1 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 1=true := by decide +kernel
private theorem w1695_0000 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 0=true :=
  (join_windows (step := 48) (j := 0) w1695_0000_piece0 w1695_0000_piece1)

private theorem w1695_0001_piece2 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 2=true := by decide +kernel
private theorem w1695_0001_piece3 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 3=true := by decide +kernel
private theorem w1695_0001 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 1=true :=
  (join_windows (step := 48) (j := 1) w1695_0001_piece2 w1695_0001_piece3)

private theorem w1695_0002_piece4 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 4=true := by decide +kernel
private theorem w1695_0002_piece5 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 5=true := by decide +kernel
private theorem w1695_0002 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 2=true :=
  (join_windows (step := 48) (j := 2) w1695_0002_piece4 w1695_0002_piece5)

private theorem w1695_0003_piece6 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 6=true := by decide +kernel
private theorem w1695_0003_piece7 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 7=true := by decide +kernel
private theorem w1695_0003 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 3=true :=
  (join_windows (step := 48) (j := 3) w1695_0003_piece6 w1695_0003_piece7)

private theorem w1695_0004_piece8 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 8=true := by decide +kernel
private theorem w1695_0004_piece9 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 9=true := by decide +kernel
private theorem w1695_0004 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 4=true :=
  (join_windows (step := 48) (j := 4) w1695_0004_piece8 w1695_0004_piece9)

private theorem w1695_0005_piece10 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 10=true := by decide +kernel
private theorem w1695_0005_piece11 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 11=true := by decide +kernel
private theorem w1695_0005 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 5=true :=
  (join_windows (step := 48) (j := 5) w1695_0005_piece10 w1695_0005_piece11)

private theorem w1695_0006_piece12 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 12=true := by decide +kernel
private theorem w1695_0006_piece13 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 13=true := by decide +kernel
private theorem w1695_0006 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 6=true :=
  (join_windows (step := 48) (j := 6) w1695_0006_piece12 w1695_0006_piece13)

private theorem w1695_0007_piece14 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 14=true := by decide +kernel
private theorem w1695_0007_piece15 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 15=true := by decide +kernel
private theorem w1695_0007 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 7=true :=
  (join_windows (step := 48) (j := 7) w1695_0007_piece14 w1695_0007_piece15)

private theorem w1695_0008_piece16 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 16=true := by decide +kernel
private theorem w1695_0008_piece17 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 17=true := by decide +kernel
private theorem w1695_0008 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 8=true :=
  (join_windows (step := 48) (j := 8) w1695_0008_piece16 w1695_0008_piece17)

private theorem w1695_0009_piece18 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 18=true := by decide +kernel
private theorem w1695_0009_piece19 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 19=true := by decide +kernel
private theorem w1695_0009 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 9=true :=
  (join_windows (step := 48) (j := 9) w1695_0009_piece18 w1695_0009_piece19)

private theorem w1695_0010_piece20 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 20=true := by decide +kernel
private theorem w1695_0010_piece21 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 48 21=true := by decide +kernel
private theorem w1695_0010 : Machine.window 10 0 Numbers.base1695 PriceData.ledger1695 96 10=true :=
  (join_windows (step := 48) (j := 10) w1695_0010_piece20 w1695_0010_piece21)

theorem batch1695_0000 : Machine.batch 10 0 Numbers.base1695 PriceData.ledger1695 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1695_0000) w1695_0001) w1695_0002) w1695_0003) w1695_0004) w1695_0005) w1695_0006) w1695_0007) w1695_0008) w1695_0009) w1695_0010)

private theorem w1475_0000_piece0 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 0=true := by decide +kernel
private theorem w1475_0000_piece1 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 1=true := by decide +kernel
private theorem w1475_0000_piece2 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 2=true := by decide +kernel
private theorem w1475_0000_piece3 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 3=true := by decide +kernel
private theorem w1475_0000 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1475_0000_piece0 w1475_0000_piece1) (join_windows (step := 24) (j := 1) w1475_0000_piece2 w1475_0000_piece3))

private theorem w1475_0001_piece4 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 4=true := by decide +kernel
private theorem w1475_0001_piece5 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 5=true := by decide +kernel
private theorem w1475_0001_piece6 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 6=true := by decide +kernel
private theorem w1475_0001_piece7 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 7=true := by decide +kernel
private theorem w1475_0001 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1475_0001_piece4 w1475_0001_piece5) (join_windows (step := 24) (j := 3) w1475_0001_piece6 w1475_0001_piece7))

private theorem w1475_0002_piece8 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 8=true := by decide +kernel
private theorem w1475_0002_piece9 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 9=true := by decide +kernel
private theorem w1475_0002_piece10 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 10=true := by decide +kernel
private theorem w1475_0002_piece11 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 11=true := by decide +kernel
private theorem w1475_0002 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1475_0002_piece8 w1475_0002_piece9) (join_windows (step := 24) (j := 5) w1475_0002_piece10 w1475_0002_piece11))

private theorem w1475_0003_piece12 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 12=true := by decide +kernel
private theorem w1475_0003_piece13 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 13=true := by decide +kernel
private theorem w1475_0003_piece14 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 14=true := by decide +kernel
private theorem w1475_0003_piece15 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 15=true := by decide +kernel
private theorem w1475_0003 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1475_0003_piece12 w1475_0003_piece13) (join_windows (step := 24) (j := 7) w1475_0003_piece14 w1475_0003_piece15))

private theorem w1475_0004_piece16 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 16=true := by decide +kernel
private theorem w1475_0004_piece17 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 17=true := by decide +kernel
private theorem w1475_0004_piece18 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 18=true := by decide +kernel
private theorem w1475_0004_piece19 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 19=true := by decide +kernel
private theorem w1475_0004 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1475_0004_piece16 w1475_0004_piece17) (join_windows (step := 24) (j := 9) w1475_0004_piece18 w1475_0004_piece19))

private theorem w1475_0005_piece20 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 20=true := by decide +kernel
private theorem w1475_0005_piece21 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 21=true := by decide +kernel
private theorem w1475_0005_piece22 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 22=true := by decide +kernel
private theorem w1475_0005_piece23 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 23=true := by decide +kernel
private theorem w1475_0005 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1475_0005_piece20 w1475_0005_piece21) (join_windows (step := 24) (j := 11) w1475_0005_piece22 w1475_0005_piece23))

private theorem w1475_0006_piece24 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 24=true := by decide +kernel
private theorem w1475_0006_piece25 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 25=true := by decide +kernel
private theorem w1475_0006_piece26 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 26=true := by decide +kernel
private theorem w1475_0006_piece27 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 27=true := by decide +kernel
private theorem w1475_0006 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1475_0006_piece24 w1475_0006_piece25) (join_windows (step := 24) (j := 13) w1475_0006_piece26 w1475_0006_piece27))

private theorem w1475_0007_piece28 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 28=true := by decide +kernel
private theorem w1475_0007_piece29 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 29=true := by decide +kernel
private theorem w1475_0007_piece30 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 30=true := by decide +kernel
private theorem w1475_0007_piece31 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 31=true := by decide +kernel
private theorem w1475_0007 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1475_0007_piece28 w1475_0007_piece29) (join_windows (step := 24) (j := 15) w1475_0007_piece30 w1475_0007_piece31))

private theorem w1475_0008_piece32 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 32=true := by decide +kernel
private theorem w1475_0008_piece33 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 33=true := by decide +kernel
private theorem w1475_0008_piece34 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 34=true := by decide +kernel
private theorem w1475_0008_piece35 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 35=true := by decide +kernel
private theorem w1475_0008 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1475_0008_piece32 w1475_0008_piece33) (join_windows (step := 24) (j := 17) w1475_0008_piece34 w1475_0008_piece35))

private theorem w1475_0009_piece36 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 36=true := by decide +kernel
private theorem w1475_0009_piece37 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 37=true := by decide +kernel
private theorem w1475_0009_piece38 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 38=true := by decide +kernel
private theorem w1475_0009_piece39 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 39=true := by decide +kernel
private theorem w1475_0009 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1475_0009_piece36 w1475_0009_piece37) (join_windows (step := 24) (j := 19) w1475_0009_piece38 w1475_0009_piece39))

private theorem w1475_0010_piece40 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 40=true := by decide +kernel
private theorem w1475_0010_piece41 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 41=true := by decide +kernel
private theorem w1475_0010_piece42 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 42=true := by decide +kernel
private theorem w1475_0010_piece43 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 43=true := by decide +kernel
private theorem w1475_0010 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1475_0010_piece40 w1475_0010_piece41) (join_windows (step := 24) (j := 21) w1475_0010_piece42 w1475_0010_piece43))

private theorem w1475_0011_piece44 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 44=true := by decide +kernel
private theorem w1475_0011_piece45 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 45=true := by decide +kernel
private theorem w1475_0011_piece46 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 46=true := by decide +kernel
private theorem w1475_0011_piece47 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 24 47=true := by decide +kernel
private theorem w1475_0011 : Machine.window 11 0 Numbers.base1475 PriceData.ledger1475 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1475_0011_piece44 w1475_0011_piece45) (join_windows (step := 24) (j := 23) w1475_0011_piece46 w1475_0011_piece47))

theorem batch1475_0000 : Machine.batch 11 0 Numbers.base1475 PriceData.ledger1475 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1475_0000) w1475_0001) w1475_0002) w1475_0003) w1475_0004) w1475_0005) w1475_0006) w1475_0007) w1475_0008) w1475_0009) w1475_0010) w1475_0011)

private theorem w1476_0000_piece0 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 0=true := by decide +kernel
private theorem w1476_0000_piece1 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 1=true := by decide +kernel
private theorem w1476_0000_piece2 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 2=true := by decide +kernel
private theorem w1476_0000_piece3 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 3=true := by decide +kernel
private theorem w1476_0000 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1476_0000_piece0 w1476_0000_piece1) (join_windows (step := 24) (j := 1) w1476_0000_piece2 w1476_0000_piece3))

private theorem w1476_0001_piece4 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 4=true := by decide +kernel
private theorem w1476_0001_piece5 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 5=true := by decide +kernel
private theorem w1476_0001_piece6 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 6=true := by decide +kernel
private theorem w1476_0001_piece7 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 7=true := by decide +kernel
private theorem w1476_0001 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1476_0001_piece4 w1476_0001_piece5) (join_windows (step := 24) (j := 3) w1476_0001_piece6 w1476_0001_piece7))

private theorem w1476_0002_piece8 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 8=true := by decide +kernel
private theorem w1476_0002_piece9 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 9=true := by decide +kernel
private theorem w1476_0002_piece10 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 10=true := by decide +kernel
private theorem w1476_0002_piece11 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 11=true := by decide +kernel
private theorem w1476_0002 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1476_0002_piece8 w1476_0002_piece9) (join_windows (step := 24) (j := 5) w1476_0002_piece10 w1476_0002_piece11))

private theorem w1476_0003_piece12 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 12=true := by decide +kernel
private theorem w1476_0003_piece13 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 13=true := by decide +kernel
private theorem w1476_0003_piece14 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 14=true := by decide +kernel
private theorem w1476_0003_piece15 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 15=true := by decide +kernel
private theorem w1476_0003 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1476_0003_piece12 w1476_0003_piece13) (join_windows (step := 24) (j := 7) w1476_0003_piece14 w1476_0003_piece15))

private theorem w1476_0004_piece16 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 16=true := by decide +kernel
private theorem w1476_0004_piece17 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 17=true := by decide +kernel
private theorem w1476_0004_piece18 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 18=true := by decide +kernel
private theorem w1476_0004_piece19 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 19=true := by decide +kernel
private theorem w1476_0004 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1476_0004_piece16 w1476_0004_piece17) (join_windows (step := 24) (j := 9) w1476_0004_piece18 w1476_0004_piece19))

private theorem w1476_0005_piece20 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 20=true := by decide +kernel
private theorem w1476_0005_piece21 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 21=true := by decide +kernel
private theorem w1476_0005_piece22 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 22=true := by decide +kernel
private theorem w1476_0005_piece23 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 23=true := by decide +kernel
private theorem w1476_0005 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1476_0005_piece20 w1476_0005_piece21) (join_windows (step := 24) (j := 11) w1476_0005_piece22 w1476_0005_piece23))

private theorem w1476_0006_piece24 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 24=true := by decide +kernel
private theorem w1476_0006_piece25 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 25=true := by decide +kernel
private theorem w1476_0006_piece26 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 26=true := by decide +kernel
private theorem w1476_0006_piece27 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 27=true := by decide +kernel
private theorem w1476_0006 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1476_0006_piece24 w1476_0006_piece25) (join_windows (step := 24) (j := 13) w1476_0006_piece26 w1476_0006_piece27))

private theorem w1476_0007_piece28 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 28=true := by decide +kernel
private theorem w1476_0007_piece29 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 29=true := by decide +kernel
private theorem w1476_0007_piece30 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 30=true := by decide +kernel
private theorem w1476_0007_piece31 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 31=true := by decide +kernel
private theorem w1476_0007 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1476_0007_piece28 w1476_0007_piece29) (join_windows (step := 24) (j := 15) w1476_0007_piece30 w1476_0007_piece31))

private theorem w1476_0008_piece32 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 32=true := by decide +kernel
private theorem w1476_0008_piece33 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 33=true := by decide +kernel
private theorem w1476_0008_piece34 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 34=true := by decide +kernel
private theorem w1476_0008_piece35 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 35=true := by decide +kernel
private theorem w1476_0008 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1476_0008_piece32 w1476_0008_piece33) (join_windows (step := 24) (j := 17) w1476_0008_piece34 w1476_0008_piece35))

private theorem w1476_0009_piece36 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 36=true := by decide +kernel
private theorem w1476_0009_piece37 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 37=true := by decide +kernel
private theorem w1476_0009_piece38 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 38=true := by decide +kernel
private theorem w1476_0009_piece39 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 39=true := by decide +kernel
private theorem w1476_0009 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1476_0009_piece36 w1476_0009_piece37) (join_windows (step := 24) (j := 19) w1476_0009_piece38 w1476_0009_piece39))

private theorem w1476_0010_piece40 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 40=true := by decide +kernel
private theorem w1476_0010_piece41 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 41=true := by decide +kernel
private theorem w1476_0010_piece42 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 42=true := by decide +kernel
private theorem w1476_0010_piece43 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 43=true := by decide +kernel
private theorem w1476_0010 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1476_0010_piece40 w1476_0010_piece41) (join_windows (step := 24) (j := 21) w1476_0010_piece42 w1476_0010_piece43))

private theorem w1476_0011_piece44 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 44=true := by decide +kernel
private theorem w1476_0011_piece45 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 45=true := by decide +kernel
private theorem w1476_0011_piece46 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 46=true := by decide +kernel
private theorem w1476_0011_piece47 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 24 47=true := by decide +kernel
private theorem w1476_0011 : Machine.window 11 0 Numbers.base1476 PriceData.ledger1476 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1476_0011_piece44 w1476_0011_piece45) (join_windows (step := 24) (j := 23) w1476_0011_piece46 w1476_0011_piece47))

theorem batch1476_0000 : Machine.batch 11 0 Numbers.base1476 PriceData.ledger1476 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1476_0000) w1476_0001) w1476_0002) w1476_0003) w1476_0004) w1476_0005) w1476_0006) w1476_0007) w1476_0008) w1476_0009) w1476_0010) w1476_0011)

end Levine.BookPair.IntegerChecks
