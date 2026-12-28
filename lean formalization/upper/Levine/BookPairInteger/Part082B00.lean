import Levine.BookPairNumbers.Part082
import Levine.BookPairPriceData.Part082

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

private theorem w8287_0000_piece0 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 0=true := by decide +kernel
private theorem w8287_0000_piece1 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 1=true := by decide +kernel
private theorem w8287_0000 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 0=true :=
  (join_windows (step := 48) (j := 0) w8287_0000_piece0 w8287_0000_piece1)

private theorem w8287_0001_piece2 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 2=true := by decide +kernel
private theorem w8287_0001_piece3 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 3=true := by decide +kernel
private theorem w8287_0001 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 1=true :=
  (join_windows (step := 48) (j := 1) w8287_0001_piece2 w8287_0001_piece3)

private theorem w8287_0002_piece4 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 4=true := by decide +kernel
private theorem w8287_0002_piece5 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 5=true := by decide +kernel
private theorem w8287_0002 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 2=true :=
  (join_windows (step := 48) (j := 2) w8287_0002_piece4 w8287_0002_piece5)

private theorem w8287_0003_piece6 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 6=true := by decide +kernel
private theorem w8287_0003_piece7 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 7=true := by decide +kernel
private theorem w8287_0003 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 3=true :=
  (join_windows (step := 48) (j := 3) w8287_0003_piece6 w8287_0003_piece7)

private theorem w8287_0004_piece8 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 8=true := by decide +kernel
private theorem w8287_0004_piece9 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 9=true := by decide +kernel
private theorem w8287_0004 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 4=true :=
  (join_windows (step := 48) (j := 4) w8287_0004_piece8 w8287_0004_piece9)

private theorem w8287_0005_piece10 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 10=true := by decide +kernel
private theorem w8287_0005_piece11 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 11=true := by decide +kernel
private theorem w8287_0005 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 5=true :=
  (join_windows (step := 48) (j := 5) w8287_0005_piece10 w8287_0005_piece11)

private theorem w8287_0006_piece12 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 12=true := by decide +kernel
private theorem w8287_0006_piece13 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 13=true := by decide +kernel
private theorem w8287_0006 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 6=true :=
  (join_windows (step := 48) (j := 6) w8287_0006_piece12 w8287_0006_piece13)

private theorem w8287_0007_piece14 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 14=true := by decide +kernel
private theorem w8287_0007_piece15 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 48 15=true := by decide +kernel
private theorem w8287_0007 : Machine.window 9 2 Numbers.base8287 PriceData.ledger8287 96 7=true :=
  (join_windows (step := 48) (j := 7) w8287_0007_piece14 w8287_0007_piece15)

theorem batch8287_0000 : Machine.batch 9 2 Numbers.base8287 PriceData.ledger8287 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8287_0000) w8287_0001) w8287_0002) w8287_0003) w8287_0004) w8287_0005) w8287_0006) w8287_0007)

private theorem w8283_0000_piece0 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 0=true := by decide +kernel
private theorem w8283_0000_piece1 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 1=true := by decide +kernel
private theorem w8283_0000 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 0=true :=
  (join_windows (step := 48) (j := 0) w8283_0000_piece0 w8283_0000_piece1)

private theorem w8283_0001_piece2 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 2=true := by decide +kernel
private theorem w8283_0001_piece3 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 3=true := by decide +kernel
private theorem w8283_0001 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 1=true :=
  (join_windows (step := 48) (j := 1) w8283_0001_piece2 w8283_0001_piece3)

private theorem w8283_0002_piece4 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 4=true := by decide +kernel
private theorem w8283_0002_piece5 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 5=true := by decide +kernel
private theorem w8283_0002 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 2=true :=
  (join_windows (step := 48) (j := 2) w8283_0002_piece4 w8283_0002_piece5)

private theorem w8283_0003_piece6 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 6=true := by decide +kernel
private theorem w8283_0003_piece7 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 7=true := by decide +kernel
private theorem w8283_0003 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 3=true :=
  (join_windows (step := 48) (j := 3) w8283_0003_piece6 w8283_0003_piece7)

private theorem w8283_0004_piece8 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 8=true := by decide +kernel
private theorem w8283_0004_piece9 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 9=true := by decide +kernel
private theorem w8283_0004 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 4=true :=
  (join_windows (step := 48) (j := 4) w8283_0004_piece8 w8283_0004_piece9)

private theorem w8283_0005_piece10 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 10=true := by decide +kernel
private theorem w8283_0005_piece11 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 11=true := by decide +kernel
private theorem w8283_0005 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 5=true :=
  (join_windows (step := 48) (j := 5) w8283_0005_piece10 w8283_0005_piece11)

private theorem w8283_0006_piece12 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 12=true := by decide +kernel
private theorem w8283_0006_piece13 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 13=true := by decide +kernel
private theorem w8283_0006 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 6=true :=
  (join_windows (step := 48) (j := 6) w8283_0006_piece12 w8283_0006_piece13)

private theorem w8283_0007_piece14 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 14=true := by decide +kernel
private theorem w8283_0007_piece15 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 48 15=true := by decide +kernel
private theorem w8283_0007 : Machine.window 9 2 Numbers.base8283 PriceData.ledger8283 96 7=true :=
  (join_windows (step := 48) (j := 7) w8283_0007_piece14 w8283_0007_piece15)

theorem batch8283_0000 : Machine.batch 9 2 Numbers.base8283 PriceData.ledger8283 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8283_0000) w8283_0001) w8283_0002) w8283_0003) w8283_0004) w8283_0005) w8283_0006) w8283_0007)

private theorem w8285_0000_piece0 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 0=true := by decide +kernel
private theorem w8285_0000_piece1 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 1=true := by decide +kernel
private theorem w8285_0000 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 0=true :=
  (join_windows (step := 48) (j := 0) w8285_0000_piece0 w8285_0000_piece1)

private theorem w8285_0001_piece2 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 2=true := by decide +kernel
private theorem w8285_0001_piece3 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 3=true := by decide +kernel
private theorem w8285_0001 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 1=true :=
  (join_windows (step := 48) (j := 1) w8285_0001_piece2 w8285_0001_piece3)

private theorem w8285_0002_piece4 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 4=true := by decide +kernel
private theorem w8285_0002_piece5 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 5=true := by decide +kernel
private theorem w8285_0002 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 2=true :=
  (join_windows (step := 48) (j := 2) w8285_0002_piece4 w8285_0002_piece5)

private theorem w8285_0003_piece6 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 6=true := by decide +kernel
private theorem w8285_0003_piece7 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 7=true := by decide +kernel
private theorem w8285_0003 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 3=true :=
  (join_windows (step := 48) (j := 3) w8285_0003_piece6 w8285_0003_piece7)

private theorem w8285_0004_piece8 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 8=true := by decide +kernel
private theorem w8285_0004_piece9 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 9=true := by decide +kernel
private theorem w8285_0004 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 4=true :=
  (join_windows (step := 48) (j := 4) w8285_0004_piece8 w8285_0004_piece9)

private theorem w8285_0005_piece10 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 10=true := by decide +kernel
private theorem w8285_0005_piece11 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 11=true := by decide +kernel
private theorem w8285_0005 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 5=true :=
  (join_windows (step := 48) (j := 5) w8285_0005_piece10 w8285_0005_piece11)

private theorem w8285_0006_piece12 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 12=true := by decide +kernel
private theorem w8285_0006_piece13 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 13=true := by decide +kernel
private theorem w8285_0006 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 6=true :=
  (join_windows (step := 48) (j := 6) w8285_0006_piece12 w8285_0006_piece13)

private theorem w8285_0007_piece14 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 14=true := by decide +kernel
private theorem w8285_0007_piece15 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 48 15=true := by decide +kernel
private theorem w8285_0007 : Machine.window 9 2 Numbers.base8285 PriceData.ledger8285 96 7=true :=
  (join_windows (step := 48) (j := 7) w8285_0007_piece14 w8285_0007_piece15)

theorem batch8285_0000 : Machine.batch 9 2 Numbers.base8285 PriceData.ledger8285 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8285_0000) w8285_0001) w8285_0002) w8285_0003) w8285_0004) w8285_0005) w8285_0006) w8285_0007)

private theorem w8281_0000_piece0 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 0=true := by decide +kernel
private theorem w8281_0000_piece1 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 1=true := by decide +kernel
private theorem w8281_0000 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 0=true :=
  (join_windows (step := 48) (j := 0) w8281_0000_piece0 w8281_0000_piece1)

private theorem w8281_0001_piece2 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 2=true := by decide +kernel
private theorem w8281_0001_piece3 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 3=true := by decide +kernel
private theorem w8281_0001 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 1=true :=
  (join_windows (step := 48) (j := 1) w8281_0001_piece2 w8281_0001_piece3)

private theorem w8281_0002_piece4 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 4=true := by decide +kernel
private theorem w8281_0002_piece5 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 5=true := by decide +kernel
private theorem w8281_0002 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 2=true :=
  (join_windows (step := 48) (j := 2) w8281_0002_piece4 w8281_0002_piece5)

private theorem w8281_0003_piece6 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 6=true := by decide +kernel
private theorem w8281_0003_piece7 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 7=true := by decide +kernel
private theorem w8281_0003 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 3=true :=
  (join_windows (step := 48) (j := 3) w8281_0003_piece6 w8281_0003_piece7)

private theorem w8281_0004_piece8 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 8=true := by decide +kernel
private theorem w8281_0004_piece9 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 9=true := by decide +kernel
private theorem w8281_0004 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 4=true :=
  (join_windows (step := 48) (j := 4) w8281_0004_piece8 w8281_0004_piece9)

private theorem w8281_0005_piece10 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 10=true := by decide +kernel
private theorem w8281_0005_piece11 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 11=true := by decide +kernel
private theorem w8281_0005 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 5=true :=
  (join_windows (step := 48) (j := 5) w8281_0005_piece10 w8281_0005_piece11)

private theorem w8281_0006_piece12 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 12=true := by decide +kernel
private theorem w8281_0006_piece13 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 13=true := by decide +kernel
private theorem w8281_0006 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 6=true :=
  (join_windows (step := 48) (j := 6) w8281_0006_piece12 w8281_0006_piece13)

private theorem w8281_0007_piece14 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 14=true := by decide +kernel
private theorem w8281_0007_piece15 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 15=true := by decide +kernel
private theorem w8281_0007 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 7=true :=
  (join_windows (step := 48) (j := 7) w8281_0007_piece14 w8281_0007_piece15)

private theorem w8281_0008_piece16 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 16=true := by decide +kernel
private theorem w8281_0008_piece17 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 48 17=true := by decide +kernel
private theorem w8281_0008 : Machine.window 9 2 Numbers.base8281 PriceData.ledger8281 96 8=true :=
  (join_windows (step := 48) (j := 8) w8281_0008_piece16 w8281_0008_piece17)

theorem batch8281_0000 : Machine.batch 9 2 Numbers.base8281 PriceData.ledger8281 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8281_0000) w8281_0001) w8281_0002) w8281_0003) w8281_0004) w8281_0005) w8281_0006) w8281_0007) w8281_0008)

private theorem w8284_0000_piece0 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 0=true := by decide +kernel
private theorem w8284_0000_piece1 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 1=true := by decide +kernel
private theorem w8284_0000 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 0=true :=
  (join_windows (step := 48) (j := 0) w8284_0000_piece0 w8284_0000_piece1)

private theorem w8284_0001_piece2 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 2=true := by decide +kernel
private theorem w8284_0001_piece3 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 3=true := by decide +kernel
private theorem w8284_0001 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 1=true :=
  (join_windows (step := 48) (j := 1) w8284_0001_piece2 w8284_0001_piece3)

private theorem w8284_0002_piece4 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 4=true := by decide +kernel
private theorem w8284_0002_piece5 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 5=true := by decide +kernel
private theorem w8284_0002 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 2=true :=
  (join_windows (step := 48) (j := 2) w8284_0002_piece4 w8284_0002_piece5)

private theorem w8284_0003_piece6 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 6=true := by decide +kernel
private theorem w8284_0003_piece7 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 7=true := by decide +kernel
private theorem w8284_0003 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 3=true :=
  (join_windows (step := 48) (j := 3) w8284_0003_piece6 w8284_0003_piece7)

private theorem w8284_0004_piece8 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 8=true := by decide +kernel
private theorem w8284_0004_piece9 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 9=true := by decide +kernel
private theorem w8284_0004 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 4=true :=
  (join_windows (step := 48) (j := 4) w8284_0004_piece8 w8284_0004_piece9)

private theorem w8284_0005_piece10 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 10=true := by decide +kernel
private theorem w8284_0005_piece11 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 11=true := by decide +kernel
private theorem w8284_0005 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 5=true :=
  (join_windows (step := 48) (j := 5) w8284_0005_piece10 w8284_0005_piece11)

private theorem w8284_0006_piece12 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 12=true := by decide +kernel
private theorem w8284_0006_piece13 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 13=true := by decide +kernel
private theorem w8284_0006 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 6=true :=
  (join_windows (step := 48) (j := 6) w8284_0006_piece12 w8284_0006_piece13)

private theorem w8284_0007_piece14 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 14=true := by decide +kernel
private theorem w8284_0007_piece15 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 15=true := by decide +kernel
private theorem w8284_0007 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 7=true :=
  (join_windows (step := 48) (j := 7) w8284_0007_piece14 w8284_0007_piece15)

private theorem w8284_0008_piece16 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 16=true := by decide +kernel
private theorem w8284_0008_piece17 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 48 17=true := by decide +kernel
private theorem w8284_0008 : Machine.window 9 2 Numbers.base8284 PriceData.ledger8284 96 8=true :=
  (join_windows (step := 48) (j := 8) w8284_0008_piece16 w8284_0008_piece17)

theorem batch8284_0000 : Machine.batch 9 2 Numbers.base8284 PriceData.ledger8284 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8284_0000) w8284_0001) w8284_0002) w8284_0003) w8284_0004) w8284_0005) w8284_0006) w8284_0007) w8284_0008)

private theorem w8277_0000_piece0 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 0=true := by decide +kernel
private theorem w8277_0000_piece1 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 1=true := by decide +kernel
private theorem w8277_0000 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 0=true :=
  (join_windows (step := 48) (j := 0) w8277_0000_piece0 w8277_0000_piece1)

private theorem w8277_0001_piece2 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 2=true := by decide +kernel
private theorem w8277_0001_piece3 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 3=true := by decide +kernel
private theorem w8277_0001 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 1=true :=
  (join_windows (step := 48) (j := 1) w8277_0001_piece2 w8277_0001_piece3)

private theorem w8277_0002_piece4 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 4=true := by decide +kernel
private theorem w8277_0002_piece5 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 5=true := by decide +kernel
private theorem w8277_0002 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 2=true :=
  (join_windows (step := 48) (j := 2) w8277_0002_piece4 w8277_0002_piece5)

private theorem w8277_0003_piece6 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 6=true := by decide +kernel
private theorem w8277_0003_piece7 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 7=true := by decide +kernel
private theorem w8277_0003 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 3=true :=
  (join_windows (step := 48) (j := 3) w8277_0003_piece6 w8277_0003_piece7)

private theorem w8277_0004_piece8 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 8=true := by decide +kernel
private theorem w8277_0004_piece9 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 9=true := by decide +kernel
private theorem w8277_0004 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 4=true :=
  (join_windows (step := 48) (j := 4) w8277_0004_piece8 w8277_0004_piece9)

private theorem w8277_0005_piece10 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 10=true := by decide +kernel
private theorem w8277_0005_piece11 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 11=true := by decide +kernel
private theorem w8277_0005 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 5=true :=
  (join_windows (step := 48) (j := 5) w8277_0005_piece10 w8277_0005_piece11)

private theorem w8277_0006_piece12 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 12=true := by decide +kernel
private theorem w8277_0006_piece13 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 13=true := by decide +kernel
private theorem w8277_0006 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 6=true :=
  (join_windows (step := 48) (j := 6) w8277_0006_piece12 w8277_0006_piece13)

private theorem w8277_0007_piece14 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 14=true := by decide +kernel
private theorem w8277_0007_piece15 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 15=true := by decide +kernel
private theorem w8277_0007 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 7=true :=
  (join_windows (step := 48) (j := 7) w8277_0007_piece14 w8277_0007_piece15)

private theorem w8277_0008_piece16 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 16=true := by decide +kernel
private theorem w8277_0008_piece17 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 17=true := by decide +kernel
private theorem w8277_0008 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 8=true :=
  (join_windows (step := 48) (j := 8) w8277_0008_piece16 w8277_0008_piece17)

private theorem w8277_0009_piece18 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 18=true := by decide +kernel
private theorem w8277_0009_piece19 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 48 19=true := by decide +kernel
private theorem w8277_0009 : Machine.window 10 2 Numbers.base8277 PriceData.ledger8277 96 9=true :=
  (join_windows (step := 48) (j := 9) w8277_0009_piece18 w8277_0009_piece19)

theorem batch8277_0000 : Machine.batch 10 2 Numbers.base8277 PriceData.ledger8277 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8277_0000) w8277_0001) w8277_0002) w8277_0003) w8277_0004) w8277_0005) w8277_0006) w8277_0007) w8277_0008) w8277_0009)

private theorem w8272_0000_piece0 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 0=true := by decide +kernel
private theorem w8272_0000_piece1 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 1=true := by decide +kernel
private theorem w8272_0000 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 0=true :=
  (join_windows (step := 48) (j := 0) w8272_0000_piece0 w8272_0000_piece1)

private theorem w8272_0001_piece2 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 2=true := by decide +kernel
private theorem w8272_0001_piece3 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 3=true := by decide +kernel
private theorem w8272_0001 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 1=true :=
  (join_windows (step := 48) (j := 1) w8272_0001_piece2 w8272_0001_piece3)

private theorem w8272_0002_piece4 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 4=true := by decide +kernel
private theorem w8272_0002_piece5 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 5=true := by decide +kernel
private theorem w8272_0002 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 2=true :=
  (join_windows (step := 48) (j := 2) w8272_0002_piece4 w8272_0002_piece5)

private theorem w8272_0003_piece6 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 6=true := by decide +kernel
private theorem w8272_0003_piece7 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 7=true := by decide +kernel
private theorem w8272_0003 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 3=true :=
  (join_windows (step := 48) (j := 3) w8272_0003_piece6 w8272_0003_piece7)

private theorem w8272_0004_piece8 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 8=true := by decide +kernel
private theorem w8272_0004_piece9 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 9=true := by decide +kernel
private theorem w8272_0004 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 4=true :=
  (join_windows (step := 48) (j := 4) w8272_0004_piece8 w8272_0004_piece9)

private theorem w8272_0005_piece10 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 10=true := by decide +kernel
private theorem w8272_0005_piece11 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 11=true := by decide +kernel
private theorem w8272_0005 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 5=true :=
  (join_windows (step := 48) (j := 5) w8272_0005_piece10 w8272_0005_piece11)

private theorem w8272_0006_piece12 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 12=true := by decide +kernel
private theorem w8272_0006_piece13 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 13=true := by decide +kernel
private theorem w8272_0006 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 6=true :=
  (join_windows (step := 48) (j := 6) w8272_0006_piece12 w8272_0006_piece13)

private theorem w8272_0007_piece14 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 14=true := by decide +kernel
private theorem w8272_0007_piece15 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 15=true := by decide +kernel
private theorem w8272_0007 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 7=true :=
  (join_windows (step := 48) (j := 7) w8272_0007_piece14 w8272_0007_piece15)

private theorem w8272_0008_piece16 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 16=true := by decide +kernel
private theorem w8272_0008_piece17 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 17=true := by decide +kernel
private theorem w8272_0008 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 8=true :=
  (join_windows (step := 48) (j := 8) w8272_0008_piece16 w8272_0008_piece17)

private theorem w8272_0009_piece18 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 18=true := by decide +kernel
private theorem w8272_0009_piece19 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 19=true := by decide +kernel
private theorem w8272_0009 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 9=true :=
  (join_windows (step := 48) (j := 9) w8272_0009_piece18 w8272_0009_piece19)

private theorem w8272_0010_piece20 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 20=true := by decide +kernel
private theorem w8272_0010_piece21 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 48 21=true := by decide +kernel
private theorem w8272_0010 : Machine.window 10 2 Numbers.base8272 PriceData.ledger8272 96 10=true :=
  (join_windows (step := 48) (j := 10) w8272_0010_piece20 w8272_0010_piece21)

theorem batch8272_0000 : Machine.batch 10 2 Numbers.base8272 PriceData.ledger8272 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8272_0000) w8272_0001) w8272_0002) w8272_0003) w8272_0004) w8272_0005) w8272_0006) w8272_0007) w8272_0008) w8272_0009) w8272_0010)

private theorem w8265_0000_piece0 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 0=true := by decide +kernel
private theorem w8265_0000_piece1 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 1=true := by decide +kernel
private theorem w8265_0000 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 0=true :=
  (join_windows (step := 48) (j := 0) w8265_0000_piece0 w8265_0000_piece1)

private theorem w8265_0001_piece2 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 2=true := by decide +kernel
private theorem w8265_0001_piece3 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 3=true := by decide +kernel
private theorem w8265_0001 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 1=true :=
  (join_windows (step := 48) (j := 1) w8265_0001_piece2 w8265_0001_piece3)

private theorem w8265_0002_piece4 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 4=true := by decide +kernel
private theorem w8265_0002_piece5 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 5=true := by decide +kernel
private theorem w8265_0002 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 2=true :=
  (join_windows (step := 48) (j := 2) w8265_0002_piece4 w8265_0002_piece5)

private theorem w8265_0003_piece6 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 6=true := by decide +kernel
private theorem w8265_0003_piece7 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 7=true := by decide +kernel
private theorem w8265_0003 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 3=true :=
  (join_windows (step := 48) (j := 3) w8265_0003_piece6 w8265_0003_piece7)

private theorem w8265_0004_piece8 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 8=true := by decide +kernel
private theorem w8265_0004_piece9 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 9=true := by decide +kernel
private theorem w8265_0004 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 4=true :=
  (join_windows (step := 48) (j := 4) w8265_0004_piece8 w8265_0004_piece9)

private theorem w8265_0005_piece10 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 10=true := by decide +kernel
private theorem w8265_0005_piece11 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 11=true := by decide +kernel
private theorem w8265_0005 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 5=true :=
  (join_windows (step := 48) (j := 5) w8265_0005_piece10 w8265_0005_piece11)

private theorem w8265_0006_piece12 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 12=true := by decide +kernel
private theorem w8265_0006_piece13 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 13=true := by decide +kernel
private theorem w8265_0006 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 6=true :=
  (join_windows (step := 48) (j := 6) w8265_0006_piece12 w8265_0006_piece13)

private theorem w8265_0007_piece14 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 14=true := by decide +kernel
private theorem w8265_0007_piece15 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 15=true := by decide +kernel
private theorem w8265_0007 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 7=true :=
  (join_windows (step := 48) (j := 7) w8265_0007_piece14 w8265_0007_piece15)

private theorem w8265_0008_piece16 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 16=true := by decide +kernel
private theorem w8265_0008_piece17 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 17=true := by decide +kernel
private theorem w8265_0008 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 8=true :=
  (join_windows (step := 48) (j := 8) w8265_0008_piece16 w8265_0008_piece17)

private theorem w8265_0009_piece18 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 18=true := by decide +kernel
private theorem w8265_0009_piece19 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 19=true := by decide +kernel
private theorem w8265_0009 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 9=true :=
  (join_windows (step := 48) (j := 9) w8265_0009_piece18 w8265_0009_piece19)

private theorem w8265_0010_piece20 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 20=true := by decide +kernel
private theorem w8265_0010_piece21 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 48 21=true := by decide +kernel
private theorem w8265_0010 : Machine.window 10 2 Numbers.base8265 PriceData.ledger8265 96 10=true :=
  (join_windows (step := 48) (j := 10) w8265_0010_piece20 w8265_0010_piece21)

theorem batch8265_0000 : Machine.batch 10 2 Numbers.base8265 PriceData.ledger8265 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8265_0000) w8265_0001) w8265_0002) w8265_0003) w8265_0004) w8265_0005) w8265_0006) w8265_0007) w8265_0008) w8265_0009) w8265_0010)

end Levine.BookPair.IntegerChecks
