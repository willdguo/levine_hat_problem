import Levine.BookPairNumbers.Part085
import Levine.BookPairPriceData.Part085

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

private theorem w8357_0000_piece0 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 0=true := by decide +kernel
private theorem w8357_0000_piece1 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 1=true := by decide +kernel
private theorem w8357_0000 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 0=true :=
  (join_windows (step := 48) (j := 0) w8357_0000_piece0 w8357_0000_piece1)

private theorem w8357_0001_piece2 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 2=true := by decide +kernel
private theorem w8357_0001_piece3 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 3=true := by decide +kernel
private theorem w8357_0001 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 1=true :=
  (join_windows (step := 48) (j := 1) w8357_0001_piece2 w8357_0001_piece3)

private theorem w8357_0002_piece4 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 4=true := by decide +kernel
private theorem w8357_0002_piece5 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 5=true := by decide +kernel
private theorem w8357_0002 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 2=true :=
  (join_windows (step := 48) (j := 2) w8357_0002_piece4 w8357_0002_piece5)

private theorem w8357_0003_piece6 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 6=true := by decide +kernel
private theorem w8357_0003_piece7 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 7=true := by decide +kernel
private theorem w8357_0003 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 3=true :=
  (join_windows (step := 48) (j := 3) w8357_0003_piece6 w8357_0003_piece7)

private theorem w8357_0004_piece8 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 8=true := by decide +kernel
private theorem w8357_0004_piece9 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 9=true := by decide +kernel
private theorem w8357_0004 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 4=true :=
  (join_windows (step := 48) (j := 4) w8357_0004_piece8 w8357_0004_piece9)

private theorem w8357_0005_piece10 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 10=true := by decide +kernel
private theorem w8357_0005_piece11 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 11=true := by decide +kernel
private theorem w8357_0005 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 5=true :=
  (join_windows (step := 48) (j := 5) w8357_0005_piece10 w8357_0005_piece11)

private theorem w8357_0006_piece12 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 12=true := by decide +kernel
private theorem w8357_0006_piece13 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 13=true := by decide +kernel
private theorem w8357_0006 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 6=true :=
  (join_windows (step := 48) (j := 6) w8357_0006_piece12 w8357_0006_piece13)

private theorem w8357_0007_piece14 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 14=true := by decide +kernel
private theorem w8357_0007_piece15 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 48 15=true := by decide +kernel
private theorem w8357_0007 : Machine.window 9 2 Numbers.base8357 PriceData.ledger8357 96 7=true :=
  (join_windows (step := 48) (j := 7) w8357_0007_piece14 w8357_0007_piece15)

theorem batch8357_0000 : Machine.batch 9 2 Numbers.base8357 PriceData.ledger8357 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8357_0000) w8357_0001) w8357_0002) w8357_0003) w8357_0004) w8357_0005) w8357_0006) w8357_0007)

private theorem w8361_0000_piece0 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 0=true := by decide +kernel
private theorem w8361_0000_piece1 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 1=true := by decide +kernel
private theorem w8361_0000 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 0=true :=
  (join_windows (step := 48) (j := 0) w8361_0000_piece0 w8361_0000_piece1)

private theorem w8361_0001_piece2 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 2=true := by decide +kernel
private theorem w8361_0001_piece3 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 3=true := by decide +kernel
private theorem w8361_0001 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 1=true :=
  (join_windows (step := 48) (j := 1) w8361_0001_piece2 w8361_0001_piece3)

private theorem w8361_0002_piece4 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 4=true := by decide +kernel
private theorem w8361_0002_piece5 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 5=true := by decide +kernel
private theorem w8361_0002 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 2=true :=
  (join_windows (step := 48) (j := 2) w8361_0002_piece4 w8361_0002_piece5)

private theorem w8361_0003_piece6 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 6=true := by decide +kernel
private theorem w8361_0003_piece7 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 7=true := by decide +kernel
private theorem w8361_0003 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 3=true :=
  (join_windows (step := 48) (j := 3) w8361_0003_piece6 w8361_0003_piece7)

private theorem w8361_0004_piece8 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 8=true := by decide +kernel
private theorem w8361_0004_piece9 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 9=true := by decide +kernel
private theorem w8361_0004 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 4=true :=
  (join_windows (step := 48) (j := 4) w8361_0004_piece8 w8361_0004_piece9)

private theorem w8361_0005_piece10 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 10=true := by decide +kernel
private theorem w8361_0005_piece11 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 11=true := by decide +kernel
private theorem w8361_0005 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 5=true :=
  (join_windows (step := 48) (j := 5) w8361_0005_piece10 w8361_0005_piece11)

private theorem w8361_0006_piece12 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 12=true := by decide +kernel
private theorem w8361_0006_piece13 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 13=true := by decide +kernel
private theorem w8361_0006 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 6=true :=
  (join_windows (step := 48) (j := 6) w8361_0006_piece12 w8361_0006_piece13)

private theorem w8361_0007_piece14 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 14=true := by decide +kernel
private theorem w8361_0007_piece15 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 48 15=true := by decide +kernel
private theorem w8361_0007 : Machine.window 9 2 Numbers.base8361 PriceData.ledger8361 96 7=true :=
  (join_windows (step := 48) (j := 7) w8361_0007_piece14 w8361_0007_piece15)

theorem batch8361_0000 : Machine.batch 9 2 Numbers.base8361 PriceData.ledger8361 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8361_0000) w8361_0001) w8361_0002) w8361_0003) w8361_0004) w8361_0005) w8361_0006) w8361_0007)

private theorem w8352_0000_piece0 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 0=true := by decide +kernel
private theorem w8352_0000_piece1 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 1=true := by decide +kernel
private theorem w8352_0000 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 0=true :=
  (join_windows (step := 48) (j := 0) w8352_0000_piece0 w8352_0000_piece1)

private theorem w8352_0001_piece2 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 2=true := by decide +kernel
private theorem w8352_0001_piece3 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 3=true := by decide +kernel
private theorem w8352_0001 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 1=true :=
  (join_windows (step := 48) (j := 1) w8352_0001_piece2 w8352_0001_piece3)

private theorem w8352_0002_piece4 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 4=true := by decide +kernel
private theorem w8352_0002_piece5 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 5=true := by decide +kernel
private theorem w8352_0002 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 2=true :=
  (join_windows (step := 48) (j := 2) w8352_0002_piece4 w8352_0002_piece5)

private theorem w8352_0003_piece6 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 6=true := by decide +kernel
private theorem w8352_0003_piece7 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 7=true := by decide +kernel
private theorem w8352_0003 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 3=true :=
  (join_windows (step := 48) (j := 3) w8352_0003_piece6 w8352_0003_piece7)

private theorem w8352_0004_piece8 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 8=true := by decide +kernel
private theorem w8352_0004_piece9 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 9=true := by decide +kernel
private theorem w8352_0004 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 4=true :=
  (join_windows (step := 48) (j := 4) w8352_0004_piece8 w8352_0004_piece9)

private theorem w8352_0005_piece10 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 10=true := by decide +kernel
private theorem w8352_0005_piece11 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 11=true := by decide +kernel
private theorem w8352_0005 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 5=true :=
  (join_windows (step := 48) (j := 5) w8352_0005_piece10 w8352_0005_piece11)

private theorem w8352_0006_piece12 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 12=true := by decide +kernel
private theorem w8352_0006_piece13 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 13=true := by decide +kernel
private theorem w8352_0006 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 6=true :=
  (join_windows (step := 48) (j := 6) w8352_0006_piece12 w8352_0006_piece13)

private theorem w8352_0007_piece14 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 14=true := by decide +kernel
private theorem w8352_0007_piece15 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 48 15=true := by decide +kernel
private theorem w8352_0007 : Machine.window 9 2 Numbers.base8352 PriceData.ledger8352 96 7=true :=
  (join_windows (step := 48) (j := 7) w8352_0007_piece14 w8352_0007_piece15)

theorem batch8352_0000 : Machine.batch 9 2 Numbers.base8352 PriceData.ledger8352 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8352_0000) w8352_0001) w8352_0002) w8352_0003) w8352_0004) w8352_0005) w8352_0006) w8352_0007)

private theorem w8351_0000_piece0 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 0=true := by decide +kernel
private theorem w8351_0000_piece1 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 1=true := by decide +kernel
private theorem w8351_0000 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 0=true :=
  (join_windows (step := 48) (j := 0) w8351_0000_piece0 w8351_0000_piece1)

private theorem w8351_0001_piece2 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 2=true := by decide +kernel
private theorem w8351_0001_piece3 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 3=true := by decide +kernel
private theorem w8351_0001 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 1=true :=
  (join_windows (step := 48) (j := 1) w8351_0001_piece2 w8351_0001_piece3)

private theorem w8351_0002_piece4 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 4=true := by decide +kernel
private theorem w8351_0002_piece5 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 5=true := by decide +kernel
private theorem w8351_0002 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 2=true :=
  (join_windows (step := 48) (j := 2) w8351_0002_piece4 w8351_0002_piece5)

private theorem w8351_0003_piece6 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 6=true := by decide +kernel
private theorem w8351_0003_piece7 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 7=true := by decide +kernel
private theorem w8351_0003 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 3=true :=
  (join_windows (step := 48) (j := 3) w8351_0003_piece6 w8351_0003_piece7)

private theorem w8351_0004_piece8 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 8=true := by decide +kernel
private theorem w8351_0004_piece9 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 9=true := by decide +kernel
private theorem w8351_0004 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 4=true :=
  (join_windows (step := 48) (j := 4) w8351_0004_piece8 w8351_0004_piece9)

private theorem w8351_0005_piece10 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 10=true := by decide +kernel
private theorem w8351_0005_piece11 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 11=true := by decide +kernel
private theorem w8351_0005 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 5=true :=
  (join_windows (step := 48) (j := 5) w8351_0005_piece10 w8351_0005_piece11)

private theorem w8351_0006_piece12 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 12=true := by decide +kernel
private theorem w8351_0006_piece13 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 13=true := by decide +kernel
private theorem w8351_0006 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 6=true :=
  (join_windows (step := 48) (j := 6) w8351_0006_piece12 w8351_0006_piece13)

private theorem w8351_0007_piece14 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 14=true := by decide +kernel
private theorem w8351_0007_piece15 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 15=true := by decide +kernel
private theorem w8351_0007 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 7=true :=
  (join_windows (step := 48) (j := 7) w8351_0007_piece14 w8351_0007_piece15)

private theorem w8351_0008_piece16 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 16=true := by decide +kernel
private theorem w8351_0008_piece17 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 48 17=true := by decide +kernel
private theorem w8351_0008 : Machine.window 9 2 Numbers.base8351 PriceData.ledger8351 96 8=true :=
  (join_windows (step := 48) (j := 8) w8351_0008_piece16 w8351_0008_piece17)

theorem batch8351_0000 : Machine.batch 9 2 Numbers.base8351 PriceData.ledger8351 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8351_0000) w8351_0001) w8351_0002) w8351_0003) w8351_0004) w8351_0005) w8351_0006) w8351_0007) w8351_0008)

private theorem w8369_0000_piece0 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 0=true := by decide +kernel
private theorem w8369_0000_piece1 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 1=true := by decide +kernel
private theorem w8369_0000 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 0=true :=
  (join_windows (step := 48) (j := 0) w8369_0000_piece0 w8369_0000_piece1)

private theorem w8369_0001_piece2 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 2=true := by decide +kernel
private theorem w8369_0001_piece3 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 3=true := by decide +kernel
private theorem w8369_0001 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 1=true :=
  (join_windows (step := 48) (j := 1) w8369_0001_piece2 w8369_0001_piece3)

private theorem w8369_0002_piece4 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 4=true := by decide +kernel
private theorem w8369_0002_piece5 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 5=true := by decide +kernel
private theorem w8369_0002 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 2=true :=
  (join_windows (step := 48) (j := 2) w8369_0002_piece4 w8369_0002_piece5)

private theorem w8369_0003_piece6 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 6=true := by decide +kernel
private theorem w8369_0003_piece7 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 7=true := by decide +kernel
private theorem w8369_0003 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 3=true :=
  (join_windows (step := 48) (j := 3) w8369_0003_piece6 w8369_0003_piece7)

private theorem w8369_0004_piece8 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 8=true := by decide +kernel
private theorem w8369_0004_piece9 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 9=true := by decide +kernel
private theorem w8369_0004 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 4=true :=
  (join_windows (step := 48) (j := 4) w8369_0004_piece8 w8369_0004_piece9)

private theorem w8369_0005_piece10 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 10=true := by decide +kernel
private theorem w8369_0005_piece11 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 11=true := by decide +kernel
private theorem w8369_0005 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 5=true :=
  (join_windows (step := 48) (j := 5) w8369_0005_piece10 w8369_0005_piece11)

private theorem w8369_0006_piece12 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 12=true := by decide +kernel
private theorem w8369_0006_piece13 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 13=true := by decide +kernel
private theorem w8369_0006 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 6=true :=
  (join_windows (step := 48) (j := 6) w8369_0006_piece12 w8369_0006_piece13)

private theorem w8369_0007_piece14 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 14=true := by decide +kernel
private theorem w8369_0007_piece15 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 15=true := by decide +kernel
private theorem w8369_0007 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 7=true :=
  (join_windows (step := 48) (j := 7) w8369_0007_piece14 w8369_0007_piece15)

private theorem w8369_0008_piece16 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 16=true := by decide +kernel
private theorem w8369_0008_piece17 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 48 17=true := by decide +kernel
private theorem w8369_0008 : Machine.window 8 2 Numbers.base8369 PriceData.ledger8369 96 8=true :=
  (join_windows (step := 48) (j := 8) w8369_0008_piece16 w8369_0008_piece17)

theorem batch8369_0000 : Machine.batch 8 2 Numbers.base8369 PriceData.ledger8369 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8369_0000) w8369_0001) w8369_0002) w8369_0003) w8369_0004) w8369_0005) w8369_0006) w8369_0007) w8369_0008)

private theorem w8366_0000_piece0 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 0=true := by decide +kernel
private theorem w8366_0000_piece1 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 1=true := by decide +kernel
private theorem w8366_0000 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 0=true :=
  (join_windows (step := 48) (j := 0) w8366_0000_piece0 w8366_0000_piece1)

private theorem w8366_0001_piece2 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 2=true := by decide +kernel
private theorem w8366_0001_piece3 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 3=true := by decide +kernel
private theorem w8366_0001 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 1=true :=
  (join_windows (step := 48) (j := 1) w8366_0001_piece2 w8366_0001_piece3)

private theorem w8366_0002_piece4 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 4=true := by decide +kernel
private theorem w8366_0002_piece5 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 5=true := by decide +kernel
private theorem w8366_0002 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 2=true :=
  (join_windows (step := 48) (j := 2) w8366_0002_piece4 w8366_0002_piece5)

private theorem w8366_0003_piece6 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 6=true := by decide +kernel
private theorem w8366_0003_piece7 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 7=true := by decide +kernel
private theorem w8366_0003 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 3=true :=
  (join_windows (step := 48) (j := 3) w8366_0003_piece6 w8366_0003_piece7)

private theorem w8366_0004_piece8 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 8=true := by decide +kernel
private theorem w8366_0004_piece9 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 9=true := by decide +kernel
private theorem w8366_0004 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 4=true :=
  (join_windows (step := 48) (j := 4) w8366_0004_piece8 w8366_0004_piece9)

private theorem w8366_0005_piece10 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 10=true := by decide +kernel
private theorem w8366_0005_piece11 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 11=true := by decide +kernel
private theorem w8366_0005 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 5=true :=
  (join_windows (step := 48) (j := 5) w8366_0005_piece10 w8366_0005_piece11)

private theorem w8366_0006_piece12 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 12=true := by decide +kernel
private theorem w8366_0006_piece13 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 13=true := by decide +kernel
private theorem w8366_0006 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 6=true :=
  (join_windows (step := 48) (j := 6) w8366_0006_piece12 w8366_0006_piece13)

private theorem w8366_0007_piece14 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 14=true := by decide +kernel
private theorem w8366_0007_piece15 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 15=true := by decide +kernel
private theorem w8366_0007 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 7=true :=
  (join_windows (step := 48) (j := 7) w8366_0007_piece14 w8366_0007_piece15)

private theorem w8366_0008_piece16 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 16=true := by decide +kernel
private theorem w8366_0008_piece17 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 48 17=true := by decide +kernel
private theorem w8366_0008 : Machine.window 8 2 Numbers.base8366 PriceData.ledger8366 96 8=true :=
  (join_windows (step := 48) (j := 8) w8366_0008_piece16 w8366_0008_piece17)

theorem batch8366_0000 : Machine.batch 8 2 Numbers.base8366 PriceData.ledger8366 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8366_0000) w8366_0001) w8366_0002) w8366_0003) w8366_0004) w8366_0005) w8366_0006) w8366_0007) w8366_0008)

private theorem w8363_0000_piece0 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 0=true := by decide +kernel
private theorem w8363_0000_piece1 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 1=true := by decide +kernel
private theorem w8363_0000 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 0=true :=
  (join_windows (step := 48) (j := 0) w8363_0000_piece0 w8363_0000_piece1)

private theorem w8363_0001_piece2 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 2=true := by decide +kernel
private theorem w8363_0001_piece3 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 3=true := by decide +kernel
private theorem w8363_0001 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 1=true :=
  (join_windows (step := 48) (j := 1) w8363_0001_piece2 w8363_0001_piece3)

private theorem w8363_0002_piece4 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 4=true := by decide +kernel
private theorem w8363_0002_piece5 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 5=true := by decide +kernel
private theorem w8363_0002 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 2=true :=
  (join_windows (step := 48) (j := 2) w8363_0002_piece4 w8363_0002_piece5)

private theorem w8363_0003_piece6 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 6=true := by decide +kernel
private theorem w8363_0003_piece7 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 7=true := by decide +kernel
private theorem w8363_0003 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 3=true :=
  (join_windows (step := 48) (j := 3) w8363_0003_piece6 w8363_0003_piece7)

private theorem w8363_0004_piece8 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 8=true := by decide +kernel
private theorem w8363_0004_piece9 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 9=true := by decide +kernel
private theorem w8363_0004 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 4=true :=
  (join_windows (step := 48) (j := 4) w8363_0004_piece8 w8363_0004_piece9)

private theorem w8363_0005_piece10 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 10=true := by decide +kernel
private theorem w8363_0005_piece11 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 11=true := by decide +kernel
private theorem w8363_0005 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 5=true :=
  (join_windows (step := 48) (j := 5) w8363_0005_piece10 w8363_0005_piece11)

private theorem w8363_0006_piece12 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 12=true := by decide +kernel
private theorem w8363_0006_piece13 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 13=true := by decide +kernel
private theorem w8363_0006 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 6=true :=
  (join_windows (step := 48) (j := 6) w8363_0006_piece12 w8363_0006_piece13)

private theorem w8363_0007_piece14 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 14=true := by decide +kernel
private theorem w8363_0007_piece15 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 15=true := by decide +kernel
private theorem w8363_0007 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 7=true :=
  (join_windows (step := 48) (j := 7) w8363_0007_piece14 w8363_0007_piece15)

private theorem w8363_0008_piece16 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 16=true := by decide +kernel
private theorem w8363_0008_piece17 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 17=true := by decide +kernel
private theorem w8363_0008 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 8=true :=
  (join_windows (step := 48) (j := 8) w8363_0008_piece16 w8363_0008_piece17)

private theorem w8363_0009_piece18 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 18=true := by decide +kernel
private theorem w8363_0009_piece19 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 19=true := by decide +kernel
private theorem w8363_0009 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 9=true :=
  (join_windows (step := 48) (j := 9) w8363_0009_piece18 w8363_0009_piece19)

private theorem w8363_0010_piece20 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 20=true := by decide +kernel
private theorem w8363_0010_piece21 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 48 21=true := by decide +kernel
private theorem w8363_0010 : Machine.window 8 2 Numbers.base8363 PriceData.ledger8363 96 10=true :=
  (join_windows (step := 48) (j := 10) w8363_0010_piece20 w8363_0010_piece21)

theorem batch8363_0000 : Machine.batch 8 2 Numbers.base8363 PriceData.ledger8363 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8363_0000) w8363_0001) w8363_0002) w8363_0003) w8363_0004) w8363_0005) w8363_0006) w8363_0007) w8363_0008) w8363_0009) w8363_0010)

private theorem w8367_0000_piece0 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 0=true := by decide +kernel
private theorem w8367_0000_piece1 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 1=true := by decide +kernel
private theorem w8367_0000 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 0=true :=
  (join_windows (step := 48) (j := 0) w8367_0000_piece0 w8367_0000_piece1)

private theorem w8367_0001_piece2 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 2=true := by decide +kernel
private theorem w8367_0001_piece3 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 3=true := by decide +kernel
private theorem w8367_0001 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 1=true :=
  (join_windows (step := 48) (j := 1) w8367_0001_piece2 w8367_0001_piece3)

private theorem w8367_0002_piece4 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 4=true := by decide +kernel
private theorem w8367_0002_piece5 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 5=true := by decide +kernel
private theorem w8367_0002 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 2=true :=
  (join_windows (step := 48) (j := 2) w8367_0002_piece4 w8367_0002_piece5)

private theorem w8367_0003_piece6 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 6=true := by decide +kernel
private theorem w8367_0003_piece7 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 7=true := by decide +kernel
private theorem w8367_0003 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 3=true :=
  (join_windows (step := 48) (j := 3) w8367_0003_piece6 w8367_0003_piece7)

private theorem w8367_0004_piece8 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 8=true := by decide +kernel
private theorem w8367_0004_piece9 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 9=true := by decide +kernel
private theorem w8367_0004 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 4=true :=
  (join_windows (step := 48) (j := 4) w8367_0004_piece8 w8367_0004_piece9)

private theorem w8367_0005_piece10 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 10=true := by decide +kernel
private theorem w8367_0005_piece11 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 11=true := by decide +kernel
private theorem w8367_0005 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 5=true :=
  (join_windows (step := 48) (j := 5) w8367_0005_piece10 w8367_0005_piece11)

private theorem w8367_0006_piece12 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 12=true := by decide +kernel
private theorem w8367_0006_piece13 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 13=true := by decide +kernel
private theorem w8367_0006 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 6=true :=
  (join_windows (step := 48) (j := 6) w8367_0006_piece12 w8367_0006_piece13)

private theorem w8367_0007_piece14 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 14=true := by decide +kernel
private theorem w8367_0007_piece15 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 15=true := by decide +kernel
private theorem w8367_0007 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 7=true :=
  (join_windows (step := 48) (j := 7) w8367_0007_piece14 w8367_0007_piece15)

private theorem w8367_0008_piece16 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 16=true := by decide +kernel
private theorem w8367_0008_piece17 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 17=true := by decide +kernel
private theorem w8367_0008 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 8=true :=
  (join_windows (step := 48) (j := 8) w8367_0008_piece16 w8367_0008_piece17)

private theorem w8367_0009_piece18 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 18=true := by decide +kernel
private theorem w8367_0009_piece19 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 19=true := by decide +kernel
private theorem w8367_0009 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 9=true :=
  (join_windows (step := 48) (j := 9) w8367_0009_piece18 w8367_0009_piece19)

private theorem w8367_0010_piece20 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 20=true := by decide +kernel
private theorem w8367_0010_piece21 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 48 21=true := by decide +kernel
private theorem w8367_0010 : Machine.window 8 2 Numbers.base8367 PriceData.ledger8367 96 10=true :=
  (join_windows (step := 48) (j := 10) w8367_0010_piece20 w8367_0010_piece21)

theorem batch8367_0000 : Machine.batch 8 2 Numbers.base8367 PriceData.ledger8367 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8367_0000) w8367_0001) w8367_0002) w8367_0003) w8367_0004) w8367_0005) w8367_0006) w8367_0007) w8367_0008) w8367_0009) w8367_0010)

end Levine.BookPair.IntegerChecks
