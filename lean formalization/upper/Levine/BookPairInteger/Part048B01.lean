import Levine.BookPairNumbers.Part048
import Levine.BookPairPriceData.Part048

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

private theorem w1360_0000_piece0 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 0=true := by decide +kernel
private theorem w1360_0000_piece1 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 1=true := by decide +kernel
private theorem w1360_0000 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 0=true :=
  (join_windows (step := 48) (j := 0) w1360_0000_piece0 w1360_0000_piece1)

private theorem w1360_0001_piece2 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 2=true := by decide +kernel
private theorem w1360_0001_piece3 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 3=true := by decide +kernel
private theorem w1360_0001 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 1=true :=
  (join_windows (step := 48) (j := 1) w1360_0001_piece2 w1360_0001_piece3)

private theorem w1360_0002_piece4 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 4=true := by decide +kernel
private theorem w1360_0002_piece5 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 5=true := by decide +kernel
private theorem w1360_0002 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 2=true :=
  (join_windows (step := 48) (j := 2) w1360_0002_piece4 w1360_0002_piece5)

private theorem w1360_0003_piece6 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 6=true := by decide +kernel
private theorem w1360_0003_piece7 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 7=true := by decide +kernel
private theorem w1360_0003 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 3=true :=
  (join_windows (step := 48) (j := 3) w1360_0003_piece6 w1360_0003_piece7)

private theorem w1360_0004_piece8 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 8=true := by decide +kernel
private theorem w1360_0004_piece9 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 9=true := by decide +kernel
private theorem w1360_0004 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 4=true :=
  (join_windows (step := 48) (j := 4) w1360_0004_piece8 w1360_0004_piece9)

private theorem w1360_0005_piece10 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 10=true := by decide +kernel
private theorem w1360_0005_piece11 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 11=true := by decide +kernel
private theorem w1360_0005 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 5=true :=
  (join_windows (step := 48) (j := 5) w1360_0005_piece10 w1360_0005_piece11)

private theorem w1360_0006_piece12 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 12=true := by decide +kernel
private theorem w1360_0006_piece13 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 13=true := by decide +kernel
private theorem w1360_0006 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 6=true :=
  (join_windows (step := 48) (j := 6) w1360_0006_piece12 w1360_0006_piece13)

private theorem w1360_0007_piece14 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 14=true := by decide +kernel
private theorem w1360_0007_piece15 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 15=true := by decide +kernel
private theorem w1360_0007 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 7=true :=
  (join_windows (step := 48) (j := 7) w1360_0007_piece14 w1360_0007_piece15)

private theorem w1360_0008_piece16 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 16=true := by decide +kernel
private theorem w1360_0008_piece17 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 17=true := by decide +kernel
private theorem w1360_0008 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 8=true :=
  (join_windows (step := 48) (j := 8) w1360_0008_piece16 w1360_0008_piece17)

private theorem w1360_0009_piece18 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 18=true := by decide +kernel
private theorem w1360_0009_piece19 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 48 19=true := by decide +kernel
private theorem w1360_0009 : Machine.window 9 0 Numbers.base1360 PriceData.ledger1360 96 9=true :=
  (join_windows (step := 48) (j := 9) w1360_0009_piece18 w1360_0009_piece19)

theorem batch1360_0000 : Machine.batch 9 0 Numbers.base1360 PriceData.ledger1360 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1360_0000) w1360_0001) w1360_0002) w1360_0003) w1360_0004) w1360_0005) w1360_0006) w1360_0007) w1360_0008) w1360_0009)

private theorem w1335_0000_piece0 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 0=true := by decide +kernel
private theorem w1335_0000_piece1 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 1=true := by decide +kernel
private theorem w1335_0000 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 0=true :=
  (join_windows (step := 48) (j := 0) w1335_0000_piece0 w1335_0000_piece1)

private theorem w1335_0001_piece2 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 2=true := by decide +kernel
private theorem w1335_0001_piece3 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 3=true := by decide +kernel
private theorem w1335_0001 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 1=true :=
  (join_windows (step := 48) (j := 1) w1335_0001_piece2 w1335_0001_piece3)

private theorem w1335_0002_piece4 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 4=true := by decide +kernel
private theorem w1335_0002_piece5 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 5=true := by decide +kernel
private theorem w1335_0002 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 2=true :=
  (join_windows (step := 48) (j := 2) w1335_0002_piece4 w1335_0002_piece5)

private theorem w1335_0003_piece6 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 6=true := by decide +kernel
private theorem w1335_0003_piece7 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 7=true := by decide +kernel
private theorem w1335_0003 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 3=true :=
  (join_windows (step := 48) (j := 3) w1335_0003_piece6 w1335_0003_piece7)

private theorem w1335_0004_piece8 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 8=true := by decide +kernel
private theorem w1335_0004_piece9 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 9=true := by decide +kernel
private theorem w1335_0004 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 4=true :=
  (join_windows (step := 48) (j := 4) w1335_0004_piece8 w1335_0004_piece9)

private theorem w1335_0005_piece10 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 10=true := by decide +kernel
private theorem w1335_0005_piece11 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 11=true := by decide +kernel
private theorem w1335_0005 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 5=true :=
  (join_windows (step := 48) (j := 5) w1335_0005_piece10 w1335_0005_piece11)

private theorem w1335_0006_piece12 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 12=true := by decide +kernel
private theorem w1335_0006_piece13 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 13=true := by decide +kernel
private theorem w1335_0006 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 6=true :=
  (join_windows (step := 48) (j := 6) w1335_0006_piece12 w1335_0006_piece13)

private theorem w1335_0007_piece14 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 14=true := by decide +kernel
private theorem w1335_0007_piece15 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 15=true := by decide +kernel
private theorem w1335_0007 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 7=true :=
  (join_windows (step := 48) (j := 7) w1335_0007_piece14 w1335_0007_piece15)

private theorem w1335_0008_piece16 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 16=true := by decide +kernel
private theorem w1335_0008_piece17 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 17=true := by decide +kernel
private theorem w1335_0008 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 8=true :=
  (join_windows (step := 48) (j := 8) w1335_0008_piece16 w1335_0008_piece17)

private theorem w1335_0009_piece18 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 18=true := by decide +kernel
private theorem w1335_0009_piece19 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 19=true := by decide +kernel
private theorem w1335_0009 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 9=true :=
  (join_windows (step := 48) (j := 9) w1335_0009_piece18 w1335_0009_piece19)

private theorem w1335_0010_piece20 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 20=true := by decide +kernel
private theorem w1335_0010_piece21 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 48 21=true := by decide +kernel
private theorem w1335_0010 : Machine.window 9 0 Numbers.base1335 PriceData.ledger1335 96 10=true :=
  (join_windows (step := 48) (j := 10) w1335_0010_piece20 w1335_0010_piece21)

theorem batch1335_0000 : Machine.batch 9 0 Numbers.base1335 PriceData.ledger1335 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1335_0000) w1335_0001) w1335_0002) w1335_0003) w1335_0004) w1335_0005) w1335_0006) w1335_0007) w1335_0008) w1335_0009) w1335_0010)

private theorem w1367_0000_piece0 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 0=true := by decide +kernel
private theorem w1367_0000_piece1 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 1=true := by decide +kernel
private theorem w1367_0000 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 0=true :=
  (join_windows (step := 48) (j := 0) w1367_0000_piece0 w1367_0000_piece1)

private theorem w1367_0001_piece2 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 2=true := by decide +kernel
private theorem w1367_0001_piece3 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 3=true := by decide +kernel
private theorem w1367_0001 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 1=true :=
  (join_windows (step := 48) (j := 1) w1367_0001_piece2 w1367_0001_piece3)

private theorem w1367_0002_piece4 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 4=true := by decide +kernel
private theorem w1367_0002_piece5 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 5=true := by decide +kernel
private theorem w1367_0002 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 2=true :=
  (join_windows (step := 48) (j := 2) w1367_0002_piece4 w1367_0002_piece5)

private theorem w1367_0003_piece6 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 6=true := by decide +kernel
private theorem w1367_0003_piece7 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 7=true := by decide +kernel
private theorem w1367_0003 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 3=true :=
  (join_windows (step := 48) (j := 3) w1367_0003_piece6 w1367_0003_piece7)

private theorem w1367_0004_piece8 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 8=true := by decide +kernel
private theorem w1367_0004_piece9 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 9=true := by decide +kernel
private theorem w1367_0004 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 4=true :=
  (join_windows (step := 48) (j := 4) w1367_0004_piece8 w1367_0004_piece9)

private theorem w1367_0005_piece10 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 10=true := by decide +kernel
private theorem w1367_0005_piece11 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 11=true := by decide +kernel
private theorem w1367_0005 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 5=true :=
  (join_windows (step := 48) (j := 5) w1367_0005_piece10 w1367_0005_piece11)

private theorem w1367_0006_piece12 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 12=true := by decide +kernel
private theorem w1367_0006_piece13 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 13=true := by decide +kernel
private theorem w1367_0006 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 6=true :=
  (join_windows (step := 48) (j := 6) w1367_0006_piece12 w1367_0006_piece13)

private theorem w1367_0007_piece14 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 14=true := by decide +kernel
private theorem w1367_0007_piece15 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 15=true := by decide +kernel
private theorem w1367_0007 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 7=true :=
  (join_windows (step := 48) (j := 7) w1367_0007_piece14 w1367_0007_piece15)

private theorem w1367_0008_piece16 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 16=true := by decide +kernel
private theorem w1367_0008_piece17 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 17=true := by decide +kernel
private theorem w1367_0008 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 8=true :=
  (join_windows (step := 48) (j := 8) w1367_0008_piece16 w1367_0008_piece17)

private theorem w1367_0009_piece18 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 18=true := by decide +kernel
private theorem w1367_0009_piece19 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 19=true := by decide +kernel
private theorem w1367_0009 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 9=true :=
  (join_windows (step := 48) (j := 9) w1367_0009_piece18 w1367_0009_piece19)

private theorem w1367_0010_piece20 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 20=true := by decide +kernel
private theorem w1367_0010_piece21 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 48 21=true := by decide +kernel
private theorem w1367_0010 : Machine.window 9 0 Numbers.base1367 PriceData.ledger1367 96 10=true :=
  (join_windows (step := 48) (j := 10) w1367_0010_piece20 w1367_0010_piece21)

theorem batch1367_0000 : Machine.batch 9 0 Numbers.base1367 PriceData.ledger1367 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1367_0000) w1367_0001) w1367_0002) w1367_0003) w1367_0004) w1367_0005) w1367_0006) w1367_0007) w1367_0008) w1367_0009) w1367_0010)

private theorem w1346_0000_piece0 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 0=true := by decide +kernel
private theorem w1346_0000_piece1 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 1=true := by decide +kernel
private theorem w1346_0000 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 0=true :=
  (join_windows (step := 48) (j := 0) w1346_0000_piece0 w1346_0000_piece1)

private theorem w1346_0001_piece2 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 2=true := by decide +kernel
private theorem w1346_0001_piece3 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 3=true := by decide +kernel
private theorem w1346_0001 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 1=true :=
  (join_windows (step := 48) (j := 1) w1346_0001_piece2 w1346_0001_piece3)

private theorem w1346_0002_piece4 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 4=true := by decide +kernel
private theorem w1346_0002_piece5 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 5=true := by decide +kernel
private theorem w1346_0002 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 2=true :=
  (join_windows (step := 48) (j := 2) w1346_0002_piece4 w1346_0002_piece5)

private theorem w1346_0003_piece6 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 6=true := by decide +kernel
private theorem w1346_0003_piece7 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 7=true := by decide +kernel
private theorem w1346_0003 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 3=true :=
  (join_windows (step := 48) (j := 3) w1346_0003_piece6 w1346_0003_piece7)

private theorem w1346_0004_piece8 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 8=true := by decide +kernel
private theorem w1346_0004_piece9 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 9=true := by decide +kernel
private theorem w1346_0004 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 4=true :=
  (join_windows (step := 48) (j := 4) w1346_0004_piece8 w1346_0004_piece9)

private theorem w1346_0005_piece10 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 10=true := by decide +kernel
private theorem w1346_0005_piece11 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 11=true := by decide +kernel
private theorem w1346_0005 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 5=true :=
  (join_windows (step := 48) (j := 5) w1346_0005_piece10 w1346_0005_piece11)

private theorem w1346_0006_piece12 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 12=true := by decide +kernel
private theorem w1346_0006_piece13 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 13=true := by decide +kernel
private theorem w1346_0006 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 6=true :=
  (join_windows (step := 48) (j := 6) w1346_0006_piece12 w1346_0006_piece13)

private theorem w1346_0007_piece14 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 14=true := by decide +kernel
private theorem w1346_0007_piece15 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 15=true := by decide +kernel
private theorem w1346_0007 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 7=true :=
  (join_windows (step := 48) (j := 7) w1346_0007_piece14 w1346_0007_piece15)

private theorem w1346_0008_piece16 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 16=true := by decide +kernel
private theorem w1346_0008_piece17 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 17=true := by decide +kernel
private theorem w1346_0008 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 8=true :=
  (join_windows (step := 48) (j := 8) w1346_0008_piece16 w1346_0008_piece17)

private theorem w1346_0009_piece18 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 18=true := by decide +kernel
private theorem w1346_0009_piece19 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 19=true := by decide +kernel
private theorem w1346_0009 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 9=true :=
  (join_windows (step := 48) (j := 9) w1346_0009_piece18 w1346_0009_piece19)

private theorem w1346_0010_piece20 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 20=true := by decide +kernel
private theorem w1346_0010_piece21 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 21=true := by decide +kernel
private theorem w1346_0010 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 10=true :=
  (join_windows (step := 48) (j := 10) w1346_0010_piece20 w1346_0010_piece21)

private theorem w1346_0011_piece22 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 22=true := by decide +kernel
private theorem w1346_0011_piece23 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 23=true := by decide +kernel
private theorem w1346_0011 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 11=true :=
  (join_windows (step := 48) (j := 11) w1346_0011_piece22 w1346_0011_piece23)

private theorem w1346_0012_piece24 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 24=true := by decide +kernel
private theorem w1346_0012_piece25 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 48 25=true := by decide +kernel
private theorem w1346_0012 : Machine.window 9 0 Numbers.base1346 PriceData.ledger1346 96 12=true :=
  (join_windows (step := 48) (j := 12) w1346_0012_piece24 w1346_0012_piece25)

theorem batch1346_0000 : Machine.batch 9 0 Numbers.base1346 PriceData.ledger1346 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1346_0000) w1346_0001) w1346_0002) w1346_0003) w1346_0004) w1346_0005) w1346_0006) w1346_0007) w1346_0008) w1346_0009) w1346_0010) w1346_0011) w1346_0012)

private theorem w1345_0000_piece0 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 0=true := by decide +kernel
private theorem w1345_0000_piece1 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 1=true := by decide +kernel
private theorem w1345_0000 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 0=true :=
  (join_windows (step := 48) (j := 0) w1345_0000_piece0 w1345_0000_piece1)

private theorem w1345_0001_piece2 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 2=true := by decide +kernel
private theorem w1345_0001_piece3 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 3=true := by decide +kernel
private theorem w1345_0001 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 1=true :=
  (join_windows (step := 48) (j := 1) w1345_0001_piece2 w1345_0001_piece3)

private theorem w1345_0002_piece4 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 4=true := by decide +kernel
private theorem w1345_0002_piece5 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 5=true := by decide +kernel
private theorem w1345_0002 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 2=true :=
  (join_windows (step := 48) (j := 2) w1345_0002_piece4 w1345_0002_piece5)

private theorem w1345_0003_piece6 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 6=true := by decide +kernel
private theorem w1345_0003_piece7 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 7=true := by decide +kernel
private theorem w1345_0003 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 3=true :=
  (join_windows (step := 48) (j := 3) w1345_0003_piece6 w1345_0003_piece7)

private theorem w1345_0004_piece8 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 8=true := by decide +kernel
private theorem w1345_0004_piece9 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 9=true := by decide +kernel
private theorem w1345_0004 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 4=true :=
  (join_windows (step := 48) (j := 4) w1345_0004_piece8 w1345_0004_piece9)

private theorem w1345_0005_piece10 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 10=true := by decide +kernel
private theorem w1345_0005_piece11 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 11=true := by decide +kernel
private theorem w1345_0005 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 5=true :=
  (join_windows (step := 48) (j := 5) w1345_0005_piece10 w1345_0005_piece11)

private theorem w1345_0006_piece12 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 12=true := by decide +kernel
private theorem w1345_0006_piece13 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 13=true := by decide +kernel
private theorem w1345_0006 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 6=true :=
  (join_windows (step := 48) (j := 6) w1345_0006_piece12 w1345_0006_piece13)

private theorem w1345_0007_piece14 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 14=true := by decide +kernel
private theorem w1345_0007_piece15 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 15=true := by decide +kernel
private theorem w1345_0007 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 7=true :=
  (join_windows (step := 48) (j := 7) w1345_0007_piece14 w1345_0007_piece15)

private theorem w1345_0008_piece16 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 16=true := by decide +kernel
private theorem w1345_0008_piece17 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 17=true := by decide +kernel
private theorem w1345_0008 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 8=true :=
  (join_windows (step := 48) (j := 8) w1345_0008_piece16 w1345_0008_piece17)

private theorem w1345_0009_piece18 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 18=true := by decide +kernel
private theorem w1345_0009_piece19 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 19=true := by decide +kernel
private theorem w1345_0009 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 9=true :=
  (join_windows (step := 48) (j := 9) w1345_0009_piece18 w1345_0009_piece19)

private theorem w1345_0010_piece20 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 20=true := by decide +kernel
private theorem w1345_0010_piece21 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 21=true := by decide +kernel
private theorem w1345_0010 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 10=true :=
  (join_windows (step := 48) (j := 10) w1345_0010_piece20 w1345_0010_piece21)

private theorem w1345_0011_piece22 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 22=true := by decide +kernel
private theorem w1345_0011_piece23 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 23=true := by decide +kernel
private theorem w1345_0011 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 11=true :=
  (join_windows (step := 48) (j := 11) w1345_0011_piece22 w1345_0011_piece23)

private theorem w1345_0012_piece24 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 24=true := by decide +kernel
private theorem w1345_0012_piece25 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 25=true := by decide +kernel
private theorem w1345_0012 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 12=true :=
  (join_windows (step := 48) (j := 12) w1345_0012_piece24 w1345_0012_piece25)

private theorem w1345_0013_piece26 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 26=true := by decide +kernel
private theorem w1345_0013_piece27 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 27=true := by decide +kernel
private theorem w1345_0013 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 13=true :=
  (join_windows (step := 48) (j := 13) w1345_0013_piece26 w1345_0013_piece27)

private theorem w1345_0014_piece28 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 28=true := by decide +kernel
private theorem w1345_0014_piece29 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 29=true := by decide +kernel
private theorem w1345_0014 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 14=true :=
  (join_windows (step := 48) (j := 14) w1345_0014_piece28 w1345_0014_piece29)

private theorem w1345_0015_piece30 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 30=true := by decide +kernel
private theorem w1345_0015_piece31 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 31=true := by decide +kernel
private theorem w1345_0015 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 15=true :=
  (join_windows (step := 48) (j := 15) w1345_0015_piece30 w1345_0015_piece31)

private theorem w1345_0016_piece32 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 32=true := by decide +kernel
private theorem w1345_0016_piece33 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 33=true := by decide +kernel
private theorem w1345_0016 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 16=true :=
  (join_windows (step := 48) (j := 16) w1345_0016_piece32 w1345_0016_piece33)

private theorem w1345_0017_piece34 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 34=true := by decide +kernel
private theorem w1345_0017_piece35 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 35=true := by decide +kernel
private theorem w1345_0017 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 17=true :=
  (join_windows (step := 48) (j := 17) w1345_0017_piece34 w1345_0017_piece35)

private theorem w1345_0018_piece36 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 36=true := by decide +kernel
private theorem w1345_0018_piece37 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 37=true := by decide +kernel
private theorem w1345_0018 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 18=true :=
  (join_windows (step := 48) (j := 18) w1345_0018_piece36 w1345_0018_piece37)

private theorem w1345_0019_piece38 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 38=true := by decide +kernel
private theorem w1345_0019_piece39 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 39=true := by decide +kernel
private theorem w1345_0019 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 19=true :=
  (join_windows (step := 48) (j := 19) w1345_0019_piece38 w1345_0019_piece39)

private theorem w1345_0020_piece40 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 40=true := by decide +kernel
private theorem w1345_0020_piece41 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 41=true := by decide +kernel
private theorem w1345_0020 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 20=true :=
  (join_windows (step := 48) (j := 20) w1345_0020_piece40 w1345_0020_piece41)

private theorem w1345_0021_piece42 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 42=true := by decide +kernel
private theorem w1345_0021_piece43 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 43=true := by decide +kernel
private theorem w1345_0021 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 21=true :=
  (join_windows (step := 48) (j := 21) w1345_0021_piece42 w1345_0021_piece43)

private theorem w1345_0022_piece44 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 44=true := by decide +kernel
private theorem w1345_0022_piece45 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 45=true := by decide +kernel
private theorem w1345_0022 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 22=true :=
  (join_windows (step := 48) (j := 22) w1345_0022_piece44 w1345_0022_piece45)

private theorem w1345_0023_piece46 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 46=true := by decide +kernel
private theorem w1345_0023_piece47 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 47=true := by decide +kernel
private theorem w1345_0023 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 23=true :=
  (join_windows (step := 48) (j := 23) w1345_0023_piece46 w1345_0023_piece47)

private theorem w1345_0024_piece48 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 48=true := by decide +kernel
private theorem w1345_0024_piece49 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 49=true := by decide +kernel
private theorem w1345_0024 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 24=true :=
  (join_windows (step := 48) (j := 24) w1345_0024_piece48 w1345_0024_piece49)

private theorem w1345_0025_piece50 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 50=true := by decide +kernel
private theorem w1345_0025_piece51 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 51=true := by decide +kernel
private theorem w1345_0025 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 25=true :=
  (join_windows (step := 48) (j := 25) w1345_0025_piece50 w1345_0025_piece51)

private theorem w1345_0026_piece52 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 52=true := by decide +kernel
private theorem w1345_0026_piece53 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 53=true := by decide +kernel
private theorem w1345_0026 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 26=true :=
  (join_windows (step := 48) (j := 26) w1345_0026_piece52 w1345_0026_piece53)

private theorem w1345_0027_piece54 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 54=true := by decide +kernel
private theorem w1345_0027_piece55 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 48 55=true := by decide +kernel
private theorem w1345_0027 : Machine.window 8 0 Numbers.base1345 PriceData.ledger1345 96 27=true :=
  (join_windows (step := 48) (j := 27) w1345_0027_piece54 w1345_0027_piece55)

theorem batch1345_0000 : Machine.batch 8 0 Numbers.base1345 PriceData.ledger1345 96 0 28=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1345_0000) w1345_0001) w1345_0002) w1345_0003) w1345_0004) w1345_0005) w1345_0006) w1345_0007) w1345_0008) w1345_0009) w1345_0010) w1345_0011) w1345_0012) w1345_0013) w1345_0014) w1345_0015) w1345_0016) w1345_0017) w1345_0018) w1345_0019) w1345_0020) w1345_0021) w1345_0022) w1345_0023) w1345_0024) w1345_0025) w1345_0026) w1345_0027)

end Levine.BookPair.IntegerChecks
