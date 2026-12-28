import Levine.BookPairNumbers.Part063
import Levine.BookPairPriceData.Part063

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

private theorem w7655_0000_piece0 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 0=true := by decide +kernel
private theorem w7655_0000_piece1 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 1=true := by decide +kernel
private theorem w7655_0000 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 0=true :=
  (join_windows (step := 48) (j := 0) w7655_0000_piece0 w7655_0000_piece1)

private theorem w7655_0001_piece2 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 2=true := by decide +kernel
private theorem w7655_0001_piece3 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 3=true := by decide +kernel
private theorem w7655_0001 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 1=true :=
  (join_windows (step := 48) (j := 1) w7655_0001_piece2 w7655_0001_piece3)

private theorem w7655_0002_piece4 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 4=true := by decide +kernel
private theorem w7655_0002_piece5 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 5=true := by decide +kernel
private theorem w7655_0002 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 2=true :=
  (join_windows (step := 48) (j := 2) w7655_0002_piece4 w7655_0002_piece5)

private theorem w7655_0003_piece6 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 6=true := by decide +kernel
private theorem w7655_0003_piece7 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 7=true := by decide +kernel
private theorem w7655_0003 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 3=true :=
  (join_windows (step := 48) (j := 3) w7655_0003_piece6 w7655_0003_piece7)

private theorem w7655_0004_piece8 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 8=true := by decide +kernel
private theorem w7655_0004_piece9 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 9=true := by decide +kernel
private theorem w7655_0004 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 4=true :=
  (join_windows (step := 48) (j := 4) w7655_0004_piece8 w7655_0004_piece9)

private theorem w7655_0005_piece10 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 10=true := by decide +kernel
private theorem w7655_0005_piece11 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 11=true := by decide +kernel
private theorem w7655_0005 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 5=true :=
  (join_windows (step := 48) (j := 5) w7655_0005_piece10 w7655_0005_piece11)

private theorem w7655_0006_piece12 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 12=true := by decide +kernel
private theorem w7655_0006_piece13 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 13=true := by decide +kernel
private theorem w7655_0006 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 6=true :=
  (join_windows (step := 48) (j := 6) w7655_0006_piece12 w7655_0006_piece13)

private theorem w7655_0007_piece14 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 14=true := by decide +kernel
private theorem w7655_0007_piece15 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 48 15=true := by decide +kernel
private theorem w7655_0007 : Machine.window 9 0 Numbers.base7655 PriceData.ledger7655 96 7=true :=
  (join_windows (step := 48) (j := 7) w7655_0007_piece14 w7655_0007_piece15)

theorem batch7655_0000 : Machine.batch 9 0 Numbers.base7655 PriceData.ledger7655 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7655_0000) w7655_0001) w7655_0002) w7655_0003) w7655_0004) w7655_0005) w7655_0006) w7655_0007)

private theorem w7778_0000_piece0 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 0=true := by decide +kernel
private theorem w7778_0000_piece1 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 1=true := by decide +kernel
private theorem w7778_0000 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 0=true :=
  (join_windows (step := 48) (j := 0) w7778_0000_piece0 w7778_0000_piece1)

private theorem w7778_0001_piece2 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 2=true := by decide +kernel
private theorem w7778_0001_piece3 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 3=true := by decide +kernel
private theorem w7778_0001 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 1=true :=
  (join_windows (step := 48) (j := 1) w7778_0001_piece2 w7778_0001_piece3)

private theorem w7778_0002_piece4 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 4=true := by decide +kernel
private theorem w7778_0002_piece5 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 5=true := by decide +kernel
private theorem w7778_0002 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 2=true :=
  (join_windows (step := 48) (j := 2) w7778_0002_piece4 w7778_0002_piece5)

private theorem w7778_0003_piece6 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 6=true := by decide +kernel
private theorem w7778_0003_piece7 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 7=true := by decide +kernel
private theorem w7778_0003 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 3=true :=
  (join_windows (step := 48) (j := 3) w7778_0003_piece6 w7778_0003_piece7)

private theorem w7778_0004_piece8 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 8=true := by decide +kernel
private theorem w7778_0004_piece9 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 9=true := by decide +kernel
private theorem w7778_0004 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 4=true :=
  (join_windows (step := 48) (j := 4) w7778_0004_piece8 w7778_0004_piece9)

private theorem w7778_0005_piece10 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 10=true := by decide +kernel
private theorem w7778_0005_piece11 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 11=true := by decide +kernel
private theorem w7778_0005 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 5=true :=
  (join_windows (step := 48) (j := 5) w7778_0005_piece10 w7778_0005_piece11)

private theorem w7778_0006_piece12 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 12=true := by decide +kernel
private theorem w7778_0006_piece13 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 13=true := by decide +kernel
private theorem w7778_0006 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 6=true :=
  (join_windows (step := 48) (j := 6) w7778_0006_piece12 w7778_0006_piece13)

private theorem w7778_0007_piece14 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 14=true := by decide +kernel
private theorem w7778_0007_piece15 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 48 15=true := by decide +kernel
private theorem w7778_0007 : Machine.window 9 0 Numbers.base7778 PriceData.ledger7778 96 7=true :=
  (join_windows (step := 48) (j := 7) w7778_0007_piece14 w7778_0007_piece15)

theorem batch7778_0000 : Machine.batch 9 0 Numbers.base7778 PriceData.ledger7778 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7778_0000) w7778_0001) w7778_0002) w7778_0003) w7778_0004) w7778_0005) w7778_0006) w7778_0007)

private theorem w7067_0000_piece0 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 0=true := by decide +kernel
private theorem w7067_0000_piece1 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 1=true := by decide +kernel
private theorem w7067_0000 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 0=true :=
  (join_windows (step := 48) (j := 0) w7067_0000_piece0 w7067_0000_piece1)

private theorem w7067_0001_piece2 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 2=true := by decide +kernel
private theorem w7067_0001_piece3 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 3=true := by decide +kernel
private theorem w7067_0001 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 1=true :=
  (join_windows (step := 48) (j := 1) w7067_0001_piece2 w7067_0001_piece3)

private theorem w7067_0002_piece4 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 4=true := by decide +kernel
private theorem w7067_0002_piece5 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 5=true := by decide +kernel
private theorem w7067_0002 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 2=true :=
  (join_windows (step := 48) (j := 2) w7067_0002_piece4 w7067_0002_piece5)

private theorem w7067_0003_piece6 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 6=true := by decide +kernel
private theorem w7067_0003_piece7 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 7=true := by decide +kernel
private theorem w7067_0003 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 3=true :=
  (join_windows (step := 48) (j := 3) w7067_0003_piece6 w7067_0003_piece7)

private theorem w7067_0004_piece8 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 8=true := by decide +kernel
private theorem w7067_0004_piece9 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 9=true := by decide +kernel
private theorem w7067_0004 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 4=true :=
  (join_windows (step := 48) (j := 4) w7067_0004_piece8 w7067_0004_piece9)

private theorem w7067_0005_piece10 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 10=true := by decide +kernel
private theorem w7067_0005_piece11 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 11=true := by decide +kernel
private theorem w7067_0005 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 5=true :=
  (join_windows (step := 48) (j := 5) w7067_0005_piece10 w7067_0005_piece11)

private theorem w7067_0006_piece12 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 12=true := by decide +kernel
private theorem w7067_0006_piece13 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 13=true := by decide +kernel
private theorem w7067_0006 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 6=true :=
  (join_windows (step := 48) (j := 6) w7067_0006_piece12 w7067_0006_piece13)

private theorem w7067_0007_piece14 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 14=true := by decide +kernel
private theorem w7067_0007_piece15 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 48 15=true := by decide +kernel
private theorem w7067_0007 : Machine.window 9 0 Numbers.base7067 PriceData.ledger7067 96 7=true :=
  (join_windows (step := 48) (j := 7) w7067_0007_piece14 w7067_0007_piece15)

theorem batch7067_0000 : Machine.batch 9 0 Numbers.base7067 PriceData.ledger7067 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7067_0000) w7067_0001) w7067_0002) w7067_0003) w7067_0004) w7067_0005) w7067_0006) w7067_0007)

private theorem w7366_0000_piece0 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 0=true := by decide +kernel
private theorem w7366_0000_piece1 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 1=true := by decide +kernel
private theorem w7366_0000 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 0=true :=
  (join_windows (step := 48) (j := 0) w7366_0000_piece0 w7366_0000_piece1)

private theorem w7366_0001_piece2 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 2=true := by decide +kernel
private theorem w7366_0001_piece3 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 3=true := by decide +kernel
private theorem w7366_0001 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 1=true :=
  (join_windows (step := 48) (j := 1) w7366_0001_piece2 w7366_0001_piece3)

private theorem w7366_0002_piece4 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 4=true := by decide +kernel
private theorem w7366_0002_piece5 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 5=true := by decide +kernel
private theorem w7366_0002 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 2=true :=
  (join_windows (step := 48) (j := 2) w7366_0002_piece4 w7366_0002_piece5)

private theorem w7366_0003_piece6 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 6=true := by decide +kernel
private theorem w7366_0003_piece7 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 7=true := by decide +kernel
private theorem w7366_0003 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 3=true :=
  (join_windows (step := 48) (j := 3) w7366_0003_piece6 w7366_0003_piece7)

private theorem w7366_0004_piece8 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 8=true := by decide +kernel
private theorem w7366_0004_piece9 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 9=true := by decide +kernel
private theorem w7366_0004 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 4=true :=
  (join_windows (step := 48) (j := 4) w7366_0004_piece8 w7366_0004_piece9)

private theorem w7366_0005_piece10 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 10=true := by decide +kernel
private theorem w7366_0005_piece11 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 11=true := by decide +kernel
private theorem w7366_0005 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 5=true :=
  (join_windows (step := 48) (j := 5) w7366_0005_piece10 w7366_0005_piece11)

private theorem w7366_0006_piece12 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 12=true := by decide +kernel
private theorem w7366_0006_piece13 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 13=true := by decide +kernel
private theorem w7366_0006 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 6=true :=
  (join_windows (step := 48) (j := 6) w7366_0006_piece12 w7366_0006_piece13)

private theorem w7366_0007_piece14 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 14=true := by decide +kernel
private theorem w7366_0007_piece15 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 48 15=true := by decide +kernel
private theorem w7366_0007 : Machine.window 9 0 Numbers.base7366 PriceData.ledger7366 96 7=true :=
  (join_windows (step := 48) (j := 7) w7366_0007_piece14 w7366_0007_piece15)

theorem batch7366_0000 : Machine.batch 9 0 Numbers.base7366 PriceData.ledger7366 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7366_0000) w7366_0001) w7366_0002) w7366_0003) w7366_0004) w7366_0005) w7366_0006) w7366_0007)

private theorem w7707_0000_piece0 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 0=true := by decide +kernel
private theorem w7707_0000_piece1 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 1=true := by decide +kernel
private theorem w7707_0000 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 0=true :=
  (join_windows (step := 48) (j := 0) w7707_0000_piece0 w7707_0000_piece1)

private theorem w7707_0001_piece2 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 2=true := by decide +kernel
private theorem w7707_0001_piece3 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 3=true := by decide +kernel
private theorem w7707_0001 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 1=true :=
  (join_windows (step := 48) (j := 1) w7707_0001_piece2 w7707_0001_piece3)

private theorem w7707_0002_piece4 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 4=true := by decide +kernel
private theorem w7707_0002_piece5 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 5=true := by decide +kernel
private theorem w7707_0002 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 2=true :=
  (join_windows (step := 48) (j := 2) w7707_0002_piece4 w7707_0002_piece5)

private theorem w7707_0003_piece6 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 6=true := by decide +kernel
private theorem w7707_0003_piece7 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 7=true := by decide +kernel
private theorem w7707_0003 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 3=true :=
  (join_windows (step := 48) (j := 3) w7707_0003_piece6 w7707_0003_piece7)

private theorem w7707_0004_piece8 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 8=true := by decide +kernel
private theorem w7707_0004_piece9 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 9=true := by decide +kernel
private theorem w7707_0004 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 4=true :=
  (join_windows (step := 48) (j := 4) w7707_0004_piece8 w7707_0004_piece9)

private theorem w7707_0005_piece10 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 10=true := by decide +kernel
private theorem w7707_0005_piece11 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 11=true := by decide +kernel
private theorem w7707_0005 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 5=true :=
  (join_windows (step := 48) (j := 5) w7707_0005_piece10 w7707_0005_piece11)

private theorem w7707_0006_piece12 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 12=true := by decide +kernel
private theorem w7707_0006_piece13 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 13=true := by decide +kernel
private theorem w7707_0006 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 6=true :=
  (join_windows (step := 48) (j := 6) w7707_0006_piece12 w7707_0006_piece13)

private theorem w7707_0007_piece14 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 14=true := by decide +kernel
private theorem w7707_0007_piece15 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 48 15=true := by decide +kernel
private theorem w7707_0007 : Machine.window 9 0 Numbers.base7707 PriceData.ledger7707 96 7=true :=
  (join_windows (step := 48) (j := 7) w7707_0007_piece14 w7707_0007_piece15)

theorem batch7707_0000 : Machine.batch 9 0 Numbers.base7707 PriceData.ledger7707 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7707_0000) w7707_0001) w7707_0002) w7707_0003) w7707_0004) w7707_0005) w7707_0006) w7707_0007)

private theorem w7822_0000_piece0 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 0=true := by decide +kernel
private theorem w7822_0000_piece1 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 1=true := by decide +kernel
private theorem w7822_0000 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 0=true :=
  (join_windows (step := 48) (j := 0) w7822_0000_piece0 w7822_0000_piece1)

private theorem w7822_0001_piece2 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 2=true := by decide +kernel
private theorem w7822_0001_piece3 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 3=true := by decide +kernel
private theorem w7822_0001 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 1=true :=
  (join_windows (step := 48) (j := 1) w7822_0001_piece2 w7822_0001_piece3)

private theorem w7822_0002_piece4 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 4=true := by decide +kernel
private theorem w7822_0002_piece5 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 5=true := by decide +kernel
private theorem w7822_0002 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 2=true :=
  (join_windows (step := 48) (j := 2) w7822_0002_piece4 w7822_0002_piece5)

private theorem w7822_0003_piece6 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 6=true := by decide +kernel
private theorem w7822_0003_piece7 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 7=true := by decide +kernel
private theorem w7822_0003 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 3=true :=
  (join_windows (step := 48) (j := 3) w7822_0003_piece6 w7822_0003_piece7)

private theorem w7822_0004_piece8 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 8=true := by decide +kernel
private theorem w7822_0004_piece9 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 9=true := by decide +kernel
private theorem w7822_0004 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 4=true :=
  (join_windows (step := 48) (j := 4) w7822_0004_piece8 w7822_0004_piece9)

private theorem w7822_0005_piece10 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 10=true := by decide +kernel
private theorem w7822_0005_piece11 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 11=true := by decide +kernel
private theorem w7822_0005 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 5=true :=
  (join_windows (step := 48) (j := 5) w7822_0005_piece10 w7822_0005_piece11)

private theorem w7822_0006_piece12 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 12=true := by decide +kernel
private theorem w7822_0006_piece13 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 13=true := by decide +kernel
private theorem w7822_0006 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 6=true :=
  (join_windows (step := 48) (j := 6) w7822_0006_piece12 w7822_0006_piece13)

private theorem w7822_0007_piece14 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 14=true := by decide +kernel
private theorem w7822_0007_piece15 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 48 15=true := by decide +kernel
private theorem w7822_0007 : Machine.window 9 0 Numbers.base7822 PriceData.ledger7822 96 7=true :=
  (join_windows (step := 48) (j := 7) w7822_0007_piece14 w7822_0007_piece15)

theorem batch7822_0000 : Machine.batch 9 0 Numbers.base7822 PriceData.ledger7822 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7822_0000) w7822_0001) w7822_0002) w7822_0003) w7822_0004) w7822_0005) w7822_0006) w7822_0007)

private theorem w7069_0000_piece0 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 0=true := by decide +kernel
private theorem w7069_0000_piece1 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 1=true := by decide +kernel
private theorem w7069_0000 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 0=true :=
  (join_windows (step := 48) (j := 0) w7069_0000_piece0 w7069_0000_piece1)

private theorem w7069_0001_piece2 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 2=true := by decide +kernel
private theorem w7069_0001_piece3 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 3=true := by decide +kernel
private theorem w7069_0001 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 1=true :=
  (join_windows (step := 48) (j := 1) w7069_0001_piece2 w7069_0001_piece3)

private theorem w7069_0002_piece4 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 4=true := by decide +kernel
private theorem w7069_0002_piece5 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 5=true := by decide +kernel
private theorem w7069_0002 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 2=true :=
  (join_windows (step := 48) (j := 2) w7069_0002_piece4 w7069_0002_piece5)

private theorem w7069_0003_piece6 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 6=true := by decide +kernel
private theorem w7069_0003_piece7 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 7=true := by decide +kernel
private theorem w7069_0003 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 3=true :=
  (join_windows (step := 48) (j := 3) w7069_0003_piece6 w7069_0003_piece7)

private theorem w7069_0004_piece8 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 8=true := by decide +kernel
private theorem w7069_0004_piece9 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 9=true := by decide +kernel
private theorem w7069_0004 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 4=true :=
  (join_windows (step := 48) (j := 4) w7069_0004_piece8 w7069_0004_piece9)

private theorem w7069_0005_piece10 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 10=true := by decide +kernel
private theorem w7069_0005_piece11 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 11=true := by decide +kernel
private theorem w7069_0005 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 5=true :=
  (join_windows (step := 48) (j := 5) w7069_0005_piece10 w7069_0005_piece11)

private theorem w7069_0006_piece12 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 12=true := by decide +kernel
private theorem w7069_0006_piece13 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 13=true := by decide +kernel
private theorem w7069_0006 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 6=true :=
  (join_windows (step := 48) (j := 6) w7069_0006_piece12 w7069_0006_piece13)

private theorem w7069_0007_piece14 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 14=true := by decide +kernel
private theorem w7069_0007_piece15 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 15=true := by decide +kernel
private theorem w7069_0007 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 7=true :=
  (join_windows (step := 48) (j := 7) w7069_0007_piece14 w7069_0007_piece15)

private theorem w7069_0008_piece16 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 16=true := by decide +kernel
private theorem w7069_0008_piece17 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 48 17=true := by decide +kernel
private theorem w7069_0008 : Machine.window 9 0 Numbers.base7069 PriceData.ledger7069 96 8=true :=
  (join_windows (step := 48) (j := 8) w7069_0008_piece16 w7069_0008_piece17)

theorem batch7069_0000 : Machine.batch 9 0 Numbers.base7069 PriceData.ledger7069 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7069_0000) w7069_0001) w7069_0002) w7069_0003) w7069_0004) w7069_0005) w7069_0006) w7069_0007) w7069_0008)

private theorem w7755_0000_piece0 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 0=true := by decide +kernel
private theorem w7755_0000_piece1 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 1=true := by decide +kernel
private theorem w7755_0000 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 0=true :=
  (join_windows (step := 48) (j := 0) w7755_0000_piece0 w7755_0000_piece1)

private theorem w7755_0001_piece2 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 2=true := by decide +kernel
private theorem w7755_0001_piece3 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 3=true := by decide +kernel
private theorem w7755_0001 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 1=true :=
  (join_windows (step := 48) (j := 1) w7755_0001_piece2 w7755_0001_piece3)

private theorem w7755_0002_piece4 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 4=true := by decide +kernel
private theorem w7755_0002_piece5 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 5=true := by decide +kernel
private theorem w7755_0002 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 2=true :=
  (join_windows (step := 48) (j := 2) w7755_0002_piece4 w7755_0002_piece5)

private theorem w7755_0003_piece6 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 6=true := by decide +kernel
private theorem w7755_0003_piece7 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 7=true := by decide +kernel
private theorem w7755_0003 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 3=true :=
  (join_windows (step := 48) (j := 3) w7755_0003_piece6 w7755_0003_piece7)

private theorem w7755_0004_piece8 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 8=true := by decide +kernel
private theorem w7755_0004_piece9 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 9=true := by decide +kernel
private theorem w7755_0004 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 4=true :=
  (join_windows (step := 48) (j := 4) w7755_0004_piece8 w7755_0004_piece9)

private theorem w7755_0005_piece10 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 10=true := by decide +kernel
private theorem w7755_0005_piece11 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 11=true := by decide +kernel
private theorem w7755_0005 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 5=true :=
  (join_windows (step := 48) (j := 5) w7755_0005_piece10 w7755_0005_piece11)

private theorem w7755_0006_piece12 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 12=true := by decide +kernel
private theorem w7755_0006_piece13 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 13=true := by decide +kernel
private theorem w7755_0006 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 6=true :=
  (join_windows (step := 48) (j := 6) w7755_0006_piece12 w7755_0006_piece13)

private theorem w7755_0007_piece14 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 14=true := by decide +kernel
private theorem w7755_0007_piece15 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 15=true := by decide +kernel
private theorem w7755_0007 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 7=true :=
  (join_windows (step := 48) (j := 7) w7755_0007_piece14 w7755_0007_piece15)

private theorem w7755_0008_piece16 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 16=true := by decide +kernel
private theorem w7755_0008_piece17 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 48 17=true := by decide +kernel
private theorem w7755_0008 : Machine.window 9 0 Numbers.base7755 PriceData.ledger7755 96 8=true :=
  (join_windows (step := 48) (j := 8) w7755_0008_piece16 w7755_0008_piece17)

theorem batch7755_0000 : Machine.batch 9 0 Numbers.base7755 PriceData.ledger7755 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7755_0000) w7755_0001) w7755_0002) w7755_0003) w7755_0004) w7755_0005) w7755_0006) w7755_0007) w7755_0008)

private theorem w7641_0000_piece0 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 0=true := by decide +kernel
private theorem w7641_0000_piece1 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 1=true := by decide +kernel
private theorem w7641_0000 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 0=true :=
  (join_windows (step := 48) (j := 0) w7641_0000_piece0 w7641_0000_piece1)

private theorem w7641_0001_piece2 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 2=true := by decide +kernel
private theorem w7641_0001_piece3 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 3=true := by decide +kernel
private theorem w7641_0001 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 1=true :=
  (join_windows (step := 48) (j := 1) w7641_0001_piece2 w7641_0001_piece3)

private theorem w7641_0002_piece4 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 4=true := by decide +kernel
private theorem w7641_0002_piece5 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 5=true := by decide +kernel
private theorem w7641_0002 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 2=true :=
  (join_windows (step := 48) (j := 2) w7641_0002_piece4 w7641_0002_piece5)

private theorem w7641_0003_piece6 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 6=true := by decide +kernel
private theorem w7641_0003_piece7 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 7=true := by decide +kernel
private theorem w7641_0003 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 3=true :=
  (join_windows (step := 48) (j := 3) w7641_0003_piece6 w7641_0003_piece7)

private theorem w7641_0004_piece8 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 8=true := by decide +kernel
private theorem w7641_0004_piece9 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 9=true := by decide +kernel
private theorem w7641_0004 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 4=true :=
  (join_windows (step := 48) (j := 4) w7641_0004_piece8 w7641_0004_piece9)

private theorem w7641_0005_piece10 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 10=true := by decide +kernel
private theorem w7641_0005_piece11 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 11=true := by decide +kernel
private theorem w7641_0005 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 5=true :=
  (join_windows (step := 48) (j := 5) w7641_0005_piece10 w7641_0005_piece11)

private theorem w7641_0006_piece12 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 12=true := by decide +kernel
private theorem w7641_0006_piece13 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 13=true := by decide +kernel
private theorem w7641_0006 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 6=true :=
  (join_windows (step := 48) (j := 6) w7641_0006_piece12 w7641_0006_piece13)

private theorem w7641_0007_piece14 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 14=true := by decide +kernel
private theorem w7641_0007_piece15 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 15=true := by decide +kernel
private theorem w7641_0007 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 7=true :=
  (join_windows (step := 48) (j := 7) w7641_0007_piece14 w7641_0007_piece15)

private theorem w7641_0008_piece16 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 16=true := by decide +kernel
private theorem w7641_0008_piece17 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 17=true := by decide +kernel
private theorem w7641_0008 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 8=true :=
  (join_windows (step := 48) (j := 8) w7641_0008_piece16 w7641_0008_piece17)

private theorem w7641_0009_piece18 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 18=true := by decide +kernel
private theorem w7641_0009_piece19 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 48 19=true := by decide +kernel
private theorem w7641_0009 : Machine.window 9 0 Numbers.base7641 PriceData.ledger7641 96 9=true :=
  (join_windows (step := 48) (j := 9) w7641_0009_piece18 w7641_0009_piece19)

theorem batch7641_0000 : Machine.batch 9 0 Numbers.base7641 PriceData.ledger7641 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7641_0000) w7641_0001) w7641_0002) w7641_0003) w7641_0004) w7641_0005) w7641_0006) w7641_0007) w7641_0008) w7641_0009)

end Levine.BookPair.IntegerChecks
