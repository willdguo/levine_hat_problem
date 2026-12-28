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

private theorem w5838_0000_piece0 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 0=true := by decide +kernel
private theorem w5838_0000_piece1 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 1=true := by decide +kernel
private theorem w5838_0000 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 0=true :=
  (join_windows (step := 48) (j := 0) w5838_0000_piece0 w5838_0000_piece1)

private theorem w5838_0001_piece2 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 2=true := by decide +kernel
private theorem w5838_0001_piece3 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 3=true := by decide +kernel
private theorem w5838_0001 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 1=true :=
  (join_windows (step := 48) (j := 1) w5838_0001_piece2 w5838_0001_piece3)

private theorem w5838_0002_piece4 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 4=true := by decide +kernel
private theorem w5838_0002_piece5 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 5=true := by decide +kernel
private theorem w5838_0002 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 2=true :=
  (join_windows (step := 48) (j := 2) w5838_0002_piece4 w5838_0002_piece5)

private theorem w5838_0003_piece6 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 6=true := by decide +kernel
private theorem w5838_0003_piece7 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 7=true := by decide +kernel
private theorem w5838_0003 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 3=true :=
  (join_windows (step := 48) (j := 3) w5838_0003_piece6 w5838_0003_piece7)

private theorem w5838_0004_piece8 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 8=true := by decide +kernel
private theorem w5838_0004_piece9 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 9=true := by decide +kernel
private theorem w5838_0004 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 4=true :=
  (join_windows (step := 48) (j := 4) w5838_0004_piece8 w5838_0004_piece9)

private theorem w5838_0005_piece10 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 10=true := by decide +kernel
private theorem w5838_0005_piece11 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 11=true := by decide +kernel
private theorem w5838_0005 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 5=true :=
  (join_windows (step := 48) (j := 5) w5838_0005_piece10 w5838_0005_piece11)

private theorem w5838_0006_piece12 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 12=true := by decide +kernel
private theorem w5838_0006_piece13 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 13=true := by decide +kernel
private theorem w5838_0006 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 6=true :=
  (join_windows (step := 48) (j := 6) w5838_0006_piece12 w5838_0006_piece13)

private theorem w5838_0007_piece14 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 14=true := by decide +kernel
private theorem w5838_0007_piece15 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 15=true := by decide +kernel
private theorem w5838_0007 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 7=true :=
  (join_windows (step := 48) (j := 7) w5838_0007_piece14 w5838_0007_piece15)

private theorem w5838_0008_piece16 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 16=true := by decide +kernel
private theorem w5838_0008_piece17 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 17=true := by decide +kernel
private theorem w5838_0008 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 8=true :=
  (join_windows (step := 48) (j := 8) w5838_0008_piece16 w5838_0008_piece17)

private theorem w5838_0009_piece18 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 18=true := by decide +kernel
private theorem w5838_0009_piece19 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 48 19=true := by decide +kernel
private theorem w5838_0009 : Machine.window 9 0 Numbers.base5838 PriceData.ledger5838 96 9=true :=
  (join_windows (step := 48) (j := 9) w5838_0009_piece18 w5838_0009_piece19)

theorem batch5838_0000 : Machine.batch 9 0 Numbers.base5838 PriceData.ledger5838 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5838_0000) w5838_0001) w5838_0002) w5838_0003) w5838_0004) w5838_0005) w5838_0006) w5838_0007) w5838_0008) w5838_0009)

private theorem w5952_0000_piece0 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 0=true := by decide +kernel
private theorem w5952_0000_piece1 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 1=true := by decide +kernel
private theorem w5952_0000 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 0=true :=
  (join_windows (step := 48) (j := 0) w5952_0000_piece0 w5952_0000_piece1)

private theorem w5952_0001_piece2 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 2=true := by decide +kernel
private theorem w5952_0001_piece3 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 3=true := by decide +kernel
private theorem w5952_0001 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 1=true :=
  (join_windows (step := 48) (j := 1) w5952_0001_piece2 w5952_0001_piece3)

private theorem w5952_0002_piece4 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 4=true := by decide +kernel
private theorem w5952_0002_piece5 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 5=true := by decide +kernel
private theorem w5952_0002 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 2=true :=
  (join_windows (step := 48) (j := 2) w5952_0002_piece4 w5952_0002_piece5)

private theorem w5952_0003_piece6 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 6=true := by decide +kernel
private theorem w5952_0003_piece7 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 7=true := by decide +kernel
private theorem w5952_0003 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 3=true :=
  (join_windows (step := 48) (j := 3) w5952_0003_piece6 w5952_0003_piece7)

private theorem w5952_0004_piece8 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 8=true := by decide +kernel
private theorem w5952_0004_piece9 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 9=true := by decide +kernel
private theorem w5952_0004 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 4=true :=
  (join_windows (step := 48) (j := 4) w5952_0004_piece8 w5952_0004_piece9)

private theorem w5952_0005_piece10 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 10=true := by decide +kernel
private theorem w5952_0005_piece11 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 11=true := by decide +kernel
private theorem w5952_0005 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 5=true :=
  (join_windows (step := 48) (j := 5) w5952_0005_piece10 w5952_0005_piece11)

private theorem w5952_0006_piece12 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 12=true := by decide +kernel
private theorem w5952_0006_piece13 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 13=true := by decide +kernel
private theorem w5952_0006 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 6=true :=
  (join_windows (step := 48) (j := 6) w5952_0006_piece12 w5952_0006_piece13)

private theorem w5952_0007_piece14 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 14=true := by decide +kernel
private theorem w5952_0007_piece15 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 15=true := by decide +kernel
private theorem w5952_0007 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 7=true :=
  (join_windows (step := 48) (j := 7) w5952_0007_piece14 w5952_0007_piece15)

private theorem w5952_0008_piece16 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 16=true := by decide +kernel
private theorem w5952_0008_piece17 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 17=true := by decide +kernel
private theorem w5952_0008 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 8=true :=
  (join_windows (step := 48) (j := 8) w5952_0008_piece16 w5952_0008_piece17)

private theorem w5952_0009_piece18 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 18=true := by decide +kernel
private theorem w5952_0009_piece19 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 48 19=true := by decide +kernel
private theorem w5952_0009 : Machine.window 9 0 Numbers.base5952 PriceData.ledger5952 96 9=true :=
  (join_windows (step := 48) (j := 9) w5952_0009_piece18 w5952_0009_piece19)

theorem batch5952_0000 : Machine.batch 9 0 Numbers.base5952 PriceData.ledger5952 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5952_0000) w5952_0001) w5952_0002) w5952_0003) w5952_0004) w5952_0005) w5952_0006) w5952_0007) w5952_0008) w5952_0009)

private theorem w6127_0000_piece0 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 0=true := by decide +kernel
private theorem w6127_0000_piece1 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 1=true := by decide +kernel
private theorem w6127_0000 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 0=true :=
  (join_windows (step := 48) (j := 0) w6127_0000_piece0 w6127_0000_piece1)

private theorem w6127_0001_piece2 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 2=true := by decide +kernel
private theorem w6127_0001_piece3 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 3=true := by decide +kernel
private theorem w6127_0001 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 1=true :=
  (join_windows (step := 48) (j := 1) w6127_0001_piece2 w6127_0001_piece3)

private theorem w6127_0002_piece4 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 4=true := by decide +kernel
private theorem w6127_0002_piece5 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 5=true := by decide +kernel
private theorem w6127_0002 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 2=true :=
  (join_windows (step := 48) (j := 2) w6127_0002_piece4 w6127_0002_piece5)

private theorem w6127_0003_piece6 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 6=true := by decide +kernel
private theorem w6127_0003_piece7 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 7=true := by decide +kernel
private theorem w6127_0003 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 3=true :=
  (join_windows (step := 48) (j := 3) w6127_0003_piece6 w6127_0003_piece7)

private theorem w6127_0004_piece8 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 8=true := by decide +kernel
private theorem w6127_0004_piece9 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 9=true := by decide +kernel
private theorem w6127_0004 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 4=true :=
  (join_windows (step := 48) (j := 4) w6127_0004_piece8 w6127_0004_piece9)

private theorem w6127_0005_piece10 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 10=true := by decide +kernel
private theorem w6127_0005_piece11 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 11=true := by decide +kernel
private theorem w6127_0005 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 5=true :=
  (join_windows (step := 48) (j := 5) w6127_0005_piece10 w6127_0005_piece11)

private theorem w6127_0006_piece12 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 12=true := by decide +kernel
private theorem w6127_0006_piece13 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 13=true := by decide +kernel
private theorem w6127_0006 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 6=true :=
  (join_windows (step := 48) (j := 6) w6127_0006_piece12 w6127_0006_piece13)

private theorem w6127_0007_piece14 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 14=true := by decide +kernel
private theorem w6127_0007_piece15 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 15=true := by decide +kernel
private theorem w6127_0007 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 7=true :=
  (join_windows (step := 48) (j := 7) w6127_0007_piece14 w6127_0007_piece15)

private theorem w6127_0008_piece16 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 16=true := by decide +kernel
private theorem w6127_0008_piece17 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 17=true := by decide +kernel
private theorem w6127_0008 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 8=true :=
  (join_windows (step := 48) (j := 8) w6127_0008_piece16 w6127_0008_piece17)

private theorem w6127_0009_piece18 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 18=true := by decide +kernel
private theorem w6127_0009_piece19 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 19=true := by decide +kernel
private theorem w6127_0009 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 9=true :=
  (join_windows (step := 48) (j := 9) w6127_0009_piece18 w6127_0009_piece19)

private theorem w6127_0010_piece20 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 20=true := by decide +kernel
private theorem w6127_0010_piece21 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 21=true := by decide +kernel
private theorem w6127_0010 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 10=true :=
  (join_windows (step := 48) (j := 10) w6127_0010_piece20 w6127_0010_piece21)

private theorem w6127_0011_piece22 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 22=true := by decide +kernel
private theorem w6127_0011_piece23 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 48 23=true := by decide +kernel
private theorem w6127_0011 : Machine.window 10 0 Numbers.base6127 PriceData.ledger6127 96 11=true :=
  (join_windows (step := 48) (j := 11) w6127_0011_piece22 w6127_0011_piece23)

theorem batch6127_0000 : Machine.batch 10 0 Numbers.base6127 PriceData.ledger6127 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6127_0000) w6127_0001) w6127_0002) w6127_0003) w6127_0004) w6127_0005) w6127_0006) w6127_0007) w6127_0008) w6127_0009) w6127_0010) w6127_0011)

private theorem w6113_0000_piece0 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 0=true := by decide +kernel
private theorem w6113_0000_piece1 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 1=true := by decide +kernel
private theorem w6113_0000 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 0=true :=
  (join_windows (step := 48) (j := 0) w6113_0000_piece0 w6113_0000_piece1)

private theorem w6113_0001_piece2 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 2=true := by decide +kernel
private theorem w6113_0001_piece3 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 3=true := by decide +kernel
private theorem w6113_0001 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 1=true :=
  (join_windows (step := 48) (j := 1) w6113_0001_piece2 w6113_0001_piece3)

private theorem w6113_0002_piece4 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 4=true := by decide +kernel
private theorem w6113_0002_piece5 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 5=true := by decide +kernel
private theorem w6113_0002 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 2=true :=
  (join_windows (step := 48) (j := 2) w6113_0002_piece4 w6113_0002_piece5)

private theorem w6113_0003_piece6 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 6=true := by decide +kernel
private theorem w6113_0003_piece7 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 7=true := by decide +kernel
private theorem w6113_0003 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 3=true :=
  (join_windows (step := 48) (j := 3) w6113_0003_piece6 w6113_0003_piece7)

private theorem w6113_0004_piece8 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 8=true := by decide +kernel
private theorem w6113_0004_piece9 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 9=true := by decide +kernel
private theorem w6113_0004 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 4=true :=
  (join_windows (step := 48) (j := 4) w6113_0004_piece8 w6113_0004_piece9)

private theorem w6113_0005_piece10 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 10=true := by decide +kernel
private theorem w6113_0005_piece11 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 11=true := by decide +kernel
private theorem w6113_0005 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 5=true :=
  (join_windows (step := 48) (j := 5) w6113_0005_piece10 w6113_0005_piece11)

private theorem w6113_0006_piece12 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 12=true := by decide +kernel
private theorem w6113_0006_piece13 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 13=true := by decide +kernel
private theorem w6113_0006 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 6=true :=
  (join_windows (step := 48) (j := 6) w6113_0006_piece12 w6113_0006_piece13)

private theorem w6113_0007_piece14 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 14=true := by decide +kernel
private theorem w6113_0007_piece15 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 15=true := by decide +kernel
private theorem w6113_0007 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 7=true :=
  (join_windows (step := 48) (j := 7) w6113_0007_piece14 w6113_0007_piece15)

private theorem w6113_0008_piece16 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 16=true := by decide +kernel
private theorem w6113_0008_piece17 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 17=true := by decide +kernel
private theorem w6113_0008 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 8=true :=
  (join_windows (step := 48) (j := 8) w6113_0008_piece16 w6113_0008_piece17)

private theorem w6113_0009_piece18 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 18=true := by decide +kernel
private theorem w6113_0009_piece19 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 19=true := by decide +kernel
private theorem w6113_0009 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 9=true :=
  (join_windows (step := 48) (j := 9) w6113_0009_piece18 w6113_0009_piece19)

private theorem w6113_0010_piece20 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 20=true := by decide +kernel
private theorem w6113_0010_piece21 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 21=true := by decide +kernel
private theorem w6113_0010 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 10=true :=
  (join_windows (step := 48) (j := 10) w6113_0010_piece20 w6113_0010_piece21)

private theorem w6113_0011_piece22 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 22=true := by decide +kernel
private theorem w6113_0011_piece23 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 48 23=true := by decide +kernel
private theorem w6113_0011 : Machine.window 10 0 Numbers.base6113 PriceData.ledger6113 96 11=true :=
  (join_windows (step := 48) (j := 11) w6113_0011_piece22 w6113_0011_piece23)

theorem batch6113_0000 : Machine.batch 10 0 Numbers.base6113 PriceData.ledger6113 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6113_0000) w6113_0001) w6113_0002) w6113_0003) w6113_0004) w6113_0005) w6113_0006) w6113_0007) w6113_0008) w6113_0009) w6113_0010) w6113_0011)

private theorem w6112_0000_piece0 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 0=true := by decide +kernel
private theorem w6112_0000_piece1 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 1=true := by decide +kernel
private theorem w6112_0000 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 0=true :=
  (join_windows (step := 48) (j := 0) w6112_0000_piece0 w6112_0000_piece1)

private theorem w6112_0001_piece2 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 2=true := by decide +kernel
private theorem w6112_0001_piece3 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 3=true := by decide +kernel
private theorem w6112_0001 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 1=true :=
  (join_windows (step := 48) (j := 1) w6112_0001_piece2 w6112_0001_piece3)

private theorem w6112_0002_piece4 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 4=true := by decide +kernel
private theorem w6112_0002_piece5 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 5=true := by decide +kernel
private theorem w6112_0002 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 2=true :=
  (join_windows (step := 48) (j := 2) w6112_0002_piece4 w6112_0002_piece5)

private theorem w6112_0003_piece6 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 6=true := by decide +kernel
private theorem w6112_0003_piece7 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 7=true := by decide +kernel
private theorem w6112_0003 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 3=true :=
  (join_windows (step := 48) (j := 3) w6112_0003_piece6 w6112_0003_piece7)

private theorem w6112_0004_piece8 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 8=true := by decide +kernel
private theorem w6112_0004_piece9 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 9=true := by decide +kernel
private theorem w6112_0004 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 4=true :=
  (join_windows (step := 48) (j := 4) w6112_0004_piece8 w6112_0004_piece9)

private theorem w6112_0005_piece10 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 10=true := by decide +kernel
private theorem w6112_0005_piece11 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 11=true := by decide +kernel
private theorem w6112_0005 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 5=true :=
  (join_windows (step := 48) (j := 5) w6112_0005_piece10 w6112_0005_piece11)

private theorem w6112_0006_piece12 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 12=true := by decide +kernel
private theorem w6112_0006_piece13 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 13=true := by decide +kernel
private theorem w6112_0006 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 6=true :=
  (join_windows (step := 48) (j := 6) w6112_0006_piece12 w6112_0006_piece13)

private theorem w6112_0007_piece14 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 14=true := by decide +kernel
private theorem w6112_0007_piece15 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 15=true := by decide +kernel
private theorem w6112_0007 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 7=true :=
  (join_windows (step := 48) (j := 7) w6112_0007_piece14 w6112_0007_piece15)

private theorem w6112_0008_piece16 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 16=true := by decide +kernel
private theorem w6112_0008_piece17 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 17=true := by decide +kernel
private theorem w6112_0008 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 8=true :=
  (join_windows (step := 48) (j := 8) w6112_0008_piece16 w6112_0008_piece17)

private theorem w6112_0009_piece18 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 18=true := by decide +kernel
private theorem w6112_0009_piece19 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 19=true := by decide +kernel
private theorem w6112_0009 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 9=true :=
  (join_windows (step := 48) (j := 9) w6112_0009_piece18 w6112_0009_piece19)

private theorem w6112_0010_piece20 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 20=true := by decide +kernel
private theorem w6112_0010_piece21 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 21=true := by decide +kernel
private theorem w6112_0010 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 10=true :=
  (join_windows (step := 48) (j := 10) w6112_0010_piece20 w6112_0010_piece21)

private theorem w6112_0011_piece22 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 22=true := by decide +kernel
private theorem w6112_0011_piece23 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 23=true := by decide +kernel
private theorem w6112_0011 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 11=true :=
  (join_windows (step := 48) (j := 11) w6112_0011_piece22 w6112_0011_piece23)

private theorem w6112_0012_piece24 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 24=true := by decide +kernel
private theorem w6112_0012_piece25 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 25=true := by decide +kernel
private theorem w6112_0012 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 12=true :=
  (join_windows (step := 48) (j := 12) w6112_0012_piece24 w6112_0012_piece25)

private theorem w6112_0013_piece26 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 26=true := by decide +kernel
private theorem w6112_0013_piece27 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 27=true := by decide +kernel
private theorem w6112_0013 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 13=true :=
  (join_windows (step := 48) (j := 13) w6112_0013_piece26 w6112_0013_piece27)

private theorem w6112_0014_piece28 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 28=true := by decide +kernel
private theorem w6112_0014_piece29 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 29=true := by decide +kernel
private theorem w6112_0014 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 14=true :=
  (join_windows (step := 48) (j := 14) w6112_0014_piece28 w6112_0014_piece29)

private theorem w6112_0015_piece30 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 30=true := by decide +kernel
private theorem w6112_0015_piece31 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 48 31=true := by decide +kernel
private theorem w6112_0015 : Machine.window 9 0 Numbers.base6112 PriceData.ledger6112 96 15=true :=
  (join_windows (step := 48) (j := 15) w6112_0015_piece30 w6112_0015_piece31)

theorem batch6112_0000 : Machine.batch 9 0 Numbers.base6112 PriceData.ledger6112 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6112_0000) w6112_0001) w6112_0002) w6112_0003) w6112_0004) w6112_0005) w6112_0006) w6112_0007) w6112_0008) w6112_0009) w6112_0010) w6112_0011) w6112_0012) w6112_0013) w6112_0014) w6112_0015)

end Levine.BookPair.IntegerChecks
