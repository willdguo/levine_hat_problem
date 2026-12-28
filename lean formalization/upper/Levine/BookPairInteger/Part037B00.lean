import Levine.BookPairNumbers.Part037
import Levine.BookPairPriceData.Part037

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

private theorem w0558_0000_piece0 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 0=true := by decide +kernel
private theorem w0558_0000_piece1 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 1=true := by decide +kernel
private theorem w0558_0000 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 0=true :=
  (join_windows (step := 48) (j := 0) w0558_0000_piece0 w0558_0000_piece1)

private theorem w0558_0001_piece2 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 2=true := by decide +kernel
private theorem w0558_0001_piece3 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 3=true := by decide +kernel
private theorem w0558_0001 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 1=true :=
  (join_windows (step := 48) (j := 1) w0558_0001_piece2 w0558_0001_piece3)

private theorem w0558_0002_piece4 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 4=true := by decide +kernel
private theorem w0558_0002_piece5 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 5=true := by decide +kernel
private theorem w0558_0002 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 2=true :=
  (join_windows (step := 48) (j := 2) w0558_0002_piece4 w0558_0002_piece5)

private theorem w0558_0003_piece6 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 6=true := by decide +kernel
private theorem w0558_0003_piece7 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 7=true := by decide +kernel
private theorem w0558_0003 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 3=true :=
  (join_windows (step := 48) (j := 3) w0558_0003_piece6 w0558_0003_piece7)

private theorem w0558_0004_piece8 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 8=true := by decide +kernel
private theorem w0558_0004_piece9 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 9=true := by decide +kernel
private theorem w0558_0004 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 4=true :=
  (join_windows (step := 48) (j := 4) w0558_0004_piece8 w0558_0004_piece9)

private theorem w0558_0005_piece10 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 10=true := by decide +kernel
private theorem w0558_0005_piece11 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 11=true := by decide +kernel
private theorem w0558_0005 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 5=true :=
  (join_windows (step := 48) (j := 5) w0558_0005_piece10 w0558_0005_piece11)

private theorem w0558_0006_piece12 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 12=true := by decide +kernel
private theorem w0558_0006_piece13 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 13=true := by decide +kernel
private theorem w0558_0006 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 6=true :=
  (join_windows (step := 48) (j := 6) w0558_0006_piece12 w0558_0006_piece13)

private theorem w0558_0007_piece14 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 14=true := by decide +kernel
private theorem w0558_0007_piece15 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 15=true := by decide +kernel
private theorem w0558_0007 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 7=true :=
  (join_windows (step := 48) (j := 7) w0558_0007_piece14 w0558_0007_piece15)

private theorem w0558_0008_piece16 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 16=true := by decide +kernel
private theorem w0558_0008_piece17 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 48 17=true := by decide +kernel
private theorem w0558_0008 : Machine.window 9 0 Numbers.base0558 PriceData.ledger0558 96 8=true :=
  (join_windows (step := 48) (j := 8) w0558_0008_piece16 w0558_0008_piece17)

theorem batch0558_0000 : Machine.batch 9 0 Numbers.base0558 PriceData.ledger0558 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0558_0000) w0558_0001) w0558_0002) w0558_0003) w0558_0004) w0558_0005) w0558_0006) w0558_0007) w0558_0008)

private theorem w0692_0000_piece0 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 0=true := by decide +kernel
private theorem w0692_0000_piece1 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 1=true := by decide +kernel
private theorem w0692_0000 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 0=true :=
  (join_windows (step := 48) (j := 0) w0692_0000_piece0 w0692_0000_piece1)

private theorem w0692_0001_piece2 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 2=true := by decide +kernel
private theorem w0692_0001_piece3 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 3=true := by decide +kernel
private theorem w0692_0001 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 1=true :=
  (join_windows (step := 48) (j := 1) w0692_0001_piece2 w0692_0001_piece3)

private theorem w0692_0002_piece4 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 4=true := by decide +kernel
private theorem w0692_0002_piece5 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 5=true := by decide +kernel
private theorem w0692_0002 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 2=true :=
  (join_windows (step := 48) (j := 2) w0692_0002_piece4 w0692_0002_piece5)

private theorem w0692_0003_piece6 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 6=true := by decide +kernel
private theorem w0692_0003_piece7 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 7=true := by decide +kernel
private theorem w0692_0003 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 3=true :=
  (join_windows (step := 48) (j := 3) w0692_0003_piece6 w0692_0003_piece7)

private theorem w0692_0004_piece8 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 8=true := by decide +kernel
private theorem w0692_0004_piece9 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 9=true := by decide +kernel
private theorem w0692_0004 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 4=true :=
  (join_windows (step := 48) (j := 4) w0692_0004_piece8 w0692_0004_piece9)

private theorem w0692_0005_piece10 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 10=true := by decide +kernel
private theorem w0692_0005_piece11 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 11=true := by decide +kernel
private theorem w0692_0005 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 5=true :=
  (join_windows (step := 48) (j := 5) w0692_0005_piece10 w0692_0005_piece11)

private theorem w0692_0006_piece12 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 12=true := by decide +kernel
private theorem w0692_0006_piece13 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 13=true := by decide +kernel
private theorem w0692_0006 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 6=true :=
  (join_windows (step := 48) (j := 6) w0692_0006_piece12 w0692_0006_piece13)

private theorem w0692_0007_piece14 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 14=true := by decide +kernel
private theorem w0692_0007_piece15 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 15=true := by decide +kernel
private theorem w0692_0007 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 7=true :=
  (join_windows (step := 48) (j := 7) w0692_0007_piece14 w0692_0007_piece15)

private theorem w0692_0008_piece16 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 16=true := by decide +kernel
private theorem w0692_0008_piece17 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 48 17=true := by decide +kernel
private theorem w0692_0008 : Machine.window 9 0 Numbers.base0692 PriceData.ledger0692 96 8=true :=
  (join_windows (step := 48) (j := 8) w0692_0008_piece16 w0692_0008_piece17)

theorem batch0692_0000 : Machine.batch 9 0 Numbers.base0692 PriceData.ledger0692 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0692_0000) w0692_0001) w0692_0002) w0692_0003) w0692_0004) w0692_0005) w0692_0006) w0692_0007) w0692_0008)

private theorem w0610_0000_piece0 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 0=true := by decide +kernel
private theorem w0610_0000_piece1 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 1=true := by decide +kernel
private theorem w0610_0000 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 0=true :=
  (join_windows (step := 48) (j := 0) w0610_0000_piece0 w0610_0000_piece1)

private theorem w0610_0001_piece2 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 2=true := by decide +kernel
private theorem w0610_0001_piece3 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 3=true := by decide +kernel
private theorem w0610_0001 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 1=true :=
  (join_windows (step := 48) (j := 1) w0610_0001_piece2 w0610_0001_piece3)

private theorem w0610_0002_piece4 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 4=true := by decide +kernel
private theorem w0610_0002_piece5 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 5=true := by decide +kernel
private theorem w0610_0002 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 2=true :=
  (join_windows (step := 48) (j := 2) w0610_0002_piece4 w0610_0002_piece5)

private theorem w0610_0003_piece6 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 6=true := by decide +kernel
private theorem w0610_0003_piece7 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 7=true := by decide +kernel
private theorem w0610_0003 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 3=true :=
  (join_windows (step := 48) (j := 3) w0610_0003_piece6 w0610_0003_piece7)

private theorem w0610_0004_piece8 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 8=true := by decide +kernel
private theorem w0610_0004_piece9 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 9=true := by decide +kernel
private theorem w0610_0004 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 4=true :=
  (join_windows (step := 48) (j := 4) w0610_0004_piece8 w0610_0004_piece9)

private theorem w0610_0005_piece10 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 10=true := by decide +kernel
private theorem w0610_0005_piece11 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 11=true := by decide +kernel
private theorem w0610_0005 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 5=true :=
  (join_windows (step := 48) (j := 5) w0610_0005_piece10 w0610_0005_piece11)

private theorem w0610_0006_piece12 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 12=true := by decide +kernel
private theorem w0610_0006_piece13 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 13=true := by decide +kernel
private theorem w0610_0006 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 6=true :=
  (join_windows (step := 48) (j := 6) w0610_0006_piece12 w0610_0006_piece13)

private theorem w0610_0007_piece14 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 14=true := by decide +kernel
private theorem w0610_0007_piece15 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 15=true := by decide +kernel
private theorem w0610_0007 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 7=true :=
  (join_windows (step := 48) (j := 7) w0610_0007_piece14 w0610_0007_piece15)

private theorem w0610_0008_piece16 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 16=true := by decide +kernel
private theorem w0610_0008_piece17 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 48 17=true := by decide +kernel
private theorem w0610_0008 : Machine.window 9 0 Numbers.base0610 PriceData.ledger0610 96 8=true :=
  (join_windows (step := 48) (j := 8) w0610_0008_piece16 w0610_0008_piece17)

theorem batch0610_0000 : Machine.batch 9 0 Numbers.base0610 PriceData.ledger0610 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0610_0000) w0610_0001) w0610_0002) w0610_0003) w0610_0004) w0610_0005) w0610_0006) w0610_0007) w0610_0008)

private theorem w0699_0000_piece0 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 0=true := by decide +kernel
private theorem w0699_0000_piece1 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 1=true := by decide +kernel
private theorem w0699_0000 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 0=true :=
  (join_windows (step := 48) (j := 0) w0699_0000_piece0 w0699_0000_piece1)

private theorem w0699_0001_piece2 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 2=true := by decide +kernel
private theorem w0699_0001_piece3 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 3=true := by decide +kernel
private theorem w0699_0001 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 1=true :=
  (join_windows (step := 48) (j := 1) w0699_0001_piece2 w0699_0001_piece3)

private theorem w0699_0002_piece4 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 4=true := by decide +kernel
private theorem w0699_0002_piece5 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 5=true := by decide +kernel
private theorem w0699_0002 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 2=true :=
  (join_windows (step := 48) (j := 2) w0699_0002_piece4 w0699_0002_piece5)

private theorem w0699_0003_piece6 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 6=true := by decide +kernel
private theorem w0699_0003_piece7 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 7=true := by decide +kernel
private theorem w0699_0003 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 3=true :=
  (join_windows (step := 48) (j := 3) w0699_0003_piece6 w0699_0003_piece7)

private theorem w0699_0004_piece8 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 8=true := by decide +kernel
private theorem w0699_0004_piece9 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 9=true := by decide +kernel
private theorem w0699_0004 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 4=true :=
  (join_windows (step := 48) (j := 4) w0699_0004_piece8 w0699_0004_piece9)

private theorem w0699_0005_piece10 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 10=true := by decide +kernel
private theorem w0699_0005_piece11 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 11=true := by decide +kernel
private theorem w0699_0005 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 5=true :=
  (join_windows (step := 48) (j := 5) w0699_0005_piece10 w0699_0005_piece11)

private theorem w0699_0006_piece12 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 12=true := by decide +kernel
private theorem w0699_0006_piece13 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 13=true := by decide +kernel
private theorem w0699_0006 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 6=true :=
  (join_windows (step := 48) (j := 6) w0699_0006_piece12 w0699_0006_piece13)

private theorem w0699_0007_piece14 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 14=true := by decide +kernel
private theorem w0699_0007_piece15 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 15=true := by decide +kernel
private theorem w0699_0007 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 7=true :=
  (join_windows (step := 48) (j := 7) w0699_0007_piece14 w0699_0007_piece15)

private theorem w0699_0008_piece16 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 16=true := by decide +kernel
private theorem w0699_0008_piece17 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 17=true := by decide +kernel
private theorem w0699_0008 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 8=true :=
  (join_windows (step := 48) (j := 8) w0699_0008_piece16 w0699_0008_piece17)

private theorem w0699_0009_piece18 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 18=true := by decide +kernel
private theorem w0699_0009_piece19 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 48 19=true := by decide +kernel
private theorem w0699_0009 : Machine.window 9 0 Numbers.base0699 PriceData.ledger0699 96 9=true :=
  (join_windows (step := 48) (j := 9) w0699_0009_piece18 w0699_0009_piece19)

theorem batch0699_0000 : Machine.batch 9 0 Numbers.base0699 PriceData.ledger0699 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0699_0000) w0699_0001) w0699_0002) w0699_0003) w0699_0004) w0699_0005) w0699_0006) w0699_0007) w0699_0008) w0699_0009)

private theorem w0694_0000_piece0 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 0=true := by decide +kernel
private theorem w0694_0000_piece1 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 1=true := by decide +kernel
private theorem w0694_0000 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 0=true :=
  (join_windows (step := 48) (j := 0) w0694_0000_piece0 w0694_0000_piece1)

private theorem w0694_0001_piece2 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 2=true := by decide +kernel
private theorem w0694_0001_piece3 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 3=true := by decide +kernel
private theorem w0694_0001 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 1=true :=
  (join_windows (step := 48) (j := 1) w0694_0001_piece2 w0694_0001_piece3)

private theorem w0694_0002_piece4 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 4=true := by decide +kernel
private theorem w0694_0002_piece5 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 5=true := by decide +kernel
private theorem w0694_0002 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 2=true :=
  (join_windows (step := 48) (j := 2) w0694_0002_piece4 w0694_0002_piece5)

private theorem w0694_0003_piece6 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 6=true := by decide +kernel
private theorem w0694_0003_piece7 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 7=true := by decide +kernel
private theorem w0694_0003 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 3=true :=
  (join_windows (step := 48) (j := 3) w0694_0003_piece6 w0694_0003_piece7)

private theorem w0694_0004_piece8 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 8=true := by decide +kernel
private theorem w0694_0004_piece9 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 9=true := by decide +kernel
private theorem w0694_0004 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 4=true :=
  (join_windows (step := 48) (j := 4) w0694_0004_piece8 w0694_0004_piece9)

private theorem w0694_0005_piece10 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 10=true := by decide +kernel
private theorem w0694_0005_piece11 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 11=true := by decide +kernel
private theorem w0694_0005 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 5=true :=
  (join_windows (step := 48) (j := 5) w0694_0005_piece10 w0694_0005_piece11)

private theorem w0694_0006_piece12 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 12=true := by decide +kernel
private theorem w0694_0006_piece13 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 13=true := by decide +kernel
private theorem w0694_0006 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 6=true :=
  (join_windows (step := 48) (j := 6) w0694_0006_piece12 w0694_0006_piece13)

private theorem w0694_0007_piece14 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 14=true := by decide +kernel
private theorem w0694_0007_piece15 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 15=true := by decide +kernel
private theorem w0694_0007 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 7=true :=
  (join_windows (step := 48) (j := 7) w0694_0007_piece14 w0694_0007_piece15)

private theorem w0694_0008_piece16 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 16=true := by decide +kernel
private theorem w0694_0008_piece17 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 17=true := by decide +kernel
private theorem w0694_0008 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 8=true :=
  (join_windows (step := 48) (j := 8) w0694_0008_piece16 w0694_0008_piece17)

private theorem w0694_0009_piece18 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 18=true := by decide +kernel
private theorem w0694_0009_piece19 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 48 19=true := by decide +kernel
private theorem w0694_0009 : Machine.window 9 0 Numbers.base0694 PriceData.ledger0694 96 9=true :=
  (join_windows (step := 48) (j := 9) w0694_0009_piece18 w0694_0009_piece19)

theorem batch0694_0000 : Machine.batch 9 0 Numbers.base0694 PriceData.ledger0694 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0694_0000) w0694_0001) w0694_0002) w0694_0003) w0694_0004) w0694_0005) w0694_0006) w0694_0007) w0694_0008) w0694_0009)

private theorem w0621_0000_piece0 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 0=true := by decide +kernel
private theorem w0621_0000_piece1 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 1=true := by decide +kernel
private theorem w0621_0000 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 0=true :=
  (join_windows (step := 48) (j := 0) w0621_0000_piece0 w0621_0000_piece1)

private theorem w0621_0001_piece2 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 2=true := by decide +kernel
private theorem w0621_0001_piece3 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 3=true := by decide +kernel
private theorem w0621_0001 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 1=true :=
  (join_windows (step := 48) (j := 1) w0621_0001_piece2 w0621_0001_piece3)

private theorem w0621_0002_piece4 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 4=true := by decide +kernel
private theorem w0621_0002_piece5 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 5=true := by decide +kernel
private theorem w0621_0002 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 2=true :=
  (join_windows (step := 48) (j := 2) w0621_0002_piece4 w0621_0002_piece5)

private theorem w0621_0003_piece6 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 6=true := by decide +kernel
private theorem w0621_0003_piece7 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 7=true := by decide +kernel
private theorem w0621_0003 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 3=true :=
  (join_windows (step := 48) (j := 3) w0621_0003_piece6 w0621_0003_piece7)

private theorem w0621_0004_piece8 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 8=true := by decide +kernel
private theorem w0621_0004_piece9 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 9=true := by decide +kernel
private theorem w0621_0004 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 4=true :=
  (join_windows (step := 48) (j := 4) w0621_0004_piece8 w0621_0004_piece9)

private theorem w0621_0005_piece10 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 10=true := by decide +kernel
private theorem w0621_0005_piece11 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 11=true := by decide +kernel
private theorem w0621_0005 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 5=true :=
  (join_windows (step := 48) (j := 5) w0621_0005_piece10 w0621_0005_piece11)

private theorem w0621_0006_piece12 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 12=true := by decide +kernel
private theorem w0621_0006_piece13 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 13=true := by decide +kernel
private theorem w0621_0006 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 6=true :=
  (join_windows (step := 48) (j := 6) w0621_0006_piece12 w0621_0006_piece13)

private theorem w0621_0007_piece14 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 14=true := by decide +kernel
private theorem w0621_0007_piece15 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 15=true := by decide +kernel
private theorem w0621_0007 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 7=true :=
  (join_windows (step := 48) (j := 7) w0621_0007_piece14 w0621_0007_piece15)

private theorem w0621_0008_piece16 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 16=true := by decide +kernel
private theorem w0621_0008_piece17 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 17=true := by decide +kernel
private theorem w0621_0008 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 8=true :=
  (join_windows (step := 48) (j := 8) w0621_0008_piece16 w0621_0008_piece17)

private theorem w0621_0009_piece18 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 18=true := by decide +kernel
private theorem w0621_0009_piece19 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 48 19=true := by decide +kernel
private theorem w0621_0009 : Machine.window 9 0 Numbers.base0621 PriceData.ledger0621 96 9=true :=
  (join_windows (step := 48) (j := 9) w0621_0009_piece18 w0621_0009_piece19)

theorem batch0621_0000 : Machine.batch 9 0 Numbers.base0621 PriceData.ledger0621 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0621_0000) w0621_0001) w0621_0002) w0621_0003) w0621_0004) w0621_0005) w0621_0006) w0621_0007) w0621_0008) w0621_0009)

private theorem w0687_0000_piece0 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 0=true := by decide +kernel
private theorem w0687_0000_piece1 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 1=true := by decide +kernel
private theorem w0687_0000 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 0=true :=
  (join_windows (step := 48) (j := 0) w0687_0000_piece0 w0687_0000_piece1)

private theorem w0687_0001_piece2 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 2=true := by decide +kernel
private theorem w0687_0001_piece3 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 3=true := by decide +kernel
private theorem w0687_0001 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 1=true :=
  (join_windows (step := 48) (j := 1) w0687_0001_piece2 w0687_0001_piece3)

private theorem w0687_0002_piece4 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 4=true := by decide +kernel
private theorem w0687_0002_piece5 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 5=true := by decide +kernel
private theorem w0687_0002 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 2=true :=
  (join_windows (step := 48) (j := 2) w0687_0002_piece4 w0687_0002_piece5)

private theorem w0687_0003_piece6 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 6=true := by decide +kernel
private theorem w0687_0003_piece7 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 7=true := by decide +kernel
private theorem w0687_0003 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 3=true :=
  (join_windows (step := 48) (j := 3) w0687_0003_piece6 w0687_0003_piece7)

private theorem w0687_0004_piece8 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 8=true := by decide +kernel
private theorem w0687_0004_piece9 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 9=true := by decide +kernel
private theorem w0687_0004 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 4=true :=
  (join_windows (step := 48) (j := 4) w0687_0004_piece8 w0687_0004_piece9)

private theorem w0687_0005_piece10 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 10=true := by decide +kernel
private theorem w0687_0005_piece11 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 11=true := by decide +kernel
private theorem w0687_0005 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 5=true :=
  (join_windows (step := 48) (j := 5) w0687_0005_piece10 w0687_0005_piece11)

private theorem w0687_0006_piece12 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 12=true := by decide +kernel
private theorem w0687_0006_piece13 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 13=true := by decide +kernel
private theorem w0687_0006 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 6=true :=
  (join_windows (step := 48) (j := 6) w0687_0006_piece12 w0687_0006_piece13)

private theorem w0687_0007_piece14 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 14=true := by decide +kernel
private theorem w0687_0007_piece15 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 15=true := by decide +kernel
private theorem w0687_0007 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 7=true :=
  (join_windows (step := 48) (j := 7) w0687_0007_piece14 w0687_0007_piece15)

private theorem w0687_0008_piece16 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 16=true := by decide +kernel
private theorem w0687_0008_piece17 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 17=true := by decide +kernel
private theorem w0687_0008 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 8=true :=
  (join_windows (step := 48) (j := 8) w0687_0008_piece16 w0687_0008_piece17)

private theorem w0687_0009_piece18 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 18=true := by decide +kernel
private theorem w0687_0009_piece19 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 48 19=true := by decide +kernel
private theorem w0687_0009 : Machine.window 9 0 Numbers.base0687 PriceData.ledger0687 96 9=true :=
  (join_windows (step := 48) (j := 9) w0687_0009_piece18 w0687_0009_piece19)

theorem batch0687_0000 : Machine.batch 9 0 Numbers.base0687 PriceData.ledger0687 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0687_0000) w0687_0001) w0687_0002) w0687_0003) w0687_0004) w0687_0005) w0687_0006) w0687_0007) w0687_0008) w0687_0009)

end Levine.BookPair.IntegerChecks
