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

private theorem w2487_0000_piece0 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 0=true := by decide +kernel
private theorem w2487_0000_piece1 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 1=true := by decide +kernel
private theorem w2487_0000 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 0=true :=
  (join_windows (step := 48) (j := 0) w2487_0000_piece0 w2487_0000_piece1)

private theorem w2487_0001_piece2 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 2=true := by decide +kernel
private theorem w2487_0001_piece3 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 3=true := by decide +kernel
private theorem w2487_0001 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 1=true :=
  (join_windows (step := 48) (j := 1) w2487_0001_piece2 w2487_0001_piece3)

private theorem w2487_0002_piece4 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 4=true := by decide +kernel
private theorem w2487_0002_piece5 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 5=true := by decide +kernel
private theorem w2487_0002 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 2=true :=
  (join_windows (step := 48) (j := 2) w2487_0002_piece4 w2487_0002_piece5)

private theorem w2487_0003_piece6 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 6=true := by decide +kernel
private theorem w2487_0003_piece7 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 7=true := by decide +kernel
private theorem w2487_0003 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 3=true :=
  (join_windows (step := 48) (j := 3) w2487_0003_piece6 w2487_0003_piece7)

private theorem w2487_0004_piece8 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 8=true := by decide +kernel
private theorem w2487_0004_piece9 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 9=true := by decide +kernel
private theorem w2487_0004 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 4=true :=
  (join_windows (step := 48) (j := 4) w2487_0004_piece8 w2487_0004_piece9)

private theorem w2487_0005_piece10 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 10=true := by decide +kernel
private theorem w2487_0005_piece11 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 11=true := by decide +kernel
private theorem w2487_0005 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 5=true :=
  (join_windows (step := 48) (j := 5) w2487_0005_piece10 w2487_0005_piece11)

private theorem w2487_0006_piece12 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 12=true := by decide +kernel
private theorem w2487_0006_piece13 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 13=true := by decide +kernel
private theorem w2487_0006 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 6=true :=
  (join_windows (step := 48) (j := 6) w2487_0006_piece12 w2487_0006_piece13)

private theorem w2487_0007_piece14 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 14=true := by decide +kernel
private theorem w2487_0007_piece15 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 15=true := by decide +kernel
private theorem w2487_0007 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 7=true :=
  (join_windows (step := 48) (j := 7) w2487_0007_piece14 w2487_0007_piece15)

private theorem w2487_0008_piece16 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 16=true := by decide +kernel
private theorem w2487_0008_piece17 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 17=true := by decide +kernel
private theorem w2487_0008 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 8=true :=
  (join_windows (step := 48) (j := 8) w2487_0008_piece16 w2487_0008_piece17)

private theorem w2487_0009_piece18 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 18=true := by decide +kernel
private theorem w2487_0009_piece19 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 48 19=true := by decide +kernel
private theorem w2487_0009 : Machine.window 10 0 Numbers.base2487 PriceData.ledger2487 96 9=true :=
  (join_windows (step := 48) (j := 9) w2487_0009_piece18 w2487_0009_piece19)

theorem batch2487_0000 : Machine.batch 10 0 Numbers.base2487 PriceData.ledger2487 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2487_0000) w2487_0001) w2487_0002) w2487_0003) w2487_0004) w2487_0005) w2487_0006) w2487_0007) w2487_0008) w2487_0009)

private theorem w2883_0000_piece0 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 0=true := by decide +kernel
private theorem w2883_0000_piece1 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 1=true := by decide +kernel
private theorem w2883_0000 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 0=true :=
  (join_windows (step := 48) (j := 0) w2883_0000_piece0 w2883_0000_piece1)

private theorem w2883_0001_piece2 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 2=true := by decide +kernel
private theorem w2883_0001_piece3 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 3=true := by decide +kernel
private theorem w2883_0001 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 1=true :=
  (join_windows (step := 48) (j := 1) w2883_0001_piece2 w2883_0001_piece3)

private theorem w2883_0002_piece4 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 4=true := by decide +kernel
private theorem w2883_0002_piece5 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 5=true := by decide +kernel
private theorem w2883_0002 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 2=true :=
  (join_windows (step := 48) (j := 2) w2883_0002_piece4 w2883_0002_piece5)

private theorem w2883_0003_piece6 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 6=true := by decide +kernel
private theorem w2883_0003_piece7 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 7=true := by decide +kernel
private theorem w2883_0003 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 3=true :=
  (join_windows (step := 48) (j := 3) w2883_0003_piece6 w2883_0003_piece7)

private theorem w2883_0004_piece8 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 8=true := by decide +kernel
private theorem w2883_0004_piece9 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 9=true := by decide +kernel
private theorem w2883_0004 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 4=true :=
  (join_windows (step := 48) (j := 4) w2883_0004_piece8 w2883_0004_piece9)

private theorem w2883_0005_piece10 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 10=true := by decide +kernel
private theorem w2883_0005_piece11 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 11=true := by decide +kernel
private theorem w2883_0005 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 5=true :=
  (join_windows (step := 48) (j := 5) w2883_0005_piece10 w2883_0005_piece11)

private theorem w2883_0006_piece12 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 12=true := by decide +kernel
private theorem w2883_0006_piece13 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 13=true := by decide +kernel
private theorem w2883_0006 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 6=true :=
  (join_windows (step := 48) (j := 6) w2883_0006_piece12 w2883_0006_piece13)

private theorem w2883_0007_piece14 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 14=true := by decide +kernel
private theorem w2883_0007_piece15 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 15=true := by decide +kernel
private theorem w2883_0007 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 7=true :=
  (join_windows (step := 48) (j := 7) w2883_0007_piece14 w2883_0007_piece15)

private theorem w2883_0008_piece16 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 16=true := by decide +kernel
private theorem w2883_0008_piece17 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 17=true := by decide +kernel
private theorem w2883_0008 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 8=true :=
  (join_windows (step := 48) (j := 8) w2883_0008_piece16 w2883_0008_piece17)

private theorem w2883_0009_piece18 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 18=true := by decide +kernel
private theorem w2883_0009_piece19 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 48 19=true := by decide +kernel
private theorem w2883_0009 : Machine.window 10 0 Numbers.base2883 PriceData.ledger2883 96 9=true :=
  (join_windows (step := 48) (j := 9) w2883_0009_piece18 w2883_0009_piece19)

theorem batch2883_0000 : Machine.batch 10 0 Numbers.base2883 PriceData.ledger2883 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2883_0000) w2883_0001) w2883_0002) w2883_0003) w2883_0004) w2883_0005) w2883_0006) w2883_0007) w2883_0008) w2883_0009)

private theorem w2807_0000_piece0 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 0=true := by decide +kernel
private theorem w2807_0000_piece1 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 1=true := by decide +kernel
private theorem w2807_0000 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 0=true :=
  (join_windows (step := 48) (j := 0) w2807_0000_piece0 w2807_0000_piece1)

private theorem w2807_0001_piece2 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 2=true := by decide +kernel
private theorem w2807_0001_piece3 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 3=true := by decide +kernel
private theorem w2807_0001 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 1=true :=
  (join_windows (step := 48) (j := 1) w2807_0001_piece2 w2807_0001_piece3)

private theorem w2807_0002_piece4 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 4=true := by decide +kernel
private theorem w2807_0002_piece5 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 5=true := by decide +kernel
private theorem w2807_0002 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 2=true :=
  (join_windows (step := 48) (j := 2) w2807_0002_piece4 w2807_0002_piece5)

private theorem w2807_0003_piece6 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 6=true := by decide +kernel
private theorem w2807_0003_piece7 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 7=true := by decide +kernel
private theorem w2807_0003 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 3=true :=
  (join_windows (step := 48) (j := 3) w2807_0003_piece6 w2807_0003_piece7)

private theorem w2807_0004_piece8 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 8=true := by decide +kernel
private theorem w2807_0004_piece9 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 9=true := by decide +kernel
private theorem w2807_0004 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 4=true :=
  (join_windows (step := 48) (j := 4) w2807_0004_piece8 w2807_0004_piece9)

private theorem w2807_0005_piece10 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 10=true := by decide +kernel
private theorem w2807_0005_piece11 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 11=true := by decide +kernel
private theorem w2807_0005 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 5=true :=
  (join_windows (step := 48) (j := 5) w2807_0005_piece10 w2807_0005_piece11)

private theorem w2807_0006_piece12 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 12=true := by decide +kernel
private theorem w2807_0006_piece13 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 13=true := by decide +kernel
private theorem w2807_0006 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 6=true :=
  (join_windows (step := 48) (j := 6) w2807_0006_piece12 w2807_0006_piece13)

private theorem w2807_0007_piece14 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 14=true := by decide +kernel
private theorem w2807_0007_piece15 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 15=true := by decide +kernel
private theorem w2807_0007 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 7=true :=
  (join_windows (step := 48) (j := 7) w2807_0007_piece14 w2807_0007_piece15)

private theorem w2807_0008_piece16 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 16=true := by decide +kernel
private theorem w2807_0008_piece17 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 17=true := by decide +kernel
private theorem w2807_0008 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 8=true :=
  (join_windows (step := 48) (j := 8) w2807_0008_piece16 w2807_0008_piece17)

private theorem w2807_0009_piece18 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 18=true := by decide +kernel
private theorem w2807_0009_piece19 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 48 19=true := by decide +kernel
private theorem w2807_0009 : Machine.window 10 0 Numbers.base2807 PriceData.ledger2807 96 9=true :=
  (join_windows (step := 48) (j := 9) w2807_0009_piece18 w2807_0009_piece19)

theorem batch2807_0000 : Machine.batch 10 0 Numbers.base2807 PriceData.ledger2807 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2807_0000) w2807_0001) w2807_0002) w2807_0003) w2807_0004) w2807_0005) w2807_0006) w2807_0007) w2807_0008) w2807_0009)

private theorem w2819_0000_piece0 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 0=true := by decide +kernel
private theorem w2819_0000_piece1 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 1=true := by decide +kernel
private theorem w2819_0000 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 0=true :=
  (join_windows (step := 48) (j := 0) w2819_0000_piece0 w2819_0000_piece1)

private theorem w2819_0001_piece2 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 2=true := by decide +kernel
private theorem w2819_0001_piece3 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 3=true := by decide +kernel
private theorem w2819_0001 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 1=true :=
  (join_windows (step := 48) (j := 1) w2819_0001_piece2 w2819_0001_piece3)

private theorem w2819_0002_piece4 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 4=true := by decide +kernel
private theorem w2819_0002_piece5 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 5=true := by decide +kernel
private theorem w2819_0002 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 2=true :=
  (join_windows (step := 48) (j := 2) w2819_0002_piece4 w2819_0002_piece5)

private theorem w2819_0003_piece6 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 6=true := by decide +kernel
private theorem w2819_0003_piece7 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 7=true := by decide +kernel
private theorem w2819_0003 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 3=true :=
  (join_windows (step := 48) (j := 3) w2819_0003_piece6 w2819_0003_piece7)

private theorem w2819_0004_piece8 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 8=true := by decide +kernel
private theorem w2819_0004_piece9 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 9=true := by decide +kernel
private theorem w2819_0004 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 4=true :=
  (join_windows (step := 48) (j := 4) w2819_0004_piece8 w2819_0004_piece9)

private theorem w2819_0005_piece10 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 10=true := by decide +kernel
private theorem w2819_0005_piece11 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 11=true := by decide +kernel
private theorem w2819_0005 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 5=true :=
  (join_windows (step := 48) (j := 5) w2819_0005_piece10 w2819_0005_piece11)

private theorem w2819_0006_piece12 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 12=true := by decide +kernel
private theorem w2819_0006_piece13 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 13=true := by decide +kernel
private theorem w2819_0006 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 6=true :=
  (join_windows (step := 48) (j := 6) w2819_0006_piece12 w2819_0006_piece13)

private theorem w2819_0007_piece14 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 14=true := by decide +kernel
private theorem w2819_0007_piece15 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 15=true := by decide +kernel
private theorem w2819_0007 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 7=true :=
  (join_windows (step := 48) (j := 7) w2819_0007_piece14 w2819_0007_piece15)

private theorem w2819_0008_piece16 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 16=true := by decide +kernel
private theorem w2819_0008_piece17 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 17=true := by decide +kernel
private theorem w2819_0008 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 8=true :=
  (join_windows (step := 48) (j := 8) w2819_0008_piece16 w2819_0008_piece17)

private theorem w2819_0009_piece18 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 18=true := by decide +kernel
private theorem w2819_0009_piece19 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 48 19=true := by decide +kernel
private theorem w2819_0009 : Machine.window 10 0 Numbers.base2819 PriceData.ledger2819 96 9=true :=
  (join_windows (step := 48) (j := 9) w2819_0009_piece18 w2819_0009_piece19)

theorem batch2819_0000 : Machine.batch 10 0 Numbers.base2819 PriceData.ledger2819 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2819_0000) w2819_0001) w2819_0002) w2819_0003) w2819_0004) w2819_0005) w2819_0006) w2819_0007) w2819_0008) w2819_0009)

private theorem w2881_0000_piece0 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 0=true := by decide +kernel
private theorem w2881_0000_piece1 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 1=true := by decide +kernel
private theorem w2881_0000 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 0=true :=
  (join_windows (step := 48) (j := 0) w2881_0000_piece0 w2881_0000_piece1)

private theorem w2881_0001_piece2 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 2=true := by decide +kernel
private theorem w2881_0001_piece3 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 3=true := by decide +kernel
private theorem w2881_0001 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 1=true :=
  (join_windows (step := 48) (j := 1) w2881_0001_piece2 w2881_0001_piece3)

private theorem w2881_0002_piece4 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 4=true := by decide +kernel
private theorem w2881_0002_piece5 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 5=true := by decide +kernel
private theorem w2881_0002 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 2=true :=
  (join_windows (step := 48) (j := 2) w2881_0002_piece4 w2881_0002_piece5)

private theorem w2881_0003_piece6 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 6=true := by decide +kernel
private theorem w2881_0003_piece7 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 7=true := by decide +kernel
private theorem w2881_0003 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 3=true :=
  (join_windows (step := 48) (j := 3) w2881_0003_piece6 w2881_0003_piece7)

private theorem w2881_0004_piece8 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 8=true := by decide +kernel
private theorem w2881_0004_piece9 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 9=true := by decide +kernel
private theorem w2881_0004 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 4=true :=
  (join_windows (step := 48) (j := 4) w2881_0004_piece8 w2881_0004_piece9)

private theorem w2881_0005_piece10 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 10=true := by decide +kernel
private theorem w2881_0005_piece11 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 11=true := by decide +kernel
private theorem w2881_0005 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 5=true :=
  (join_windows (step := 48) (j := 5) w2881_0005_piece10 w2881_0005_piece11)

private theorem w2881_0006_piece12 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 12=true := by decide +kernel
private theorem w2881_0006_piece13 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 13=true := by decide +kernel
private theorem w2881_0006 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 6=true :=
  (join_windows (step := 48) (j := 6) w2881_0006_piece12 w2881_0006_piece13)

private theorem w2881_0007_piece14 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 14=true := by decide +kernel
private theorem w2881_0007_piece15 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 15=true := by decide +kernel
private theorem w2881_0007 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 7=true :=
  (join_windows (step := 48) (j := 7) w2881_0007_piece14 w2881_0007_piece15)

private theorem w2881_0008_piece16 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 16=true := by decide +kernel
private theorem w2881_0008_piece17 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 17=true := by decide +kernel
private theorem w2881_0008 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 8=true :=
  (join_windows (step := 48) (j := 8) w2881_0008_piece16 w2881_0008_piece17)

private theorem w2881_0009_piece18 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 18=true := by decide +kernel
private theorem w2881_0009_piece19 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 48 19=true := by decide +kernel
private theorem w2881_0009 : Machine.window 10 0 Numbers.base2881 PriceData.ledger2881 96 9=true :=
  (join_windows (step := 48) (j := 9) w2881_0009_piece18 w2881_0009_piece19)

theorem batch2881_0000 : Machine.batch 10 0 Numbers.base2881 PriceData.ledger2881 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2881_0000) w2881_0001) w2881_0002) w2881_0003) w2881_0004) w2881_0005) w2881_0006) w2881_0007) w2881_0008) w2881_0009)

private theorem w2799_0000_piece0 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 0=true := by decide +kernel
private theorem w2799_0000_piece1 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 1=true := by decide +kernel
private theorem w2799_0000 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 0=true :=
  (join_windows (step := 48) (j := 0) w2799_0000_piece0 w2799_0000_piece1)

private theorem w2799_0001_piece2 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 2=true := by decide +kernel
private theorem w2799_0001_piece3 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 3=true := by decide +kernel
private theorem w2799_0001 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 1=true :=
  (join_windows (step := 48) (j := 1) w2799_0001_piece2 w2799_0001_piece3)

private theorem w2799_0002_piece4 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 4=true := by decide +kernel
private theorem w2799_0002_piece5 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 5=true := by decide +kernel
private theorem w2799_0002 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 2=true :=
  (join_windows (step := 48) (j := 2) w2799_0002_piece4 w2799_0002_piece5)

private theorem w2799_0003_piece6 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 6=true := by decide +kernel
private theorem w2799_0003_piece7 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 7=true := by decide +kernel
private theorem w2799_0003 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 3=true :=
  (join_windows (step := 48) (j := 3) w2799_0003_piece6 w2799_0003_piece7)

private theorem w2799_0004_piece8 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 8=true := by decide +kernel
private theorem w2799_0004_piece9 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 9=true := by decide +kernel
private theorem w2799_0004 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 4=true :=
  (join_windows (step := 48) (j := 4) w2799_0004_piece8 w2799_0004_piece9)

private theorem w2799_0005_piece10 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 10=true := by decide +kernel
private theorem w2799_0005_piece11 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 11=true := by decide +kernel
private theorem w2799_0005 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 5=true :=
  (join_windows (step := 48) (j := 5) w2799_0005_piece10 w2799_0005_piece11)

private theorem w2799_0006_piece12 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 12=true := by decide +kernel
private theorem w2799_0006_piece13 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 13=true := by decide +kernel
private theorem w2799_0006 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 6=true :=
  (join_windows (step := 48) (j := 6) w2799_0006_piece12 w2799_0006_piece13)

private theorem w2799_0007_piece14 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 14=true := by decide +kernel
private theorem w2799_0007_piece15 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 15=true := by decide +kernel
private theorem w2799_0007 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 7=true :=
  (join_windows (step := 48) (j := 7) w2799_0007_piece14 w2799_0007_piece15)

private theorem w2799_0008_piece16 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 16=true := by decide +kernel
private theorem w2799_0008_piece17 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 17=true := by decide +kernel
private theorem w2799_0008 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 8=true :=
  (join_windows (step := 48) (j := 8) w2799_0008_piece16 w2799_0008_piece17)

private theorem w2799_0009_piece18 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 18=true := by decide +kernel
private theorem w2799_0009_piece19 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 48 19=true := by decide +kernel
private theorem w2799_0009 : Machine.window 10 0 Numbers.base2799 PriceData.ledger2799 96 9=true :=
  (join_windows (step := 48) (j := 9) w2799_0009_piece18 w2799_0009_piece19)

theorem batch2799_0000 : Machine.batch 10 0 Numbers.base2799 PriceData.ledger2799 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2799_0000) w2799_0001) w2799_0002) w2799_0003) w2799_0004) w2799_0005) w2799_0006) w2799_0007) w2799_0008) w2799_0009)

private theorem w2873_0000_piece0 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 0=true := by decide +kernel
private theorem w2873_0000_piece1 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 1=true := by decide +kernel
private theorem w2873_0000 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 0=true :=
  (join_windows (step := 48) (j := 0) w2873_0000_piece0 w2873_0000_piece1)

private theorem w2873_0001_piece2 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 2=true := by decide +kernel
private theorem w2873_0001_piece3 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 3=true := by decide +kernel
private theorem w2873_0001 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 1=true :=
  (join_windows (step := 48) (j := 1) w2873_0001_piece2 w2873_0001_piece3)

private theorem w2873_0002_piece4 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 4=true := by decide +kernel
private theorem w2873_0002_piece5 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 5=true := by decide +kernel
private theorem w2873_0002 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 2=true :=
  (join_windows (step := 48) (j := 2) w2873_0002_piece4 w2873_0002_piece5)

private theorem w2873_0003_piece6 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 6=true := by decide +kernel
private theorem w2873_0003_piece7 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 7=true := by decide +kernel
private theorem w2873_0003 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 3=true :=
  (join_windows (step := 48) (j := 3) w2873_0003_piece6 w2873_0003_piece7)

private theorem w2873_0004_piece8 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 8=true := by decide +kernel
private theorem w2873_0004_piece9 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 9=true := by decide +kernel
private theorem w2873_0004 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 4=true :=
  (join_windows (step := 48) (j := 4) w2873_0004_piece8 w2873_0004_piece9)

private theorem w2873_0005_piece10 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 10=true := by decide +kernel
private theorem w2873_0005_piece11 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 11=true := by decide +kernel
private theorem w2873_0005 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 5=true :=
  (join_windows (step := 48) (j := 5) w2873_0005_piece10 w2873_0005_piece11)

private theorem w2873_0006_piece12 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 12=true := by decide +kernel
private theorem w2873_0006_piece13 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 13=true := by decide +kernel
private theorem w2873_0006 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 6=true :=
  (join_windows (step := 48) (j := 6) w2873_0006_piece12 w2873_0006_piece13)

private theorem w2873_0007_piece14 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 14=true := by decide +kernel
private theorem w2873_0007_piece15 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 15=true := by decide +kernel
private theorem w2873_0007 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 7=true :=
  (join_windows (step := 48) (j := 7) w2873_0007_piece14 w2873_0007_piece15)

private theorem w2873_0008_piece16 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 16=true := by decide +kernel
private theorem w2873_0008_piece17 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 17=true := by decide +kernel
private theorem w2873_0008 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 8=true :=
  (join_windows (step := 48) (j := 8) w2873_0008_piece16 w2873_0008_piece17)

private theorem w2873_0009_piece18 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 18=true := by decide +kernel
private theorem w2873_0009_piece19 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 48 19=true := by decide +kernel
private theorem w2873_0009 : Machine.window 10 0 Numbers.base2873 PriceData.ledger2873 96 9=true :=
  (join_windows (step := 48) (j := 9) w2873_0009_piece18 w2873_0009_piece19)

theorem batch2873_0000 : Machine.batch 10 0 Numbers.base2873 PriceData.ledger2873 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2873_0000) w2873_0001) w2873_0002) w2873_0003) w2873_0004) w2873_0005) w2873_0006) w2873_0007) w2873_0008) w2873_0009)

end Levine.BookPair.IntegerChecks
