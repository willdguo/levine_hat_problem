import Levine.BookPairNumbers.Part064
import Levine.BookPairPriceData.Part064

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

private theorem w8089_0000_piece0 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 0=true := by decide +kernel
private theorem w8089_0000_piece1 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 1=true := by decide +kernel
private theorem w8089_0000 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 0=true :=
  (join_windows (step := 48) (j := 0) w8089_0000_piece0 w8089_0000_piece1)

private theorem w8089_0001_piece2 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 2=true := by decide +kernel
private theorem w8089_0001_piece3 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 3=true := by decide +kernel
private theorem w8089_0001 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 1=true :=
  (join_windows (step := 48) (j := 1) w8089_0001_piece2 w8089_0001_piece3)

private theorem w8089_0002_piece4 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 4=true := by decide +kernel
private theorem w8089_0002_piece5 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 5=true := by decide +kernel
private theorem w8089_0002 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 2=true :=
  (join_windows (step := 48) (j := 2) w8089_0002_piece4 w8089_0002_piece5)

private theorem w8089_0003_piece6 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 6=true := by decide +kernel
private theorem w8089_0003_piece7 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 7=true := by decide +kernel
private theorem w8089_0003 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 3=true :=
  (join_windows (step := 48) (j := 3) w8089_0003_piece6 w8089_0003_piece7)

private theorem w8089_0004_piece8 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 8=true := by decide +kernel
private theorem w8089_0004_piece9 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 9=true := by decide +kernel
private theorem w8089_0004 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 4=true :=
  (join_windows (step := 48) (j := 4) w8089_0004_piece8 w8089_0004_piece9)

private theorem w8089_0005_piece10 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 10=true := by decide +kernel
private theorem w8089_0005_piece11 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 11=true := by decide +kernel
private theorem w8089_0005 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 5=true :=
  (join_windows (step := 48) (j := 5) w8089_0005_piece10 w8089_0005_piece11)

private theorem w8089_0006_piece12 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 12=true := by decide +kernel
private theorem w8089_0006_piece13 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 13=true := by decide +kernel
private theorem w8089_0006 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 6=true :=
  (join_windows (step := 48) (j := 6) w8089_0006_piece12 w8089_0006_piece13)

private theorem w8089_0007_piece14 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 14=true := by decide +kernel
private theorem w8089_0007_piece15 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 15=true := by decide +kernel
private theorem w8089_0007 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 7=true :=
  (join_windows (step := 48) (j := 7) w8089_0007_piece14 w8089_0007_piece15)

private theorem w8089_0008_piece16 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 16=true := by decide +kernel
private theorem w8089_0008_piece17 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 48 17=true := by decide +kernel
private theorem w8089_0008 : Machine.window 8 0 Numbers.base8089 PriceData.ledger8089 96 8=true :=
  (join_windows (step := 48) (j := 8) w8089_0008_piece16 w8089_0008_piece17)

theorem batch8089_0000 : Machine.batch 8 0 Numbers.base8089 PriceData.ledger8089 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8089_0000) w8089_0001) w8089_0002) w8089_0003) w8089_0004) w8089_0005) w8089_0006) w8089_0007) w8089_0008)

private theorem w8000_0000_piece0 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 0=true := by decide +kernel
private theorem w8000_0000_piece1 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 1=true := by decide +kernel
private theorem w8000_0000 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 0=true :=
  (join_windows (step := 48) (j := 0) w8000_0000_piece0 w8000_0000_piece1)

private theorem w8000_0001_piece2 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 2=true := by decide +kernel
private theorem w8000_0001_piece3 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 3=true := by decide +kernel
private theorem w8000_0001 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 1=true :=
  (join_windows (step := 48) (j := 1) w8000_0001_piece2 w8000_0001_piece3)

private theorem w8000_0002_piece4 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 4=true := by decide +kernel
private theorem w8000_0002_piece5 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 5=true := by decide +kernel
private theorem w8000_0002 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 2=true :=
  (join_windows (step := 48) (j := 2) w8000_0002_piece4 w8000_0002_piece5)

private theorem w8000_0003_piece6 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 6=true := by decide +kernel
private theorem w8000_0003_piece7 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 7=true := by decide +kernel
private theorem w8000_0003 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 3=true :=
  (join_windows (step := 48) (j := 3) w8000_0003_piece6 w8000_0003_piece7)

private theorem w8000_0004_piece8 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 8=true := by decide +kernel
private theorem w8000_0004_piece9 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 9=true := by decide +kernel
private theorem w8000_0004 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 4=true :=
  (join_windows (step := 48) (j := 4) w8000_0004_piece8 w8000_0004_piece9)

private theorem w8000_0005_piece10 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 10=true := by decide +kernel
private theorem w8000_0005_piece11 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 11=true := by decide +kernel
private theorem w8000_0005 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 5=true :=
  (join_windows (step := 48) (j := 5) w8000_0005_piece10 w8000_0005_piece11)

private theorem w8000_0006_piece12 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 12=true := by decide +kernel
private theorem w8000_0006_piece13 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 13=true := by decide +kernel
private theorem w8000_0006 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 6=true :=
  (join_windows (step := 48) (j := 6) w8000_0006_piece12 w8000_0006_piece13)

private theorem w8000_0007_piece14 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 14=true := by decide +kernel
private theorem w8000_0007_piece15 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 15=true := by decide +kernel
private theorem w8000_0007 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 7=true :=
  (join_windows (step := 48) (j := 7) w8000_0007_piece14 w8000_0007_piece15)

private theorem w8000_0008_piece16 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 16=true := by decide +kernel
private theorem w8000_0008_piece17 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 17=true := by decide +kernel
private theorem w8000_0008 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 8=true :=
  (join_windows (step := 48) (j := 8) w8000_0008_piece16 w8000_0008_piece17)

private theorem w8000_0009_piece18 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 18=true := by decide +kernel
private theorem w8000_0009_piece19 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 48 19=true := by decide +kernel
private theorem w8000_0009 : Machine.window 8 0 Numbers.base8000 PriceData.ledger8000 96 9=true :=
  (join_windows (step := 48) (j := 9) w8000_0009_piece18 w8000_0009_piece19)

theorem batch8000_0000 : Machine.batch 8 0 Numbers.base8000 PriceData.ledger8000 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8000_0000) w8000_0001) w8000_0002) w8000_0003) w8000_0004) w8000_0005) w8000_0006) w8000_0007) w8000_0008) w8000_0009)

private theorem w7958_0000_piece0 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 0=true := by decide +kernel
private theorem w7958_0000_piece1 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 1=true := by decide +kernel
private theorem w7958_0000 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 0=true :=
  (join_windows (step := 48) (j := 0) w7958_0000_piece0 w7958_0000_piece1)

private theorem w7958_0001_piece2 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 2=true := by decide +kernel
private theorem w7958_0001_piece3 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 3=true := by decide +kernel
private theorem w7958_0001 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 1=true :=
  (join_windows (step := 48) (j := 1) w7958_0001_piece2 w7958_0001_piece3)

private theorem w7958_0002_piece4 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 4=true := by decide +kernel
private theorem w7958_0002_piece5 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 5=true := by decide +kernel
private theorem w7958_0002 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 2=true :=
  (join_windows (step := 48) (j := 2) w7958_0002_piece4 w7958_0002_piece5)

private theorem w7958_0003_piece6 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 6=true := by decide +kernel
private theorem w7958_0003_piece7 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 7=true := by decide +kernel
private theorem w7958_0003 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 3=true :=
  (join_windows (step := 48) (j := 3) w7958_0003_piece6 w7958_0003_piece7)

private theorem w7958_0004_piece8 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 8=true := by decide +kernel
private theorem w7958_0004_piece9 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 9=true := by decide +kernel
private theorem w7958_0004 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 4=true :=
  (join_windows (step := 48) (j := 4) w7958_0004_piece8 w7958_0004_piece9)

private theorem w7958_0005_piece10 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 10=true := by decide +kernel
private theorem w7958_0005_piece11 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 11=true := by decide +kernel
private theorem w7958_0005 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 5=true :=
  (join_windows (step := 48) (j := 5) w7958_0005_piece10 w7958_0005_piece11)

private theorem w7958_0006_piece12 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 12=true := by decide +kernel
private theorem w7958_0006_piece13 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 13=true := by decide +kernel
private theorem w7958_0006 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 6=true :=
  (join_windows (step := 48) (j := 6) w7958_0006_piece12 w7958_0006_piece13)

private theorem w7958_0007_piece14 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 14=true := by decide +kernel
private theorem w7958_0007_piece15 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 15=true := by decide +kernel
private theorem w7958_0007 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 7=true :=
  (join_windows (step := 48) (j := 7) w7958_0007_piece14 w7958_0007_piece15)

private theorem w7958_0008_piece16 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 16=true := by decide +kernel
private theorem w7958_0008_piece17 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 17=true := by decide +kernel
private theorem w7958_0008 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 8=true :=
  (join_windows (step := 48) (j := 8) w7958_0008_piece16 w7958_0008_piece17)

private theorem w7958_0009_piece18 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 18=true := by decide +kernel
private theorem w7958_0009_piece19 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 48 19=true := by decide +kernel
private theorem w7958_0009 : Machine.window 8 0 Numbers.base7958 PriceData.ledger7958 96 9=true :=
  (join_windows (step := 48) (j := 9) w7958_0009_piece18 w7958_0009_piece19)

theorem batch7958_0000 : Machine.batch 8 0 Numbers.base7958 PriceData.ledger7958 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7958_0000) w7958_0001) w7958_0002) w7958_0003) w7958_0004) w7958_0005) w7958_0006) w7958_0007) w7958_0008) w7958_0009)

private theorem w8050_0000_piece0 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 0=true := by decide +kernel
private theorem w8050_0000_piece1 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 1=true := by decide +kernel
private theorem w8050_0000 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 0=true :=
  (join_windows (step := 48) (j := 0) w8050_0000_piece0 w8050_0000_piece1)

private theorem w8050_0001_piece2 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 2=true := by decide +kernel
private theorem w8050_0001_piece3 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 3=true := by decide +kernel
private theorem w8050_0001 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 1=true :=
  (join_windows (step := 48) (j := 1) w8050_0001_piece2 w8050_0001_piece3)

private theorem w8050_0002_piece4 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 4=true := by decide +kernel
private theorem w8050_0002_piece5 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 5=true := by decide +kernel
private theorem w8050_0002 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 2=true :=
  (join_windows (step := 48) (j := 2) w8050_0002_piece4 w8050_0002_piece5)

private theorem w8050_0003_piece6 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 6=true := by decide +kernel
private theorem w8050_0003_piece7 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 7=true := by decide +kernel
private theorem w8050_0003 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 3=true :=
  (join_windows (step := 48) (j := 3) w8050_0003_piece6 w8050_0003_piece7)

private theorem w8050_0004_piece8 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 8=true := by decide +kernel
private theorem w8050_0004_piece9 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 9=true := by decide +kernel
private theorem w8050_0004 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 4=true :=
  (join_windows (step := 48) (j := 4) w8050_0004_piece8 w8050_0004_piece9)

private theorem w8050_0005_piece10 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 10=true := by decide +kernel
private theorem w8050_0005_piece11 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 11=true := by decide +kernel
private theorem w8050_0005 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 5=true :=
  (join_windows (step := 48) (j := 5) w8050_0005_piece10 w8050_0005_piece11)

private theorem w8050_0006_piece12 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 12=true := by decide +kernel
private theorem w8050_0006_piece13 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 13=true := by decide +kernel
private theorem w8050_0006 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 6=true :=
  (join_windows (step := 48) (j := 6) w8050_0006_piece12 w8050_0006_piece13)

private theorem w8050_0007_piece14 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 14=true := by decide +kernel
private theorem w8050_0007_piece15 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 15=true := by decide +kernel
private theorem w8050_0007 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 7=true :=
  (join_windows (step := 48) (j := 7) w8050_0007_piece14 w8050_0007_piece15)

private theorem w8050_0008_piece16 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 16=true := by decide +kernel
private theorem w8050_0008_piece17 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 17=true := by decide +kernel
private theorem w8050_0008 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 8=true :=
  (join_windows (step := 48) (j := 8) w8050_0008_piece16 w8050_0008_piece17)

private theorem w8050_0009_piece18 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 18=true := by decide +kernel
private theorem w8050_0009_piece19 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 48 19=true := by decide +kernel
private theorem w8050_0009 : Machine.window 8 0 Numbers.base8050 PriceData.ledger8050 96 9=true :=
  (join_windows (step := 48) (j := 9) w8050_0009_piece18 w8050_0009_piece19)

theorem batch8050_0000 : Machine.batch 8 0 Numbers.base8050 PriceData.ledger8050 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8050_0000) w8050_0001) w8050_0002) w8050_0003) w8050_0004) w8050_0005) w8050_0006) w8050_0007) w8050_0008) w8050_0009)

private theorem w7947_0000_piece0 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 0=true := by decide +kernel
private theorem w7947_0000_piece1 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 1=true := by decide +kernel
private theorem w7947_0000 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 0=true :=
  (join_windows (step := 48) (j := 0) w7947_0000_piece0 w7947_0000_piece1)

private theorem w7947_0001_piece2 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 2=true := by decide +kernel
private theorem w7947_0001_piece3 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 3=true := by decide +kernel
private theorem w7947_0001 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 1=true :=
  (join_windows (step := 48) (j := 1) w7947_0001_piece2 w7947_0001_piece3)

private theorem w7947_0002_piece4 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 4=true := by decide +kernel
private theorem w7947_0002_piece5 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 5=true := by decide +kernel
private theorem w7947_0002 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 2=true :=
  (join_windows (step := 48) (j := 2) w7947_0002_piece4 w7947_0002_piece5)

private theorem w7947_0003_piece6 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 6=true := by decide +kernel
private theorem w7947_0003_piece7 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 7=true := by decide +kernel
private theorem w7947_0003 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 3=true :=
  (join_windows (step := 48) (j := 3) w7947_0003_piece6 w7947_0003_piece7)

private theorem w7947_0004_piece8 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 8=true := by decide +kernel
private theorem w7947_0004_piece9 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 9=true := by decide +kernel
private theorem w7947_0004 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 4=true :=
  (join_windows (step := 48) (j := 4) w7947_0004_piece8 w7947_0004_piece9)

private theorem w7947_0005_piece10 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 10=true := by decide +kernel
private theorem w7947_0005_piece11 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 11=true := by decide +kernel
private theorem w7947_0005 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 5=true :=
  (join_windows (step := 48) (j := 5) w7947_0005_piece10 w7947_0005_piece11)

private theorem w7947_0006_piece12 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 12=true := by decide +kernel
private theorem w7947_0006_piece13 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 13=true := by decide +kernel
private theorem w7947_0006 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 6=true :=
  (join_windows (step := 48) (j := 6) w7947_0006_piece12 w7947_0006_piece13)

private theorem w7947_0007_piece14 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 14=true := by decide +kernel
private theorem w7947_0007_piece15 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 15=true := by decide +kernel
private theorem w7947_0007 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 7=true :=
  (join_windows (step := 48) (j := 7) w7947_0007_piece14 w7947_0007_piece15)

private theorem w7947_0008_piece16 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 16=true := by decide +kernel
private theorem w7947_0008_piece17 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 17=true := by decide +kernel
private theorem w7947_0008 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 8=true :=
  (join_windows (step := 48) (j := 8) w7947_0008_piece16 w7947_0008_piece17)

private theorem w7947_0009_piece18 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 18=true := by decide +kernel
private theorem w7947_0009_piece19 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 48 19=true := by decide +kernel
private theorem w7947_0009 : Machine.window 9 0 Numbers.base7947 PriceData.ledger7947 96 9=true :=
  (join_windows (step := 48) (j := 9) w7947_0009_piece18 w7947_0009_piece19)

theorem batch7947_0000 : Machine.batch 9 0 Numbers.base7947 PriceData.ledger7947 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7947_0000) w7947_0001) w7947_0002) w7947_0003) w7947_0004) w7947_0005) w7947_0006) w7947_0007) w7947_0008) w7947_0009)

private theorem w8024_0000_piece0 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 0=true := by decide +kernel
private theorem w8024_0000_piece1 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 1=true := by decide +kernel
private theorem w8024_0000 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 0=true :=
  (join_windows (step := 48) (j := 0) w8024_0000_piece0 w8024_0000_piece1)

private theorem w8024_0001_piece2 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 2=true := by decide +kernel
private theorem w8024_0001_piece3 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 3=true := by decide +kernel
private theorem w8024_0001 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 1=true :=
  (join_windows (step := 48) (j := 1) w8024_0001_piece2 w8024_0001_piece3)

private theorem w8024_0002_piece4 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 4=true := by decide +kernel
private theorem w8024_0002_piece5 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 5=true := by decide +kernel
private theorem w8024_0002 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 2=true :=
  (join_windows (step := 48) (j := 2) w8024_0002_piece4 w8024_0002_piece5)

private theorem w8024_0003_piece6 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 6=true := by decide +kernel
private theorem w8024_0003_piece7 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 7=true := by decide +kernel
private theorem w8024_0003 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 3=true :=
  (join_windows (step := 48) (j := 3) w8024_0003_piece6 w8024_0003_piece7)

private theorem w8024_0004_piece8 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 8=true := by decide +kernel
private theorem w8024_0004_piece9 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 9=true := by decide +kernel
private theorem w8024_0004 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 4=true :=
  (join_windows (step := 48) (j := 4) w8024_0004_piece8 w8024_0004_piece9)

private theorem w8024_0005_piece10 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 10=true := by decide +kernel
private theorem w8024_0005_piece11 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 11=true := by decide +kernel
private theorem w8024_0005 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 5=true :=
  (join_windows (step := 48) (j := 5) w8024_0005_piece10 w8024_0005_piece11)

private theorem w8024_0006_piece12 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 12=true := by decide +kernel
private theorem w8024_0006_piece13 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 13=true := by decide +kernel
private theorem w8024_0006 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 6=true :=
  (join_windows (step := 48) (j := 6) w8024_0006_piece12 w8024_0006_piece13)

private theorem w8024_0007_piece14 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 14=true := by decide +kernel
private theorem w8024_0007_piece15 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 15=true := by decide +kernel
private theorem w8024_0007 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 7=true :=
  (join_windows (step := 48) (j := 7) w8024_0007_piece14 w8024_0007_piece15)

private theorem w8024_0008_piece16 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 16=true := by decide +kernel
private theorem w8024_0008_piece17 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 17=true := by decide +kernel
private theorem w8024_0008 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 8=true :=
  (join_windows (step := 48) (j := 8) w8024_0008_piece16 w8024_0008_piece17)

private theorem w8024_0009_piece18 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 18=true := by decide +kernel
private theorem w8024_0009_piece19 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 48 19=true := by decide +kernel
private theorem w8024_0009 : Machine.window 9 0 Numbers.base8024 PriceData.ledger8024 96 9=true :=
  (join_windows (step := 48) (j := 9) w8024_0009_piece18 w8024_0009_piece19)

theorem batch8024_0000 : Machine.batch 9 0 Numbers.base8024 PriceData.ledger8024 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8024_0000) w8024_0001) w8024_0002) w8024_0003) w8024_0004) w8024_0005) w8024_0006) w8024_0007) w8024_0008) w8024_0009)

private theorem w8078_0000_piece0 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 0=true := by decide +kernel
private theorem w8078_0000_piece1 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 1=true := by decide +kernel
private theorem w8078_0000 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 0=true :=
  (join_windows (step := 48) (j := 0) w8078_0000_piece0 w8078_0000_piece1)

private theorem w8078_0001_piece2 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 2=true := by decide +kernel
private theorem w8078_0001_piece3 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 3=true := by decide +kernel
private theorem w8078_0001 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 1=true :=
  (join_windows (step := 48) (j := 1) w8078_0001_piece2 w8078_0001_piece3)

private theorem w8078_0002_piece4 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 4=true := by decide +kernel
private theorem w8078_0002_piece5 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 5=true := by decide +kernel
private theorem w8078_0002 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 2=true :=
  (join_windows (step := 48) (j := 2) w8078_0002_piece4 w8078_0002_piece5)

private theorem w8078_0003_piece6 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 6=true := by decide +kernel
private theorem w8078_0003_piece7 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 7=true := by decide +kernel
private theorem w8078_0003 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 3=true :=
  (join_windows (step := 48) (j := 3) w8078_0003_piece6 w8078_0003_piece7)

private theorem w8078_0004_piece8 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 8=true := by decide +kernel
private theorem w8078_0004_piece9 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 9=true := by decide +kernel
private theorem w8078_0004 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 4=true :=
  (join_windows (step := 48) (j := 4) w8078_0004_piece8 w8078_0004_piece9)

private theorem w8078_0005_piece10 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 10=true := by decide +kernel
private theorem w8078_0005_piece11 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 11=true := by decide +kernel
private theorem w8078_0005 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 5=true :=
  (join_windows (step := 48) (j := 5) w8078_0005_piece10 w8078_0005_piece11)

private theorem w8078_0006_piece12 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 12=true := by decide +kernel
private theorem w8078_0006_piece13 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 13=true := by decide +kernel
private theorem w8078_0006 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 6=true :=
  (join_windows (step := 48) (j := 6) w8078_0006_piece12 w8078_0006_piece13)

private theorem w8078_0007_piece14 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 14=true := by decide +kernel
private theorem w8078_0007_piece15 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 15=true := by decide +kernel
private theorem w8078_0007 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 7=true :=
  (join_windows (step := 48) (j := 7) w8078_0007_piece14 w8078_0007_piece15)

private theorem w8078_0008_piece16 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 16=true := by decide +kernel
private theorem w8078_0008_piece17 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 17=true := by decide +kernel
private theorem w8078_0008 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 8=true :=
  (join_windows (step := 48) (j := 8) w8078_0008_piece16 w8078_0008_piece17)

private theorem w8078_0009_piece18 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 18=true := by decide +kernel
private theorem w8078_0009_piece19 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 48 19=true := by decide +kernel
private theorem w8078_0009 : Machine.window 9 0 Numbers.base8078 PriceData.ledger8078 96 9=true :=
  (join_windows (step := 48) (j := 9) w8078_0009_piece18 w8078_0009_piece19)

theorem batch8078_0000 : Machine.batch 9 0 Numbers.base8078 PriceData.ledger8078 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8078_0000) w8078_0001) w8078_0002) w8078_0003) w8078_0004) w8078_0005) w8078_0006) w8078_0007) w8078_0008) w8078_0009)

end Levine.BookPair.IntegerChecks
