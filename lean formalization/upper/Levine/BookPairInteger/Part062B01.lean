import Levine.BookPairNumbers.Part062
import Levine.BookPairPriceData.Part062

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

private theorem w6193_0000_piece0 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 0=true := by decide +kernel
private theorem w6193_0000_piece1 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 1=true := by decide +kernel
private theorem w6193_0000 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 0=true :=
  (join_windows (step := 48) (j := 0) w6193_0000_piece0 w6193_0000_piece1)

private theorem w6193_0001_piece2 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 2=true := by decide +kernel
private theorem w6193_0001_piece3 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 3=true := by decide +kernel
private theorem w6193_0001 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 1=true :=
  (join_windows (step := 48) (j := 1) w6193_0001_piece2 w6193_0001_piece3)

private theorem w6193_0002_piece4 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 4=true := by decide +kernel
private theorem w6193_0002_piece5 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 5=true := by decide +kernel
private theorem w6193_0002 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 2=true :=
  (join_windows (step := 48) (j := 2) w6193_0002_piece4 w6193_0002_piece5)

private theorem w6193_0003_piece6 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 6=true := by decide +kernel
private theorem w6193_0003_piece7 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 7=true := by decide +kernel
private theorem w6193_0003 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 3=true :=
  (join_windows (step := 48) (j := 3) w6193_0003_piece6 w6193_0003_piece7)

private theorem w6193_0004_piece8 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 8=true := by decide +kernel
private theorem w6193_0004_piece9 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 9=true := by decide +kernel
private theorem w6193_0004 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 4=true :=
  (join_windows (step := 48) (j := 4) w6193_0004_piece8 w6193_0004_piece9)

private theorem w6193_0005_piece10 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 10=true := by decide +kernel
private theorem w6193_0005_piece11 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 11=true := by decide +kernel
private theorem w6193_0005 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 5=true :=
  (join_windows (step := 48) (j := 5) w6193_0005_piece10 w6193_0005_piece11)

private theorem w6193_0006_piece12 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 12=true := by decide +kernel
private theorem w6193_0006_piece13 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 13=true := by decide +kernel
private theorem w6193_0006 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 6=true :=
  (join_windows (step := 48) (j := 6) w6193_0006_piece12 w6193_0006_piece13)

private theorem w6193_0007_piece14 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 14=true := by decide +kernel
private theorem w6193_0007_piece15 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 48 15=true := by decide +kernel
private theorem w6193_0007 : Machine.window 9 0 Numbers.base6193 PriceData.ledger6193 96 7=true :=
  (join_windows (step := 48) (j := 7) w6193_0007_piece14 w6193_0007_piece15)

theorem batch6193_0000 : Machine.batch 9 0 Numbers.base6193 PriceData.ledger6193 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6193_0000) w6193_0001) w6193_0002) w6193_0003) w6193_0004) w6193_0005) w6193_0006) w6193_0007)

private theorem w7059_0000_piece0 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 0=true := by decide +kernel
private theorem w7059_0000_piece1 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 1=true := by decide +kernel
private theorem w7059_0000 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 0=true :=
  (join_windows (step := 48) (j := 0) w7059_0000_piece0 w7059_0000_piece1)

private theorem w7059_0001_piece2 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 2=true := by decide +kernel
private theorem w7059_0001_piece3 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 3=true := by decide +kernel
private theorem w7059_0001 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 1=true :=
  (join_windows (step := 48) (j := 1) w7059_0001_piece2 w7059_0001_piece3)

private theorem w7059_0002_piece4 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 4=true := by decide +kernel
private theorem w7059_0002_piece5 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 5=true := by decide +kernel
private theorem w7059_0002 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 2=true :=
  (join_windows (step := 48) (j := 2) w7059_0002_piece4 w7059_0002_piece5)

private theorem w7059_0003_piece6 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 6=true := by decide +kernel
private theorem w7059_0003_piece7 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 7=true := by decide +kernel
private theorem w7059_0003 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 3=true :=
  (join_windows (step := 48) (j := 3) w7059_0003_piece6 w7059_0003_piece7)

private theorem w7059_0004_piece8 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 8=true := by decide +kernel
private theorem w7059_0004_piece9 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 9=true := by decide +kernel
private theorem w7059_0004 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 4=true :=
  (join_windows (step := 48) (j := 4) w7059_0004_piece8 w7059_0004_piece9)

private theorem w7059_0005_piece10 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 10=true := by decide +kernel
private theorem w7059_0005_piece11 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 11=true := by decide +kernel
private theorem w7059_0005 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 5=true :=
  (join_windows (step := 48) (j := 5) w7059_0005_piece10 w7059_0005_piece11)

private theorem w7059_0006_piece12 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 12=true := by decide +kernel
private theorem w7059_0006_piece13 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 13=true := by decide +kernel
private theorem w7059_0006 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 6=true :=
  (join_windows (step := 48) (j := 6) w7059_0006_piece12 w7059_0006_piece13)

private theorem w7059_0007_piece14 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 14=true := by decide +kernel
private theorem w7059_0007_piece15 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 48 15=true := by decide +kernel
private theorem w7059_0007 : Machine.window 9 0 Numbers.base7059 PriceData.ledger7059 96 7=true :=
  (join_windows (step := 48) (j := 7) w7059_0007_piece14 w7059_0007_piece15)

theorem batch7059_0000 : Machine.batch 9 0 Numbers.base7059 PriceData.ledger7059 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7059_0000) w7059_0001) w7059_0002) w7059_0003) w7059_0004) w7059_0005) w7059_0006) w7059_0007)

private theorem w6771_0000_piece0 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 0=true := by decide +kernel
private theorem w6771_0000_piece1 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 1=true := by decide +kernel
private theorem w6771_0000 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 0=true :=
  (join_windows (step := 48) (j := 0) w6771_0000_piece0 w6771_0000_piece1)

private theorem w6771_0001_piece2 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 2=true := by decide +kernel
private theorem w6771_0001_piece3 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 3=true := by decide +kernel
private theorem w6771_0001 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 1=true :=
  (join_windows (step := 48) (j := 1) w6771_0001_piece2 w6771_0001_piece3)

private theorem w6771_0002_piece4 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 4=true := by decide +kernel
private theorem w6771_0002_piece5 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 5=true := by decide +kernel
private theorem w6771_0002 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 2=true :=
  (join_windows (step := 48) (j := 2) w6771_0002_piece4 w6771_0002_piece5)

private theorem w6771_0003_piece6 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 6=true := by decide +kernel
private theorem w6771_0003_piece7 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 7=true := by decide +kernel
private theorem w6771_0003 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 3=true :=
  (join_windows (step := 48) (j := 3) w6771_0003_piece6 w6771_0003_piece7)

private theorem w6771_0004_piece8 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 8=true := by decide +kernel
private theorem w6771_0004_piece9 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 9=true := by decide +kernel
private theorem w6771_0004 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 4=true :=
  (join_windows (step := 48) (j := 4) w6771_0004_piece8 w6771_0004_piece9)

private theorem w6771_0005_piece10 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 10=true := by decide +kernel
private theorem w6771_0005_piece11 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 11=true := by decide +kernel
private theorem w6771_0005 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 5=true :=
  (join_windows (step := 48) (j := 5) w6771_0005_piece10 w6771_0005_piece11)

private theorem w6771_0006_piece12 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 12=true := by decide +kernel
private theorem w6771_0006_piece13 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 13=true := by decide +kernel
private theorem w6771_0006 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 6=true :=
  (join_windows (step := 48) (j := 6) w6771_0006_piece12 w6771_0006_piece13)

private theorem w6771_0007_piece14 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 14=true := by decide +kernel
private theorem w6771_0007_piece15 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 15=true := by decide +kernel
private theorem w6771_0007 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 7=true :=
  (join_windows (step := 48) (j := 7) w6771_0007_piece14 w6771_0007_piece15)

private theorem w6771_0008_piece16 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 16=true := by decide +kernel
private theorem w6771_0008_piece17 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 48 17=true := by decide +kernel
private theorem w6771_0008 : Machine.window 9 0 Numbers.base6771 PriceData.ledger6771 96 8=true :=
  (join_windows (step := 48) (j := 8) w6771_0008_piece16 w6771_0008_piece17)

theorem batch6771_0000 : Machine.batch 9 0 Numbers.base6771 PriceData.ledger6771 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6771_0000) w6771_0001) w6771_0002) w6771_0003) w6771_0004) w6771_0005) w6771_0006) w6771_0007) w6771_0008)

private theorem w6934_0000_piece0 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 0=true := by decide +kernel
private theorem w6934_0000_piece1 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 1=true := by decide +kernel
private theorem w6934_0000 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 0=true :=
  (join_windows (step := 48) (j := 0) w6934_0000_piece0 w6934_0000_piece1)

private theorem w6934_0001_piece2 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 2=true := by decide +kernel
private theorem w6934_0001_piece3 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 3=true := by decide +kernel
private theorem w6934_0001 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 1=true :=
  (join_windows (step := 48) (j := 1) w6934_0001_piece2 w6934_0001_piece3)

private theorem w6934_0002_piece4 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 4=true := by decide +kernel
private theorem w6934_0002_piece5 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 5=true := by decide +kernel
private theorem w6934_0002 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 2=true :=
  (join_windows (step := 48) (j := 2) w6934_0002_piece4 w6934_0002_piece5)

private theorem w6934_0003_piece6 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 6=true := by decide +kernel
private theorem w6934_0003_piece7 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 7=true := by decide +kernel
private theorem w6934_0003 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 3=true :=
  (join_windows (step := 48) (j := 3) w6934_0003_piece6 w6934_0003_piece7)

private theorem w6934_0004_piece8 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 8=true := by decide +kernel
private theorem w6934_0004_piece9 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 9=true := by decide +kernel
private theorem w6934_0004 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 4=true :=
  (join_windows (step := 48) (j := 4) w6934_0004_piece8 w6934_0004_piece9)

private theorem w6934_0005_piece10 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 10=true := by decide +kernel
private theorem w6934_0005_piece11 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 11=true := by decide +kernel
private theorem w6934_0005 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 5=true :=
  (join_windows (step := 48) (j := 5) w6934_0005_piece10 w6934_0005_piece11)

private theorem w6934_0006_piece12 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 12=true := by decide +kernel
private theorem w6934_0006_piece13 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 13=true := by decide +kernel
private theorem w6934_0006 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 6=true :=
  (join_windows (step := 48) (j := 6) w6934_0006_piece12 w6934_0006_piece13)

private theorem w6934_0007_piece14 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 14=true := by decide +kernel
private theorem w6934_0007_piece15 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 15=true := by decide +kernel
private theorem w6934_0007 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 7=true :=
  (join_windows (step := 48) (j := 7) w6934_0007_piece14 w6934_0007_piece15)

private theorem w6934_0008_piece16 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 16=true := by decide +kernel
private theorem w6934_0008_piece17 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 48 17=true := by decide +kernel
private theorem w6934_0008 : Machine.window 9 0 Numbers.base6934 PriceData.ledger6934 96 8=true :=
  (join_windows (step := 48) (j := 8) w6934_0008_piece16 w6934_0008_piece17)

theorem batch6934_0000 : Machine.batch 9 0 Numbers.base6934 PriceData.ledger6934 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6934_0000) w6934_0001) w6934_0002) w6934_0003) w6934_0004) w6934_0005) w6934_0006) w6934_0007) w6934_0008)

private theorem w7057_0000_piece0 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 0=true := by decide +kernel
private theorem w7057_0000_piece1 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 1=true := by decide +kernel
private theorem w7057_0000 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 0=true :=
  (join_windows (step := 48) (j := 0) w7057_0000_piece0 w7057_0000_piece1)

private theorem w7057_0001_piece2 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 2=true := by decide +kernel
private theorem w7057_0001_piece3 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 3=true := by decide +kernel
private theorem w7057_0001 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 1=true :=
  (join_windows (step := 48) (j := 1) w7057_0001_piece2 w7057_0001_piece3)

private theorem w7057_0002_piece4 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 4=true := by decide +kernel
private theorem w7057_0002_piece5 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 5=true := by decide +kernel
private theorem w7057_0002 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 2=true :=
  (join_windows (step := 48) (j := 2) w7057_0002_piece4 w7057_0002_piece5)

private theorem w7057_0003_piece6 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 6=true := by decide +kernel
private theorem w7057_0003_piece7 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 7=true := by decide +kernel
private theorem w7057_0003 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 3=true :=
  (join_windows (step := 48) (j := 3) w7057_0003_piece6 w7057_0003_piece7)

private theorem w7057_0004_piece8 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 8=true := by decide +kernel
private theorem w7057_0004_piece9 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 9=true := by decide +kernel
private theorem w7057_0004 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 4=true :=
  (join_windows (step := 48) (j := 4) w7057_0004_piece8 w7057_0004_piece9)

private theorem w7057_0005_piece10 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 10=true := by decide +kernel
private theorem w7057_0005_piece11 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 11=true := by decide +kernel
private theorem w7057_0005 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 5=true :=
  (join_windows (step := 48) (j := 5) w7057_0005_piece10 w7057_0005_piece11)

private theorem w7057_0006_piece12 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 12=true := by decide +kernel
private theorem w7057_0006_piece13 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 13=true := by decide +kernel
private theorem w7057_0006 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 6=true :=
  (join_windows (step := 48) (j := 6) w7057_0006_piece12 w7057_0006_piece13)

private theorem w7057_0007_piece14 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 14=true := by decide +kernel
private theorem w7057_0007_piece15 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 15=true := by decide +kernel
private theorem w7057_0007 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 7=true :=
  (join_windows (step := 48) (j := 7) w7057_0007_piece14 w7057_0007_piece15)

private theorem w7057_0008_piece16 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 16=true := by decide +kernel
private theorem w7057_0008_piece17 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 17=true := by decide +kernel
private theorem w7057_0008 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 8=true :=
  (join_windows (step := 48) (j := 8) w7057_0008_piece16 w7057_0008_piece17)

private theorem w7057_0009_piece18 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 18=true := by decide +kernel
private theorem w7057_0009_piece19 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 48 19=true := by decide +kernel
private theorem w7057_0009 : Machine.window 10 0 Numbers.base7057 PriceData.ledger7057 96 9=true :=
  (join_windows (step := 48) (j := 9) w7057_0009_piece18 w7057_0009_piece19)

theorem batch7057_0000 : Machine.batch 10 0 Numbers.base7057 PriceData.ledger7057 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7057_0000) w7057_0001) w7057_0002) w7057_0003) w7057_0004) w7057_0005) w7057_0006) w7057_0007) w7057_0008) w7057_0009)

private theorem w7055_0000_piece0 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 0=true := by decide +kernel
private theorem w7055_0000_piece1 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 1=true := by decide +kernel
private theorem w7055_0000 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 0=true :=
  (join_windows (step := 48) (j := 0) w7055_0000_piece0 w7055_0000_piece1)

private theorem w7055_0001_piece2 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 2=true := by decide +kernel
private theorem w7055_0001_piece3 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 3=true := by decide +kernel
private theorem w7055_0001 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 1=true :=
  (join_windows (step := 48) (j := 1) w7055_0001_piece2 w7055_0001_piece3)

private theorem w7055_0002_piece4 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 4=true := by decide +kernel
private theorem w7055_0002_piece5 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 5=true := by decide +kernel
private theorem w7055_0002 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 2=true :=
  (join_windows (step := 48) (j := 2) w7055_0002_piece4 w7055_0002_piece5)

private theorem w7055_0003_piece6 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 6=true := by decide +kernel
private theorem w7055_0003_piece7 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 7=true := by decide +kernel
private theorem w7055_0003 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 3=true :=
  (join_windows (step := 48) (j := 3) w7055_0003_piece6 w7055_0003_piece7)

private theorem w7055_0004_piece8 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 8=true := by decide +kernel
private theorem w7055_0004_piece9 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 9=true := by decide +kernel
private theorem w7055_0004 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 4=true :=
  (join_windows (step := 48) (j := 4) w7055_0004_piece8 w7055_0004_piece9)

private theorem w7055_0005_piece10 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 10=true := by decide +kernel
private theorem w7055_0005_piece11 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 11=true := by decide +kernel
private theorem w7055_0005 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 5=true :=
  (join_windows (step := 48) (j := 5) w7055_0005_piece10 w7055_0005_piece11)

private theorem w7055_0006_piece12 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 12=true := by decide +kernel
private theorem w7055_0006_piece13 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 13=true := by decide +kernel
private theorem w7055_0006 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 6=true :=
  (join_windows (step := 48) (j := 6) w7055_0006_piece12 w7055_0006_piece13)

private theorem w7055_0007_piece14 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 14=true := by decide +kernel
private theorem w7055_0007_piece15 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 15=true := by decide +kernel
private theorem w7055_0007 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 7=true :=
  (join_windows (step := 48) (j := 7) w7055_0007_piece14 w7055_0007_piece15)

private theorem w7055_0008_piece16 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 16=true := by decide +kernel
private theorem w7055_0008_piece17 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 17=true := by decide +kernel
private theorem w7055_0008 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 8=true :=
  (join_windows (step := 48) (j := 8) w7055_0008_piece16 w7055_0008_piece17)

private theorem w7055_0009_piece18 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 18=true := by decide +kernel
private theorem w7055_0009_piece19 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 19=true := by decide +kernel
private theorem w7055_0009 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 9=true :=
  (join_windows (step := 48) (j := 9) w7055_0009_piece18 w7055_0009_piece19)

private theorem w7055_0010_piece20 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 20=true := by decide +kernel
private theorem w7055_0010_piece21 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 21=true := by decide +kernel
private theorem w7055_0010 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 10=true :=
  (join_windows (step := 48) (j := 10) w7055_0010_piece20 w7055_0010_piece21)

private theorem w7055_0011_piece22 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 22=true := by decide +kernel
private theorem w7055_0011_piece23 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 48 23=true := by decide +kernel
private theorem w7055_0011 : Machine.window 10 0 Numbers.base7055 PriceData.ledger7055 96 11=true :=
  (join_windows (step := 48) (j := 11) w7055_0011_piece22 w7055_0011_piece23)

theorem batch7055_0000 : Machine.batch 10 0 Numbers.base7055 PriceData.ledger7055 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7055_0000) w7055_0001) w7055_0002) w7055_0003) w7055_0004) w7055_0005) w7055_0006) w7055_0007) w7055_0008) w7055_0009) w7055_0010) w7055_0011)

private theorem w7054_0000_piece0 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 0=true := by decide +kernel
private theorem w7054_0000_piece1 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 1=true := by decide +kernel
private theorem w7054_0000 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 0=true :=
  (join_windows (step := 48) (j := 0) w7054_0000_piece0 w7054_0000_piece1)

private theorem w7054_0001_piece2 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 2=true := by decide +kernel
private theorem w7054_0001_piece3 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 3=true := by decide +kernel
private theorem w7054_0001 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 1=true :=
  (join_windows (step := 48) (j := 1) w7054_0001_piece2 w7054_0001_piece3)

private theorem w7054_0002_piece4 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 4=true := by decide +kernel
private theorem w7054_0002_piece5 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 5=true := by decide +kernel
private theorem w7054_0002 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 2=true :=
  (join_windows (step := 48) (j := 2) w7054_0002_piece4 w7054_0002_piece5)

private theorem w7054_0003_piece6 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 6=true := by decide +kernel
private theorem w7054_0003_piece7 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 7=true := by decide +kernel
private theorem w7054_0003 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 3=true :=
  (join_windows (step := 48) (j := 3) w7054_0003_piece6 w7054_0003_piece7)

private theorem w7054_0004_piece8 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 8=true := by decide +kernel
private theorem w7054_0004_piece9 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 9=true := by decide +kernel
private theorem w7054_0004 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 4=true :=
  (join_windows (step := 48) (j := 4) w7054_0004_piece8 w7054_0004_piece9)

private theorem w7054_0005_piece10 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 10=true := by decide +kernel
private theorem w7054_0005_piece11 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 11=true := by decide +kernel
private theorem w7054_0005 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 5=true :=
  (join_windows (step := 48) (j := 5) w7054_0005_piece10 w7054_0005_piece11)

private theorem w7054_0006_piece12 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 12=true := by decide +kernel
private theorem w7054_0006_piece13 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 13=true := by decide +kernel
private theorem w7054_0006 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 6=true :=
  (join_windows (step := 48) (j := 6) w7054_0006_piece12 w7054_0006_piece13)

private theorem w7054_0007_piece14 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 14=true := by decide +kernel
private theorem w7054_0007_piece15 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 15=true := by decide +kernel
private theorem w7054_0007 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 7=true :=
  (join_windows (step := 48) (j := 7) w7054_0007_piece14 w7054_0007_piece15)

private theorem w7054_0008_piece16 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 16=true := by decide +kernel
private theorem w7054_0008_piece17 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 17=true := by decide +kernel
private theorem w7054_0008 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 8=true :=
  (join_windows (step := 48) (j := 8) w7054_0008_piece16 w7054_0008_piece17)

private theorem w7054_0009_piece18 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 18=true := by decide +kernel
private theorem w7054_0009_piece19 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 19=true := by decide +kernel
private theorem w7054_0009 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 9=true :=
  (join_windows (step := 48) (j := 9) w7054_0009_piece18 w7054_0009_piece19)

private theorem w7054_0010_piece20 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 20=true := by decide +kernel
private theorem w7054_0010_piece21 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 21=true := by decide +kernel
private theorem w7054_0010 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 10=true :=
  (join_windows (step := 48) (j := 10) w7054_0010_piece20 w7054_0010_piece21)

private theorem w7054_0011_piece22 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 22=true := by decide +kernel
private theorem w7054_0011_piece23 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 23=true := by decide +kernel
private theorem w7054_0011 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 11=true :=
  (join_windows (step := 48) (j := 11) w7054_0011_piece22 w7054_0011_piece23)

private theorem w7054_0012_piece24 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 24=true := by decide +kernel
private theorem w7054_0012_piece25 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 25=true := by decide +kernel
private theorem w7054_0012 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 12=true :=
  (join_windows (step := 48) (j := 12) w7054_0012_piece24 w7054_0012_piece25)

private theorem w7054_0013_piece26 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 26=true := by decide +kernel
private theorem w7054_0013_piece27 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 27=true := by decide +kernel
private theorem w7054_0013 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 13=true :=
  (join_windows (step := 48) (j := 13) w7054_0013_piece26 w7054_0013_piece27)

private theorem w7054_0014_piece28 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 28=true := by decide +kernel
private theorem w7054_0014_piece29 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 48 29=true := by decide +kernel
private theorem w7054_0014 : Machine.window 9 0 Numbers.base7054 PriceData.ledger7054 96 14=true :=
  (join_windows (step := 48) (j := 14) w7054_0014_piece28 w7054_0014_piece29)

theorem batch7054_0000 : Machine.batch 9 0 Numbers.base7054 PriceData.ledger7054 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7054_0000) w7054_0001) w7054_0002) w7054_0003) w7054_0004) w7054_0005) w7054_0006) w7054_0007) w7054_0008) w7054_0009) w7054_0010) w7054_0011) w7054_0012) w7054_0013) w7054_0014)

end Levine.BookPair.IntegerChecks
