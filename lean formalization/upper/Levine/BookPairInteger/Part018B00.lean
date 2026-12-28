import Levine.BookPairNumbers.Part018
import Levine.BookPairPriceData.Part018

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

private theorem w0071_0000_piece0 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 0=true := by decide +kernel
private theorem w0071_0000_piece1 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 1=true := by decide +kernel
private theorem w0071_0000 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 0=true :=
  (join_windows (step := 48) (j := 0) w0071_0000_piece0 w0071_0000_piece1)

private theorem w0071_0001_piece2 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 2=true := by decide +kernel
private theorem w0071_0001_piece3 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 3=true := by decide +kernel
private theorem w0071_0001 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 1=true :=
  (join_windows (step := 48) (j := 1) w0071_0001_piece2 w0071_0001_piece3)

private theorem w0071_0002_piece4 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 4=true := by decide +kernel
private theorem w0071_0002_piece5 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 5=true := by decide +kernel
private theorem w0071_0002 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 2=true :=
  (join_windows (step := 48) (j := 2) w0071_0002_piece4 w0071_0002_piece5)

private theorem w0071_0003_piece6 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 6=true := by decide +kernel
private theorem w0071_0003_piece7 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 7=true := by decide +kernel
private theorem w0071_0003 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 3=true :=
  (join_windows (step := 48) (j := 3) w0071_0003_piece6 w0071_0003_piece7)

private theorem w0071_0004_piece8 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 8=true := by decide +kernel
private theorem w0071_0004_piece9 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 9=true := by decide +kernel
private theorem w0071_0004 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 4=true :=
  (join_windows (step := 48) (j := 4) w0071_0004_piece8 w0071_0004_piece9)

private theorem w0071_0005_piece10 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 10=true := by decide +kernel
private theorem w0071_0005_piece11 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 11=true := by decide +kernel
private theorem w0071_0005 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 5=true :=
  (join_windows (step := 48) (j := 5) w0071_0005_piece10 w0071_0005_piece11)

private theorem w0071_0006_piece12 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 12=true := by decide +kernel
private theorem w0071_0006_piece13 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 13=true := by decide +kernel
private theorem w0071_0006 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 6=true :=
  (join_windows (step := 48) (j := 6) w0071_0006_piece12 w0071_0006_piece13)

private theorem w0071_0007_piece14 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 14=true := by decide +kernel
private theorem w0071_0007_piece15 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 48 15=true := by decide +kernel
private theorem w0071_0007 : Machine.window 9 0 Numbers.base0071 PriceData.ledger0071 96 7=true :=
  (join_windows (step := 48) (j := 7) w0071_0007_piece14 w0071_0007_piece15)

theorem batch0071_0000 : Machine.batch 9 0 Numbers.base0071 PriceData.ledger0071 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0071_0000) w0071_0001) w0071_0002) w0071_0003) w0071_0004) w0071_0005) w0071_0006) w0071_0007)

private theorem w0068_0000_piece0 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 0=true := by decide +kernel
private theorem w0068_0000_piece1 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 1=true := by decide +kernel
private theorem w0068_0000 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 0=true :=
  (join_windows (step := 48) (j := 0) w0068_0000_piece0 w0068_0000_piece1)

private theorem w0068_0001_piece2 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 2=true := by decide +kernel
private theorem w0068_0001_piece3 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 3=true := by decide +kernel
private theorem w0068_0001 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 1=true :=
  (join_windows (step := 48) (j := 1) w0068_0001_piece2 w0068_0001_piece3)

private theorem w0068_0002_piece4 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 4=true := by decide +kernel
private theorem w0068_0002_piece5 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 5=true := by decide +kernel
private theorem w0068_0002 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 2=true :=
  (join_windows (step := 48) (j := 2) w0068_0002_piece4 w0068_0002_piece5)

private theorem w0068_0003_piece6 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 6=true := by decide +kernel
private theorem w0068_0003_piece7 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 7=true := by decide +kernel
private theorem w0068_0003 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 3=true :=
  (join_windows (step := 48) (j := 3) w0068_0003_piece6 w0068_0003_piece7)

private theorem w0068_0004_piece8 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 8=true := by decide +kernel
private theorem w0068_0004_piece9 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 9=true := by decide +kernel
private theorem w0068_0004 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 4=true :=
  (join_windows (step := 48) (j := 4) w0068_0004_piece8 w0068_0004_piece9)

private theorem w0068_0005_piece10 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 10=true := by decide +kernel
private theorem w0068_0005_piece11 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 11=true := by decide +kernel
private theorem w0068_0005 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 5=true :=
  (join_windows (step := 48) (j := 5) w0068_0005_piece10 w0068_0005_piece11)

private theorem w0068_0006_piece12 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 12=true := by decide +kernel
private theorem w0068_0006_piece13 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 13=true := by decide +kernel
private theorem w0068_0006 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 6=true :=
  (join_windows (step := 48) (j := 6) w0068_0006_piece12 w0068_0006_piece13)

private theorem w0068_0007_piece14 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 14=true := by decide +kernel
private theorem w0068_0007_piece15 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 15=true := by decide +kernel
private theorem w0068_0007 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 7=true :=
  (join_windows (step := 48) (j := 7) w0068_0007_piece14 w0068_0007_piece15)

private theorem w0068_0008_piece16 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 16=true := by decide +kernel
private theorem w0068_0008_piece17 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 17=true := by decide +kernel
private theorem w0068_0008 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 8=true :=
  (join_windows (step := 48) (j := 8) w0068_0008_piece16 w0068_0008_piece17)

private theorem w0068_0009_piece18 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 18=true := by decide +kernel
private theorem w0068_0009_piece19 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 48 19=true := by decide +kernel
private theorem w0068_0009 : Machine.window 9 0 Numbers.base0068 PriceData.ledger0068 96 9=true :=
  (join_windows (step := 48) (j := 9) w0068_0009_piece18 w0068_0009_piece19)

theorem batch0068_0000 : Machine.batch 9 0 Numbers.base0068 PriceData.ledger0068 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0068_0000) w0068_0001) w0068_0002) w0068_0003) w0068_0004) w0068_0005) w0068_0006) w0068_0007) w0068_0008) w0068_0009)

private theorem w0074_0000_piece0 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 0=true := by decide +kernel
private theorem w0074_0000_piece1 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 1=true := by decide +kernel
private theorem w0074_0000 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 0=true :=
  (join_windows (step := 48) (j := 0) w0074_0000_piece0 w0074_0000_piece1)

private theorem w0074_0001_piece2 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 2=true := by decide +kernel
private theorem w0074_0001_piece3 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 3=true := by decide +kernel
private theorem w0074_0001 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 1=true :=
  (join_windows (step := 48) (j := 1) w0074_0001_piece2 w0074_0001_piece3)

private theorem w0074_0002_piece4 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 4=true := by decide +kernel
private theorem w0074_0002_piece5 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 5=true := by decide +kernel
private theorem w0074_0002 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 2=true :=
  (join_windows (step := 48) (j := 2) w0074_0002_piece4 w0074_0002_piece5)

private theorem w0074_0003_piece6 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 6=true := by decide +kernel
private theorem w0074_0003_piece7 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 7=true := by decide +kernel
private theorem w0074_0003 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 3=true :=
  (join_windows (step := 48) (j := 3) w0074_0003_piece6 w0074_0003_piece7)

private theorem w0074_0004_piece8 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 8=true := by decide +kernel
private theorem w0074_0004_piece9 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 9=true := by decide +kernel
private theorem w0074_0004 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 4=true :=
  (join_windows (step := 48) (j := 4) w0074_0004_piece8 w0074_0004_piece9)

private theorem w0074_0005_piece10 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 10=true := by decide +kernel
private theorem w0074_0005_piece11 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 11=true := by decide +kernel
private theorem w0074_0005 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 5=true :=
  (join_windows (step := 48) (j := 5) w0074_0005_piece10 w0074_0005_piece11)

private theorem w0074_0006_piece12 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 12=true := by decide +kernel
private theorem w0074_0006_piece13 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 13=true := by decide +kernel
private theorem w0074_0006 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 6=true :=
  (join_windows (step := 48) (j := 6) w0074_0006_piece12 w0074_0006_piece13)

private theorem w0074_0007_piece14 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 14=true := by decide +kernel
private theorem w0074_0007_piece15 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 15=true := by decide +kernel
private theorem w0074_0007 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 7=true :=
  (join_windows (step := 48) (j := 7) w0074_0007_piece14 w0074_0007_piece15)

private theorem w0074_0008_piece16 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 16=true := by decide +kernel
private theorem w0074_0008_piece17 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 17=true := by decide +kernel
private theorem w0074_0008 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 8=true :=
  (join_windows (step := 48) (j := 8) w0074_0008_piece16 w0074_0008_piece17)

private theorem w0074_0009_piece18 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 18=true := by decide +kernel
private theorem w0074_0009_piece19 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 48 19=true := by decide +kernel
private theorem w0074_0009 : Machine.window 10 0 Numbers.base0074 PriceData.ledger0074 96 9=true :=
  (join_windows (step := 48) (j := 9) w0074_0009_piece18 w0074_0009_piece19)

theorem batch0074_0000 : Machine.batch 10 0 Numbers.base0074 PriceData.ledger0074 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0074_0000) w0074_0001) w0074_0002) w0074_0003) w0074_0004) w0074_0005) w0074_0006) w0074_0007) w0074_0008) w0074_0009)

private theorem w0075_0000_piece0 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 0=true := by decide +kernel
private theorem w0075_0000_piece1 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 1=true := by decide +kernel
private theorem w0075_0000 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 0=true :=
  (join_windows (step := 48) (j := 0) w0075_0000_piece0 w0075_0000_piece1)

private theorem w0075_0001_piece2 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 2=true := by decide +kernel
private theorem w0075_0001_piece3 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 3=true := by decide +kernel
private theorem w0075_0001 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 1=true :=
  (join_windows (step := 48) (j := 1) w0075_0001_piece2 w0075_0001_piece3)

private theorem w0075_0002_piece4 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 4=true := by decide +kernel
private theorem w0075_0002_piece5 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 5=true := by decide +kernel
private theorem w0075_0002 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 2=true :=
  (join_windows (step := 48) (j := 2) w0075_0002_piece4 w0075_0002_piece5)

private theorem w0075_0003_piece6 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 6=true := by decide +kernel
private theorem w0075_0003_piece7 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 7=true := by decide +kernel
private theorem w0075_0003 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 3=true :=
  (join_windows (step := 48) (j := 3) w0075_0003_piece6 w0075_0003_piece7)

private theorem w0075_0004_piece8 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 8=true := by decide +kernel
private theorem w0075_0004_piece9 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 9=true := by decide +kernel
private theorem w0075_0004 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 4=true :=
  (join_windows (step := 48) (j := 4) w0075_0004_piece8 w0075_0004_piece9)

private theorem w0075_0005_piece10 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 10=true := by decide +kernel
private theorem w0075_0005_piece11 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 11=true := by decide +kernel
private theorem w0075_0005 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 5=true :=
  (join_windows (step := 48) (j := 5) w0075_0005_piece10 w0075_0005_piece11)

private theorem w0075_0006_piece12 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 12=true := by decide +kernel
private theorem w0075_0006_piece13 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 13=true := by decide +kernel
private theorem w0075_0006 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 6=true :=
  (join_windows (step := 48) (j := 6) w0075_0006_piece12 w0075_0006_piece13)

private theorem w0075_0007_piece14 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 14=true := by decide +kernel
private theorem w0075_0007_piece15 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 15=true := by decide +kernel
private theorem w0075_0007 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 7=true :=
  (join_windows (step := 48) (j := 7) w0075_0007_piece14 w0075_0007_piece15)

private theorem w0075_0008_piece16 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 16=true := by decide +kernel
private theorem w0075_0008_piece17 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 17=true := by decide +kernel
private theorem w0075_0008 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 8=true :=
  (join_windows (step := 48) (j := 8) w0075_0008_piece16 w0075_0008_piece17)

private theorem w0075_0009_piece18 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 18=true := by decide +kernel
private theorem w0075_0009_piece19 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 48 19=true := by decide +kernel
private theorem w0075_0009 : Machine.window 10 0 Numbers.base0075 PriceData.ledger0075 96 9=true :=
  (join_windows (step := 48) (j := 9) w0075_0009_piece18 w0075_0009_piece19)

theorem batch0075_0000 : Machine.batch 10 0 Numbers.base0075 PriceData.ledger0075 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0075_0000) w0075_0001) w0075_0002) w0075_0003) w0075_0004) w0075_0005) w0075_0006) w0075_0007) w0075_0008) w0075_0009)

private theorem w0086_0000_piece0 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 0=true := by decide +kernel
private theorem w0086_0000_piece1 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 1=true := by decide +kernel
private theorem w0086_0000 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 0=true :=
  (join_windows (step := 48) (j := 0) w0086_0000_piece0 w0086_0000_piece1)

private theorem w0086_0001_piece2 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 2=true := by decide +kernel
private theorem w0086_0001_piece3 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 3=true := by decide +kernel
private theorem w0086_0001 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 1=true :=
  (join_windows (step := 48) (j := 1) w0086_0001_piece2 w0086_0001_piece3)

private theorem w0086_0002_piece4 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 4=true := by decide +kernel
private theorem w0086_0002_piece5 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 5=true := by decide +kernel
private theorem w0086_0002 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 2=true :=
  (join_windows (step := 48) (j := 2) w0086_0002_piece4 w0086_0002_piece5)

private theorem w0086_0003_piece6 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 6=true := by decide +kernel
private theorem w0086_0003_piece7 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 7=true := by decide +kernel
private theorem w0086_0003 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 3=true :=
  (join_windows (step := 48) (j := 3) w0086_0003_piece6 w0086_0003_piece7)

private theorem w0086_0004_piece8 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 8=true := by decide +kernel
private theorem w0086_0004_piece9 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 9=true := by decide +kernel
private theorem w0086_0004 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 4=true :=
  (join_windows (step := 48) (j := 4) w0086_0004_piece8 w0086_0004_piece9)

private theorem w0086_0005_piece10 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 10=true := by decide +kernel
private theorem w0086_0005_piece11 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 11=true := by decide +kernel
private theorem w0086_0005 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 5=true :=
  (join_windows (step := 48) (j := 5) w0086_0005_piece10 w0086_0005_piece11)

private theorem w0086_0006_piece12 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 12=true := by decide +kernel
private theorem w0086_0006_piece13 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 13=true := by decide +kernel
private theorem w0086_0006 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 6=true :=
  (join_windows (step := 48) (j := 6) w0086_0006_piece12 w0086_0006_piece13)

private theorem w0086_0007_piece14 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 14=true := by decide +kernel
private theorem w0086_0007_piece15 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 15=true := by decide +kernel
private theorem w0086_0007 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 7=true :=
  (join_windows (step := 48) (j := 7) w0086_0007_piece14 w0086_0007_piece15)

private theorem w0086_0008_piece16 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 16=true := by decide +kernel
private theorem w0086_0008_piece17 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 17=true := by decide +kernel
private theorem w0086_0008 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 8=true :=
  (join_windows (step := 48) (j := 8) w0086_0008_piece16 w0086_0008_piece17)

private theorem w0086_0009_piece18 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 18=true := by decide +kernel
private theorem w0086_0009_piece19 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 48 19=true := by decide +kernel
private theorem w0086_0009 : Machine.window 10 0 Numbers.base0086 PriceData.ledger0086 96 9=true :=
  (join_windows (step := 48) (j := 9) w0086_0009_piece18 w0086_0009_piece19)

theorem batch0086_0000 : Machine.batch 10 0 Numbers.base0086 PriceData.ledger0086 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0086_0000) w0086_0001) w0086_0002) w0086_0003) w0086_0004) w0086_0005) w0086_0006) w0086_0007) w0086_0008) w0086_0009)

private theorem w0072_0000_piece0 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 0=true := by decide +kernel
private theorem w0072_0000_piece1 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 1=true := by decide +kernel
private theorem w0072_0000 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 0=true :=
  (join_windows (step := 48) (j := 0) w0072_0000_piece0 w0072_0000_piece1)

private theorem w0072_0001_piece2 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 2=true := by decide +kernel
private theorem w0072_0001_piece3 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 3=true := by decide +kernel
private theorem w0072_0001 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 1=true :=
  (join_windows (step := 48) (j := 1) w0072_0001_piece2 w0072_0001_piece3)

private theorem w0072_0002_piece4 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 4=true := by decide +kernel
private theorem w0072_0002_piece5 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 5=true := by decide +kernel
private theorem w0072_0002 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 2=true :=
  (join_windows (step := 48) (j := 2) w0072_0002_piece4 w0072_0002_piece5)

private theorem w0072_0003_piece6 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 6=true := by decide +kernel
private theorem w0072_0003_piece7 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 7=true := by decide +kernel
private theorem w0072_0003 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 3=true :=
  (join_windows (step := 48) (j := 3) w0072_0003_piece6 w0072_0003_piece7)

private theorem w0072_0004_piece8 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 8=true := by decide +kernel
private theorem w0072_0004_piece9 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 9=true := by decide +kernel
private theorem w0072_0004 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 4=true :=
  (join_windows (step := 48) (j := 4) w0072_0004_piece8 w0072_0004_piece9)

private theorem w0072_0005_piece10 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 10=true := by decide +kernel
private theorem w0072_0005_piece11 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 11=true := by decide +kernel
private theorem w0072_0005 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 5=true :=
  (join_windows (step := 48) (j := 5) w0072_0005_piece10 w0072_0005_piece11)

private theorem w0072_0006_piece12 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 12=true := by decide +kernel
private theorem w0072_0006_piece13 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 13=true := by decide +kernel
private theorem w0072_0006 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 6=true :=
  (join_windows (step := 48) (j := 6) w0072_0006_piece12 w0072_0006_piece13)

private theorem w0072_0007_piece14 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 14=true := by decide +kernel
private theorem w0072_0007_piece15 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 15=true := by decide +kernel
private theorem w0072_0007 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 7=true :=
  (join_windows (step := 48) (j := 7) w0072_0007_piece14 w0072_0007_piece15)

private theorem w0072_0008_piece16 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 16=true := by decide +kernel
private theorem w0072_0008_piece17 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 17=true := by decide +kernel
private theorem w0072_0008 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 8=true :=
  (join_windows (step := 48) (j := 8) w0072_0008_piece16 w0072_0008_piece17)

private theorem w0072_0009_piece18 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 18=true := by decide +kernel
private theorem w0072_0009_piece19 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 48 19=true := by decide +kernel
private theorem w0072_0009 : Machine.window 10 0 Numbers.base0072 PriceData.ledger0072 96 9=true :=
  (join_windows (step := 48) (j := 9) w0072_0009_piece18 w0072_0009_piece19)

theorem batch0072_0000 : Machine.batch 10 0 Numbers.base0072 PriceData.ledger0072 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0072_0000) w0072_0001) w0072_0002) w0072_0003) w0072_0004) w0072_0005) w0072_0006) w0072_0007) w0072_0008) w0072_0009)

private theorem w0079_0000_piece0 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 0=true := by decide +kernel
private theorem w0079_0000_piece1 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 1=true := by decide +kernel
private theorem w0079_0000 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 0=true :=
  (join_windows (step := 48) (j := 0) w0079_0000_piece0 w0079_0000_piece1)

private theorem w0079_0001_piece2 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 2=true := by decide +kernel
private theorem w0079_0001_piece3 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 3=true := by decide +kernel
private theorem w0079_0001 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 1=true :=
  (join_windows (step := 48) (j := 1) w0079_0001_piece2 w0079_0001_piece3)

private theorem w0079_0002_piece4 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 4=true := by decide +kernel
private theorem w0079_0002_piece5 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 5=true := by decide +kernel
private theorem w0079_0002 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 2=true :=
  (join_windows (step := 48) (j := 2) w0079_0002_piece4 w0079_0002_piece5)

private theorem w0079_0003_piece6 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 6=true := by decide +kernel
private theorem w0079_0003_piece7 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 7=true := by decide +kernel
private theorem w0079_0003 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 3=true :=
  (join_windows (step := 48) (j := 3) w0079_0003_piece6 w0079_0003_piece7)

private theorem w0079_0004_piece8 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 8=true := by decide +kernel
private theorem w0079_0004_piece9 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 9=true := by decide +kernel
private theorem w0079_0004 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 4=true :=
  (join_windows (step := 48) (j := 4) w0079_0004_piece8 w0079_0004_piece9)

private theorem w0079_0005_piece10 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 10=true := by decide +kernel
private theorem w0079_0005_piece11 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 11=true := by decide +kernel
private theorem w0079_0005 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 5=true :=
  (join_windows (step := 48) (j := 5) w0079_0005_piece10 w0079_0005_piece11)

private theorem w0079_0006_piece12 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 12=true := by decide +kernel
private theorem w0079_0006_piece13 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 13=true := by decide +kernel
private theorem w0079_0006 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 6=true :=
  (join_windows (step := 48) (j := 6) w0079_0006_piece12 w0079_0006_piece13)

private theorem w0079_0007_piece14 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 14=true := by decide +kernel
private theorem w0079_0007_piece15 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 15=true := by decide +kernel
private theorem w0079_0007 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 7=true :=
  (join_windows (step := 48) (j := 7) w0079_0007_piece14 w0079_0007_piece15)

private theorem w0079_0008_piece16 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 16=true := by decide +kernel
private theorem w0079_0008_piece17 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 17=true := by decide +kernel
private theorem w0079_0008 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 8=true :=
  (join_windows (step := 48) (j := 8) w0079_0008_piece16 w0079_0008_piece17)

private theorem w0079_0009_piece18 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 18=true := by decide +kernel
private theorem w0079_0009_piece19 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 19=true := by decide +kernel
private theorem w0079_0009 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 9=true :=
  (join_windows (step := 48) (j := 9) w0079_0009_piece18 w0079_0009_piece19)

private theorem w0079_0010_piece20 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 20=true := by decide +kernel
private theorem w0079_0010_piece21 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 48 21=true := by decide +kernel
private theorem w0079_0010 : Machine.window 10 0 Numbers.base0079 PriceData.ledger0079 96 10=true :=
  (join_windows (step := 48) (j := 10) w0079_0010_piece20 w0079_0010_piece21)

theorem batch0079_0000 : Machine.batch 10 0 Numbers.base0079 PriceData.ledger0079 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0079_0000) w0079_0001) w0079_0002) w0079_0003) w0079_0004) w0079_0005) w0079_0006) w0079_0007) w0079_0008) w0079_0009) w0079_0010)

end Levine.BookPair.IntegerChecks
