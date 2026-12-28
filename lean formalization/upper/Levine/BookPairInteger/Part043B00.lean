import Levine.BookPairNumbers.Part043
import Levine.BookPairPriceData.Part043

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

private theorem w1016_0000_piece0 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 0=true := by decide +kernel
private theorem w1016_0000_piece1 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 1=true := by decide +kernel
private theorem w1016_0000 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 0=true :=
  (join_windows (step := 48) (j := 0) w1016_0000_piece0 w1016_0000_piece1)

private theorem w1016_0001_piece2 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 2=true := by decide +kernel
private theorem w1016_0001_piece3 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 3=true := by decide +kernel
private theorem w1016_0001 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 1=true :=
  (join_windows (step := 48) (j := 1) w1016_0001_piece2 w1016_0001_piece3)

private theorem w1016_0002_piece4 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 4=true := by decide +kernel
private theorem w1016_0002_piece5 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 5=true := by decide +kernel
private theorem w1016_0002 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 2=true :=
  (join_windows (step := 48) (j := 2) w1016_0002_piece4 w1016_0002_piece5)

private theorem w1016_0003_piece6 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 6=true := by decide +kernel
private theorem w1016_0003_piece7 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 7=true := by decide +kernel
private theorem w1016_0003 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 3=true :=
  (join_windows (step := 48) (j := 3) w1016_0003_piece6 w1016_0003_piece7)

private theorem w1016_0004_piece8 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 8=true := by decide +kernel
private theorem w1016_0004_piece9 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 9=true := by decide +kernel
private theorem w1016_0004 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 4=true :=
  (join_windows (step := 48) (j := 4) w1016_0004_piece8 w1016_0004_piece9)

private theorem w1016_0005_piece10 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 10=true := by decide +kernel
private theorem w1016_0005_piece11 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 11=true := by decide +kernel
private theorem w1016_0005 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 5=true :=
  (join_windows (step := 48) (j := 5) w1016_0005_piece10 w1016_0005_piece11)

private theorem w1016_0006_piece12 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 12=true := by decide +kernel
private theorem w1016_0006_piece13 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 13=true := by decide +kernel
private theorem w1016_0006 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 6=true :=
  (join_windows (step := 48) (j := 6) w1016_0006_piece12 w1016_0006_piece13)

private theorem w1016_0007_piece14 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 14=true := by decide +kernel
private theorem w1016_0007_piece15 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 15=true := by decide +kernel
private theorem w1016_0007 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 7=true :=
  (join_windows (step := 48) (j := 7) w1016_0007_piece14 w1016_0007_piece15)

private theorem w1016_0008_piece16 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 16=true := by decide +kernel
private theorem w1016_0008_piece17 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 17=true := by decide +kernel
private theorem w1016_0008 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 8=true :=
  (join_windows (step := 48) (j := 8) w1016_0008_piece16 w1016_0008_piece17)

private theorem w1016_0009_piece18 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 18=true := by decide +kernel
private theorem w1016_0009_piece19 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 48 19=true := by decide +kernel
private theorem w1016_0009 : Machine.window 10 0 Numbers.base1016 PriceData.ledger1016 96 9=true :=
  (join_windows (step := 48) (j := 9) w1016_0009_piece18 w1016_0009_piece19)

theorem batch1016_0000 : Machine.batch 10 0 Numbers.base1016 PriceData.ledger1016 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1016_0000) w1016_0001) w1016_0002) w1016_0003) w1016_0004) w1016_0005) w1016_0006) w1016_0007) w1016_0008) w1016_0009)

private theorem w1018_0000_piece0 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 0=true := by decide +kernel
private theorem w1018_0000_piece1 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 1=true := by decide +kernel
private theorem w1018_0000 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 0=true :=
  (join_windows (step := 48) (j := 0) w1018_0000_piece0 w1018_0000_piece1)

private theorem w1018_0001_piece2 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 2=true := by decide +kernel
private theorem w1018_0001_piece3 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 3=true := by decide +kernel
private theorem w1018_0001 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 1=true :=
  (join_windows (step := 48) (j := 1) w1018_0001_piece2 w1018_0001_piece3)

private theorem w1018_0002_piece4 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 4=true := by decide +kernel
private theorem w1018_0002_piece5 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 5=true := by decide +kernel
private theorem w1018_0002 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 2=true :=
  (join_windows (step := 48) (j := 2) w1018_0002_piece4 w1018_0002_piece5)

private theorem w1018_0003_piece6 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 6=true := by decide +kernel
private theorem w1018_0003_piece7 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 7=true := by decide +kernel
private theorem w1018_0003 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 3=true :=
  (join_windows (step := 48) (j := 3) w1018_0003_piece6 w1018_0003_piece7)

private theorem w1018_0004_piece8 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 8=true := by decide +kernel
private theorem w1018_0004_piece9 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 9=true := by decide +kernel
private theorem w1018_0004 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 4=true :=
  (join_windows (step := 48) (j := 4) w1018_0004_piece8 w1018_0004_piece9)

private theorem w1018_0005_piece10 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 10=true := by decide +kernel
private theorem w1018_0005_piece11 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 11=true := by decide +kernel
private theorem w1018_0005 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 5=true :=
  (join_windows (step := 48) (j := 5) w1018_0005_piece10 w1018_0005_piece11)

private theorem w1018_0006_piece12 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 12=true := by decide +kernel
private theorem w1018_0006_piece13 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 13=true := by decide +kernel
private theorem w1018_0006 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 6=true :=
  (join_windows (step := 48) (j := 6) w1018_0006_piece12 w1018_0006_piece13)

private theorem w1018_0007_piece14 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 14=true := by decide +kernel
private theorem w1018_0007_piece15 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 15=true := by decide +kernel
private theorem w1018_0007 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 7=true :=
  (join_windows (step := 48) (j := 7) w1018_0007_piece14 w1018_0007_piece15)

private theorem w1018_0008_piece16 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 16=true := by decide +kernel
private theorem w1018_0008_piece17 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 17=true := by decide +kernel
private theorem w1018_0008 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 8=true :=
  (join_windows (step := 48) (j := 8) w1018_0008_piece16 w1018_0008_piece17)

private theorem w1018_0009_piece18 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 18=true := by decide +kernel
private theorem w1018_0009_piece19 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 48 19=true := by decide +kernel
private theorem w1018_0009 : Machine.window 10 0 Numbers.base1018 PriceData.ledger1018 96 9=true :=
  (join_windows (step := 48) (j := 9) w1018_0009_piece18 w1018_0009_piece19)

theorem batch1018_0000 : Machine.batch 10 0 Numbers.base1018 PriceData.ledger1018 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1018_0000) w1018_0001) w1018_0002) w1018_0003) w1018_0004) w1018_0005) w1018_0006) w1018_0007) w1018_0008) w1018_0009)

private theorem w1012_0000_piece0 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 0=true := by decide +kernel
private theorem w1012_0000_piece1 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 1=true := by decide +kernel
private theorem w1012_0000 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 0=true :=
  (join_windows (step := 48) (j := 0) w1012_0000_piece0 w1012_0000_piece1)

private theorem w1012_0001_piece2 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 2=true := by decide +kernel
private theorem w1012_0001_piece3 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 3=true := by decide +kernel
private theorem w1012_0001 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 1=true :=
  (join_windows (step := 48) (j := 1) w1012_0001_piece2 w1012_0001_piece3)

private theorem w1012_0002_piece4 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 4=true := by decide +kernel
private theorem w1012_0002_piece5 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 5=true := by decide +kernel
private theorem w1012_0002 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 2=true :=
  (join_windows (step := 48) (j := 2) w1012_0002_piece4 w1012_0002_piece5)

private theorem w1012_0003_piece6 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 6=true := by decide +kernel
private theorem w1012_0003_piece7 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 7=true := by decide +kernel
private theorem w1012_0003 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 3=true :=
  (join_windows (step := 48) (j := 3) w1012_0003_piece6 w1012_0003_piece7)

private theorem w1012_0004_piece8 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 8=true := by decide +kernel
private theorem w1012_0004_piece9 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 9=true := by decide +kernel
private theorem w1012_0004 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 4=true :=
  (join_windows (step := 48) (j := 4) w1012_0004_piece8 w1012_0004_piece9)

private theorem w1012_0005_piece10 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 10=true := by decide +kernel
private theorem w1012_0005_piece11 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 11=true := by decide +kernel
private theorem w1012_0005 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 5=true :=
  (join_windows (step := 48) (j := 5) w1012_0005_piece10 w1012_0005_piece11)

private theorem w1012_0006_piece12 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 12=true := by decide +kernel
private theorem w1012_0006_piece13 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 13=true := by decide +kernel
private theorem w1012_0006 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 6=true :=
  (join_windows (step := 48) (j := 6) w1012_0006_piece12 w1012_0006_piece13)

private theorem w1012_0007_piece14 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 14=true := by decide +kernel
private theorem w1012_0007_piece15 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 15=true := by decide +kernel
private theorem w1012_0007 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 7=true :=
  (join_windows (step := 48) (j := 7) w1012_0007_piece14 w1012_0007_piece15)

private theorem w1012_0008_piece16 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 16=true := by decide +kernel
private theorem w1012_0008_piece17 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 17=true := by decide +kernel
private theorem w1012_0008 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 8=true :=
  (join_windows (step := 48) (j := 8) w1012_0008_piece16 w1012_0008_piece17)

private theorem w1012_0009_piece18 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 18=true := by decide +kernel
private theorem w1012_0009_piece19 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 48 19=true := by decide +kernel
private theorem w1012_0009 : Machine.window 10 0 Numbers.base1012 PriceData.ledger1012 96 9=true :=
  (join_windows (step := 48) (j := 9) w1012_0009_piece18 w1012_0009_piece19)

theorem batch1012_0000 : Machine.batch 10 0 Numbers.base1012 PriceData.ledger1012 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1012_0000) w1012_0001) w1012_0002) w1012_0003) w1012_0004) w1012_0005) w1012_0006) w1012_0007) w1012_0008) w1012_0009)

private theorem w1013_0000_piece0 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 0=true := by decide +kernel
private theorem w1013_0000_piece1 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 1=true := by decide +kernel
private theorem w1013_0000 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 0=true :=
  (join_windows (step := 48) (j := 0) w1013_0000_piece0 w1013_0000_piece1)

private theorem w1013_0001_piece2 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 2=true := by decide +kernel
private theorem w1013_0001_piece3 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 3=true := by decide +kernel
private theorem w1013_0001 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 1=true :=
  (join_windows (step := 48) (j := 1) w1013_0001_piece2 w1013_0001_piece3)

private theorem w1013_0002_piece4 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 4=true := by decide +kernel
private theorem w1013_0002_piece5 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 5=true := by decide +kernel
private theorem w1013_0002 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 2=true :=
  (join_windows (step := 48) (j := 2) w1013_0002_piece4 w1013_0002_piece5)

private theorem w1013_0003_piece6 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 6=true := by decide +kernel
private theorem w1013_0003_piece7 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 7=true := by decide +kernel
private theorem w1013_0003 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 3=true :=
  (join_windows (step := 48) (j := 3) w1013_0003_piece6 w1013_0003_piece7)

private theorem w1013_0004_piece8 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 8=true := by decide +kernel
private theorem w1013_0004_piece9 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 9=true := by decide +kernel
private theorem w1013_0004 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 4=true :=
  (join_windows (step := 48) (j := 4) w1013_0004_piece8 w1013_0004_piece9)

private theorem w1013_0005_piece10 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 10=true := by decide +kernel
private theorem w1013_0005_piece11 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 11=true := by decide +kernel
private theorem w1013_0005 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 5=true :=
  (join_windows (step := 48) (j := 5) w1013_0005_piece10 w1013_0005_piece11)

private theorem w1013_0006_piece12 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 12=true := by decide +kernel
private theorem w1013_0006_piece13 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 13=true := by decide +kernel
private theorem w1013_0006 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 6=true :=
  (join_windows (step := 48) (j := 6) w1013_0006_piece12 w1013_0006_piece13)

private theorem w1013_0007_piece14 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 14=true := by decide +kernel
private theorem w1013_0007_piece15 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 15=true := by decide +kernel
private theorem w1013_0007 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 7=true :=
  (join_windows (step := 48) (j := 7) w1013_0007_piece14 w1013_0007_piece15)

private theorem w1013_0008_piece16 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 16=true := by decide +kernel
private theorem w1013_0008_piece17 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 17=true := by decide +kernel
private theorem w1013_0008 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 8=true :=
  (join_windows (step := 48) (j := 8) w1013_0008_piece16 w1013_0008_piece17)

private theorem w1013_0009_piece18 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 18=true := by decide +kernel
private theorem w1013_0009_piece19 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 48 19=true := by decide +kernel
private theorem w1013_0009 : Machine.window 10 0 Numbers.base1013 PriceData.ledger1013 96 9=true :=
  (join_windows (step := 48) (j := 9) w1013_0009_piece18 w1013_0009_piece19)

theorem batch1013_0000 : Machine.batch 10 0 Numbers.base1013 PriceData.ledger1013 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1013_0000) w1013_0001) w1013_0002) w1013_0003) w1013_0004) w1013_0005) w1013_0006) w1013_0007) w1013_0008) w1013_0009)

private theorem w1011_0000_piece0 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 0=true := by decide +kernel
private theorem w1011_0000_piece1 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 1=true := by decide +kernel
private theorem w1011_0000 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 0=true :=
  (join_windows (step := 48) (j := 0) w1011_0000_piece0 w1011_0000_piece1)

private theorem w1011_0001_piece2 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 2=true := by decide +kernel
private theorem w1011_0001_piece3 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 3=true := by decide +kernel
private theorem w1011_0001 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 1=true :=
  (join_windows (step := 48) (j := 1) w1011_0001_piece2 w1011_0001_piece3)

private theorem w1011_0002_piece4 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 4=true := by decide +kernel
private theorem w1011_0002_piece5 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 5=true := by decide +kernel
private theorem w1011_0002 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 2=true :=
  (join_windows (step := 48) (j := 2) w1011_0002_piece4 w1011_0002_piece5)

private theorem w1011_0003_piece6 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 6=true := by decide +kernel
private theorem w1011_0003_piece7 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 7=true := by decide +kernel
private theorem w1011_0003 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 3=true :=
  (join_windows (step := 48) (j := 3) w1011_0003_piece6 w1011_0003_piece7)

private theorem w1011_0004_piece8 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 8=true := by decide +kernel
private theorem w1011_0004_piece9 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 9=true := by decide +kernel
private theorem w1011_0004 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 4=true :=
  (join_windows (step := 48) (j := 4) w1011_0004_piece8 w1011_0004_piece9)

private theorem w1011_0005_piece10 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 10=true := by decide +kernel
private theorem w1011_0005_piece11 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 11=true := by decide +kernel
private theorem w1011_0005 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 5=true :=
  (join_windows (step := 48) (j := 5) w1011_0005_piece10 w1011_0005_piece11)

private theorem w1011_0006_piece12 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 12=true := by decide +kernel
private theorem w1011_0006_piece13 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 13=true := by decide +kernel
private theorem w1011_0006 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 6=true :=
  (join_windows (step := 48) (j := 6) w1011_0006_piece12 w1011_0006_piece13)

private theorem w1011_0007_piece14 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 14=true := by decide +kernel
private theorem w1011_0007_piece15 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 15=true := by decide +kernel
private theorem w1011_0007 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 7=true :=
  (join_windows (step := 48) (j := 7) w1011_0007_piece14 w1011_0007_piece15)

private theorem w1011_0008_piece16 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 16=true := by decide +kernel
private theorem w1011_0008_piece17 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 17=true := by decide +kernel
private theorem w1011_0008 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 8=true :=
  (join_windows (step := 48) (j := 8) w1011_0008_piece16 w1011_0008_piece17)

private theorem w1011_0009_piece18 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 18=true := by decide +kernel
private theorem w1011_0009_piece19 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 48 19=true := by decide +kernel
private theorem w1011_0009 : Machine.window 10 0 Numbers.base1011 PriceData.ledger1011 96 9=true :=
  (join_windows (step := 48) (j := 9) w1011_0009_piece18 w1011_0009_piece19)

theorem batch1011_0000 : Machine.batch 10 0 Numbers.base1011 PriceData.ledger1011 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1011_0000) w1011_0001) w1011_0002) w1011_0003) w1011_0004) w1011_0005) w1011_0006) w1011_0007) w1011_0008) w1011_0009)

private theorem w0995_0000_piece0 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 0=true := by decide +kernel
private theorem w0995_0000_piece1 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 1=true := by decide +kernel
private theorem w0995_0000 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 0=true :=
  (join_windows (step := 48) (j := 0) w0995_0000_piece0 w0995_0000_piece1)

private theorem w0995_0001_piece2 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 2=true := by decide +kernel
private theorem w0995_0001_piece3 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 3=true := by decide +kernel
private theorem w0995_0001 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 1=true :=
  (join_windows (step := 48) (j := 1) w0995_0001_piece2 w0995_0001_piece3)

private theorem w0995_0002_piece4 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 4=true := by decide +kernel
private theorem w0995_0002_piece5 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 5=true := by decide +kernel
private theorem w0995_0002 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 2=true :=
  (join_windows (step := 48) (j := 2) w0995_0002_piece4 w0995_0002_piece5)

private theorem w0995_0003_piece6 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 6=true := by decide +kernel
private theorem w0995_0003_piece7 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 7=true := by decide +kernel
private theorem w0995_0003 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 3=true :=
  (join_windows (step := 48) (j := 3) w0995_0003_piece6 w0995_0003_piece7)

private theorem w0995_0004_piece8 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 8=true := by decide +kernel
private theorem w0995_0004_piece9 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 9=true := by decide +kernel
private theorem w0995_0004 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 4=true :=
  (join_windows (step := 48) (j := 4) w0995_0004_piece8 w0995_0004_piece9)

private theorem w0995_0005_piece10 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 10=true := by decide +kernel
private theorem w0995_0005_piece11 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 11=true := by decide +kernel
private theorem w0995_0005 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 5=true :=
  (join_windows (step := 48) (j := 5) w0995_0005_piece10 w0995_0005_piece11)

private theorem w0995_0006_piece12 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 12=true := by decide +kernel
private theorem w0995_0006_piece13 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 13=true := by decide +kernel
private theorem w0995_0006 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 6=true :=
  (join_windows (step := 48) (j := 6) w0995_0006_piece12 w0995_0006_piece13)

private theorem w0995_0007_piece14 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 14=true := by decide +kernel
private theorem w0995_0007_piece15 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 15=true := by decide +kernel
private theorem w0995_0007 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 7=true :=
  (join_windows (step := 48) (j := 7) w0995_0007_piece14 w0995_0007_piece15)

private theorem w0995_0008_piece16 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 16=true := by decide +kernel
private theorem w0995_0008_piece17 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 17=true := by decide +kernel
private theorem w0995_0008 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 8=true :=
  (join_windows (step := 48) (j := 8) w0995_0008_piece16 w0995_0008_piece17)

private theorem w0995_0009_piece18 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 18=true := by decide +kernel
private theorem w0995_0009_piece19 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 19=true := by decide +kernel
private theorem w0995_0009 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 9=true :=
  (join_windows (step := 48) (j := 9) w0995_0009_piece18 w0995_0009_piece19)

private theorem w0995_0010_piece20 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 20=true := by decide +kernel
private theorem w0995_0010_piece21 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 48 21=true := by decide +kernel
private theorem w0995_0010 : Machine.window 9 0 Numbers.base0995 PriceData.ledger0995 96 10=true :=
  (join_windows (step := 48) (j := 10) w0995_0010_piece20 w0995_0010_piece21)

theorem batch0995_0000 : Machine.batch 9 0 Numbers.base0995 PriceData.ledger0995 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0995_0000) w0995_0001) w0995_0002) w0995_0003) w0995_0004) w0995_0005) w0995_0006) w0995_0007) w0995_0008) w0995_0009) w0995_0010)

private theorem w1000_0000_piece0 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 0=true := by decide +kernel
private theorem w1000_0000_piece1 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 1=true := by decide +kernel
private theorem w1000_0000 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 0=true :=
  (join_windows (step := 48) (j := 0) w1000_0000_piece0 w1000_0000_piece1)

private theorem w1000_0001_piece2 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 2=true := by decide +kernel
private theorem w1000_0001_piece3 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 3=true := by decide +kernel
private theorem w1000_0001 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 1=true :=
  (join_windows (step := 48) (j := 1) w1000_0001_piece2 w1000_0001_piece3)

private theorem w1000_0002_piece4 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 4=true := by decide +kernel
private theorem w1000_0002_piece5 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 5=true := by decide +kernel
private theorem w1000_0002 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 2=true :=
  (join_windows (step := 48) (j := 2) w1000_0002_piece4 w1000_0002_piece5)

private theorem w1000_0003_piece6 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 6=true := by decide +kernel
private theorem w1000_0003_piece7 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 7=true := by decide +kernel
private theorem w1000_0003 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 3=true :=
  (join_windows (step := 48) (j := 3) w1000_0003_piece6 w1000_0003_piece7)

private theorem w1000_0004_piece8 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 8=true := by decide +kernel
private theorem w1000_0004_piece9 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 9=true := by decide +kernel
private theorem w1000_0004 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 4=true :=
  (join_windows (step := 48) (j := 4) w1000_0004_piece8 w1000_0004_piece9)

private theorem w1000_0005_piece10 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 10=true := by decide +kernel
private theorem w1000_0005_piece11 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 11=true := by decide +kernel
private theorem w1000_0005 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 5=true :=
  (join_windows (step := 48) (j := 5) w1000_0005_piece10 w1000_0005_piece11)

private theorem w1000_0006_piece12 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 12=true := by decide +kernel
private theorem w1000_0006_piece13 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 13=true := by decide +kernel
private theorem w1000_0006 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 6=true :=
  (join_windows (step := 48) (j := 6) w1000_0006_piece12 w1000_0006_piece13)

private theorem w1000_0007_piece14 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 14=true := by decide +kernel
private theorem w1000_0007_piece15 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 15=true := by decide +kernel
private theorem w1000_0007 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 7=true :=
  (join_windows (step := 48) (j := 7) w1000_0007_piece14 w1000_0007_piece15)

private theorem w1000_0008_piece16 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 16=true := by decide +kernel
private theorem w1000_0008_piece17 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 17=true := by decide +kernel
private theorem w1000_0008 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 8=true :=
  (join_windows (step := 48) (j := 8) w1000_0008_piece16 w1000_0008_piece17)

private theorem w1000_0009_piece18 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 18=true := by decide +kernel
private theorem w1000_0009_piece19 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 19=true := by decide +kernel
private theorem w1000_0009 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 9=true :=
  (join_windows (step := 48) (j := 9) w1000_0009_piece18 w1000_0009_piece19)

private theorem w1000_0010_piece20 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 20=true := by decide +kernel
private theorem w1000_0010_piece21 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 48 21=true := by decide +kernel
private theorem w1000_0010 : Machine.window 10 0 Numbers.base1000 PriceData.ledger1000 96 10=true :=
  (join_windows (step := 48) (j := 10) w1000_0010_piece20 w1000_0010_piece21)

theorem batch1000_0000 : Machine.batch 10 0 Numbers.base1000 PriceData.ledger1000 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1000_0000) w1000_0001) w1000_0002) w1000_0003) w1000_0004) w1000_0005) w1000_0006) w1000_0007) w1000_0008) w1000_0009) w1000_0010)

end Levine.BookPair.IntegerChecks
