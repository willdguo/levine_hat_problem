import Levine.BookPairNumbers.Part054
import Levine.BookPairPriceData.Part054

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

private theorem w2348_0000_piece0 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 0=true := by decide +kernel
private theorem w2348_0000_piece1 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 1=true := by decide +kernel
private theorem w2348_0000 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 0=true :=
  (join_windows (step := 48) (j := 0) w2348_0000_piece0 w2348_0000_piece1)

private theorem w2348_0001_piece2 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 2=true := by decide +kernel
private theorem w2348_0001_piece3 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 3=true := by decide +kernel
private theorem w2348_0001 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 1=true :=
  (join_windows (step := 48) (j := 1) w2348_0001_piece2 w2348_0001_piece3)

private theorem w2348_0002_piece4 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 4=true := by decide +kernel
private theorem w2348_0002_piece5 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 5=true := by decide +kernel
private theorem w2348_0002 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 2=true :=
  (join_windows (step := 48) (j := 2) w2348_0002_piece4 w2348_0002_piece5)

private theorem w2348_0003_piece6 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 6=true := by decide +kernel
private theorem w2348_0003_piece7 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 7=true := by decide +kernel
private theorem w2348_0003 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 3=true :=
  (join_windows (step := 48) (j := 3) w2348_0003_piece6 w2348_0003_piece7)

private theorem w2348_0004_piece8 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 8=true := by decide +kernel
private theorem w2348_0004_piece9 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 9=true := by decide +kernel
private theorem w2348_0004 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 4=true :=
  (join_windows (step := 48) (j := 4) w2348_0004_piece8 w2348_0004_piece9)

private theorem w2348_0005_piece10 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 10=true := by decide +kernel
private theorem w2348_0005_piece11 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 11=true := by decide +kernel
private theorem w2348_0005 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 5=true :=
  (join_windows (step := 48) (j := 5) w2348_0005_piece10 w2348_0005_piece11)

private theorem w2348_0006_piece12 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 12=true := by decide +kernel
private theorem w2348_0006_piece13 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 13=true := by decide +kernel
private theorem w2348_0006 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 6=true :=
  (join_windows (step := 48) (j := 6) w2348_0006_piece12 w2348_0006_piece13)

private theorem w2348_0007_piece14 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 14=true := by decide +kernel
private theorem w2348_0007_piece15 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 15=true := by decide +kernel
private theorem w2348_0007 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 7=true :=
  (join_windows (step := 48) (j := 7) w2348_0007_piece14 w2348_0007_piece15)

private theorem w2348_0008_piece16 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 16=true := by decide +kernel
private theorem w2348_0008_piece17 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 17=true := by decide +kernel
private theorem w2348_0008 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 8=true :=
  (join_windows (step := 48) (j := 8) w2348_0008_piece16 w2348_0008_piece17)

private theorem w2348_0009_piece18 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 18=true := by decide +kernel
private theorem w2348_0009_piece19 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 19=true := by decide +kernel
private theorem w2348_0009 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 9=true :=
  (join_windows (step := 48) (j := 9) w2348_0009_piece18 w2348_0009_piece19)

private theorem w2348_0010_piece20 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 20=true := by decide +kernel
private theorem w2348_0010_piece21 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 48 21=true := by decide +kernel
private theorem w2348_0010 : Machine.window 10 0 Numbers.base2348 PriceData.ledger2348 96 10=true :=
  (join_windows (step := 48) (j := 10) w2348_0010_piece20 w2348_0010_piece21)

theorem batch2348_0000 : Machine.batch 10 0 Numbers.base2348 PriceData.ledger2348 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2348_0000) w2348_0001) w2348_0002) w2348_0003) w2348_0004) w2348_0005) w2348_0006) w2348_0007) w2348_0008) w2348_0009) w2348_0010)

private theorem w2385_0000_piece0 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 0=true := by decide +kernel
private theorem w2385_0000_piece1 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 1=true := by decide +kernel
private theorem w2385_0000 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 0=true :=
  (join_windows (step := 48) (j := 0) w2385_0000_piece0 w2385_0000_piece1)

private theorem w2385_0001_piece2 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 2=true := by decide +kernel
private theorem w2385_0001_piece3 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 3=true := by decide +kernel
private theorem w2385_0001 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 1=true :=
  (join_windows (step := 48) (j := 1) w2385_0001_piece2 w2385_0001_piece3)

private theorem w2385_0002_piece4 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 4=true := by decide +kernel
private theorem w2385_0002_piece5 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 5=true := by decide +kernel
private theorem w2385_0002 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 2=true :=
  (join_windows (step := 48) (j := 2) w2385_0002_piece4 w2385_0002_piece5)

private theorem w2385_0003_piece6 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 6=true := by decide +kernel
private theorem w2385_0003_piece7 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 7=true := by decide +kernel
private theorem w2385_0003 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 3=true :=
  (join_windows (step := 48) (j := 3) w2385_0003_piece6 w2385_0003_piece7)

private theorem w2385_0004_piece8 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 8=true := by decide +kernel
private theorem w2385_0004_piece9 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 9=true := by decide +kernel
private theorem w2385_0004 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 4=true :=
  (join_windows (step := 48) (j := 4) w2385_0004_piece8 w2385_0004_piece9)

private theorem w2385_0005_piece10 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 10=true := by decide +kernel
private theorem w2385_0005_piece11 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 11=true := by decide +kernel
private theorem w2385_0005 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 5=true :=
  (join_windows (step := 48) (j := 5) w2385_0005_piece10 w2385_0005_piece11)

private theorem w2385_0006_piece12 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 12=true := by decide +kernel
private theorem w2385_0006_piece13 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 13=true := by decide +kernel
private theorem w2385_0006 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 6=true :=
  (join_windows (step := 48) (j := 6) w2385_0006_piece12 w2385_0006_piece13)

private theorem w2385_0007_piece14 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 14=true := by decide +kernel
private theorem w2385_0007_piece15 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 15=true := by decide +kernel
private theorem w2385_0007 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 7=true :=
  (join_windows (step := 48) (j := 7) w2385_0007_piece14 w2385_0007_piece15)

private theorem w2385_0008_piece16 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 16=true := by decide +kernel
private theorem w2385_0008_piece17 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 17=true := by decide +kernel
private theorem w2385_0008 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 8=true :=
  (join_windows (step := 48) (j := 8) w2385_0008_piece16 w2385_0008_piece17)

private theorem w2385_0009_piece18 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 18=true := by decide +kernel
private theorem w2385_0009_piece19 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 19=true := by decide +kernel
private theorem w2385_0009 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 9=true :=
  (join_windows (step := 48) (j := 9) w2385_0009_piece18 w2385_0009_piece19)

private theorem w2385_0010_piece20 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 20=true := by decide +kernel
private theorem w2385_0010_piece21 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 48 21=true := by decide +kernel
private theorem w2385_0010 : Machine.window 10 0 Numbers.base2385 PriceData.ledger2385 96 10=true :=
  (join_windows (step := 48) (j := 10) w2385_0010_piece20 w2385_0010_piece21)

theorem batch2385_0000 : Machine.batch 10 0 Numbers.base2385 PriceData.ledger2385 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2385_0000) w2385_0001) w2385_0002) w2385_0003) w2385_0004) w2385_0005) w2385_0006) w2385_0007) w2385_0008) w2385_0009) w2385_0010)

private theorem w2367_0000_piece0 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 0=true := by decide +kernel
private theorem w2367_0000_piece1 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 1=true := by decide +kernel
private theorem w2367_0000 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 0=true :=
  (join_windows (step := 48) (j := 0) w2367_0000_piece0 w2367_0000_piece1)

private theorem w2367_0001_piece2 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 2=true := by decide +kernel
private theorem w2367_0001_piece3 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 3=true := by decide +kernel
private theorem w2367_0001 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 1=true :=
  (join_windows (step := 48) (j := 1) w2367_0001_piece2 w2367_0001_piece3)

private theorem w2367_0002_piece4 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 4=true := by decide +kernel
private theorem w2367_0002_piece5 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 5=true := by decide +kernel
private theorem w2367_0002 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 2=true :=
  (join_windows (step := 48) (j := 2) w2367_0002_piece4 w2367_0002_piece5)

private theorem w2367_0003_piece6 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 6=true := by decide +kernel
private theorem w2367_0003_piece7 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 7=true := by decide +kernel
private theorem w2367_0003 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 3=true :=
  (join_windows (step := 48) (j := 3) w2367_0003_piece6 w2367_0003_piece7)

private theorem w2367_0004_piece8 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 8=true := by decide +kernel
private theorem w2367_0004_piece9 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 9=true := by decide +kernel
private theorem w2367_0004 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 4=true :=
  (join_windows (step := 48) (j := 4) w2367_0004_piece8 w2367_0004_piece9)

private theorem w2367_0005_piece10 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 10=true := by decide +kernel
private theorem w2367_0005_piece11 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 11=true := by decide +kernel
private theorem w2367_0005 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 5=true :=
  (join_windows (step := 48) (j := 5) w2367_0005_piece10 w2367_0005_piece11)

private theorem w2367_0006_piece12 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 12=true := by decide +kernel
private theorem w2367_0006_piece13 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 13=true := by decide +kernel
private theorem w2367_0006 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 6=true :=
  (join_windows (step := 48) (j := 6) w2367_0006_piece12 w2367_0006_piece13)

private theorem w2367_0007_piece14 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 14=true := by decide +kernel
private theorem w2367_0007_piece15 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 15=true := by decide +kernel
private theorem w2367_0007 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 7=true :=
  (join_windows (step := 48) (j := 7) w2367_0007_piece14 w2367_0007_piece15)

private theorem w2367_0008_piece16 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 16=true := by decide +kernel
private theorem w2367_0008_piece17 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 17=true := by decide +kernel
private theorem w2367_0008 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 8=true :=
  (join_windows (step := 48) (j := 8) w2367_0008_piece16 w2367_0008_piece17)

private theorem w2367_0009_piece18 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 18=true := by decide +kernel
private theorem w2367_0009_piece19 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 19=true := by decide +kernel
private theorem w2367_0009 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 9=true :=
  (join_windows (step := 48) (j := 9) w2367_0009_piece18 w2367_0009_piece19)

private theorem w2367_0010_piece20 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 20=true := by decide +kernel
private theorem w2367_0010_piece21 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 48 21=true := by decide +kernel
private theorem w2367_0010 : Machine.window 10 0 Numbers.base2367 PriceData.ledger2367 96 10=true :=
  (join_windows (step := 48) (j := 10) w2367_0010_piece20 w2367_0010_piece21)

theorem batch2367_0000 : Machine.batch 10 0 Numbers.base2367 PriceData.ledger2367 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2367_0000) w2367_0001) w2367_0002) w2367_0003) w2367_0004) w2367_0005) w2367_0006) w2367_0007) w2367_0008) w2367_0009) w2367_0010)

private theorem w2234_0000_piece0 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 0=true := by decide +kernel
private theorem w2234_0000_piece1 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 1=true := by decide +kernel
private theorem w2234_0000 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 0=true :=
  (join_windows (step := 48) (j := 0) w2234_0000_piece0 w2234_0000_piece1)

private theorem w2234_0001_piece2 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 2=true := by decide +kernel
private theorem w2234_0001_piece3 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 3=true := by decide +kernel
private theorem w2234_0001 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 1=true :=
  (join_windows (step := 48) (j := 1) w2234_0001_piece2 w2234_0001_piece3)

private theorem w2234_0002_piece4 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 4=true := by decide +kernel
private theorem w2234_0002_piece5 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 5=true := by decide +kernel
private theorem w2234_0002 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 2=true :=
  (join_windows (step := 48) (j := 2) w2234_0002_piece4 w2234_0002_piece5)

private theorem w2234_0003_piece6 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 6=true := by decide +kernel
private theorem w2234_0003_piece7 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 7=true := by decide +kernel
private theorem w2234_0003 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 3=true :=
  (join_windows (step := 48) (j := 3) w2234_0003_piece6 w2234_0003_piece7)

private theorem w2234_0004_piece8 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 8=true := by decide +kernel
private theorem w2234_0004_piece9 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 9=true := by decide +kernel
private theorem w2234_0004 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 4=true :=
  (join_windows (step := 48) (j := 4) w2234_0004_piece8 w2234_0004_piece9)

private theorem w2234_0005_piece10 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 10=true := by decide +kernel
private theorem w2234_0005_piece11 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 11=true := by decide +kernel
private theorem w2234_0005 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 5=true :=
  (join_windows (step := 48) (j := 5) w2234_0005_piece10 w2234_0005_piece11)

private theorem w2234_0006_piece12 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 12=true := by decide +kernel
private theorem w2234_0006_piece13 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 13=true := by decide +kernel
private theorem w2234_0006 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 6=true :=
  (join_windows (step := 48) (j := 6) w2234_0006_piece12 w2234_0006_piece13)

private theorem w2234_0007_piece14 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 14=true := by decide +kernel
private theorem w2234_0007_piece15 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 15=true := by decide +kernel
private theorem w2234_0007 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 7=true :=
  (join_windows (step := 48) (j := 7) w2234_0007_piece14 w2234_0007_piece15)

private theorem w2234_0008_piece16 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 16=true := by decide +kernel
private theorem w2234_0008_piece17 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 17=true := by decide +kernel
private theorem w2234_0008 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 8=true :=
  (join_windows (step := 48) (j := 8) w2234_0008_piece16 w2234_0008_piece17)

private theorem w2234_0009_piece18 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 18=true := by decide +kernel
private theorem w2234_0009_piece19 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 19=true := by decide +kernel
private theorem w2234_0009 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 9=true :=
  (join_windows (step := 48) (j := 9) w2234_0009_piece18 w2234_0009_piece19)

private theorem w2234_0010_piece20 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 20=true := by decide +kernel
private theorem w2234_0010_piece21 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 48 21=true := by decide +kernel
private theorem w2234_0010 : Machine.window 10 0 Numbers.base2234 PriceData.ledger2234 96 10=true :=
  (join_windows (step := 48) (j := 10) w2234_0010_piece20 w2234_0010_piece21)

theorem batch2234_0000 : Machine.batch 10 0 Numbers.base2234 PriceData.ledger2234 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2234_0000) w2234_0001) w2234_0002) w2234_0003) w2234_0004) w2234_0005) w2234_0006) w2234_0007) w2234_0008) w2234_0009) w2234_0010)

private theorem w2349_0000_piece0 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 0=true := by decide +kernel
private theorem w2349_0000_piece1 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 1=true := by decide +kernel
private theorem w2349_0000 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 0=true :=
  (join_windows (step := 48) (j := 0) w2349_0000_piece0 w2349_0000_piece1)

private theorem w2349_0001_piece2 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 2=true := by decide +kernel
private theorem w2349_0001_piece3 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 3=true := by decide +kernel
private theorem w2349_0001 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 1=true :=
  (join_windows (step := 48) (j := 1) w2349_0001_piece2 w2349_0001_piece3)

private theorem w2349_0002_piece4 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 4=true := by decide +kernel
private theorem w2349_0002_piece5 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 5=true := by decide +kernel
private theorem w2349_0002 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 2=true :=
  (join_windows (step := 48) (j := 2) w2349_0002_piece4 w2349_0002_piece5)

private theorem w2349_0003_piece6 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 6=true := by decide +kernel
private theorem w2349_0003_piece7 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 7=true := by decide +kernel
private theorem w2349_0003 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 3=true :=
  (join_windows (step := 48) (j := 3) w2349_0003_piece6 w2349_0003_piece7)

private theorem w2349_0004_piece8 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 8=true := by decide +kernel
private theorem w2349_0004_piece9 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 9=true := by decide +kernel
private theorem w2349_0004 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 4=true :=
  (join_windows (step := 48) (j := 4) w2349_0004_piece8 w2349_0004_piece9)

private theorem w2349_0005_piece10 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 10=true := by decide +kernel
private theorem w2349_0005_piece11 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 11=true := by decide +kernel
private theorem w2349_0005 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 5=true :=
  (join_windows (step := 48) (j := 5) w2349_0005_piece10 w2349_0005_piece11)

private theorem w2349_0006_piece12 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 12=true := by decide +kernel
private theorem w2349_0006_piece13 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 13=true := by decide +kernel
private theorem w2349_0006 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 6=true :=
  (join_windows (step := 48) (j := 6) w2349_0006_piece12 w2349_0006_piece13)

private theorem w2349_0007_piece14 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 14=true := by decide +kernel
private theorem w2349_0007_piece15 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 15=true := by decide +kernel
private theorem w2349_0007 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 7=true :=
  (join_windows (step := 48) (j := 7) w2349_0007_piece14 w2349_0007_piece15)

private theorem w2349_0008_piece16 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 16=true := by decide +kernel
private theorem w2349_0008_piece17 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 17=true := by decide +kernel
private theorem w2349_0008 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 8=true :=
  (join_windows (step := 48) (j := 8) w2349_0008_piece16 w2349_0008_piece17)

private theorem w2349_0009_piece18 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 18=true := by decide +kernel
private theorem w2349_0009_piece19 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 19=true := by decide +kernel
private theorem w2349_0009 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 9=true :=
  (join_windows (step := 48) (j := 9) w2349_0009_piece18 w2349_0009_piece19)

private theorem w2349_0010_piece20 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 20=true := by decide +kernel
private theorem w2349_0010_piece21 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 48 21=true := by decide +kernel
private theorem w2349_0010 : Machine.window 10 0 Numbers.base2349 PriceData.ledger2349 96 10=true :=
  (join_windows (step := 48) (j := 10) w2349_0010_piece20 w2349_0010_piece21)

theorem batch2349_0000 : Machine.batch 10 0 Numbers.base2349 PriceData.ledger2349 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2349_0000) w2349_0001) w2349_0002) w2349_0003) w2349_0004) w2349_0005) w2349_0006) w2349_0007) w2349_0008) w2349_0009) w2349_0010)

private theorem w2235_0000_piece0 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 0=true := by decide +kernel
private theorem w2235_0000_piece1 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 1=true := by decide +kernel
private theorem w2235_0000 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 0=true :=
  (join_windows (step := 48) (j := 0) w2235_0000_piece0 w2235_0000_piece1)

private theorem w2235_0001_piece2 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 2=true := by decide +kernel
private theorem w2235_0001_piece3 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 3=true := by decide +kernel
private theorem w2235_0001 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 1=true :=
  (join_windows (step := 48) (j := 1) w2235_0001_piece2 w2235_0001_piece3)

private theorem w2235_0002_piece4 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 4=true := by decide +kernel
private theorem w2235_0002_piece5 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 5=true := by decide +kernel
private theorem w2235_0002 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 2=true :=
  (join_windows (step := 48) (j := 2) w2235_0002_piece4 w2235_0002_piece5)

private theorem w2235_0003_piece6 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 6=true := by decide +kernel
private theorem w2235_0003_piece7 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 7=true := by decide +kernel
private theorem w2235_0003 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 3=true :=
  (join_windows (step := 48) (j := 3) w2235_0003_piece6 w2235_0003_piece7)

private theorem w2235_0004_piece8 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 8=true := by decide +kernel
private theorem w2235_0004_piece9 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 9=true := by decide +kernel
private theorem w2235_0004 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 4=true :=
  (join_windows (step := 48) (j := 4) w2235_0004_piece8 w2235_0004_piece9)

private theorem w2235_0005_piece10 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 10=true := by decide +kernel
private theorem w2235_0005_piece11 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 11=true := by decide +kernel
private theorem w2235_0005 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 5=true :=
  (join_windows (step := 48) (j := 5) w2235_0005_piece10 w2235_0005_piece11)

private theorem w2235_0006_piece12 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 12=true := by decide +kernel
private theorem w2235_0006_piece13 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 13=true := by decide +kernel
private theorem w2235_0006 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 6=true :=
  (join_windows (step := 48) (j := 6) w2235_0006_piece12 w2235_0006_piece13)

private theorem w2235_0007_piece14 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 14=true := by decide +kernel
private theorem w2235_0007_piece15 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 15=true := by decide +kernel
private theorem w2235_0007 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 7=true :=
  (join_windows (step := 48) (j := 7) w2235_0007_piece14 w2235_0007_piece15)

private theorem w2235_0008_piece16 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 16=true := by decide +kernel
private theorem w2235_0008_piece17 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 17=true := by decide +kernel
private theorem w2235_0008 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 8=true :=
  (join_windows (step := 48) (j := 8) w2235_0008_piece16 w2235_0008_piece17)

private theorem w2235_0009_piece18 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 18=true := by decide +kernel
private theorem w2235_0009_piece19 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 19=true := by decide +kernel
private theorem w2235_0009 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 9=true :=
  (join_windows (step := 48) (j := 9) w2235_0009_piece18 w2235_0009_piece19)

private theorem w2235_0010_piece20 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 20=true := by decide +kernel
private theorem w2235_0010_piece21 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 48 21=true := by decide +kernel
private theorem w2235_0010 : Machine.window 10 0 Numbers.base2235 PriceData.ledger2235 96 10=true :=
  (join_windows (step := 48) (j := 10) w2235_0010_piece20 w2235_0010_piece21)

theorem batch2235_0000 : Machine.batch 10 0 Numbers.base2235 PriceData.ledger2235 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2235_0000) w2235_0001) w2235_0002) w2235_0003) w2235_0004) w2235_0005) w2235_0006) w2235_0007) w2235_0008) w2235_0009) w2235_0010)

end Levine.BookPair.IntegerChecks
