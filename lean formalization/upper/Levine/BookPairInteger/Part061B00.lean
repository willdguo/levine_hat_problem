import Levine.BookPairNumbers.Part061
import Levine.BookPairPriceData.Part061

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

private theorem w6171_0000_piece0 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 0=true := by decide +kernel
private theorem w6171_0000_piece1 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 1=true := by decide +kernel
private theorem w6171_0000 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 0=true :=
  (join_windows (step := 48) (j := 0) w6171_0000_piece0 w6171_0000_piece1)

private theorem w6171_0001_piece2 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 2=true := by decide +kernel
private theorem w6171_0001_piece3 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 3=true := by decide +kernel
private theorem w6171_0001 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 1=true :=
  (join_windows (step := 48) (j := 1) w6171_0001_piece2 w6171_0001_piece3)

private theorem w6171_0002_piece4 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 4=true := by decide +kernel
private theorem w6171_0002_piece5 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 5=true := by decide +kernel
private theorem w6171_0002 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 2=true :=
  (join_windows (step := 48) (j := 2) w6171_0002_piece4 w6171_0002_piece5)

private theorem w6171_0003_piece6 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 6=true := by decide +kernel
private theorem w6171_0003_piece7 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 7=true := by decide +kernel
private theorem w6171_0003 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 3=true :=
  (join_windows (step := 48) (j := 3) w6171_0003_piece6 w6171_0003_piece7)

private theorem w6171_0004_piece8 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 8=true := by decide +kernel
private theorem w6171_0004_piece9 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 9=true := by decide +kernel
private theorem w6171_0004 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 4=true :=
  (join_windows (step := 48) (j := 4) w6171_0004_piece8 w6171_0004_piece9)

private theorem w6171_0005_piece10 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 10=true := by decide +kernel
private theorem w6171_0005_piece11 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 11=true := by decide +kernel
private theorem w6171_0005 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 5=true :=
  (join_windows (step := 48) (j := 5) w6171_0005_piece10 w6171_0005_piece11)

private theorem w6171_0006_piece12 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 12=true := by decide +kernel
private theorem w6171_0006_piece13 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 13=true := by decide +kernel
private theorem w6171_0006 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 6=true :=
  (join_windows (step := 48) (j := 6) w6171_0006_piece12 w6171_0006_piece13)

private theorem w6171_0007_piece14 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 14=true := by decide +kernel
private theorem w6171_0007_piece15 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 48 15=true := by decide +kernel
private theorem w6171_0007 : Machine.window 9 0 Numbers.base6171 PriceData.ledger6171 96 7=true :=
  (join_windows (step := 48) (j := 7) w6171_0007_piece14 w6171_0007_piece15)

theorem batch6171_0000 : Machine.batch 9 0 Numbers.base6171 PriceData.ledger6171 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6171_0000) w6171_0001) w6171_0002) w6171_0003) w6171_0004) w6171_0005) w6171_0006) w6171_0007)

private theorem w6178_0000_piece0 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 0=true := by decide +kernel
private theorem w6178_0000_piece1 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 1=true := by decide +kernel
private theorem w6178_0000 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 0=true :=
  (join_windows (step := 48) (j := 0) w6178_0000_piece0 w6178_0000_piece1)

private theorem w6178_0001_piece2 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 2=true := by decide +kernel
private theorem w6178_0001_piece3 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 3=true := by decide +kernel
private theorem w6178_0001 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 1=true :=
  (join_windows (step := 48) (j := 1) w6178_0001_piece2 w6178_0001_piece3)

private theorem w6178_0002_piece4 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 4=true := by decide +kernel
private theorem w6178_0002_piece5 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 5=true := by decide +kernel
private theorem w6178_0002 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 2=true :=
  (join_windows (step := 48) (j := 2) w6178_0002_piece4 w6178_0002_piece5)

private theorem w6178_0003_piece6 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 6=true := by decide +kernel
private theorem w6178_0003_piece7 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 7=true := by decide +kernel
private theorem w6178_0003 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 3=true :=
  (join_windows (step := 48) (j := 3) w6178_0003_piece6 w6178_0003_piece7)

private theorem w6178_0004_piece8 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 8=true := by decide +kernel
private theorem w6178_0004_piece9 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 9=true := by decide +kernel
private theorem w6178_0004 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 4=true :=
  (join_windows (step := 48) (j := 4) w6178_0004_piece8 w6178_0004_piece9)

private theorem w6178_0005_piece10 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 10=true := by decide +kernel
private theorem w6178_0005_piece11 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 11=true := by decide +kernel
private theorem w6178_0005 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 5=true :=
  (join_windows (step := 48) (j := 5) w6178_0005_piece10 w6178_0005_piece11)

private theorem w6178_0006_piece12 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 12=true := by decide +kernel
private theorem w6178_0006_piece13 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 13=true := by decide +kernel
private theorem w6178_0006 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 6=true :=
  (join_windows (step := 48) (j := 6) w6178_0006_piece12 w6178_0006_piece13)

private theorem w6178_0007_piece14 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 14=true := by decide +kernel
private theorem w6178_0007_piece15 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 48 15=true := by decide +kernel
private theorem w6178_0007 : Machine.window 9 0 Numbers.base6178 PriceData.ledger6178 96 7=true :=
  (join_windows (step := 48) (j := 7) w6178_0007_piece14 w6178_0007_piece15)

theorem batch6178_0000 : Machine.batch 9 0 Numbers.base6178 PriceData.ledger6178 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6178_0000) w6178_0001) w6178_0002) w6178_0003) w6178_0004) w6178_0005) w6178_0006) w6178_0007)

private theorem w5950_0000_piece0 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 0=true := by decide +kernel
private theorem w5950_0000_piece1 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 1=true := by decide +kernel
private theorem w5950_0000 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 0=true :=
  (join_windows (step := 48) (j := 0) w5950_0000_piece0 w5950_0000_piece1)

private theorem w5950_0001_piece2 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 2=true := by decide +kernel
private theorem w5950_0001_piece3 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 3=true := by decide +kernel
private theorem w5950_0001 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 1=true :=
  (join_windows (step := 48) (j := 1) w5950_0001_piece2 w5950_0001_piece3)

private theorem w5950_0002_piece4 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 4=true := by decide +kernel
private theorem w5950_0002_piece5 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 5=true := by decide +kernel
private theorem w5950_0002 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 2=true :=
  (join_windows (step := 48) (j := 2) w5950_0002_piece4 w5950_0002_piece5)

private theorem w5950_0003_piece6 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 6=true := by decide +kernel
private theorem w5950_0003_piece7 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 7=true := by decide +kernel
private theorem w5950_0003 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 3=true :=
  (join_windows (step := 48) (j := 3) w5950_0003_piece6 w5950_0003_piece7)

private theorem w5950_0004_piece8 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 8=true := by decide +kernel
private theorem w5950_0004_piece9 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 9=true := by decide +kernel
private theorem w5950_0004 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 4=true :=
  (join_windows (step := 48) (j := 4) w5950_0004_piece8 w5950_0004_piece9)

private theorem w5950_0005_piece10 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 10=true := by decide +kernel
private theorem w5950_0005_piece11 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 11=true := by decide +kernel
private theorem w5950_0005 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 5=true :=
  (join_windows (step := 48) (j := 5) w5950_0005_piece10 w5950_0005_piece11)

private theorem w5950_0006_piece12 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 12=true := by decide +kernel
private theorem w5950_0006_piece13 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 13=true := by decide +kernel
private theorem w5950_0006 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 6=true :=
  (join_windows (step := 48) (j := 6) w5950_0006_piece12 w5950_0006_piece13)

private theorem w5950_0007_piece14 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 14=true := by decide +kernel
private theorem w5950_0007_piece15 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 48 15=true := by decide +kernel
private theorem w5950_0007 : Machine.window 9 0 Numbers.base5950 PriceData.ledger5950 96 7=true :=
  (join_windows (step := 48) (j := 7) w5950_0007_piece14 w5950_0007_piece15)

theorem batch5950_0000 : Machine.batch 9 0 Numbers.base5950 PriceData.ledger5950 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5950_0000) w5950_0001) w5950_0002) w5950_0003) w5950_0004) w5950_0005) w5950_0006) w5950_0007)

private theorem w5852_0000_piece0 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 0=true := by decide +kernel
private theorem w5852_0000_piece1 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 1=true := by decide +kernel
private theorem w5852_0000 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 0=true :=
  (join_windows (step := 48) (j := 0) w5852_0000_piece0 w5852_0000_piece1)

private theorem w5852_0001_piece2 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 2=true := by decide +kernel
private theorem w5852_0001_piece3 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 3=true := by decide +kernel
private theorem w5852_0001 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 1=true :=
  (join_windows (step := 48) (j := 1) w5852_0001_piece2 w5852_0001_piece3)

private theorem w5852_0002_piece4 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 4=true := by decide +kernel
private theorem w5852_0002_piece5 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 5=true := by decide +kernel
private theorem w5852_0002 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 2=true :=
  (join_windows (step := 48) (j := 2) w5852_0002_piece4 w5852_0002_piece5)

private theorem w5852_0003_piece6 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 6=true := by decide +kernel
private theorem w5852_0003_piece7 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 7=true := by decide +kernel
private theorem w5852_0003 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 3=true :=
  (join_windows (step := 48) (j := 3) w5852_0003_piece6 w5852_0003_piece7)

private theorem w5852_0004_piece8 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 8=true := by decide +kernel
private theorem w5852_0004_piece9 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 9=true := by decide +kernel
private theorem w5852_0004 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 4=true :=
  (join_windows (step := 48) (j := 4) w5852_0004_piece8 w5852_0004_piece9)

private theorem w5852_0005_piece10 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 10=true := by decide +kernel
private theorem w5852_0005_piece11 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 11=true := by decide +kernel
private theorem w5852_0005 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 5=true :=
  (join_windows (step := 48) (j := 5) w5852_0005_piece10 w5852_0005_piece11)

private theorem w5852_0006_piece12 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 12=true := by decide +kernel
private theorem w5852_0006_piece13 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 13=true := by decide +kernel
private theorem w5852_0006 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 6=true :=
  (join_windows (step := 48) (j := 6) w5852_0006_piece12 w5852_0006_piece13)

private theorem w5852_0007_piece14 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 14=true := by decide +kernel
private theorem w5852_0007_piece15 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 48 15=true := by decide +kernel
private theorem w5852_0007 : Machine.window 9 0 Numbers.base5852 PriceData.ledger5852 96 7=true :=
  (join_windows (step := 48) (j := 7) w5852_0007_piece14 w5852_0007_piece15)

theorem batch5852_0000 : Machine.batch 9 0 Numbers.base5852 PriceData.ledger5852 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5852_0000) w5852_0001) w5852_0002) w5852_0003) w5852_0004) w5852_0005) w5852_0006) w5852_0007)

private theorem w5975_0000_piece0 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 0=true := by decide +kernel
private theorem w5975_0000_piece1 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 1=true := by decide +kernel
private theorem w5975_0000 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 0=true :=
  (join_windows (step := 48) (j := 0) w5975_0000_piece0 w5975_0000_piece1)

private theorem w5975_0001_piece2 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 2=true := by decide +kernel
private theorem w5975_0001_piece3 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 3=true := by decide +kernel
private theorem w5975_0001 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 1=true :=
  (join_windows (step := 48) (j := 1) w5975_0001_piece2 w5975_0001_piece3)

private theorem w5975_0002_piece4 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 4=true := by decide +kernel
private theorem w5975_0002_piece5 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 5=true := by decide +kernel
private theorem w5975_0002 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 2=true :=
  (join_windows (step := 48) (j := 2) w5975_0002_piece4 w5975_0002_piece5)

private theorem w5975_0003_piece6 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 6=true := by decide +kernel
private theorem w5975_0003_piece7 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 7=true := by decide +kernel
private theorem w5975_0003 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 3=true :=
  (join_windows (step := 48) (j := 3) w5975_0003_piece6 w5975_0003_piece7)

private theorem w5975_0004_piece8 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 8=true := by decide +kernel
private theorem w5975_0004_piece9 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 9=true := by decide +kernel
private theorem w5975_0004 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 4=true :=
  (join_windows (step := 48) (j := 4) w5975_0004_piece8 w5975_0004_piece9)

private theorem w5975_0005_piece10 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 10=true := by decide +kernel
private theorem w5975_0005_piece11 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 11=true := by decide +kernel
private theorem w5975_0005 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 5=true :=
  (join_windows (step := 48) (j := 5) w5975_0005_piece10 w5975_0005_piece11)

private theorem w5975_0006_piece12 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 12=true := by decide +kernel
private theorem w5975_0006_piece13 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 13=true := by decide +kernel
private theorem w5975_0006 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 6=true :=
  (join_windows (step := 48) (j := 6) w5975_0006_piece12 w5975_0006_piece13)

private theorem w5975_0007_piece14 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 14=true := by decide +kernel
private theorem w5975_0007_piece15 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 48 15=true := by decide +kernel
private theorem w5975_0007 : Machine.window 9 0 Numbers.base5975 PriceData.ledger5975 96 7=true :=
  (join_windows (step := 48) (j := 7) w5975_0007_piece14 w5975_0007_piece15)

theorem batch5975_0000 : Machine.batch 9 0 Numbers.base5975 PriceData.ledger5975 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5975_0000) w5975_0001) w5975_0002) w5975_0003) w5975_0004) w5975_0005) w5975_0006) w5975_0007)

private theorem w6183_0000_piece0 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 0=true := by decide +kernel
private theorem w6183_0000_piece1 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 1=true := by decide +kernel
private theorem w6183_0000 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 0=true :=
  (join_windows (step := 48) (j := 0) w6183_0000_piece0 w6183_0000_piece1)

private theorem w6183_0001_piece2 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 2=true := by decide +kernel
private theorem w6183_0001_piece3 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 3=true := by decide +kernel
private theorem w6183_0001 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 1=true :=
  (join_windows (step := 48) (j := 1) w6183_0001_piece2 w6183_0001_piece3)

private theorem w6183_0002_piece4 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 4=true := by decide +kernel
private theorem w6183_0002_piece5 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 5=true := by decide +kernel
private theorem w6183_0002 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 2=true :=
  (join_windows (step := 48) (j := 2) w6183_0002_piece4 w6183_0002_piece5)

private theorem w6183_0003_piece6 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 6=true := by decide +kernel
private theorem w6183_0003_piece7 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 7=true := by decide +kernel
private theorem w6183_0003 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 3=true :=
  (join_windows (step := 48) (j := 3) w6183_0003_piece6 w6183_0003_piece7)

private theorem w6183_0004_piece8 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 8=true := by decide +kernel
private theorem w6183_0004_piece9 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 9=true := by decide +kernel
private theorem w6183_0004 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 4=true :=
  (join_windows (step := 48) (j := 4) w6183_0004_piece8 w6183_0004_piece9)

private theorem w6183_0005_piece10 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 10=true := by decide +kernel
private theorem w6183_0005_piece11 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 11=true := by decide +kernel
private theorem w6183_0005 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 5=true :=
  (join_windows (step := 48) (j := 5) w6183_0005_piece10 w6183_0005_piece11)

private theorem w6183_0006_piece12 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 12=true := by decide +kernel
private theorem w6183_0006_piece13 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 13=true := by decide +kernel
private theorem w6183_0006 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 6=true :=
  (join_windows (step := 48) (j := 6) w6183_0006_piece12 w6183_0006_piece13)

private theorem w6183_0007_piece14 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 14=true := by decide +kernel
private theorem w6183_0007_piece15 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 48 15=true := by decide +kernel
private theorem w6183_0007 : Machine.window 9 0 Numbers.base6183 PriceData.ledger6183 96 7=true :=
  (join_windows (step := 48) (j := 7) w6183_0007_piece14 w6183_0007_piece15)

theorem batch6183_0000 : Machine.batch 9 0 Numbers.base6183 PriceData.ledger6183 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6183_0000) w6183_0001) w6183_0002) w6183_0003) w6183_0004) w6183_0005) w6183_0006) w6183_0007)

private theorem w5836_0000_piece0 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 0=true := by decide +kernel
private theorem w5836_0000_piece1 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 1=true := by decide +kernel
private theorem w5836_0000 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 0=true :=
  (join_windows (step := 48) (j := 0) w5836_0000_piece0 w5836_0000_piece1)

private theorem w5836_0001_piece2 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 2=true := by decide +kernel
private theorem w5836_0001_piece3 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 3=true := by decide +kernel
private theorem w5836_0001 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 1=true :=
  (join_windows (step := 48) (j := 1) w5836_0001_piece2 w5836_0001_piece3)

private theorem w5836_0002_piece4 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 4=true := by decide +kernel
private theorem w5836_0002_piece5 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 5=true := by decide +kernel
private theorem w5836_0002 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 2=true :=
  (join_windows (step := 48) (j := 2) w5836_0002_piece4 w5836_0002_piece5)

private theorem w5836_0003_piece6 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 6=true := by decide +kernel
private theorem w5836_0003_piece7 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 7=true := by decide +kernel
private theorem w5836_0003 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 3=true :=
  (join_windows (step := 48) (j := 3) w5836_0003_piece6 w5836_0003_piece7)

private theorem w5836_0004_piece8 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 8=true := by decide +kernel
private theorem w5836_0004_piece9 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 9=true := by decide +kernel
private theorem w5836_0004 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 4=true :=
  (join_windows (step := 48) (j := 4) w5836_0004_piece8 w5836_0004_piece9)

private theorem w5836_0005_piece10 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 10=true := by decide +kernel
private theorem w5836_0005_piece11 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 11=true := by decide +kernel
private theorem w5836_0005 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 5=true :=
  (join_windows (step := 48) (j := 5) w5836_0005_piece10 w5836_0005_piece11)

private theorem w5836_0006_piece12 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 12=true := by decide +kernel
private theorem w5836_0006_piece13 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 13=true := by decide +kernel
private theorem w5836_0006 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 6=true :=
  (join_windows (step := 48) (j := 6) w5836_0006_piece12 w5836_0006_piece13)

private theorem w5836_0007_piece14 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 14=true := by decide +kernel
private theorem w5836_0007_piece15 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 48 15=true := by decide +kernel
private theorem w5836_0007 : Machine.window 9 0 Numbers.base5836 PriceData.ledger5836 96 7=true :=
  (join_windows (step := 48) (j := 7) w5836_0007_piece14 w5836_0007_piece15)

theorem batch5836_0000 : Machine.batch 9 0 Numbers.base5836 PriceData.ledger5836 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5836_0000) w5836_0001) w5836_0002) w5836_0003) w5836_0004) w5836_0005) w5836_0006) w5836_0007)

private theorem w5904_0000_piece0 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 0=true := by decide +kernel
private theorem w5904_0000_piece1 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 1=true := by decide +kernel
private theorem w5904_0000 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 0=true :=
  (join_windows (step := 48) (j := 0) w5904_0000_piece0 w5904_0000_piece1)

private theorem w5904_0001_piece2 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 2=true := by decide +kernel
private theorem w5904_0001_piece3 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 3=true := by decide +kernel
private theorem w5904_0001 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 1=true :=
  (join_windows (step := 48) (j := 1) w5904_0001_piece2 w5904_0001_piece3)

private theorem w5904_0002_piece4 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 4=true := by decide +kernel
private theorem w5904_0002_piece5 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 5=true := by decide +kernel
private theorem w5904_0002 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 2=true :=
  (join_windows (step := 48) (j := 2) w5904_0002_piece4 w5904_0002_piece5)

private theorem w5904_0003_piece6 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 6=true := by decide +kernel
private theorem w5904_0003_piece7 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 7=true := by decide +kernel
private theorem w5904_0003 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 3=true :=
  (join_windows (step := 48) (j := 3) w5904_0003_piece6 w5904_0003_piece7)

private theorem w5904_0004_piece8 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 8=true := by decide +kernel
private theorem w5904_0004_piece9 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 9=true := by decide +kernel
private theorem w5904_0004 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 4=true :=
  (join_windows (step := 48) (j := 4) w5904_0004_piece8 w5904_0004_piece9)

private theorem w5904_0005_piece10 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 10=true := by decide +kernel
private theorem w5904_0005_piece11 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 11=true := by decide +kernel
private theorem w5904_0005 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 5=true :=
  (join_windows (step := 48) (j := 5) w5904_0005_piece10 w5904_0005_piece11)

private theorem w5904_0006_piece12 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 12=true := by decide +kernel
private theorem w5904_0006_piece13 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 13=true := by decide +kernel
private theorem w5904_0006 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 6=true :=
  (join_windows (step := 48) (j := 6) w5904_0006_piece12 w5904_0006_piece13)

private theorem w5904_0007_piece14 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 14=true := by decide +kernel
private theorem w5904_0007_piece15 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 48 15=true := by decide +kernel
private theorem w5904_0007 : Machine.window 9 0 Numbers.base5904 PriceData.ledger5904 96 7=true :=
  (join_windows (step := 48) (j := 7) w5904_0007_piece14 w5904_0007_piece15)

theorem batch5904_0000 : Machine.batch 9 0 Numbers.base5904 PriceData.ledger5904 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5904_0000) w5904_0001) w5904_0002) w5904_0003) w5904_0004) w5904_0005) w5904_0006) w5904_0007)

private theorem w6019_0000_piece0 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 0=true := by decide +kernel
private theorem w6019_0000_piece1 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 1=true := by decide +kernel
private theorem w6019_0000 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 0=true :=
  (join_windows (step := 48) (j := 0) w6019_0000_piece0 w6019_0000_piece1)

private theorem w6019_0001_piece2 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 2=true := by decide +kernel
private theorem w6019_0001_piece3 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 3=true := by decide +kernel
private theorem w6019_0001 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 1=true :=
  (join_windows (step := 48) (j := 1) w6019_0001_piece2 w6019_0001_piece3)

private theorem w6019_0002_piece4 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 4=true := by decide +kernel
private theorem w6019_0002_piece5 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 5=true := by decide +kernel
private theorem w6019_0002 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 2=true :=
  (join_windows (step := 48) (j := 2) w6019_0002_piece4 w6019_0002_piece5)

private theorem w6019_0003_piece6 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 6=true := by decide +kernel
private theorem w6019_0003_piece7 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 7=true := by decide +kernel
private theorem w6019_0003 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 3=true :=
  (join_windows (step := 48) (j := 3) w6019_0003_piece6 w6019_0003_piece7)

private theorem w6019_0004_piece8 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 8=true := by decide +kernel
private theorem w6019_0004_piece9 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 9=true := by decide +kernel
private theorem w6019_0004 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 4=true :=
  (join_windows (step := 48) (j := 4) w6019_0004_piece8 w6019_0004_piece9)

private theorem w6019_0005_piece10 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 10=true := by decide +kernel
private theorem w6019_0005_piece11 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 11=true := by decide +kernel
private theorem w6019_0005 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 5=true :=
  (join_windows (step := 48) (j := 5) w6019_0005_piece10 w6019_0005_piece11)

private theorem w6019_0006_piece12 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 12=true := by decide +kernel
private theorem w6019_0006_piece13 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 13=true := by decide +kernel
private theorem w6019_0006 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 6=true :=
  (join_windows (step := 48) (j := 6) w6019_0006_piece12 w6019_0006_piece13)

private theorem w6019_0007_piece14 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 14=true := by decide +kernel
private theorem w6019_0007_piece15 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 48 15=true := by decide +kernel
private theorem w6019_0007 : Machine.window 9 0 Numbers.base6019 PriceData.ledger6019 96 7=true :=
  (join_windows (step := 48) (j := 7) w6019_0007_piece14 w6019_0007_piece15)

theorem batch6019_0000 : Machine.batch 9 0 Numbers.base6019 PriceData.ledger6019 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6019_0000) w6019_0001) w6019_0002) w6019_0003) w6019_0004) w6019_0005) w6019_0006) w6019_0007)

end Levine.BookPair.IntegerChecks
