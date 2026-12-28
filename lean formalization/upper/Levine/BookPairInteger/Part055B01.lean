import Levine.BookPairNumbers.Part055
import Levine.BookPairPriceData.Part055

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

private theorem w2787_0000_piece0 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 0=true := by decide +kernel
private theorem w2787_0000_piece1 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 1=true := by decide +kernel
private theorem w2787_0000 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 0=true :=
  (join_windows (step := 48) (j := 0) w2787_0000_piece0 w2787_0000_piece1)

private theorem w2787_0001_piece2 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 2=true := by decide +kernel
private theorem w2787_0001_piece3 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 3=true := by decide +kernel
private theorem w2787_0001 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 1=true :=
  (join_windows (step := 48) (j := 1) w2787_0001_piece2 w2787_0001_piece3)

private theorem w2787_0002_piece4 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 4=true := by decide +kernel
private theorem w2787_0002_piece5 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 5=true := by decide +kernel
private theorem w2787_0002 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 2=true :=
  (join_windows (step := 48) (j := 2) w2787_0002_piece4 w2787_0002_piece5)

private theorem w2787_0003_piece6 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 6=true := by decide +kernel
private theorem w2787_0003_piece7 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 7=true := by decide +kernel
private theorem w2787_0003 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 3=true :=
  (join_windows (step := 48) (j := 3) w2787_0003_piece6 w2787_0003_piece7)

private theorem w2787_0004_piece8 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 8=true := by decide +kernel
private theorem w2787_0004_piece9 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 9=true := by decide +kernel
private theorem w2787_0004 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 4=true :=
  (join_windows (step := 48) (j := 4) w2787_0004_piece8 w2787_0004_piece9)

private theorem w2787_0005_piece10 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 10=true := by decide +kernel
private theorem w2787_0005_piece11 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 11=true := by decide +kernel
private theorem w2787_0005 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 5=true :=
  (join_windows (step := 48) (j := 5) w2787_0005_piece10 w2787_0005_piece11)

private theorem w2787_0006_piece12 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 12=true := by decide +kernel
private theorem w2787_0006_piece13 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 13=true := by decide +kernel
private theorem w2787_0006 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 6=true :=
  (join_windows (step := 48) (j := 6) w2787_0006_piece12 w2787_0006_piece13)

private theorem w2787_0007_piece14 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 14=true := by decide +kernel
private theorem w2787_0007_piece15 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 15=true := by decide +kernel
private theorem w2787_0007 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 7=true :=
  (join_windows (step := 48) (j := 7) w2787_0007_piece14 w2787_0007_piece15)

private theorem w2787_0008_piece16 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 16=true := by decide +kernel
private theorem w2787_0008_piece17 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 17=true := by decide +kernel
private theorem w2787_0008 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 8=true :=
  (join_windows (step := 48) (j := 8) w2787_0008_piece16 w2787_0008_piece17)

private theorem w2787_0009_piece18 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 18=true := by decide +kernel
private theorem w2787_0009_piece19 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 48 19=true := by decide +kernel
private theorem w2787_0009 : Machine.window 10 0 Numbers.base2787 PriceData.ledger2787 96 9=true :=
  (join_windows (step := 48) (j := 9) w2787_0009_piece18 w2787_0009_piece19)

theorem batch2787_0000 : Machine.batch 10 0 Numbers.base2787 PriceData.ledger2787 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2787_0000) w2787_0001) w2787_0002) w2787_0003) w2787_0004) w2787_0005) w2787_0006) w2787_0007) w2787_0008) w2787_0009)

private theorem w2783_0000_piece0 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 0=true := by decide +kernel
private theorem w2783_0000_piece1 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 1=true := by decide +kernel
private theorem w2783_0000 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 0=true :=
  (join_windows (step := 48) (j := 0) w2783_0000_piece0 w2783_0000_piece1)

private theorem w2783_0001_piece2 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 2=true := by decide +kernel
private theorem w2783_0001_piece3 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 3=true := by decide +kernel
private theorem w2783_0001 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 1=true :=
  (join_windows (step := 48) (j := 1) w2783_0001_piece2 w2783_0001_piece3)

private theorem w2783_0002_piece4 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 4=true := by decide +kernel
private theorem w2783_0002_piece5 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 5=true := by decide +kernel
private theorem w2783_0002 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 2=true :=
  (join_windows (step := 48) (j := 2) w2783_0002_piece4 w2783_0002_piece5)

private theorem w2783_0003_piece6 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 6=true := by decide +kernel
private theorem w2783_0003_piece7 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 7=true := by decide +kernel
private theorem w2783_0003 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 3=true :=
  (join_windows (step := 48) (j := 3) w2783_0003_piece6 w2783_0003_piece7)

private theorem w2783_0004_piece8 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 8=true := by decide +kernel
private theorem w2783_0004_piece9 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 9=true := by decide +kernel
private theorem w2783_0004 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 4=true :=
  (join_windows (step := 48) (j := 4) w2783_0004_piece8 w2783_0004_piece9)

private theorem w2783_0005_piece10 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 10=true := by decide +kernel
private theorem w2783_0005_piece11 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 11=true := by decide +kernel
private theorem w2783_0005 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 5=true :=
  (join_windows (step := 48) (j := 5) w2783_0005_piece10 w2783_0005_piece11)

private theorem w2783_0006_piece12 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 12=true := by decide +kernel
private theorem w2783_0006_piece13 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 13=true := by decide +kernel
private theorem w2783_0006 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 6=true :=
  (join_windows (step := 48) (j := 6) w2783_0006_piece12 w2783_0006_piece13)

private theorem w2783_0007_piece14 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 14=true := by decide +kernel
private theorem w2783_0007_piece15 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 15=true := by decide +kernel
private theorem w2783_0007 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 7=true :=
  (join_windows (step := 48) (j := 7) w2783_0007_piece14 w2783_0007_piece15)

private theorem w2783_0008_piece16 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 16=true := by decide +kernel
private theorem w2783_0008_piece17 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 17=true := by decide +kernel
private theorem w2783_0008 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 8=true :=
  (join_windows (step := 48) (j := 8) w2783_0008_piece16 w2783_0008_piece17)

private theorem w2783_0009_piece18 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 18=true := by decide +kernel
private theorem w2783_0009_piece19 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 48 19=true := by decide +kernel
private theorem w2783_0009 : Machine.window 10 0 Numbers.base2783 PriceData.ledger2783 96 9=true :=
  (join_windows (step := 48) (j := 9) w2783_0009_piece18 w2783_0009_piece19)

theorem batch2783_0000 : Machine.batch 10 0 Numbers.base2783 PriceData.ledger2783 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2783_0000) w2783_0001) w2783_0002) w2783_0003) w2783_0004) w2783_0005) w2783_0006) w2783_0007) w2783_0008) w2783_0009)

private theorem w2857_0000_piece0 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 0=true := by decide +kernel
private theorem w2857_0000_piece1 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 1=true := by decide +kernel
private theorem w2857_0000 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 0=true :=
  (join_windows (step := 48) (j := 0) w2857_0000_piece0 w2857_0000_piece1)

private theorem w2857_0001_piece2 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 2=true := by decide +kernel
private theorem w2857_0001_piece3 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 3=true := by decide +kernel
private theorem w2857_0001 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 1=true :=
  (join_windows (step := 48) (j := 1) w2857_0001_piece2 w2857_0001_piece3)

private theorem w2857_0002_piece4 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 4=true := by decide +kernel
private theorem w2857_0002_piece5 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 5=true := by decide +kernel
private theorem w2857_0002 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 2=true :=
  (join_windows (step := 48) (j := 2) w2857_0002_piece4 w2857_0002_piece5)

private theorem w2857_0003_piece6 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 6=true := by decide +kernel
private theorem w2857_0003_piece7 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 7=true := by decide +kernel
private theorem w2857_0003 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 3=true :=
  (join_windows (step := 48) (j := 3) w2857_0003_piece6 w2857_0003_piece7)

private theorem w2857_0004_piece8 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 8=true := by decide +kernel
private theorem w2857_0004_piece9 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 9=true := by decide +kernel
private theorem w2857_0004 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 4=true :=
  (join_windows (step := 48) (j := 4) w2857_0004_piece8 w2857_0004_piece9)

private theorem w2857_0005_piece10 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 10=true := by decide +kernel
private theorem w2857_0005_piece11 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 11=true := by decide +kernel
private theorem w2857_0005 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 5=true :=
  (join_windows (step := 48) (j := 5) w2857_0005_piece10 w2857_0005_piece11)

private theorem w2857_0006_piece12 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 12=true := by decide +kernel
private theorem w2857_0006_piece13 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 13=true := by decide +kernel
private theorem w2857_0006 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 6=true :=
  (join_windows (step := 48) (j := 6) w2857_0006_piece12 w2857_0006_piece13)

private theorem w2857_0007_piece14 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 14=true := by decide +kernel
private theorem w2857_0007_piece15 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 15=true := by decide +kernel
private theorem w2857_0007 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 7=true :=
  (join_windows (step := 48) (j := 7) w2857_0007_piece14 w2857_0007_piece15)

private theorem w2857_0008_piece16 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 16=true := by decide +kernel
private theorem w2857_0008_piece17 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 17=true := by decide +kernel
private theorem w2857_0008 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 8=true :=
  (join_windows (step := 48) (j := 8) w2857_0008_piece16 w2857_0008_piece17)

private theorem w2857_0009_piece18 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 18=true := by decide +kernel
private theorem w2857_0009_piece19 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 48 19=true := by decide +kernel
private theorem w2857_0009 : Machine.window 10 0 Numbers.base2857 PriceData.ledger2857 96 9=true :=
  (join_windows (step := 48) (j := 9) w2857_0009_piece18 w2857_0009_piece19)

theorem batch2857_0000 : Machine.batch 10 0 Numbers.base2857 PriceData.ledger2857 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2857_0000) w2857_0001) w2857_0002) w2857_0003) w2857_0004) w2857_0005) w2857_0006) w2857_0007) w2857_0008) w2857_0009)

private theorem w2861_0000_piece0 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 0=true := by decide +kernel
private theorem w2861_0000_piece1 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 1=true := by decide +kernel
private theorem w2861_0000 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 0=true :=
  (join_windows (step := 48) (j := 0) w2861_0000_piece0 w2861_0000_piece1)

private theorem w2861_0001_piece2 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 2=true := by decide +kernel
private theorem w2861_0001_piece3 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 3=true := by decide +kernel
private theorem w2861_0001 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 1=true :=
  (join_windows (step := 48) (j := 1) w2861_0001_piece2 w2861_0001_piece3)

private theorem w2861_0002_piece4 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 4=true := by decide +kernel
private theorem w2861_0002_piece5 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 5=true := by decide +kernel
private theorem w2861_0002 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 2=true :=
  (join_windows (step := 48) (j := 2) w2861_0002_piece4 w2861_0002_piece5)

private theorem w2861_0003_piece6 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 6=true := by decide +kernel
private theorem w2861_0003_piece7 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 7=true := by decide +kernel
private theorem w2861_0003 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 3=true :=
  (join_windows (step := 48) (j := 3) w2861_0003_piece6 w2861_0003_piece7)

private theorem w2861_0004_piece8 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 8=true := by decide +kernel
private theorem w2861_0004_piece9 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 9=true := by decide +kernel
private theorem w2861_0004 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 4=true :=
  (join_windows (step := 48) (j := 4) w2861_0004_piece8 w2861_0004_piece9)

private theorem w2861_0005_piece10 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 10=true := by decide +kernel
private theorem w2861_0005_piece11 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 11=true := by decide +kernel
private theorem w2861_0005 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 5=true :=
  (join_windows (step := 48) (j := 5) w2861_0005_piece10 w2861_0005_piece11)

private theorem w2861_0006_piece12 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 12=true := by decide +kernel
private theorem w2861_0006_piece13 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 13=true := by decide +kernel
private theorem w2861_0006 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 6=true :=
  (join_windows (step := 48) (j := 6) w2861_0006_piece12 w2861_0006_piece13)

private theorem w2861_0007_piece14 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 14=true := by decide +kernel
private theorem w2861_0007_piece15 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 15=true := by decide +kernel
private theorem w2861_0007 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 7=true :=
  (join_windows (step := 48) (j := 7) w2861_0007_piece14 w2861_0007_piece15)

private theorem w2861_0008_piece16 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 16=true := by decide +kernel
private theorem w2861_0008_piece17 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 17=true := by decide +kernel
private theorem w2861_0008 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 8=true :=
  (join_windows (step := 48) (j := 8) w2861_0008_piece16 w2861_0008_piece17)

private theorem w2861_0009_piece18 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 18=true := by decide +kernel
private theorem w2861_0009_piece19 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 19=true := by decide +kernel
private theorem w2861_0009 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 9=true :=
  (join_windows (step := 48) (j := 9) w2861_0009_piece18 w2861_0009_piece19)

private theorem w2861_0010_piece20 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 20=true := by decide +kernel
private theorem w2861_0010_piece21 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 48 21=true := by decide +kernel
private theorem w2861_0010 : Machine.window 10 0 Numbers.base2861 PriceData.ledger2861 96 10=true :=
  (join_windows (step := 48) (j := 10) w2861_0010_piece20 w2861_0010_piece21)

theorem batch2861_0000 : Machine.batch 10 0 Numbers.base2861 PriceData.ledger2861 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2861_0000) w2861_0001) w2861_0002) w2861_0003) w2861_0004) w2861_0005) w2861_0006) w2861_0007) w2861_0008) w2861_0009) w2861_0010)

private theorem w2456_0000_piece0 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 0=true := by decide +kernel
private theorem w2456_0000_piece1 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 1=true := by decide +kernel
private theorem w2456_0000_piece2 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 2=true := by decide +kernel
private theorem w2456_0000_piece3 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 3=true := by decide +kernel
private theorem w2456_0000 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w2456_0000_piece0 w2456_0000_piece1) (join_windows (step := 24) (j := 1) w2456_0000_piece2 w2456_0000_piece3))

private theorem w2456_0001_piece4 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 4=true := by decide +kernel
private theorem w2456_0001_piece5 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 5=true := by decide +kernel
private theorem w2456_0001_piece6 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 6=true := by decide +kernel
private theorem w2456_0001_piece7 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 7=true := by decide +kernel
private theorem w2456_0001 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w2456_0001_piece4 w2456_0001_piece5) (join_windows (step := 24) (j := 3) w2456_0001_piece6 w2456_0001_piece7))

private theorem w2456_0002_piece8 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 8=true := by decide +kernel
private theorem w2456_0002_piece9 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 9=true := by decide +kernel
private theorem w2456_0002_piece10 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 10=true := by decide +kernel
private theorem w2456_0002_piece11 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 11=true := by decide +kernel
private theorem w2456_0002 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w2456_0002_piece8 w2456_0002_piece9) (join_windows (step := 24) (j := 5) w2456_0002_piece10 w2456_0002_piece11))

private theorem w2456_0003_piece12 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 12=true := by decide +kernel
private theorem w2456_0003_piece13 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 13=true := by decide +kernel
private theorem w2456_0003_piece14 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 14=true := by decide +kernel
private theorem w2456_0003_piece15 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 15=true := by decide +kernel
private theorem w2456_0003 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w2456_0003_piece12 w2456_0003_piece13) (join_windows (step := 24) (j := 7) w2456_0003_piece14 w2456_0003_piece15))

private theorem w2456_0004_piece16 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 16=true := by decide +kernel
private theorem w2456_0004_piece17 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 17=true := by decide +kernel
private theorem w2456_0004_piece18 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 18=true := by decide +kernel
private theorem w2456_0004_piece19 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 19=true := by decide +kernel
private theorem w2456_0004 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w2456_0004_piece16 w2456_0004_piece17) (join_windows (step := 24) (j := 9) w2456_0004_piece18 w2456_0004_piece19))

private theorem w2456_0005_piece20 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 20=true := by decide +kernel
private theorem w2456_0005_piece21 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 21=true := by decide +kernel
private theorem w2456_0005_piece22 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 22=true := by decide +kernel
private theorem w2456_0005_piece23 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 23=true := by decide +kernel
private theorem w2456_0005 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w2456_0005_piece20 w2456_0005_piece21) (join_windows (step := 24) (j := 11) w2456_0005_piece22 w2456_0005_piece23))

private theorem w2456_0006_piece24 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 24=true := by decide +kernel
private theorem w2456_0006_piece25 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 25=true := by decide +kernel
private theorem w2456_0006_piece26 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 26=true := by decide +kernel
private theorem w2456_0006_piece27 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 27=true := by decide +kernel
private theorem w2456_0006 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w2456_0006_piece24 w2456_0006_piece25) (join_windows (step := 24) (j := 13) w2456_0006_piece26 w2456_0006_piece27))

private theorem w2456_0007_piece28 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 28=true := by decide +kernel
private theorem w2456_0007_piece29 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 29=true := by decide +kernel
private theorem w2456_0007_piece30 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 30=true := by decide +kernel
private theorem w2456_0007_piece31 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 31=true := by decide +kernel
private theorem w2456_0007 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w2456_0007_piece28 w2456_0007_piece29) (join_windows (step := 24) (j := 15) w2456_0007_piece30 w2456_0007_piece31))

private theorem w2456_0008_piece32 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 32=true := by decide +kernel
private theorem w2456_0008_piece33 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 33=true := by decide +kernel
private theorem w2456_0008_piece34 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 34=true := by decide +kernel
private theorem w2456_0008_piece35 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 35=true := by decide +kernel
private theorem w2456_0008 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w2456_0008_piece32 w2456_0008_piece33) (join_windows (step := 24) (j := 17) w2456_0008_piece34 w2456_0008_piece35))

private theorem w2456_0009_piece36 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 36=true := by decide +kernel
private theorem w2456_0009_piece37 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 37=true := by decide +kernel
private theorem w2456_0009_piece38 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 38=true := by decide +kernel
private theorem w2456_0009_piece39 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 39=true := by decide +kernel
private theorem w2456_0009 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w2456_0009_piece36 w2456_0009_piece37) (join_windows (step := 24) (j := 19) w2456_0009_piece38 w2456_0009_piece39))

private theorem w2456_0010_piece40 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 40=true := by decide +kernel
private theorem w2456_0010_piece41 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 41=true := by decide +kernel
private theorem w2456_0010_piece42 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 42=true := by decide +kernel
private theorem w2456_0010_piece43 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 43=true := by decide +kernel
private theorem w2456_0010 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w2456_0010_piece40 w2456_0010_piece41) (join_windows (step := 24) (j := 21) w2456_0010_piece42 w2456_0010_piece43))

private theorem w2456_0011_piece44 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 44=true := by decide +kernel
private theorem w2456_0011_piece45 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 45=true := by decide +kernel
private theorem w2456_0011_piece46 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 46=true := by decide +kernel
private theorem w2456_0011_piece47 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 24 47=true := by decide +kernel
private theorem w2456_0011 : Machine.window 11 0 Numbers.base2456 PriceData.ledger2456 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w2456_0011_piece44 w2456_0011_piece45) (join_windows (step := 24) (j := 23) w2456_0011_piece46 w2456_0011_piece47))

theorem batch2456_0000 : Machine.batch 11 0 Numbers.base2456 PriceData.ledger2456 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2456_0000) w2456_0001) w2456_0002) w2456_0003) w2456_0004) w2456_0005) w2456_0006) w2456_0007) w2456_0008) w2456_0009) w2456_0010) w2456_0011)

private theorem w2680_0000_piece0 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 0=true := by decide +kernel
private theorem w2680_0000_piece1 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 1=true := by decide +kernel
private theorem w2680_0000_piece2 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 2=true := by decide +kernel
private theorem w2680_0000_piece3 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 3=true := by decide +kernel
private theorem w2680_0000 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w2680_0000_piece0 w2680_0000_piece1) (join_windows (step := 24) (j := 1) w2680_0000_piece2 w2680_0000_piece3))

private theorem w2680_0001_piece4 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 4=true := by decide +kernel
private theorem w2680_0001_piece5 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 5=true := by decide +kernel
private theorem w2680_0001_piece6 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 6=true := by decide +kernel
private theorem w2680_0001_piece7 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 7=true := by decide +kernel
private theorem w2680_0001 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w2680_0001_piece4 w2680_0001_piece5) (join_windows (step := 24) (j := 3) w2680_0001_piece6 w2680_0001_piece7))

private theorem w2680_0002_piece8 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 8=true := by decide +kernel
private theorem w2680_0002_piece9 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 9=true := by decide +kernel
private theorem w2680_0002_piece10 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 10=true := by decide +kernel
private theorem w2680_0002_piece11 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 11=true := by decide +kernel
private theorem w2680_0002 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w2680_0002_piece8 w2680_0002_piece9) (join_windows (step := 24) (j := 5) w2680_0002_piece10 w2680_0002_piece11))

private theorem w2680_0003_piece12 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 12=true := by decide +kernel
private theorem w2680_0003_piece13 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 13=true := by decide +kernel
private theorem w2680_0003_piece14 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 14=true := by decide +kernel
private theorem w2680_0003_piece15 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 15=true := by decide +kernel
private theorem w2680_0003 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w2680_0003_piece12 w2680_0003_piece13) (join_windows (step := 24) (j := 7) w2680_0003_piece14 w2680_0003_piece15))

private theorem w2680_0004_piece16 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 16=true := by decide +kernel
private theorem w2680_0004_piece17 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 17=true := by decide +kernel
private theorem w2680_0004_piece18 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 18=true := by decide +kernel
private theorem w2680_0004_piece19 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 19=true := by decide +kernel
private theorem w2680_0004 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w2680_0004_piece16 w2680_0004_piece17) (join_windows (step := 24) (j := 9) w2680_0004_piece18 w2680_0004_piece19))

private theorem w2680_0005_piece20 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 20=true := by decide +kernel
private theorem w2680_0005_piece21 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 21=true := by decide +kernel
private theorem w2680_0005_piece22 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 22=true := by decide +kernel
private theorem w2680_0005_piece23 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 23=true := by decide +kernel
private theorem w2680_0005 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w2680_0005_piece20 w2680_0005_piece21) (join_windows (step := 24) (j := 11) w2680_0005_piece22 w2680_0005_piece23))

private theorem w2680_0006_piece24 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 24=true := by decide +kernel
private theorem w2680_0006_piece25 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 25=true := by decide +kernel
private theorem w2680_0006_piece26 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 26=true := by decide +kernel
private theorem w2680_0006_piece27 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 27=true := by decide +kernel
private theorem w2680_0006 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w2680_0006_piece24 w2680_0006_piece25) (join_windows (step := 24) (j := 13) w2680_0006_piece26 w2680_0006_piece27))

private theorem w2680_0007_piece28 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 28=true := by decide +kernel
private theorem w2680_0007_piece29 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 29=true := by decide +kernel
private theorem w2680_0007_piece30 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 30=true := by decide +kernel
private theorem w2680_0007_piece31 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 31=true := by decide +kernel
private theorem w2680_0007 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w2680_0007_piece28 w2680_0007_piece29) (join_windows (step := 24) (j := 15) w2680_0007_piece30 w2680_0007_piece31))

private theorem w2680_0008_piece32 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 32=true := by decide +kernel
private theorem w2680_0008_piece33 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 33=true := by decide +kernel
private theorem w2680_0008_piece34 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 34=true := by decide +kernel
private theorem w2680_0008_piece35 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 35=true := by decide +kernel
private theorem w2680_0008 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w2680_0008_piece32 w2680_0008_piece33) (join_windows (step := 24) (j := 17) w2680_0008_piece34 w2680_0008_piece35))

private theorem w2680_0009_piece36 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 36=true := by decide +kernel
private theorem w2680_0009_piece37 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 37=true := by decide +kernel
private theorem w2680_0009_piece38 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 38=true := by decide +kernel
private theorem w2680_0009_piece39 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 39=true := by decide +kernel
private theorem w2680_0009 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w2680_0009_piece36 w2680_0009_piece37) (join_windows (step := 24) (j := 19) w2680_0009_piece38 w2680_0009_piece39))

private theorem w2680_0010_piece40 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 40=true := by decide +kernel
private theorem w2680_0010_piece41 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 41=true := by decide +kernel
private theorem w2680_0010_piece42 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 42=true := by decide +kernel
private theorem w2680_0010_piece43 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 43=true := by decide +kernel
private theorem w2680_0010 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w2680_0010_piece40 w2680_0010_piece41) (join_windows (step := 24) (j := 21) w2680_0010_piece42 w2680_0010_piece43))

private theorem w2680_0011_piece44 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 44=true := by decide +kernel
private theorem w2680_0011_piece45 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 45=true := by decide +kernel
private theorem w2680_0011_piece46 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 46=true := by decide +kernel
private theorem w2680_0011_piece47 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 24 47=true := by decide +kernel
private theorem w2680_0011 : Machine.window 11 0 Numbers.base2680 PriceData.ledger2680 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w2680_0011_piece44 w2680_0011_piece45) (join_windows (step := 24) (j := 23) w2680_0011_piece46 w2680_0011_piece47))

theorem batch2680_0000 : Machine.batch 11 0 Numbers.base2680 PriceData.ledger2680 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2680_0000) w2680_0001) w2680_0002) w2680_0003) w2680_0004) w2680_0005) w2680_0006) w2680_0007) w2680_0008) w2680_0009) w2680_0010) w2680_0011)

end Levine.BookPair.IntegerChecks
