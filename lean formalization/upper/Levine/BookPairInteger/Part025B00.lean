import Levine.BookPairNumbers.Part025
import Levine.BookPairPriceData.Part025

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

private theorem w0158_0000_piece0 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 0=true := by decide +kernel
private theorem w0158_0000_piece1 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 1=true := by decide +kernel
private theorem w0158_0000 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 0=true :=
  (join_windows (step := 48) (j := 0) w0158_0000_piece0 w0158_0000_piece1)

private theorem w0158_0001_piece2 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 2=true := by decide +kernel
private theorem w0158_0001_piece3 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 3=true := by decide +kernel
private theorem w0158_0001 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 1=true :=
  (join_windows (step := 48) (j := 1) w0158_0001_piece2 w0158_0001_piece3)

private theorem w0158_0002_piece4 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 4=true := by decide +kernel
private theorem w0158_0002_piece5 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 5=true := by decide +kernel
private theorem w0158_0002 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 2=true :=
  (join_windows (step := 48) (j := 2) w0158_0002_piece4 w0158_0002_piece5)

private theorem w0158_0003_piece6 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 6=true := by decide +kernel
private theorem w0158_0003_piece7 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 7=true := by decide +kernel
private theorem w0158_0003 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 3=true :=
  (join_windows (step := 48) (j := 3) w0158_0003_piece6 w0158_0003_piece7)

private theorem w0158_0004_piece8 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 8=true := by decide +kernel
private theorem w0158_0004_piece9 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 9=true := by decide +kernel
private theorem w0158_0004 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 4=true :=
  (join_windows (step := 48) (j := 4) w0158_0004_piece8 w0158_0004_piece9)

private theorem w0158_0005_piece10 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 10=true := by decide +kernel
private theorem w0158_0005_piece11 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 11=true := by decide +kernel
private theorem w0158_0005 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 5=true :=
  (join_windows (step := 48) (j := 5) w0158_0005_piece10 w0158_0005_piece11)

private theorem w0158_0006_piece12 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 12=true := by decide +kernel
private theorem w0158_0006_piece13 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 13=true := by decide +kernel
private theorem w0158_0006 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 6=true :=
  (join_windows (step := 48) (j := 6) w0158_0006_piece12 w0158_0006_piece13)

private theorem w0158_0007_piece14 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 14=true := by decide +kernel
private theorem w0158_0007_piece15 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 48 15=true := by decide +kernel
private theorem w0158_0007 : Machine.window 9 0 Numbers.base0158 PriceData.ledger0158 96 7=true :=
  (join_windows (step := 48) (j := 7) w0158_0007_piece14 w0158_0007_piece15)

theorem batch0158_0000 : Machine.batch 9 0 Numbers.base0158 PriceData.ledger0158 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0158_0000) w0158_0001) w0158_0002) w0158_0003) w0158_0004) w0158_0005) w0158_0006) w0158_0007)

private theorem w0161_0000_piece0 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 0=true := by decide +kernel
private theorem w0161_0000_piece1 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 1=true := by decide +kernel
private theorem w0161_0000 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 0=true :=
  (join_windows (step := 48) (j := 0) w0161_0000_piece0 w0161_0000_piece1)

private theorem w0161_0001_piece2 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 2=true := by decide +kernel
private theorem w0161_0001_piece3 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 3=true := by decide +kernel
private theorem w0161_0001 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 1=true :=
  (join_windows (step := 48) (j := 1) w0161_0001_piece2 w0161_0001_piece3)

private theorem w0161_0002_piece4 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 4=true := by decide +kernel
private theorem w0161_0002_piece5 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 5=true := by decide +kernel
private theorem w0161_0002 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 2=true :=
  (join_windows (step := 48) (j := 2) w0161_0002_piece4 w0161_0002_piece5)

private theorem w0161_0003_piece6 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 6=true := by decide +kernel
private theorem w0161_0003_piece7 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 7=true := by decide +kernel
private theorem w0161_0003 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 3=true :=
  (join_windows (step := 48) (j := 3) w0161_0003_piece6 w0161_0003_piece7)

private theorem w0161_0004_piece8 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 8=true := by decide +kernel
private theorem w0161_0004_piece9 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 9=true := by decide +kernel
private theorem w0161_0004 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 4=true :=
  (join_windows (step := 48) (j := 4) w0161_0004_piece8 w0161_0004_piece9)

private theorem w0161_0005_piece10 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 10=true := by decide +kernel
private theorem w0161_0005_piece11 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 11=true := by decide +kernel
private theorem w0161_0005 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 5=true :=
  (join_windows (step := 48) (j := 5) w0161_0005_piece10 w0161_0005_piece11)

private theorem w0161_0006_piece12 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 12=true := by decide +kernel
private theorem w0161_0006_piece13 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 13=true := by decide +kernel
private theorem w0161_0006 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 6=true :=
  (join_windows (step := 48) (j := 6) w0161_0006_piece12 w0161_0006_piece13)

private theorem w0161_0007_piece14 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 14=true := by decide +kernel
private theorem w0161_0007_piece15 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 15=true := by decide +kernel
private theorem w0161_0007 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 7=true :=
  (join_windows (step := 48) (j := 7) w0161_0007_piece14 w0161_0007_piece15)

private theorem w0161_0008_piece16 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 16=true := by decide +kernel
private theorem w0161_0008_piece17 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 17=true := by decide +kernel
private theorem w0161_0008 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 8=true :=
  (join_windows (step := 48) (j := 8) w0161_0008_piece16 w0161_0008_piece17)

private theorem w0161_0009_piece18 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 18=true := by decide +kernel
private theorem w0161_0009_piece19 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 48 19=true := by decide +kernel
private theorem w0161_0009 : Machine.window 10 0 Numbers.base0161 PriceData.ledger0161 96 9=true :=
  (join_windows (step := 48) (j := 9) w0161_0009_piece18 w0161_0009_piece19)

theorem batch0161_0000 : Machine.batch 10 0 Numbers.base0161 PriceData.ledger0161 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0161_0000) w0161_0001) w0161_0002) w0161_0003) w0161_0004) w0161_0005) w0161_0006) w0161_0007) w0161_0008) w0161_0009)

private theorem w0160_0000_piece0 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 0=true := by decide +kernel
private theorem w0160_0000_piece1 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 1=true := by decide +kernel
private theorem w0160_0000 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 0=true :=
  (join_windows (step := 48) (j := 0) w0160_0000_piece0 w0160_0000_piece1)

private theorem w0160_0001_piece2 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 2=true := by decide +kernel
private theorem w0160_0001_piece3 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 3=true := by decide +kernel
private theorem w0160_0001 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 1=true :=
  (join_windows (step := 48) (j := 1) w0160_0001_piece2 w0160_0001_piece3)

private theorem w0160_0002_piece4 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 4=true := by decide +kernel
private theorem w0160_0002_piece5 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 5=true := by decide +kernel
private theorem w0160_0002 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 2=true :=
  (join_windows (step := 48) (j := 2) w0160_0002_piece4 w0160_0002_piece5)

private theorem w0160_0003_piece6 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 6=true := by decide +kernel
private theorem w0160_0003_piece7 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 7=true := by decide +kernel
private theorem w0160_0003 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 3=true :=
  (join_windows (step := 48) (j := 3) w0160_0003_piece6 w0160_0003_piece7)

private theorem w0160_0004_piece8 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 8=true := by decide +kernel
private theorem w0160_0004_piece9 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 9=true := by decide +kernel
private theorem w0160_0004 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 4=true :=
  (join_windows (step := 48) (j := 4) w0160_0004_piece8 w0160_0004_piece9)

private theorem w0160_0005_piece10 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 10=true := by decide +kernel
private theorem w0160_0005_piece11 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 11=true := by decide +kernel
private theorem w0160_0005 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 5=true :=
  (join_windows (step := 48) (j := 5) w0160_0005_piece10 w0160_0005_piece11)

private theorem w0160_0006_piece12 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 12=true := by decide +kernel
private theorem w0160_0006_piece13 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 13=true := by decide +kernel
private theorem w0160_0006 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 6=true :=
  (join_windows (step := 48) (j := 6) w0160_0006_piece12 w0160_0006_piece13)

private theorem w0160_0007_piece14 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 14=true := by decide +kernel
private theorem w0160_0007_piece15 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 15=true := by decide +kernel
private theorem w0160_0007 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 7=true :=
  (join_windows (step := 48) (j := 7) w0160_0007_piece14 w0160_0007_piece15)

private theorem w0160_0008_piece16 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 16=true := by decide +kernel
private theorem w0160_0008_piece17 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 17=true := by decide +kernel
private theorem w0160_0008 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 8=true :=
  (join_windows (step := 48) (j := 8) w0160_0008_piece16 w0160_0008_piece17)

private theorem w0160_0009_piece18 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 18=true := by decide +kernel
private theorem w0160_0009_piece19 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 48 19=true := by decide +kernel
private theorem w0160_0009 : Machine.window 10 0 Numbers.base0160 PriceData.ledger0160 96 9=true :=
  (join_windows (step := 48) (j := 9) w0160_0009_piece18 w0160_0009_piece19)

theorem batch0160_0000 : Machine.batch 10 0 Numbers.base0160 PriceData.ledger0160 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0160_0000) w0160_0001) w0160_0002) w0160_0003) w0160_0004) w0160_0005) w0160_0006) w0160_0007) w0160_0008) w0160_0009)

private theorem w0162_0000_piece0 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 0=true := by decide +kernel
private theorem w0162_0000_piece1 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 1=true := by decide +kernel
private theorem w0162_0000 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 0=true :=
  (join_windows (step := 48) (j := 0) w0162_0000_piece0 w0162_0000_piece1)

private theorem w0162_0001_piece2 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 2=true := by decide +kernel
private theorem w0162_0001_piece3 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 3=true := by decide +kernel
private theorem w0162_0001 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 1=true :=
  (join_windows (step := 48) (j := 1) w0162_0001_piece2 w0162_0001_piece3)

private theorem w0162_0002_piece4 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 4=true := by decide +kernel
private theorem w0162_0002_piece5 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 5=true := by decide +kernel
private theorem w0162_0002 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 2=true :=
  (join_windows (step := 48) (j := 2) w0162_0002_piece4 w0162_0002_piece5)

private theorem w0162_0003_piece6 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 6=true := by decide +kernel
private theorem w0162_0003_piece7 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 7=true := by decide +kernel
private theorem w0162_0003 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 3=true :=
  (join_windows (step := 48) (j := 3) w0162_0003_piece6 w0162_0003_piece7)

private theorem w0162_0004_piece8 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 8=true := by decide +kernel
private theorem w0162_0004_piece9 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 9=true := by decide +kernel
private theorem w0162_0004 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 4=true :=
  (join_windows (step := 48) (j := 4) w0162_0004_piece8 w0162_0004_piece9)

private theorem w0162_0005_piece10 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 10=true := by decide +kernel
private theorem w0162_0005_piece11 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 11=true := by decide +kernel
private theorem w0162_0005 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 5=true :=
  (join_windows (step := 48) (j := 5) w0162_0005_piece10 w0162_0005_piece11)

private theorem w0162_0006_piece12 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 12=true := by decide +kernel
private theorem w0162_0006_piece13 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 13=true := by decide +kernel
private theorem w0162_0006 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 6=true :=
  (join_windows (step := 48) (j := 6) w0162_0006_piece12 w0162_0006_piece13)

private theorem w0162_0007_piece14 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 14=true := by decide +kernel
private theorem w0162_0007_piece15 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 15=true := by decide +kernel
private theorem w0162_0007 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 7=true :=
  (join_windows (step := 48) (j := 7) w0162_0007_piece14 w0162_0007_piece15)

private theorem w0162_0008_piece16 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 16=true := by decide +kernel
private theorem w0162_0008_piece17 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 17=true := by decide +kernel
private theorem w0162_0008 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 8=true :=
  (join_windows (step := 48) (j := 8) w0162_0008_piece16 w0162_0008_piece17)

private theorem w0162_0009_piece18 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 18=true := by decide +kernel
private theorem w0162_0009_piece19 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 48 19=true := by decide +kernel
private theorem w0162_0009 : Machine.window 10 0 Numbers.base0162 PriceData.ledger0162 96 9=true :=
  (join_windows (step := 48) (j := 9) w0162_0009_piece18 w0162_0009_piece19)

theorem batch0162_0000 : Machine.batch 10 0 Numbers.base0162 PriceData.ledger0162 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0162_0000) w0162_0001) w0162_0002) w0162_0003) w0162_0004) w0162_0005) w0162_0006) w0162_0007) w0162_0008) w0162_0009)

private theorem w0159_0000_piece0 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 0=true := by decide +kernel
private theorem w0159_0000_piece1 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 1=true := by decide +kernel
private theorem w0159_0000 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 0=true :=
  (join_windows (step := 48) (j := 0) w0159_0000_piece0 w0159_0000_piece1)

private theorem w0159_0001_piece2 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 2=true := by decide +kernel
private theorem w0159_0001_piece3 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 3=true := by decide +kernel
private theorem w0159_0001 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 1=true :=
  (join_windows (step := 48) (j := 1) w0159_0001_piece2 w0159_0001_piece3)

private theorem w0159_0002_piece4 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 4=true := by decide +kernel
private theorem w0159_0002_piece5 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 5=true := by decide +kernel
private theorem w0159_0002 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 2=true :=
  (join_windows (step := 48) (j := 2) w0159_0002_piece4 w0159_0002_piece5)

private theorem w0159_0003_piece6 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 6=true := by decide +kernel
private theorem w0159_0003_piece7 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 7=true := by decide +kernel
private theorem w0159_0003 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 3=true :=
  (join_windows (step := 48) (j := 3) w0159_0003_piece6 w0159_0003_piece7)

private theorem w0159_0004_piece8 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 8=true := by decide +kernel
private theorem w0159_0004_piece9 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 9=true := by decide +kernel
private theorem w0159_0004 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 4=true :=
  (join_windows (step := 48) (j := 4) w0159_0004_piece8 w0159_0004_piece9)

private theorem w0159_0005_piece10 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 10=true := by decide +kernel
private theorem w0159_0005_piece11 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 11=true := by decide +kernel
private theorem w0159_0005 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 5=true :=
  (join_windows (step := 48) (j := 5) w0159_0005_piece10 w0159_0005_piece11)

private theorem w0159_0006_piece12 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 12=true := by decide +kernel
private theorem w0159_0006_piece13 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 13=true := by decide +kernel
private theorem w0159_0006 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 6=true :=
  (join_windows (step := 48) (j := 6) w0159_0006_piece12 w0159_0006_piece13)

private theorem w0159_0007_piece14 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 14=true := by decide +kernel
private theorem w0159_0007_piece15 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 15=true := by decide +kernel
private theorem w0159_0007 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 7=true :=
  (join_windows (step := 48) (j := 7) w0159_0007_piece14 w0159_0007_piece15)

private theorem w0159_0008_piece16 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 16=true := by decide +kernel
private theorem w0159_0008_piece17 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 17=true := by decide +kernel
private theorem w0159_0008 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 8=true :=
  (join_windows (step := 48) (j := 8) w0159_0008_piece16 w0159_0008_piece17)

private theorem w0159_0009_piece18 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 18=true := by decide +kernel
private theorem w0159_0009_piece19 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 48 19=true := by decide +kernel
private theorem w0159_0009 : Machine.window 10 0 Numbers.base0159 PriceData.ledger0159 96 9=true :=
  (join_windows (step := 48) (j := 9) w0159_0009_piece18 w0159_0009_piece19)

theorem batch0159_0000 : Machine.batch 10 0 Numbers.base0159 PriceData.ledger0159 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0159_0000) w0159_0001) w0159_0002) w0159_0003) w0159_0004) w0159_0005) w0159_0006) w0159_0007) w0159_0008) w0159_0009)

private theorem w0169_0000_piece0 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 0=true := by decide +kernel
private theorem w0169_0000_piece1 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 1=true := by decide +kernel
private theorem w0169_0000 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 0=true :=
  (join_windows (step := 48) (j := 0) w0169_0000_piece0 w0169_0000_piece1)

private theorem w0169_0001_piece2 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 2=true := by decide +kernel
private theorem w0169_0001_piece3 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 3=true := by decide +kernel
private theorem w0169_0001 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 1=true :=
  (join_windows (step := 48) (j := 1) w0169_0001_piece2 w0169_0001_piece3)

private theorem w0169_0002_piece4 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 4=true := by decide +kernel
private theorem w0169_0002_piece5 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 5=true := by decide +kernel
private theorem w0169_0002 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 2=true :=
  (join_windows (step := 48) (j := 2) w0169_0002_piece4 w0169_0002_piece5)

private theorem w0169_0003_piece6 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 6=true := by decide +kernel
private theorem w0169_0003_piece7 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 7=true := by decide +kernel
private theorem w0169_0003 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 3=true :=
  (join_windows (step := 48) (j := 3) w0169_0003_piece6 w0169_0003_piece7)

private theorem w0169_0004_piece8 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 8=true := by decide +kernel
private theorem w0169_0004_piece9 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 9=true := by decide +kernel
private theorem w0169_0004 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 4=true :=
  (join_windows (step := 48) (j := 4) w0169_0004_piece8 w0169_0004_piece9)

private theorem w0169_0005_piece10 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 10=true := by decide +kernel
private theorem w0169_0005_piece11 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 11=true := by decide +kernel
private theorem w0169_0005 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 5=true :=
  (join_windows (step := 48) (j := 5) w0169_0005_piece10 w0169_0005_piece11)

private theorem w0169_0006_piece12 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 12=true := by decide +kernel
private theorem w0169_0006_piece13 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 13=true := by decide +kernel
private theorem w0169_0006 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 6=true :=
  (join_windows (step := 48) (j := 6) w0169_0006_piece12 w0169_0006_piece13)

private theorem w0169_0007_piece14 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 14=true := by decide +kernel
private theorem w0169_0007_piece15 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 15=true := by decide +kernel
private theorem w0169_0007 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 7=true :=
  (join_windows (step := 48) (j := 7) w0169_0007_piece14 w0169_0007_piece15)

private theorem w0169_0008_piece16 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 16=true := by decide +kernel
private theorem w0169_0008_piece17 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 17=true := by decide +kernel
private theorem w0169_0008 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 8=true :=
  (join_windows (step := 48) (j := 8) w0169_0008_piece16 w0169_0008_piece17)

private theorem w0169_0009_piece18 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 18=true := by decide +kernel
private theorem w0169_0009_piece19 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 19=true := by decide +kernel
private theorem w0169_0009 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 9=true :=
  (join_windows (step := 48) (j := 9) w0169_0009_piece18 w0169_0009_piece19)

private theorem w0169_0010_piece20 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 20=true := by decide +kernel
private theorem w0169_0010_piece21 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 48 21=true := by decide +kernel
private theorem w0169_0010 : Machine.window 10 0 Numbers.base0169 PriceData.ledger0169 96 10=true :=
  (join_windows (step := 48) (j := 10) w0169_0010_piece20 w0169_0010_piece21)

theorem batch0169_0000 : Machine.batch 10 0 Numbers.base0169 PriceData.ledger0169 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0169_0000) w0169_0001) w0169_0002) w0169_0003) w0169_0004) w0169_0005) w0169_0006) w0169_0007) w0169_0008) w0169_0009) w0169_0010)

private theorem w0170_0000_piece0 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 0=true := by decide +kernel
private theorem w0170_0000_piece1 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 1=true := by decide +kernel
private theorem w0170_0000 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 0=true :=
  (join_windows (step := 48) (j := 0) w0170_0000_piece0 w0170_0000_piece1)

private theorem w0170_0001_piece2 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 2=true := by decide +kernel
private theorem w0170_0001_piece3 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 3=true := by decide +kernel
private theorem w0170_0001 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 1=true :=
  (join_windows (step := 48) (j := 1) w0170_0001_piece2 w0170_0001_piece3)

private theorem w0170_0002_piece4 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 4=true := by decide +kernel
private theorem w0170_0002_piece5 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 5=true := by decide +kernel
private theorem w0170_0002 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 2=true :=
  (join_windows (step := 48) (j := 2) w0170_0002_piece4 w0170_0002_piece5)

private theorem w0170_0003_piece6 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 6=true := by decide +kernel
private theorem w0170_0003_piece7 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 7=true := by decide +kernel
private theorem w0170_0003 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 3=true :=
  (join_windows (step := 48) (j := 3) w0170_0003_piece6 w0170_0003_piece7)

private theorem w0170_0004_piece8 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 8=true := by decide +kernel
private theorem w0170_0004_piece9 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 9=true := by decide +kernel
private theorem w0170_0004 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 4=true :=
  (join_windows (step := 48) (j := 4) w0170_0004_piece8 w0170_0004_piece9)

private theorem w0170_0005_piece10 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 10=true := by decide +kernel
private theorem w0170_0005_piece11 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 11=true := by decide +kernel
private theorem w0170_0005 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 5=true :=
  (join_windows (step := 48) (j := 5) w0170_0005_piece10 w0170_0005_piece11)

private theorem w0170_0006_piece12 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 12=true := by decide +kernel
private theorem w0170_0006_piece13 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 13=true := by decide +kernel
private theorem w0170_0006 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 6=true :=
  (join_windows (step := 48) (j := 6) w0170_0006_piece12 w0170_0006_piece13)

private theorem w0170_0007_piece14 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 14=true := by decide +kernel
private theorem w0170_0007_piece15 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 15=true := by decide +kernel
private theorem w0170_0007 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 7=true :=
  (join_windows (step := 48) (j := 7) w0170_0007_piece14 w0170_0007_piece15)

private theorem w0170_0008_piece16 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 16=true := by decide +kernel
private theorem w0170_0008_piece17 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 17=true := by decide +kernel
private theorem w0170_0008 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 8=true :=
  (join_windows (step := 48) (j := 8) w0170_0008_piece16 w0170_0008_piece17)

private theorem w0170_0009_piece18 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 18=true := by decide +kernel
private theorem w0170_0009_piece19 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 19=true := by decide +kernel
private theorem w0170_0009 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 9=true :=
  (join_windows (step := 48) (j := 9) w0170_0009_piece18 w0170_0009_piece19)

private theorem w0170_0010_piece20 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 20=true := by decide +kernel
private theorem w0170_0010_piece21 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 48 21=true := by decide +kernel
private theorem w0170_0010 : Machine.window 10 0 Numbers.base0170 PriceData.ledger0170 96 10=true :=
  (join_windows (step := 48) (j := 10) w0170_0010_piece20 w0170_0010_piece21)

theorem batch0170_0000 : Machine.batch 10 0 Numbers.base0170 PriceData.ledger0170 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0170_0000) w0170_0001) w0170_0002) w0170_0003) w0170_0004) w0170_0005) w0170_0006) w0170_0007) w0170_0008) w0170_0009) w0170_0010)

end Levine.BookPair.IntegerChecks
