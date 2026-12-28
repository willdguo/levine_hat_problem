import Levine.BookPairNumbers.Part060
import Levine.BookPairPriceData.Part060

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

private theorem w5260_0000_piece0 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 0=true := by decide +kernel
private theorem w5260_0000_piece1 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 1=true := by decide +kernel
private theorem w5260_0000 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 0=true :=
  (join_windows (step := 48) (j := 0) w5260_0000_piece0 w5260_0000_piece1)

private theorem w5260_0001_piece2 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 2=true := by decide +kernel
private theorem w5260_0001_piece3 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 3=true := by decide +kernel
private theorem w5260_0001 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 1=true :=
  (join_windows (step := 48) (j := 1) w5260_0001_piece2 w5260_0001_piece3)

private theorem w5260_0002_piece4 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 4=true := by decide +kernel
private theorem w5260_0002_piece5 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 5=true := by decide +kernel
private theorem w5260_0002 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 2=true :=
  (join_windows (step := 48) (j := 2) w5260_0002_piece4 w5260_0002_piece5)

private theorem w5260_0003_piece6 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 6=true := by decide +kernel
private theorem w5260_0003_piece7 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 7=true := by decide +kernel
private theorem w5260_0003 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 3=true :=
  (join_windows (step := 48) (j := 3) w5260_0003_piece6 w5260_0003_piece7)

private theorem w5260_0004_piece8 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 8=true := by decide +kernel
private theorem w5260_0004_piece9 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 9=true := by decide +kernel
private theorem w5260_0004 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 4=true :=
  (join_windows (step := 48) (j := 4) w5260_0004_piece8 w5260_0004_piece9)

private theorem w5260_0005_piece10 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 10=true := by decide +kernel
private theorem w5260_0005_piece11 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 11=true := by decide +kernel
private theorem w5260_0005 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 5=true :=
  (join_windows (step := 48) (j := 5) w5260_0005_piece10 w5260_0005_piece11)

private theorem w5260_0006_piece12 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 12=true := by decide +kernel
private theorem w5260_0006_piece13 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 13=true := by decide +kernel
private theorem w5260_0006 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 6=true :=
  (join_windows (step := 48) (j := 6) w5260_0006_piece12 w5260_0006_piece13)

private theorem w5260_0007_piece14 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 14=true := by decide +kernel
private theorem w5260_0007_piece15 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 48 15=true := by decide +kernel
private theorem w5260_0007 : Machine.window 9 0 Numbers.base5260 PriceData.ledger5260 96 7=true :=
  (join_windows (step := 48) (j := 7) w5260_0007_piece14 w5260_0007_piece15)

theorem batch5260_0000 : Machine.batch 9 0 Numbers.base5260 PriceData.ledger5260 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5260_0000) w5260_0001) w5260_0002) w5260_0003) w5260_0004) w5260_0005) w5260_0006) w5260_0007)

private theorem w4881_0000_piece0 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 0=true := by decide +kernel
private theorem w4881_0000_piece1 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 1=true := by decide +kernel
private theorem w4881_0000 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 0=true :=
  (join_windows (step := 48) (j := 0) w4881_0000_piece0 w4881_0000_piece1)

private theorem w4881_0001_piece2 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 2=true := by decide +kernel
private theorem w4881_0001_piece3 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 3=true := by decide +kernel
private theorem w4881_0001 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 1=true :=
  (join_windows (step := 48) (j := 1) w4881_0001_piece2 w4881_0001_piece3)

private theorem w4881_0002_piece4 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 4=true := by decide +kernel
private theorem w4881_0002_piece5 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 5=true := by decide +kernel
private theorem w4881_0002 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 2=true :=
  (join_windows (step := 48) (j := 2) w4881_0002_piece4 w4881_0002_piece5)

private theorem w4881_0003_piece6 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 6=true := by decide +kernel
private theorem w4881_0003_piece7 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 7=true := by decide +kernel
private theorem w4881_0003 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 3=true :=
  (join_windows (step := 48) (j := 3) w4881_0003_piece6 w4881_0003_piece7)

private theorem w4881_0004_piece8 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 8=true := by decide +kernel
private theorem w4881_0004_piece9 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 9=true := by decide +kernel
private theorem w4881_0004 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 4=true :=
  (join_windows (step := 48) (j := 4) w4881_0004_piece8 w4881_0004_piece9)

private theorem w4881_0005_piece10 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 10=true := by decide +kernel
private theorem w4881_0005_piece11 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 11=true := by decide +kernel
private theorem w4881_0005 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 5=true :=
  (join_windows (step := 48) (j := 5) w4881_0005_piece10 w4881_0005_piece11)

private theorem w4881_0006_piece12 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 12=true := by decide +kernel
private theorem w4881_0006_piece13 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 13=true := by decide +kernel
private theorem w4881_0006 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 6=true :=
  (join_windows (step := 48) (j := 6) w4881_0006_piece12 w4881_0006_piece13)

private theorem w4881_0007_piece14 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 14=true := by decide +kernel
private theorem w4881_0007_piece15 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 48 15=true := by decide +kernel
private theorem w4881_0007 : Machine.window 9 0 Numbers.base4881 PriceData.ledger4881 96 7=true :=
  (join_windows (step := 48) (j := 7) w4881_0007_piece14 w4881_0007_piece15)

theorem batch4881_0000 : Machine.batch 9 0 Numbers.base4881 PriceData.ledger4881 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4881_0000) w4881_0001) w4881_0002) w4881_0003) w4881_0004) w4881_0005) w4881_0006) w4881_0007)

private theorem w4888_0000_piece0 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 0=true := by decide +kernel
private theorem w4888_0000_piece1 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 1=true := by decide +kernel
private theorem w4888_0000 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 0=true :=
  (join_windows (step := 48) (j := 0) w4888_0000_piece0 w4888_0000_piece1)

private theorem w4888_0001_piece2 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 2=true := by decide +kernel
private theorem w4888_0001_piece3 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 3=true := by decide +kernel
private theorem w4888_0001 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 1=true :=
  (join_windows (step := 48) (j := 1) w4888_0001_piece2 w4888_0001_piece3)

private theorem w4888_0002_piece4 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 4=true := by decide +kernel
private theorem w4888_0002_piece5 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 5=true := by decide +kernel
private theorem w4888_0002 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 2=true :=
  (join_windows (step := 48) (j := 2) w4888_0002_piece4 w4888_0002_piece5)

private theorem w4888_0003_piece6 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 6=true := by decide +kernel
private theorem w4888_0003_piece7 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 7=true := by decide +kernel
private theorem w4888_0003 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 3=true :=
  (join_windows (step := 48) (j := 3) w4888_0003_piece6 w4888_0003_piece7)

private theorem w4888_0004_piece8 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 8=true := by decide +kernel
private theorem w4888_0004_piece9 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 9=true := by decide +kernel
private theorem w4888_0004 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 4=true :=
  (join_windows (step := 48) (j := 4) w4888_0004_piece8 w4888_0004_piece9)

private theorem w4888_0005_piece10 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 10=true := by decide +kernel
private theorem w4888_0005_piece11 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 11=true := by decide +kernel
private theorem w4888_0005 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 5=true :=
  (join_windows (step := 48) (j := 5) w4888_0005_piece10 w4888_0005_piece11)

private theorem w4888_0006_piece12 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 12=true := by decide +kernel
private theorem w4888_0006_piece13 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 13=true := by decide +kernel
private theorem w4888_0006 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 6=true :=
  (join_windows (step := 48) (j := 6) w4888_0006_piece12 w4888_0006_piece13)

private theorem w4888_0007_piece14 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 14=true := by decide +kernel
private theorem w4888_0007_piece15 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 48 15=true := by decide +kernel
private theorem w4888_0007 : Machine.window 9 0 Numbers.base4888 PriceData.ledger4888 96 7=true :=
  (join_windows (step := 48) (j := 7) w4888_0007_piece14 w4888_0007_piece15)

theorem batch4888_0000 : Machine.batch 9 0 Numbers.base4888 PriceData.ledger4888 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4888_0000) w4888_0001) w4888_0002) w4888_0003) w4888_0004) w4888_0005) w4888_0006) w4888_0007)

private theorem w5039_0000_piece0 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 0=true := by decide +kernel
private theorem w5039_0000_piece1 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 1=true := by decide +kernel
private theorem w5039_0000 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 0=true :=
  (join_windows (step := 48) (j := 0) w5039_0000_piece0 w5039_0000_piece1)

private theorem w5039_0001_piece2 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 2=true := by decide +kernel
private theorem w5039_0001_piece3 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 3=true := by decide +kernel
private theorem w5039_0001 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 1=true :=
  (join_windows (step := 48) (j := 1) w5039_0001_piece2 w5039_0001_piece3)

private theorem w5039_0002_piece4 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 4=true := by decide +kernel
private theorem w5039_0002_piece5 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 5=true := by decide +kernel
private theorem w5039_0002 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 2=true :=
  (join_windows (step := 48) (j := 2) w5039_0002_piece4 w5039_0002_piece5)

private theorem w5039_0003_piece6 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 6=true := by decide +kernel
private theorem w5039_0003_piece7 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 7=true := by decide +kernel
private theorem w5039_0003 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 3=true :=
  (join_windows (step := 48) (j := 3) w5039_0003_piece6 w5039_0003_piece7)

private theorem w5039_0004_piece8 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 8=true := by decide +kernel
private theorem w5039_0004_piece9 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 9=true := by decide +kernel
private theorem w5039_0004 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 4=true :=
  (join_windows (step := 48) (j := 4) w5039_0004_piece8 w5039_0004_piece9)

private theorem w5039_0005_piece10 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 10=true := by decide +kernel
private theorem w5039_0005_piece11 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 11=true := by decide +kernel
private theorem w5039_0005 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 5=true :=
  (join_windows (step := 48) (j := 5) w5039_0005_piece10 w5039_0005_piece11)

private theorem w5039_0006_piece12 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 12=true := by decide +kernel
private theorem w5039_0006_piece13 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 13=true := by decide +kernel
private theorem w5039_0006 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 6=true :=
  (join_windows (step := 48) (j := 6) w5039_0006_piece12 w5039_0006_piece13)

private theorem w5039_0007_piece14 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 14=true := by decide +kernel
private theorem w5039_0007_piece15 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 48 15=true := by decide +kernel
private theorem w5039_0007 : Machine.window 9 0 Numbers.base5039 PriceData.ledger5039 96 7=true :=
  (join_windows (step := 48) (j := 7) w5039_0007_piece14 w5039_0007_piece15)

theorem batch5039_0000 : Machine.batch 9 0 Numbers.base5039 PriceData.ledger5039 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5039_0000) w5039_0001) w5039_0002) w5039_0003) w5039_0004) w5039_0005) w5039_0006) w5039_0007)

private theorem w5256_0000_piece0 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 0=true := by decide +kernel
private theorem w5256_0000_piece1 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 1=true := by decide +kernel
private theorem w5256_0000 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 0=true :=
  (join_windows (step := 48) (j := 0) w5256_0000_piece0 w5256_0000_piece1)

private theorem w5256_0001_piece2 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 2=true := by decide +kernel
private theorem w5256_0001_piece3 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 3=true := by decide +kernel
private theorem w5256_0001 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 1=true :=
  (join_windows (step := 48) (j := 1) w5256_0001_piece2 w5256_0001_piece3)

private theorem w5256_0002_piece4 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 4=true := by decide +kernel
private theorem w5256_0002_piece5 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 5=true := by decide +kernel
private theorem w5256_0002 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 2=true :=
  (join_windows (step := 48) (j := 2) w5256_0002_piece4 w5256_0002_piece5)

private theorem w5256_0003_piece6 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 6=true := by decide +kernel
private theorem w5256_0003_piece7 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 7=true := by decide +kernel
private theorem w5256_0003 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 3=true :=
  (join_windows (step := 48) (j := 3) w5256_0003_piece6 w5256_0003_piece7)

private theorem w5256_0004_piece8 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 8=true := by decide +kernel
private theorem w5256_0004_piece9 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 9=true := by decide +kernel
private theorem w5256_0004 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 4=true :=
  (join_windows (step := 48) (j := 4) w5256_0004_piece8 w5256_0004_piece9)

private theorem w5256_0005_piece10 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 10=true := by decide +kernel
private theorem w5256_0005_piece11 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 11=true := by decide +kernel
private theorem w5256_0005 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 5=true :=
  (join_windows (step := 48) (j := 5) w5256_0005_piece10 w5256_0005_piece11)

private theorem w5256_0006_piece12 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 12=true := by decide +kernel
private theorem w5256_0006_piece13 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 13=true := by decide +kernel
private theorem w5256_0006 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 6=true :=
  (join_windows (step := 48) (j := 6) w5256_0006_piece12 w5256_0006_piece13)

private theorem w5256_0007_piece14 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 14=true := by decide +kernel
private theorem w5256_0007_piece15 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 48 15=true := by decide +kernel
private theorem w5256_0007 : Machine.window 9 0 Numbers.base5256 PriceData.ledger5256 96 7=true :=
  (join_windows (step := 48) (j := 7) w5256_0007_piece14 w5256_0007_piece15)

theorem batch5256_0000 : Machine.batch 9 0 Numbers.base5256 PriceData.ledger5256 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5256_0000) w5256_0001) w5256_0002) w5256_0003) w5256_0004) w5256_0005) w5256_0006) w5256_0007)

private theorem w5258_0000_piece0 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 0=true := by decide +kernel
private theorem w5258_0000_piece1 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 1=true := by decide +kernel
private theorem w5258_0000 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 0=true :=
  (join_windows (step := 48) (j := 0) w5258_0000_piece0 w5258_0000_piece1)

private theorem w5258_0001_piece2 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 2=true := by decide +kernel
private theorem w5258_0001_piece3 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 3=true := by decide +kernel
private theorem w5258_0001 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 1=true :=
  (join_windows (step := 48) (j := 1) w5258_0001_piece2 w5258_0001_piece3)

private theorem w5258_0002_piece4 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 4=true := by decide +kernel
private theorem w5258_0002_piece5 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 5=true := by decide +kernel
private theorem w5258_0002 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 2=true :=
  (join_windows (step := 48) (j := 2) w5258_0002_piece4 w5258_0002_piece5)

private theorem w5258_0003_piece6 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 6=true := by decide +kernel
private theorem w5258_0003_piece7 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 7=true := by decide +kernel
private theorem w5258_0003 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 3=true :=
  (join_windows (step := 48) (j := 3) w5258_0003_piece6 w5258_0003_piece7)

private theorem w5258_0004_piece8 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 8=true := by decide +kernel
private theorem w5258_0004_piece9 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 9=true := by decide +kernel
private theorem w5258_0004 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 4=true :=
  (join_windows (step := 48) (j := 4) w5258_0004_piece8 w5258_0004_piece9)

private theorem w5258_0005_piece10 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 10=true := by decide +kernel
private theorem w5258_0005_piece11 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 11=true := by decide +kernel
private theorem w5258_0005 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 5=true :=
  (join_windows (step := 48) (j := 5) w5258_0005_piece10 w5258_0005_piece11)

private theorem w5258_0006_piece12 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 12=true := by decide +kernel
private theorem w5258_0006_piece13 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 13=true := by decide +kernel
private theorem w5258_0006 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 6=true :=
  (join_windows (step := 48) (j := 6) w5258_0006_piece12 w5258_0006_piece13)

private theorem w5258_0007_piece14 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 14=true := by decide +kernel
private theorem w5258_0007_piece15 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 48 15=true := by decide +kernel
private theorem w5258_0007 : Machine.window 9 0 Numbers.base5258 PriceData.ledger5258 96 7=true :=
  (join_windows (step := 48) (j := 7) w5258_0007_piece14 w5258_0007_piece15)

theorem batch5258_0000 : Machine.batch 9 0 Numbers.base5258 PriceData.ledger5258 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5258_0000) w5258_0001) w5258_0002) w5258_0003) w5258_0004) w5258_0005) w5258_0006) w5258_0007)

private theorem w4895_0000_piece0 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 0=true := by decide +kernel
private theorem w4895_0000_piece1 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 1=true := by decide +kernel
private theorem w4895_0000 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 0=true :=
  (join_windows (step := 48) (j := 0) w4895_0000_piece0 w4895_0000_piece1)

private theorem w4895_0001_piece2 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 2=true := by decide +kernel
private theorem w4895_0001_piece3 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 3=true := by decide +kernel
private theorem w4895_0001 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 1=true :=
  (join_windows (step := 48) (j := 1) w4895_0001_piece2 w4895_0001_piece3)

private theorem w4895_0002_piece4 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 4=true := by decide +kernel
private theorem w4895_0002_piece5 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 5=true := by decide +kernel
private theorem w4895_0002 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 2=true :=
  (join_windows (step := 48) (j := 2) w4895_0002_piece4 w4895_0002_piece5)

private theorem w4895_0003_piece6 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 6=true := by decide +kernel
private theorem w4895_0003_piece7 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 7=true := by decide +kernel
private theorem w4895_0003 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 3=true :=
  (join_windows (step := 48) (j := 3) w4895_0003_piece6 w4895_0003_piece7)

private theorem w4895_0004_piece8 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 8=true := by decide +kernel
private theorem w4895_0004_piece9 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 9=true := by decide +kernel
private theorem w4895_0004 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 4=true :=
  (join_windows (step := 48) (j := 4) w4895_0004_piece8 w4895_0004_piece9)

private theorem w4895_0005_piece10 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 10=true := by decide +kernel
private theorem w4895_0005_piece11 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 11=true := by decide +kernel
private theorem w4895_0005 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 5=true :=
  (join_windows (step := 48) (j := 5) w4895_0005_piece10 w4895_0005_piece11)

private theorem w4895_0006_piece12 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 12=true := by decide +kernel
private theorem w4895_0006_piece13 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 13=true := by decide +kernel
private theorem w4895_0006 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 6=true :=
  (join_windows (step := 48) (j := 6) w4895_0006_piece12 w4895_0006_piece13)

private theorem w4895_0007_piece14 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 14=true := by decide +kernel
private theorem w4895_0007_piece15 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 15=true := by decide +kernel
private theorem w4895_0007 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 7=true :=
  (join_windows (step := 48) (j := 7) w4895_0007_piece14 w4895_0007_piece15)

private theorem w4895_0008_piece16 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 16=true := by decide +kernel
private theorem w4895_0008_piece17 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 48 17=true := by decide +kernel
private theorem w4895_0008 : Machine.window 9 0 Numbers.base4895 PriceData.ledger4895 96 8=true :=
  (join_windows (step := 48) (j := 8) w4895_0008_piece16 w4895_0008_piece17)

theorem batch4895_0000 : Machine.batch 9 0 Numbers.base4895 PriceData.ledger4895 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4895_0000) w4895_0001) w4895_0002) w4895_0003) w4895_0004) w4895_0005) w4895_0006) w4895_0007) w4895_0008)

private theorem w5185_0000_piece0 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 0=true := by decide +kernel
private theorem w5185_0000_piece1 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 1=true := by decide +kernel
private theorem w5185_0000 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 0=true :=
  (join_windows (step := 48) (j := 0) w5185_0000_piece0 w5185_0000_piece1)

private theorem w5185_0001_piece2 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 2=true := by decide +kernel
private theorem w5185_0001_piece3 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 3=true := by decide +kernel
private theorem w5185_0001 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 1=true :=
  (join_windows (step := 48) (j := 1) w5185_0001_piece2 w5185_0001_piece3)

private theorem w5185_0002_piece4 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 4=true := by decide +kernel
private theorem w5185_0002_piece5 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 5=true := by decide +kernel
private theorem w5185_0002 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 2=true :=
  (join_windows (step := 48) (j := 2) w5185_0002_piece4 w5185_0002_piece5)

private theorem w5185_0003_piece6 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 6=true := by decide +kernel
private theorem w5185_0003_piece7 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 7=true := by decide +kernel
private theorem w5185_0003 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 3=true :=
  (join_windows (step := 48) (j := 3) w5185_0003_piece6 w5185_0003_piece7)

private theorem w5185_0004_piece8 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 8=true := by decide +kernel
private theorem w5185_0004_piece9 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 9=true := by decide +kernel
private theorem w5185_0004 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 4=true :=
  (join_windows (step := 48) (j := 4) w5185_0004_piece8 w5185_0004_piece9)

private theorem w5185_0005_piece10 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 10=true := by decide +kernel
private theorem w5185_0005_piece11 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 11=true := by decide +kernel
private theorem w5185_0005 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 5=true :=
  (join_windows (step := 48) (j := 5) w5185_0005_piece10 w5185_0005_piece11)

private theorem w5185_0006_piece12 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 12=true := by decide +kernel
private theorem w5185_0006_piece13 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 13=true := by decide +kernel
private theorem w5185_0006 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 6=true :=
  (join_windows (step := 48) (j := 6) w5185_0006_piece12 w5185_0006_piece13)

private theorem w5185_0007_piece14 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 14=true := by decide +kernel
private theorem w5185_0007_piece15 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 15=true := by decide +kernel
private theorem w5185_0007 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 7=true :=
  (join_windows (step := 48) (j := 7) w5185_0007_piece14 w5185_0007_piece15)

private theorem w5185_0008_piece16 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 16=true := by decide +kernel
private theorem w5185_0008_piece17 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 48 17=true := by decide +kernel
private theorem w5185_0008 : Machine.window 9 0 Numbers.base5185 PriceData.ledger5185 96 8=true :=
  (join_windows (step := 48) (j := 8) w5185_0008_piece16 w5185_0008_piece17)

theorem batch5185_0000 : Machine.batch 9 0 Numbers.base5185 PriceData.ledger5185 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5185_0000) w5185_0001) w5185_0002) w5185_0003) w5185_0004) w5185_0005) w5185_0006) w5185_0007) w5185_0008)

private theorem w5266_0000_piece0 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 0=true := by decide +kernel
private theorem w5266_0000_piece1 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 1=true := by decide +kernel
private theorem w5266_0000 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 0=true :=
  (join_windows (step := 48) (j := 0) w5266_0000_piece0 w5266_0000_piece1)

private theorem w5266_0001_piece2 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 2=true := by decide +kernel
private theorem w5266_0001_piece3 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 3=true := by decide +kernel
private theorem w5266_0001 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 1=true :=
  (join_windows (step := 48) (j := 1) w5266_0001_piece2 w5266_0001_piece3)

private theorem w5266_0002_piece4 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 4=true := by decide +kernel
private theorem w5266_0002_piece5 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 5=true := by decide +kernel
private theorem w5266_0002 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 2=true :=
  (join_windows (step := 48) (j := 2) w5266_0002_piece4 w5266_0002_piece5)

private theorem w5266_0003_piece6 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 6=true := by decide +kernel
private theorem w5266_0003_piece7 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 7=true := by decide +kernel
private theorem w5266_0003 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 3=true :=
  (join_windows (step := 48) (j := 3) w5266_0003_piece6 w5266_0003_piece7)

private theorem w5266_0004_piece8 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 8=true := by decide +kernel
private theorem w5266_0004_piece9 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 9=true := by decide +kernel
private theorem w5266_0004 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 4=true :=
  (join_windows (step := 48) (j := 4) w5266_0004_piece8 w5266_0004_piece9)

private theorem w5266_0005_piece10 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 10=true := by decide +kernel
private theorem w5266_0005_piece11 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 11=true := by decide +kernel
private theorem w5266_0005 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 5=true :=
  (join_windows (step := 48) (j := 5) w5266_0005_piece10 w5266_0005_piece11)

private theorem w5266_0006_piece12 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 12=true := by decide +kernel
private theorem w5266_0006_piece13 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 13=true := by decide +kernel
private theorem w5266_0006 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 6=true :=
  (join_windows (step := 48) (j := 6) w5266_0006_piece12 w5266_0006_piece13)

private theorem w5266_0007_piece14 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 14=true := by decide +kernel
private theorem w5266_0007_piece15 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 15=true := by decide +kernel
private theorem w5266_0007 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 7=true :=
  (join_windows (step := 48) (j := 7) w5266_0007_piece14 w5266_0007_piece15)

private theorem w5266_0008_piece16 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 16=true := by decide +kernel
private theorem w5266_0008_piece17 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 48 17=true := by decide +kernel
private theorem w5266_0008 : Machine.window 9 0 Numbers.base5266 PriceData.ledger5266 96 8=true :=
  (join_windows (step := 48) (j := 8) w5266_0008_piece16 w5266_0008_piece17)

theorem batch5266_0000 : Machine.batch 9 0 Numbers.base5266 PriceData.ledger5266 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5266_0000) w5266_0001) w5266_0002) w5266_0003) w5266_0004) w5266_0005) w5266_0006) w5266_0007) w5266_0008)

end Levine.BookPair.IntegerChecks
