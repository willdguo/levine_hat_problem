import Levine.BookPairNumbers.Part059
import Levine.BookPairPriceData.Part059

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

private theorem w3727_0000_piece0 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 0=true := by decide +kernel
private theorem w3727_0000_piece1 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 1=true := by decide +kernel
private theorem w3727_0000 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 0=true :=
  (join_windows (step := 48) (j := 0) w3727_0000_piece0 w3727_0000_piece1)

private theorem w3727_0001_piece2 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 2=true := by decide +kernel
private theorem w3727_0001_piece3 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 3=true := by decide +kernel
private theorem w3727_0001 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 1=true :=
  (join_windows (step := 48) (j := 1) w3727_0001_piece2 w3727_0001_piece3)

private theorem w3727_0002_piece4 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 4=true := by decide +kernel
private theorem w3727_0002_piece5 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 5=true := by decide +kernel
private theorem w3727_0002 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 2=true :=
  (join_windows (step := 48) (j := 2) w3727_0002_piece4 w3727_0002_piece5)

private theorem w3727_0003_piece6 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 6=true := by decide +kernel
private theorem w3727_0003_piece7 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 7=true := by decide +kernel
private theorem w3727_0003 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 3=true :=
  (join_windows (step := 48) (j := 3) w3727_0003_piece6 w3727_0003_piece7)

private theorem w3727_0004_piece8 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 8=true := by decide +kernel
private theorem w3727_0004_piece9 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 9=true := by decide +kernel
private theorem w3727_0004 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 4=true :=
  (join_windows (step := 48) (j := 4) w3727_0004_piece8 w3727_0004_piece9)

private theorem w3727_0005_piece10 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 10=true := by decide +kernel
private theorem w3727_0005_piece11 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 11=true := by decide +kernel
private theorem w3727_0005 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 5=true :=
  (join_windows (step := 48) (j := 5) w3727_0005_piece10 w3727_0005_piece11)

private theorem w3727_0006_piece12 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 12=true := by decide +kernel
private theorem w3727_0006_piece13 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 13=true := by decide +kernel
private theorem w3727_0006 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 6=true :=
  (join_windows (step := 48) (j := 6) w3727_0006_piece12 w3727_0006_piece13)

private theorem w3727_0007_piece14 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 14=true := by decide +kernel
private theorem w3727_0007_piece15 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 15=true := by decide +kernel
private theorem w3727_0007 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 7=true :=
  (join_windows (step := 48) (j := 7) w3727_0007_piece14 w3727_0007_piece15)

private theorem w3727_0008_piece16 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 16=true := by decide +kernel
private theorem w3727_0008_piece17 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 48 17=true := by decide +kernel
private theorem w3727_0008 : Machine.window 9 0 Numbers.base3727 PriceData.ledger3727 96 8=true :=
  (join_windows (step := 48) (j := 8) w3727_0008_piece16 w3727_0008_piece17)

theorem batch3727_0000 : Machine.batch 9 0 Numbers.base3727 PriceData.ledger3727 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3727_0000) w3727_0001) w3727_0002) w3727_0003) w3727_0004) w3727_0005) w3727_0006) w3727_0007) w3727_0008)

private theorem w3738_0000_piece0 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 0=true := by decide +kernel
private theorem w3738_0000_piece1 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 1=true := by decide +kernel
private theorem w3738_0000 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 0=true :=
  (join_windows (step := 48) (j := 0) w3738_0000_piece0 w3738_0000_piece1)

private theorem w3738_0001_piece2 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 2=true := by decide +kernel
private theorem w3738_0001_piece3 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 3=true := by decide +kernel
private theorem w3738_0001 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 1=true :=
  (join_windows (step := 48) (j := 1) w3738_0001_piece2 w3738_0001_piece3)

private theorem w3738_0002_piece4 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 4=true := by decide +kernel
private theorem w3738_0002_piece5 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 5=true := by decide +kernel
private theorem w3738_0002 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 2=true :=
  (join_windows (step := 48) (j := 2) w3738_0002_piece4 w3738_0002_piece5)

private theorem w3738_0003_piece6 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 6=true := by decide +kernel
private theorem w3738_0003_piece7 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 7=true := by decide +kernel
private theorem w3738_0003 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 3=true :=
  (join_windows (step := 48) (j := 3) w3738_0003_piece6 w3738_0003_piece7)

private theorem w3738_0004_piece8 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 8=true := by decide +kernel
private theorem w3738_0004_piece9 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 9=true := by decide +kernel
private theorem w3738_0004 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 4=true :=
  (join_windows (step := 48) (j := 4) w3738_0004_piece8 w3738_0004_piece9)

private theorem w3738_0005_piece10 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 10=true := by decide +kernel
private theorem w3738_0005_piece11 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 11=true := by decide +kernel
private theorem w3738_0005 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 5=true :=
  (join_windows (step := 48) (j := 5) w3738_0005_piece10 w3738_0005_piece11)

private theorem w3738_0006_piece12 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 12=true := by decide +kernel
private theorem w3738_0006_piece13 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 13=true := by decide +kernel
private theorem w3738_0006 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 6=true :=
  (join_windows (step := 48) (j := 6) w3738_0006_piece12 w3738_0006_piece13)

private theorem w3738_0007_piece14 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 14=true := by decide +kernel
private theorem w3738_0007_piece15 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 15=true := by decide +kernel
private theorem w3738_0007 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 7=true :=
  (join_windows (step := 48) (j := 7) w3738_0007_piece14 w3738_0007_piece15)

private theorem w3738_0008_piece16 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 16=true := by decide +kernel
private theorem w3738_0008_piece17 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 48 17=true := by decide +kernel
private theorem w3738_0008 : Machine.window 9 0 Numbers.base3738 PriceData.ledger3738 96 8=true :=
  (join_windows (step := 48) (j := 8) w3738_0008_piece16 w3738_0008_piece17)

theorem batch3738_0000 : Machine.batch 9 0 Numbers.base3738 PriceData.ledger3738 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3738_0000) w3738_0001) w3738_0002) w3738_0003) w3738_0004) w3738_0005) w3738_0006) w3738_0007) w3738_0008)

private theorem w4483_0000_piece0 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 0=true := by decide +kernel
private theorem w4483_0000_piece1 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 1=true := by decide +kernel
private theorem w4483_0000 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 0=true :=
  (join_windows (step := 48) (j := 0) w4483_0000_piece0 w4483_0000_piece1)

private theorem w4483_0001_piece2 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 2=true := by decide +kernel
private theorem w4483_0001_piece3 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 3=true := by decide +kernel
private theorem w4483_0001 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 1=true :=
  (join_windows (step := 48) (j := 1) w4483_0001_piece2 w4483_0001_piece3)

private theorem w4483_0002_piece4 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 4=true := by decide +kernel
private theorem w4483_0002_piece5 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 5=true := by decide +kernel
private theorem w4483_0002 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 2=true :=
  (join_windows (step := 48) (j := 2) w4483_0002_piece4 w4483_0002_piece5)

private theorem w4483_0003_piece6 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 6=true := by decide +kernel
private theorem w4483_0003_piece7 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 7=true := by decide +kernel
private theorem w4483_0003 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 3=true :=
  (join_windows (step := 48) (j := 3) w4483_0003_piece6 w4483_0003_piece7)

private theorem w4483_0004_piece8 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 8=true := by decide +kernel
private theorem w4483_0004_piece9 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 9=true := by decide +kernel
private theorem w4483_0004 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 4=true :=
  (join_windows (step := 48) (j := 4) w4483_0004_piece8 w4483_0004_piece9)

private theorem w4483_0005_piece10 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 10=true := by decide +kernel
private theorem w4483_0005_piece11 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 11=true := by decide +kernel
private theorem w4483_0005 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 5=true :=
  (join_windows (step := 48) (j := 5) w4483_0005_piece10 w4483_0005_piece11)

private theorem w4483_0006_piece12 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 12=true := by decide +kernel
private theorem w4483_0006_piece13 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 13=true := by decide +kernel
private theorem w4483_0006 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 6=true :=
  (join_windows (step := 48) (j := 6) w4483_0006_piece12 w4483_0006_piece13)

private theorem w4483_0007_piece14 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 14=true := by decide +kernel
private theorem w4483_0007_piece15 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 15=true := by decide +kernel
private theorem w4483_0007 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 7=true :=
  (join_windows (step := 48) (j := 7) w4483_0007_piece14 w4483_0007_piece15)

private theorem w4483_0008_piece16 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 16=true := by decide +kernel
private theorem w4483_0008_piece17 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 17=true := by decide +kernel
private theorem w4483_0008 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 8=true :=
  (join_windows (step := 48) (j := 8) w4483_0008_piece16 w4483_0008_piece17)

private theorem w4483_0009_piece18 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 18=true := by decide +kernel
private theorem w4483_0009_piece19 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 48 19=true := by decide +kernel
private theorem w4483_0009 : Machine.window 9 0 Numbers.base4483 PriceData.ledger4483 96 9=true :=
  (join_windows (step := 48) (j := 9) w4483_0009_piece18 w4483_0009_piece19)

theorem batch4483_0000 : Machine.batch 9 0 Numbers.base4483 PriceData.ledger4483 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4483_0000) w4483_0001) w4483_0002) w4483_0003) w4483_0004) w4483_0005) w4483_0006) w4483_0007) w4483_0008) w4483_0009)

private theorem w4864_0000_piece0 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 0=true := by decide +kernel
private theorem w4864_0000_piece1 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 1=true := by decide +kernel
private theorem w4864_0000 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 0=true :=
  (join_windows (step := 48) (j := 0) w4864_0000_piece0 w4864_0000_piece1)

private theorem w4864_0001_piece2 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 2=true := by decide +kernel
private theorem w4864_0001_piece3 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 3=true := by decide +kernel
private theorem w4864_0001 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 1=true :=
  (join_windows (step := 48) (j := 1) w4864_0001_piece2 w4864_0001_piece3)

private theorem w4864_0002_piece4 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 4=true := by decide +kernel
private theorem w4864_0002_piece5 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 5=true := by decide +kernel
private theorem w4864_0002 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 2=true :=
  (join_windows (step := 48) (j := 2) w4864_0002_piece4 w4864_0002_piece5)

private theorem w4864_0003_piece6 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 6=true := by decide +kernel
private theorem w4864_0003_piece7 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 7=true := by decide +kernel
private theorem w4864_0003 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 3=true :=
  (join_windows (step := 48) (j := 3) w4864_0003_piece6 w4864_0003_piece7)

private theorem w4864_0004_piece8 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 8=true := by decide +kernel
private theorem w4864_0004_piece9 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 9=true := by decide +kernel
private theorem w4864_0004 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 4=true :=
  (join_windows (step := 48) (j := 4) w4864_0004_piece8 w4864_0004_piece9)

private theorem w4864_0005_piece10 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 10=true := by decide +kernel
private theorem w4864_0005_piece11 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 11=true := by decide +kernel
private theorem w4864_0005 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 5=true :=
  (join_windows (step := 48) (j := 5) w4864_0005_piece10 w4864_0005_piece11)

private theorem w4864_0006_piece12 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 12=true := by decide +kernel
private theorem w4864_0006_piece13 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 13=true := by decide +kernel
private theorem w4864_0006 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 6=true :=
  (join_windows (step := 48) (j := 6) w4864_0006_piece12 w4864_0006_piece13)

private theorem w4864_0007_piece14 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 14=true := by decide +kernel
private theorem w4864_0007_piece15 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 15=true := by decide +kernel
private theorem w4864_0007 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 7=true :=
  (join_windows (step := 48) (j := 7) w4864_0007_piece14 w4864_0007_piece15)

private theorem w4864_0008_piece16 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 16=true := by decide +kernel
private theorem w4864_0008_piece17 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 17=true := by decide +kernel
private theorem w4864_0008 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 8=true :=
  (join_windows (step := 48) (j := 8) w4864_0008_piece16 w4864_0008_piece17)

private theorem w4864_0009_piece18 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 18=true := by decide +kernel
private theorem w4864_0009_piece19 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 48 19=true := by decide +kernel
private theorem w4864_0009 : Machine.window 10 0 Numbers.base4864 PriceData.ledger4864 96 9=true :=
  (join_windows (step := 48) (j := 9) w4864_0009_piece18 w4864_0009_piece19)

theorem batch4864_0000 : Machine.batch 10 0 Numbers.base4864 PriceData.ledger4864 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4864_0000) w4864_0001) w4864_0002) w4864_0003) w4864_0004) w4864_0005) w4864_0006) w4864_0007) w4864_0008) w4864_0009)

private theorem w4320_0000_piece0 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 0=true := by decide +kernel
private theorem w4320_0000_piece1 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 1=true := by decide +kernel
private theorem w4320_0000 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 0=true :=
  (join_windows (step := 48) (j := 0) w4320_0000_piece0 w4320_0000_piece1)

private theorem w4320_0001_piece2 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 2=true := by decide +kernel
private theorem w4320_0001_piece3 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 3=true := by decide +kernel
private theorem w4320_0001 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 1=true :=
  (join_windows (step := 48) (j := 1) w4320_0001_piece2 w4320_0001_piece3)

private theorem w4320_0002_piece4 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 4=true := by decide +kernel
private theorem w4320_0002_piece5 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 5=true := by decide +kernel
private theorem w4320_0002 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 2=true :=
  (join_windows (step := 48) (j := 2) w4320_0002_piece4 w4320_0002_piece5)

private theorem w4320_0003_piece6 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 6=true := by decide +kernel
private theorem w4320_0003_piece7 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 7=true := by decide +kernel
private theorem w4320_0003 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 3=true :=
  (join_windows (step := 48) (j := 3) w4320_0003_piece6 w4320_0003_piece7)

private theorem w4320_0004_piece8 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 8=true := by decide +kernel
private theorem w4320_0004_piece9 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 9=true := by decide +kernel
private theorem w4320_0004 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 4=true :=
  (join_windows (step := 48) (j := 4) w4320_0004_piece8 w4320_0004_piece9)

private theorem w4320_0005_piece10 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 10=true := by decide +kernel
private theorem w4320_0005_piece11 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 11=true := by decide +kernel
private theorem w4320_0005 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 5=true :=
  (join_windows (step := 48) (j := 5) w4320_0005_piece10 w4320_0005_piece11)

private theorem w4320_0006_piece12 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 12=true := by decide +kernel
private theorem w4320_0006_piece13 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 13=true := by decide +kernel
private theorem w4320_0006 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 6=true :=
  (join_windows (step := 48) (j := 6) w4320_0006_piece12 w4320_0006_piece13)

private theorem w4320_0007_piece14 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 14=true := by decide +kernel
private theorem w4320_0007_piece15 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 15=true := by decide +kernel
private theorem w4320_0007 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 7=true :=
  (join_windows (step := 48) (j := 7) w4320_0007_piece14 w4320_0007_piece15)

private theorem w4320_0008_piece16 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 16=true := by decide +kernel
private theorem w4320_0008_piece17 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 17=true := by decide +kernel
private theorem w4320_0008 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 8=true :=
  (join_windows (step := 48) (j := 8) w4320_0008_piece16 w4320_0008_piece17)

private theorem w4320_0009_piece18 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 18=true := by decide +kernel
private theorem w4320_0009_piece19 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 48 19=true := by decide +kernel
private theorem w4320_0009 : Machine.window 9 0 Numbers.base4320 PriceData.ledger4320 96 9=true :=
  (join_windows (step := 48) (j := 9) w4320_0009_piece18 w4320_0009_piece19)

theorem batch4320_0000 : Machine.batch 9 0 Numbers.base4320 PriceData.ledger4320 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4320_0000) w4320_0001) w4320_0002) w4320_0003) w4320_0004) w4320_0005) w4320_0006) w4320_0007) w4320_0008) w4320_0009)

private theorem w4862_0000_piece0 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 0=true := by decide +kernel
private theorem w4862_0000_piece1 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 1=true := by decide +kernel
private theorem w4862_0000 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 0=true :=
  (join_windows (step := 48) (j := 0) w4862_0000_piece0 w4862_0000_piece1)

private theorem w4862_0001_piece2 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 2=true := by decide +kernel
private theorem w4862_0001_piece3 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 3=true := by decide +kernel
private theorem w4862_0001 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 1=true :=
  (join_windows (step := 48) (j := 1) w4862_0001_piece2 w4862_0001_piece3)

private theorem w4862_0002_piece4 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 4=true := by decide +kernel
private theorem w4862_0002_piece5 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 5=true := by decide +kernel
private theorem w4862_0002 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 2=true :=
  (join_windows (step := 48) (j := 2) w4862_0002_piece4 w4862_0002_piece5)

private theorem w4862_0003_piece6 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 6=true := by decide +kernel
private theorem w4862_0003_piece7 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 7=true := by decide +kernel
private theorem w4862_0003 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 3=true :=
  (join_windows (step := 48) (j := 3) w4862_0003_piece6 w4862_0003_piece7)

private theorem w4862_0004_piece8 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 8=true := by decide +kernel
private theorem w4862_0004_piece9 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 9=true := by decide +kernel
private theorem w4862_0004 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 4=true :=
  (join_windows (step := 48) (j := 4) w4862_0004_piece8 w4862_0004_piece9)

private theorem w4862_0005_piece10 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 10=true := by decide +kernel
private theorem w4862_0005_piece11 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 11=true := by decide +kernel
private theorem w4862_0005 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 5=true :=
  (join_windows (step := 48) (j := 5) w4862_0005_piece10 w4862_0005_piece11)

private theorem w4862_0006_piece12 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 12=true := by decide +kernel
private theorem w4862_0006_piece13 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 13=true := by decide +kernel
private theorem w4862_0006 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 6=true :=
  (join_windows (step := 48) (j := 6) w4862_0006_piece12 w4862_0006_piece13)

private theorem w4862_0007_piece14 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 14=true := by decide +kernel
private theorem w4862_0007_piece15 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 15=true := by decide +kernel
private theorem w4862_0007 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 7=true :=
  (join_windows (step := 48) (j := 7) w4862_0007_piece14 w4862_0007_piece15)

private theorem w4862_0008_piece16 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 16=true := by decide +kernel
private theorem w4862_0008_piece17 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 17=true := by decide +kernel
private theorem w4862_0008 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 8=true :=
  (join_windows (step := 48) (j := 8) w4862_0008_piece16 w4862_0008_piece17)

private theorem w4862_0009_piece18 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 18=true := by decide +kernel
private theorem w4862_0009_piece19 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 19=true := by decide +kernel
private theorem w4862_0009 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 9=true :=
  (join_windows (step := 48) (j := 9) w4862_0009_piece18 w4862_0009_piece19)

private theorem w4862_0010_piece20 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 20=true := by decide +kernel
private theorem w4862_0010_piece21 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 21=true := by decide +kernel
private theorem w4862_0010 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 10=true :=
  (join_windows (step := 48) (j := 10) w4862_0010_piece20 w4862_0010_piece21)

private theorem w4862_0011_piece22 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 22=true := by decide +kernel
private theorem w4862_0011_piece23 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 48 23=true := by decide +kernel
private theorem w4862_0011 : Machine.window 10 0 Numbers.base4862 PriceData.ledger4862 96 11=true :=
  (join_windows (step := 48) (j := 11) w4862_0011_piece22 w4862_0011_piece23)

theorem batch4862_0000 : Machine.batch 10 0 Numbers.base4862 PriceData.ledger4862 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4862_0000) w4862_0001) w4862_0002) w4862_0003) w4862_0004) w4862_0005) w4862_0006) w4862_0007) w4862_0008) w4862_0009) w4862_0010) w4862_0011)

private theorem w4861_0000_piece0 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 0=true := by decide +kernel
private theorem w4861_0000_piece1 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 1=true := by decide +kernel
private theorem w4861_0000 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 0=true :=
  (join_windows (step := 48) (j := 0) w4861_0000_piece0 w4861_0000_piece1)

private theorem w4861_0001_piece2 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 2=true := by decide +kernel
private theorem w4861_0001_piece3 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 3=true := by decide +kernel
private theorem w4861_0001 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 1=true :=
  (join_windows (step := 48) (j := 1) w4861_0001_piece2 w4861_0001_piece3)

private theorem w4861_0002_piece4 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 4=true := by decide +kernel
private theorem w4861_0002_piece5 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 5=true := by decide +kernel
private theorem w4861_0002 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 2=true :=
  (join_windows (step := 48) (j := 2) w4861_0002_piece4 w4861_0002_piece5)

private theorem w4861_0003_piece6 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 6=true := by decide +kernel
private theorem w4861_0003_piece7 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 7=true := by decide +kernel
private theorem w4861_0003 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 3=true :=
  (join_windows (step := 48) (j := 3) w4861_0003_piece6 w4861_0003_piece7)

private theorem w4861_0004_piece8 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 8=true := by decide +kernel
private theorem w4861_0004_piece9 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 9=true := by decide +kernel
private theorem w4861_0004 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 4=true :=
  (join_windows (step := 48) (j := 4) w4861_0004_piece8 w4861_0004_piece9)

private theorem w4861_0005_piece10 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 10=true := by decide +kernel
private theorem w4861_0005_piece11 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 11=true := by decide +kernel
private theorem w4861_0005 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 5=true :=
  (join_windows (step := 48) (j := 5) w4861_0005_piece10 w4861_0005_piece11)

private theorem w4861_0006_piece12 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 12=true := by decide +kernel
private theorem w4861_0006_piece13 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 13=true := by decide +kernel
private theorem w4861_0006 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 6=true :=
  (join_windows (step := 48) (j := 6) w4861_0006_piece12 w4861_0006_piece13)

private theorem w4861_0007_piece14 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 14=true := by decide +kernel
private theorem w4861_0007_piece15 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 15=true := by decide +kernel
private theorem w4861_0007 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 7=true :=
  (join_windows (step := 48) (j := 7) w4861_0007_piece14 w4861_0007_piece15)

private theorem w4861_0008_piece16 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 16=true := by decide +kernel
private theorem w4861_0008_piece17 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 17=true := by decide +kernel
private theorem w4861_0008 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 8=true :=
  (join_windows (step := 48) (j := 8) w4861_0008_piece16 w4861_0008_piece17)

private theorem w4861_0009_piece18 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 18=true := by decide +kernel
private theorem w4861_0009_piece19 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 19=true := by decide +kernel
private theorem w4861_0009 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 9=true :=
  (join_windows (step := 48) (j := 9) w4861_0009_piece18 w4861_0009_piece19)

private theorem w4861_0010_piece20 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 20=true := by decide +kernel
private theorem w4861_0010_piece21 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 21=true := by decide +kernel
private theorem w4861_0010 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 10=true :=
  (join_windows (step := 48) (j := 10) w4861_0010_piece20 w4861_0010_piece21)

private theorem w4861_0011_piece22 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 22=true := by decide +kernel
private theorem w4861_0011_piece23 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 23=true := by decide +kernel
private theorem w4861_0011 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 11=true :=
  (join_windows (step := 48) (j := 11) w4861_0011_piece22 w4861_0011_piece23)

private theorem w4861_0012_piece24 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 24=true := by decide +kernel
private theorem w4861_0012_piece25 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 25=true := by decide +kernel
private theorem w4861_0012 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 12=true :=
  (join_windows (step := 48) (j := 12) w4861_0012_piece24 w4861_0012_piece25)

private theorem w4861_0013_piece26 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 26=true := by decide +kernel
private theorem w4861_0013_piece27 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 27=true := by decide +kernel
private theorem w4861_0013 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 13=true :=
  (join_windows (step := 48) (j := 13) w4861_0013_piece26 w4861_0013_piece27)

private theorem w4861_0014_piece28 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 28=true := by decide +kernel
private theorem w4861_0014_piece29 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 48 29=true := by decide +kernel
private theorem w4861_0014 : Machine.window 9 0 Numbers.base4861 PriceData.ledger4861 96 14=true :=
  (join_windows (step := 48) (j := 14) w4861_0014_piece28 w4861_0014_piece29)

theorem batch4861_0000 : Machine.batch 9 0 Numbers.base4861 PriceData.ledger4861 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4861_0000) w4861_0001) w4861_0002) w4861_0003) w4861_0004) w4861_0005) w4861_0006) w4861_0007) w4861_0008) w4861_0009) w4861_0010) w4861_0011) w4861_0012) w4861_0013) w4861_0014)

end Levine.BookPair.IntegerChecks
