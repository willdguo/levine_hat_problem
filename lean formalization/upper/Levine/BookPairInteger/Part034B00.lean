import Levine.BookPairNumbers.Part034
import Levine.BookPairPriceData.Part034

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

private theorem w0283_0000_piece0 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 0=true := by decide +kernel
private theorem w0283_0000_piece1 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 1=true := by decide +kernel
private theorem w0283_0000 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 0=true :=
  (join_windows (step := 48) (j := 0) w0283_0000_piece0 w0283_0000_piece1)

private theorem w0283_0001_piece2 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 2=true := by decide +kernel
private theorem w0283_0001_piece3 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 3=true := by decide +kernel
private theorem w0283_0001 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 1=true :=
  (join_windows (step := 48) (j := 1) w0283_0001_piece2 w0283_0001_piece3)

private theorem w0283_0002_piece4 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 4=true := by decide +kernel
private theorem w0283_0002_piece5 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 5=true := by decide +kernel
private theorem w0283_0002 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 2=true :=
  (join_windows (step := 48) (j := 2) w0283_0002_piece4 w0283_0002_piece5)

private theorem w0283_0003_piece6 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 6=true := by decide +kernel
private theorem w0283_0003_piece7 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 7=true := by decide +kernel
private theorem w0283_0003 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 3=true :=
  (join_windows (step := 48) (j := 3) w0283_0003_piece6 w0283_0003_piece7)

private theorem w0283_0004_piece8 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 8=true := by decide +kernel
private theorem w0283_0004_piece9 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 9=true := by decide +kernel
private theorem w0283_0004 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 4=true :=
  (join_windows (step := 48) (j := 4) w0283_0004_piece8 w0283_0004_piece9)

private theorem w0283_0005_piece10 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 10=true := by decide +kernel
private theorem w0283_0005_piece11 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 11=true := by decide +kernel
private theorem w0283_0005 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 5=true :=
  (join_windows (step := 48) (j := 5) w0283_0005_piece10 w0283_0005_piece11)

private theorem w0283_0006_piece12 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 12=true := by decide +kernel
private theorem w0283_0006_piece13 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 13=true := by decide +kernel
private theorem w0283_0006 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 6=true :=
  (join_windows (step := 48) (j := 6) w0283_0006_piece12 w0283_0006_piece13)

private theorem w0283_0007_piece14 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 14=true := by decide +kernel
private theorem w0283_0007_piece15 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 15=true := by decide +kernel
private theorem w0283_0007 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 7=true :=
  (join_windows (step := 48) (j := 7) w0283_0007_piece14 w0283_0007_piece15)

private theorem w0283_0008_piece16 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 16=true := by decide +kernel
private theorem w0283_0008_piece17 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 48 17=true := by decide +kernel
private theorem w0283_0008 : Machine.window 9 0 Numbers.base0283 PriceData.ledger0283 96 8=true :=
  (join_windows (step := 48) (j := 8) w0283_0008_piece16 w0283_0008_piece17)

theorem batch0283_0000 : Machine.batch 9 0 Numbers.base0283 PriceData.ledger0283 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0283_0000) w0283_0001) w0283_0002) w0283_0003) w0283_0004) w0283_0005) w0283_0006) w0283_0007) w0283_0008)

private theorem w0286_0000_piece0 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 0=true := by decide +kernel
private theorem w0286_0000_piece1 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 1=true := by decide +kernel
private theorem w0286_0000 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 0=true :=
  (join_windows (step := 48) (j := 0) w0286_0000_piece0 w0286_0000_piece1)

private theorem w0286_0001_piece2 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 2=true := by decide +kernel
private theorem w0286_0001_piece3 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 3=true := by decide +kernel
private theorem w0286_0001 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 1=true :=
  (join_windows (step := 48) (j := 1) w0286_0001_piece2 w0286_0001_piece3)

private theorem w0286_0002_piece4 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 4=true := by decide +kernel
private theorem w0286_0002_piece5 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 5=true := by decide +kernel
private theorem w0286_0002 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 2=true :=
  (join_windows (step := 48) (j := 2) w0286_0002_piece4 w0286_0002_piece5)

private theorem w0286_0003_piece6 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 6=true := by decide +kernel
private theorem w0286_0003_piece7 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 7=true := by decide +kernel
private theorem w0286_0003 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 3=true :=
  (join_windows (step := 48) (j := 3) w0286_0003_piece6 w0286_0003_piece7)

private theorem w0286_0004_piece8 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 8=true := by decide +kernel
private theorem w0286_0004_piece9 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 9=true := by decide +kernel
private theorem w0286_0004 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 4=true :=
  (join_windows (step := 48) (j := 4) w0286_0004_piece8 w0286_0004_piece9)

private theorem w0286_0005_piece10 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 10=true := by decide +kernel
private theorem w0286_0005_piece11 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 11=true := by decide +kernel
private theorem w0286_0005 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 5=true :=
  (join_windows (step := 48) (j := 5) w0286_0005_piece10 w0286_0005_piece11)

private theorem w0286_0006_piece12 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 12=true := by decide +kernel
private theorem w0286_0006_piece13 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 13=true := by decide +kernel
private theorem w0286_0006 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 6=true :=
  (join_windows (step := 48) (j := 6) w0286_0006_piece12 w0286_0006_piece13)

private theorem w0286_0007_piece14 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 14=true := by decide +kernel
private theorem w0286_0007_piece15 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 15=true := by decide +kernel
private theorem w0286_0007 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 7=true :=
  (join_windows (step := 48) (j := 7) w0286_0007_piece14 w0286_0007_piece15)

private theorem w0286_0008_piece16 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 16=true := by decide +kernel
private theorem w0286_0008_piece17 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 48 17=true := by decide +kernel
private theorem w0286_0008 : Machine.window 9 0 Numbers.base0286 PriceData.ledger0286 96 8=true :=
  (join_windows (step := 48) (j := 8) w0286_0008_piece16 w0286_0008_piece17)

theorem batch0286_0000 : Machine.batch 9 0 Numbers.base0286 PriceData.ledger0286 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0286_0000) w0286_0001) w0286_0002) w0286_0003) w0286_0004) w0286_0005) w0286_0006) w0286_0007) w0286_0008)

private theorem w0304_0000_piece0 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 0=true := by decide +kernel
private theorem w0304_0000_piece1 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 1=true := by decide +kernel
private theorem w0304_0000 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 0=true :=
  (join_windows (step := 48) (j := 0) w0304_0000_piece0 w0304_0000_piece1)

private theorem w0304_0001_piece2 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 2=true := by decide +kernel
private theorem w0304_0001_piece3 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 3=true := by decide +kernel
private theorem w0304_0001 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 1=true :=
  (join_windows (step := 48) (j := 1) w0304_0001_piece2 w0304_0001_piece3)

private theorem w0304_0002_piece4 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 4=true := by decide +kernel
private theorem w0304_0002_piece5 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 5=true := by decide +kernel
private theorem w0304_0002 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 2=true :=
  (join_windows (step := 48) (j := 2) w0304_0002_piece4 w0304_0002_piece5)

private theorem w0304_0003_piece6 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 6=true := by decide +kernel
private theorem w0304_0003_piece7 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 7=true := by decide +kernel
private theorem w0304_0003 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 3=true :=
  (join_windows (step := 48) (j := 3) w0304_0003_piece6 w0304_0003_piece7)

private theorem w0304_0004_piece8 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 8=true := by decide +kernel
private theorem w0304_0004_piece9 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 9=true := by decide +kernel
private theorem w0304_0004 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 4=true :=
  (join_windows (step := 48) (j := 4) w0304_0004_piece8 w0304_0004_piece9)

private theorem w0304_0005_piece10 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 10=true := by decide +kernel
private theorem w0304_0005_piece11 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 11=true := by decide +kernel
private theorem w0304_0005 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 5=true :=
  (join_windows (step := 48) (j := 5) w0304_0005_piece10 w0304_0005_piece11)

private theorem w0304_0006_piece12 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 12=true := by decide +kernel
private theorem w0304_0006_piece13 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 13=true := by decide +kernel
private theorem w0304_0006 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 6=true :=
  (join_windows (step := 48) (j := 6) w0304_0006_piece12 w0304_0006_piece13)

private theorem w0304_0007_piece14 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 14=true := by decide +kernel
private theorem w0304_0007_piece15 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 15=true := by decide +kernel
private theorem w0304_0007 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 7=true :=
  (join_windows (step := 48) (j := 7) w0304_0007_piece14 w0304_0007_piece15)

private theorem w0304_0008_piece16 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 16=true := by decide +kernel
private theorem w0304_0008_piece17 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 17=true := by decide +kernel
private theorem w0304_0008 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 8=true :=
  (join_windows (step := 48) (j := 8) w0304_0008_piece16 w0304_0008_piece17)

private theorem w0304_0009_piece18 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 18=true := by decide +kernel
private theorem w0304_0009_piece19 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 48 19=true := by decide +kernel
private theorem w0304_0009 : Machine.window 10 0 Numbers.base0304 PriceData.ledger0304 96 9=true :=
  (join_windows (step := 48) (j := 9) w0304_0009_piece18 w0304_0009_piece19)

theorem batch0304_0000 : Machine.batch 10 0 Numbers.base0304 PriceData.ledger0304 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0304_0000) w0304_0001) w0304_0002) w0304_0003) w0304_0004) w0304_0005) w0304_0006) w0304_0007) w0304_0008) w0304_0009)

private theorem w0303_0000_piece0 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 0=true := by decide +kernel
private theorem w0303_0000_piece1 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 1=true := by decide +kernel
private theorem w0303_0000 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 0=true :=
  (join_windows (step := 48) (j := 0) w0303_0000_piece0 w0303_0000_piece1)

private theorem w0303_0001_piece2 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 2=true := by decide +kernel
private theorem w0303_0001_piece3 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 3=true := by decide +kernel
private theorem w0303_0001 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 1=true :=
  (join_windows (step := 48) (j := 1) w0303_0001_piece2 w0303_0001_piece3)

private theorem w0303_0002_piece4 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 4=true := by decide +kernel
private theorem w0303_0002_piece5 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 5=true := by decide +kernel
private theorem w0303_0002 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 2=true :=
  (join_windows (step := 48) (j := 2) w0303_0002_piece4 w0303_0002_piece5)

private theorem w0303_0003_piece6 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 6=true := by decide +kernel
private theorem w0303_0003_piece7 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 7=true := by decide +kernel
private theorem w0303_0003 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 3=true :=
  (join_windows (step := 48) (j := 3) w0303_0003_piece6 w0303_0003_piece7)

private theorem w0303_0004_piece8 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 8=true := by decide +kernel
private theorem w0303_0004_piece9 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 9=true := by decide +kernel
private theorem w0303_0004 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 4=true :=
  (join_windows (step := 48) (j := 4) w0303_0004_piece8 w0303_0004_piece9)

private theorem w0303_0005_piece10 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 10=true := by decide +kernel
private theorem w0303_0005_piece11 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 11=true := by decide +kernel
private theorem w0303_0005 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 5=true :=
  (join_windows (step := 48) (j := 5) w0303_0005_piece10 w0303_0005_piece11)

private theorem w0303_0006_piece12 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 12=true := by decide +kernel
private theorem w0303_0006_piece13 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 13=true := by decide +kernel
private theorem w0303_0006 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 6=true :=
  (join_windows (step := 48) (j := 6) w0303_0006_piece12 w0303_0006_piece13)

private theorem w0303_0007_piece14 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 14=true := by decide +kernel
private theorem w0303_0007_piece15 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 15=true := by decide +kernel
private theorem w0303_0007 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 7=true :=
  (join_windows (step := 48) (j := 7) w0303_0007_piece14 w0303_0007_piece15)

private theorem w0303_0008_piece16 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 16=true := by decide +kernel
private theorem w0303_0008_piece17 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 17=true := by decide +kernel
private theorem w0303_0008 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 8=true :=
  (join_windows (step := 48) (j := 8) w0303_0008_piece16 w0303_0008_piece17)

private theorem w0303_0009_piece18 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 18=true := by decide +kernel
private theorem w0303_0009_piece19 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 48 19=true := by decide +kernel
private theorem w0303_0009 : Machine.window 10 0 Numbers.base0303 PriceData.ledger0303 96 9=true :=
  (join_windows (step := 48) (j := 9) w0303_0009_piece18 w0303_0009_piece19)

theorem batch0303_0000 : Machine.batch 10 0 Numbers.base0303 PriceData.ledger0303 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0303_0000) w0303_0001) w0303_0002) w0303_0003) w0303_0004) w0303_0005) w0303_0006) w0303_0007) w0303_0008) w0303_0009)

private theorem w0318_0000_piece0 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 0=true := by decide +kernel
private theorem w0318_0000_piece1 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 1=true := by decide +kernel
private theorem w0318_0000 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 0=true :=
  (join_windows (step := 48) (j := 0) w0318_0000_piece0 w0318_0000_piece1)

private theorem w0318_0001_piece2 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 2=true := by decide +kernel
private theorem w0318_0001_piece3 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 3=true := by decide +kernel
private theorem w0318_0001 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 1=true :=
  (join_windows (step := 48) (j := 1) w0318_0001_piece2 w0318_0001_piece3)

private theorem w0318_0002_piece4 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 4=true := by decide +kernel
private theorem w0318_0002_piece5 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 5=true := by decide +kernel
private theorem w0318_0002 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 2=true :=
  (join_windows (step := 48) (j := 2) w0318_0002_piece4 w0318_0002_piece5)

private theorem w0318_0003_piece6 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 6=true := by decide +kernel
private theorem w0318_0003_piece7 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 7=true := by decide +kernel
private theorem w0318_0003 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 3=true :=
  (join_windows (step := 48) (j := 3) w0318_0003_piece6 w0318_0003_piece7)

private theorem w0318_0004_piece8 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 8=true := by decide +kernel
private theorem w0318_0004_piece9 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 9=true := by decide +kernel
private theorem w0318_0004 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 4=true :=
  (join_windows (step := 48) (j := 4) w0318_0004_piece8 w0318_0004_piece9)

private theorem w0318_0005_piece10 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 10=true := by decide +kernel
private theorem w0318_0005_piece11 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 11=true := by decide +kernel
private theorem w0318_0005 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 5=true :=
  (join_windows (step := 48) (j := 5) w0318_0005_piece10 w0318_0005_piece11)

private theorem w0318_0006_piece12 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 12=true := by decide +kernel
private theorem w0318_0006_piece13 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 13=true := by decide +kernel
private theorem w0318_0006 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 6=true :=
  (join_windows (step := 48) (j := 6) w0318_0006_piece12 w0318_0006_piece13)

private theorem w0318_0007_piece14 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 14=true := by decide +kernel
private theorem w0318_0007_piece15 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 15=true := by decide +kernel
private theorem w0318_0007 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 7=true :=
  (join_windows (step := 48) (j := 7) w0318_0007_piece14 w0318_0007_piece15)

private theorem w0318_0008_piece16 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 16=true := by decide +kernel
private theorem w0318_0008_piece17 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 17=true := by decide +kernel
private theorem w0318_0008 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 8=true :=
  (join_windows (step := 48) (j := 8) w0318_0008_piece16 w0318_0008_piece17)

private theorem w0318_0009_piece18 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 18=true := by decide +kernel
private theorem w0318_0009_piece19 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 48 19=true := by decide +kernel
private theorem w0318_0009 : Machine.window 10 0 Numbers.base0318 PriceData.ledger0318 96 9=true :=
  (join_windows (step := 48) (j := 9) w0318_0009_piece18 w0318_0009_piece19)

theorem batch0318_0000 : Machine.batch 10 0 Numbers.base0318 PriceData.ledger0318 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0318_0000) w0318_0001) w0318_0002) w0318_0003) w0318_0004) w0318_0005) w0318_0006) w0318_0007) w0318_0008) w0318_0009)

private theorem w0319_0000_piece0 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 0=true := by decide +kernel
private theorem w0319_0000_piece1 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 1=true := by decide +kernel
private theorem w0319_0000 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 0=true :=
  (join_windows (step := 48) (j := 0) w0319_0000_piece0 w0319_0000_piece1)

private theorem w0319_0001_piece2 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 2=true := by decide +kernel
private theorem w0319_0001_piece3 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 3=true := by decide +kernel
private theorem w0319_0001 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 1=true :=
  (join_windows (step := 48) (j := 1) w0319_0001_piece2 w0319_0001_piece3)

private theorem w0319_0002_piece4 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 4=true := by decide +kernel
private theorem w0319_0002_piece5 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 5=true := by decide +kernel
private theorem w0319_0002 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 2=true :=
  (join_windows (step := 48) (j := 2) w0319_0002_piece4 w0319_0002_piece5)

private theorem w0319_0003_piece6 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 6=true := by decide +kernel
private theorem w0319_0003_piece7 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 7=true := by decide +kernel
private theorem w0319_0003 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 3=true :=
  (join_windows (step := 48) (j := 3) w0319_0003_piece6 w0319_0003_piece7)

private theorem w0319_0004_piece8 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 8=true := by decide +kernel
private theorem w0319_0004_piece9 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 9=true := by decide +kernel
private theorem w0319_0004 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 4=true :=
  (join_windows (step := 48) (j := 4) w0319_0004_piece8 w0319_0004_piece9)

private theorem w0319_0005_piece10 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 10=true := by decide +kernel
private theorem w0319_0005_piece11 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 11=true := by decide +kernel
private theorem w0319_0005 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 5=true :=
  (join_windows (step := 48) (j := 5) w0319_0005_piece10 w0319_0005_piece11)

private theorem w0319_0006_piece12 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 12=true := by decide +kernel
private theorem w0319_0006_piece13 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 13=true := by decide +kernel
private theorem w0319_0006 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 6=true :=
  (join_windows (step := 48) (j := 6) w0319_0006_piece12 w0319_0006_piece13)

private theorem w0319_0007_piece14 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 14=true := by decide +kernel
private theorem w0319_0007_piece15 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 15=true := by decide +kernel
private theorem w0319_0007 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 7=true :=
  (join_windows (step := 48) (j := 7) w0319_0007_piece14 w0319_0007_piece15)

private theorem w0319_0008_piece16 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 16=true := by decide +kernel
private theorem w0319_0008_piece17 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 17=true := by decide +kernel
private theorem w0319_0008 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 8=true :=
  (join_windows (step := 48) (j := 8) w0319_0008_piece16 w0319_0008_piece17)

private theorem w0319_0009_piece18 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 18=true := by decide +kernel
private theorem w0319_0009_piece19 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 48 19=true := by decide +kernel
private theorem w0319_0009 : Machine.window 10 0 Numbers.base0319 PriceData.ledger0319 96 9=true :=
  (join_windows (step := 48) (j := 9) w0319_0009_piece18 w0319_0009_piece19)

theorem batch0319_0000 : Machine.batch 10 0 Numbers.base0319 PriceData.ledger0319 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0319_0000) w0319_0001) w0319_0002) w0319_0003) w0319_0004) w0319_0005) w0319_0006) w0319_0007) w0319_0008) w0319_0009)

private theorem w0280_0000_piece0 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 0=true := by decide +kernel
private theorem w0280_0000_piece1 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 1=true := by decide +kernel
private theorem w0280_0000 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 0=true :=
  (join_windows (step := 48) (j := 0) w0280_0000_piece0 w0280_0000_piece1)

private theorem w0280_0001_piece2 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 2=true := by decide +kernel
private theorem w0280_0001_piece3 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 3=true := by decide +kernel
private theorem w0280_0001 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 1=true :=
  (join_windows (step := 48) (j := 1) w0280_0001_piece2 w0280_0001_piece3)

private theorem w0280_0002_piece4 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 4=true := by decide +kernel
private theorem w0280_0002_piece5 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 5=true := by decide +kernel
private theorem w0280_0002 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 2=true :=
  (join_windows (step := 48) (j := 2) w0280_0002_piece4 w0280_0002_piece5)

private theorem w0280_0003_piece6 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 6=true := by decide +kernel
private theorem w0280_0003_piece7 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 7=true := by decide +kernel
private theorem w0280_0003 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 3=true :=
  (join_windows (step := 48) (j := 3) w0280_0003_piece6 w0280_0003_piece7)

private theorem w0280_0004_piece8 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 8=true := by decide +kernel
private theorem w0280_0004_piece9 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 9=true := by decide +kernel
private theorem w0280_0004 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 4=true :=
  (join_windows (step := 48) (j := 4) w0280_0004_piece8 w0280_0004_piece9)

private theorem w0280_0005_piece10 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 10=true := by decide +kernel
private theorem w0280_0005_piece11 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 11=true := by decide +kernel
private theorem w0280_0005 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 5=true :=
  (join_windows (step := 48) (j := 5) w0280_0005_piece10 w0280_0005_piece11)

private theorem w0280_0006_piece12 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 12=true := by decide +kernel
private theorem w0280_0006_piece13 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 13=true := by decide +kernel
private theorem w0280_0006 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 6=true :=
  (join_windows (step := 48) (j := 6) w0280_0006_piece12 w0280_0006_piece13)

private theorem w0280_0007_piece14 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 14=true := by decide +kernel
private theorem w0280_0007_piece15 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 15=true := by decide +kernel
private theorem w0280_0007 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 7=true :=
  (join_windows (step := 48) (j := 7) w0280_0007_piece14 w0280_0007_piece15)

private theorem w0280_0008_piece16 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 16=true := by decide +kernel
private theorem w0280_0008_piece17 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 17=true := by decide +kernel
private theorem w0280_0008 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 8=true :=
  (join_windows (step := 48) (j := 8) w0280_0008_piece16 w0280_0008_piece17)

private theorem w0280_0009_piece18 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 18=true := by decide +kernel
private theorem w0280_0009_piece19 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 19=true := by decide +kernel
private theorem w0280_0009 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 9=true :=
  (join_windows (step := 48) (j := 9) w0280_0009_piece18 w0280_0009_piece19)

private theorem w0280_0010_piece20 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 20=true := by decide +kernel
private theorem w0280_0010_piece21 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 21=true := by decide +kernel
private theorem w0280_0010 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 10=true :=
  (join_windows (step := 48) (j := 10) w0280_0010_piece20 w0280_0010_piece21)

private theorem w0280_0011_piece22 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 22=true := by decide +kernel
private theorem w0280_0011_piece23 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 23=true := by decide +kernel
private theorem w0280_0011 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 11=true :=
  (join_windows (step := 48) (j := 11) w0280_0011_piece22 w0280_0011_piece23)

private theorem w0280_0012_piece24 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 24=true := by decide +kernel
private theorem w0280_0012_piece25 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 48 25=true := by decide +kernel
private theorem w0280_0012 : Machine.window 8 0 Numbers.base0280 PriceData.ledger0280 96 12=true :=
  (join_windows (step := 48) (j := 12) w0280_0012_piece24 w0280_0012_piece25)

theorem batch0280_0000 : Machine.batch 8 0 Numbers.base0280 PriceData.ledger0280 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0280_0000) w0280_0001) w0280_0002) w0280_0003) w0280_0004) w0280_0005) w0280_0006) w0280_0007) w0280_0008) w0280_0009) w0280_0010) w0280_0011) w0280_0012)

end Levine.BookPair.IntegerChecks
