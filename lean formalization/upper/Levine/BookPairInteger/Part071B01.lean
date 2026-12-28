import Levine.BookPairNumbers.Part071
import Levine.BookPairPriceData.Part071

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

private theorem w8221_0000_piece0 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 0=true := by decide +kernel
private theorem w8221_0000_piece1 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 1=true := by decide +kernel
private theorem w8221_0000 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 0=true :=
  (join_windows (step := 48) (j := 0) w8221_0000_piece0 w8221_0000_piece1)

private theorem w8221_0001_piece2 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 2=true := by decide +kernel
private theorem w8221_0001_piece3 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 3=true := by decide +kernel
private theorem w8221_0001 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 1=true :=
  (join_windows (step := 48) (j := 1) w8221_0001_piece2 w8221_0001_piece3)

private theorem w8221_0002_piece4 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 4=true := by decide +kernel
private theorem w8221_0002_piece5 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 5=true := by decide +kernel
private theorem w8221_0002 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 2=true :=
  (join_windows (step := 48) (j := 2) w8221_0002_piece4 w8221_0002_piece5)

private theorem w8221_0003_piece6 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 6=true := by decide +kernel
private theorem w8221_0003_piece7 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 7=true := by decide +kernel
private theorem w8221_0003 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 3=true :=
  (join_windows (step := 48) (j := 3) w8221_0003_piece6 w8221_0003_piece7)

private theorem w8221_0004_piece8 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 8=true := by decide +kernel
private theorem w8221_0004_piece9 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 9=true := by decide +kernel
private theorem w8221_0004 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 4=true :=
  (join_windows (step := 48) (j := 4) w8221_0004_piece8 w8221_0004_piece9)

private theorem w8221_0005_piece10 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 10=true := by decide +kernel
private theorem w8221_0005_piece11 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 11=true := by decide +kernel
private theorem w8221_0005 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 5=true :=
  (join_windows (step := 48) (j := 5) w8221_0005_piece10 w8221_0005_piece11)

private theorem w8221_0006_piece12 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 12=true := by decide +kernel
private theorem w8221_0006_piece13 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 13=true := by decide +kernel
private theorem w8221_0006 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 6=true :=
  (join_windows (step := 48) (j := 6) w8221_0006_piece12 w8221_0006_piece13)

private theorem w8221_0007_piece14 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 14=true := by decide +kernel
private theorem w8221_0007_piece15 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 15=true := by decide +kernel
private theorem w8221_0007 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 7=true :=
  (join_windows (step := 48) (j := 7) w8221_0007_piece14 w8221_0007_piece15)

private theorem w8221_0008_piece16 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 16=true := by decide +kernel
private theorem w8221_0008_piece17 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 48 17=true := by decide +kernel
private theorem w8221_0008 : Machine.window 8 1 Numbers.base8221 PriceData.ledger8221 96 8=true :=
  (join_windows (step := 48) (j := 8) w8221_0008_piece16 w8221_0008_piece17)

theorem batch8221_0000 : Machine.batch 8 1 Numbers.base8221 PriceData.ledger8221 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8221_0000) w8221_0001) w8221_0002) w8221_0003) w8221_0004) w8221_0005) w8221_0006) w8221_0007) w8221_0008)

private theorem w8180_0000_piece0 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 0=true := by decide +kernel
private theorem w8180_0000_piece1 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 1=true := by decide +kernel
private theorem w8180_0000 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 0=true :=
  (join_windows (step := 48) (j := 0) w8180_0000_piece0 w8180_0000_piece1)

private theorem w8180_0001_piece2 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 2=true := by decide +kernel
private theorem w8180_0001_piece3 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 3=true := by decide +kernel
private theorem w8180_0001 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 1=true :=
  (join_windows (step := 48) (j := 1) w8180_0001_piece2 w8180_0001_piece3)

private theorem w8180_0002_piece4 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 4=true := by decide +kernel
private theorem w8180_0002_piece5 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 5=true := by decide +kernel
private theorem w8180_0002 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 2=true :=
  (join_windows (step := 48) (j := 2) w8180_0002_piece4 w8180_0002_piece5)

private theorem w8180_0003_piece6 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 6=true := by decide +kernel
private theorem w8180_0003_piece7 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 7=true := by decide +kernel
private theorem w8180_0003 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 3=true :=
  (join_windows (step := 48) (j := 3) w8180_0003_piece6 w8180_0003_piece7)

private theorem w8180_0004_piece8 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 8=true := by decide +kernel
private theorem w8180_0004_piece9 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 9=true := by decide +kernel
private theorem w8180_0004 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 4=true :=
  (join_windows (step := 48) (j := 4) w8180_0004_piece8 w8180_0004_piece9)

private theorem w8180_0005_piece10 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 10=true := by decide +kernel
private theorem w8180_0005_piece11 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 11=true := by decide +kernel
private theorem w8180_0005 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 5=true :=
  (join_windows (step := 48) (j := 5) w8180_0005_piece10 w8180_0005_piece11)

private theorem w8180_0006_piece12 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 12=true := by decide +kernel
private theorem w8180_0006_piece13 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 13=true := by decide +kernel
private theorem w8180_0006 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 6=true :=
  (join_windows (step := 48) (j := 6) w8180_0006_piece12 w8180_0006_piece13)

private theorem w8180_0007_piece14 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 14=true := by decide +kernel
private theorem w8180_0007_piece15 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 15=true := by decide +kernel
private theorem w8180_0007 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 7=true :=
  (join_windows (step := 48) (j := 7) w8180_0007_piece14 w8180_0007_piece15)

private theorem w8180_0008_piece16 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 16=true := by decide +kernel
private theorem w8180_0008_piece17 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 17=true := by decide +kernel
private theorem w8180_0008 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 8=true :=
  (join_windows (step := 48) (j := 8) w8180_0008_piece16 w8180_0008_piece17)

private theorem w8180_0009_piece18 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 18=true := by decide +kernel
private theorem w8180_0009_piece19 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 48 19=true := by decide +kernel
private theorem w8180_0009 : Machine.window 10 1 Numbers.base8180 PriceData.ledger8180 96 9=true :=
  (join_windows (step := 48) (j := 9) w8180_0009_piece18 w8180_0009_piece19)

theorem batch8180_0000 : Machine.batch 10 1 Numbers.base8180 PriceData.ledger8180 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8180_0000) w8180_0001) w8180_0002) w8180_0003) w8180_0004) w8180_0005) w8180_0006) w8180_0007) w8180_0008) w8180_0009)

private theorem w8206_0000_piece0 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 0=true := by decide +kernel
private theorem w8206_0000_piece1 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 1=true := by decide +kernel
private theorem w8206_0000 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 0=true :=
  (join_windows (step := 48) (j := 0) w8206_0000_piece0 w8206_0000_piece1)

private theorem w8206_0001_piece2 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 2=true := by decide +kernel
private theorem w8206_0001_piece3 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 3=true := by decide +kernel
private theorem w8206_0001 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 1=true :=
  (join_windows (step := 48) (j := 1) w8206_0001_piece2 w8206_0001_piece3)

private theorem w8206_0002_piece4 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 4=true := by decide +kernel
private theorem w8206_0002_piece5 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 5=true := by decide +kernel
private theorem w8206_0002 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 2=true :=
  (join_windows (step := 48) (j := 2) w8206_0002_piece4 w8206_0002_piece5)

private theorem w8206_0003_piece6 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 6=true := by decide +kernel
private theorem w8206_0003_piece7 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 7=true := by decide +kernel
private theorem w8206_0003 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 3=true :=
  (join_windows (step := 48) (j := 3) w8206_0003_piece6 w8206_0003_piece7)

private theorem w8206_0004_piece8 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 8=true := by decide +kernel
private theorem w8206_0004_piece9 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 9=true := by decide +kernel
private theorem w8206_0004 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 4=true :=
  (join_windows (step := 48) (j := 4) w8206_0004_piece8 w8206_0004_piece9)

private theorem w8206_0005_piece10 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 10=true := by decide +kernel
private theorem w8206_0005_piece11 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 11=true := by decide +kernel
private theorem w8206_0005 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 5=true :=
  (join_windows (step := 48) (j := 5) w8206_0005_piece10 w8206_0005_piece11)

private theorem w8206_0006_piece12 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 12=true := by decide +kernel
private theorem w8206_0006_piece13 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 13=true := by decide +kernel
private theorem w8206_0006 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 6=true :=
  (join_windows (step := 48) (j := 6) w8206_0006_piece12 w8206_0006_piece13)

private theorem w8206_0007_piece14 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 14=true := by decide +kernel
private theorem w8206_0007_piece15 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 15=true := by decide +kernel
private theorem w8206_0007 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 7=true :=
  (join_windows (step := 48) (j := 7) w8206_0007_piece14 w8206_0007_piece15)

private theorem w8206_0008_piece16 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 16=true := by decide +kernel
private theorem w8206_0008_piece17 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 17=true := by decide +kernel
private theorem w8206_0008 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 8=true :=
  (join_windows (step := 48) (j := 8) w8206_0008_piece16 w8206_0008_piece17)

private theorem w8206_0009_piece18 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 18=true := by decide +kernel
private theorem w8206_0009_piece19 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 48 19=true := by decide +kernel
private theorem w8206_0009 : Machine.window 10 1 Numbers.base8206 PriceData.ledger8206 96 9=true :=
  (join_windows (step := 48) (j := 9) w8206_0009_piece18 w8206_0009_piece19)

theorem batch8206_0000 : Machine.batch 10 1 Numbers.base8206 PriceData.ledger8206 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8206_0000) w8206_0001) w8206_0002) w8206_0003) w8206_0004) w8206_0005) w8206_0006) w8206_0007) w8206_0008) w8206_0009)

private theorem w8210_0000_piece0 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 0=true := by decide +kernel
private theorem w8210_0000_piece1 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 1=true := by decide +kernel
private theorem w8210_0000 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 0=true :=
  (join_windows (step := 48) (j := 0) w8210_0000_piece0 w8210_0000_piece1)

private theorem w8210_0001_piece2 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 2=true := by decide +kernel
private theorem w8210_0001_piece3 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 3=true := by decide +kernel
private theorem w8210_0001 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 1=true :=
  (join_windows (step := 48) (j := 1) w8210_0001_piece2 w8210_0001_piece3)

private theorem w8210_0002_piece4 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 4=true := by decide +kernel
private theorem w8210_0002_piece5 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 5=true := by decide +kernel
private theorem w8210_0002 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 2=true :=
  (join_windows (step := 48) (j := 2) w8210_0002_piece4 w8210_0002_piece5)

private theorem w8210_0003_piece6 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 6=true := by decide +kernel
private theorem w8210_0003_piece7 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 7=true := by decide +kernel
private theorem w8210_0003 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 3=true :=
  (join_windows (step := 48) (j := 3) w8210_0003_piece6 w8210_0003_piece7)

private theorem w8210_0004_piece8 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 8=true := by decide +kernel
private theorem w8210_0004_piece9 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 9=true := by decide +kernel
private theorem w8210_0004 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 4=true :=
  (join_windows (step := 48) (j := 4) w8210_0004_piece8 w8210_0004_piece9)

private theorem w8210_0005_piece10 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 10=true := by decide +kernel
private theorem w8210_0005_piece11 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 11=true := by decide +kernel
private theorem w8210_0005 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 5=true :=
  (join_windows (step := 48) (j := 5) w8210_0005_piece10 w8210_0005_piece11)

private theorem w8210_0006_piece12 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 12=true := by decide +kernel
private theorem w8210_0006_piece13 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 13=true := by decide +kernel
private theorem w8210_0006 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 6=true :=
  (join_windows (step := 48) (j := 6) w8210_0006_piece12 w8210_0006_piece13)

private theorem w8210_0007_piece14 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 14=true := by decide +kernel
private theorem w8210_0007_piece15 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 15=true := by decide +kernel
private theorem w8210_0007 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 7=true :=
  (join_windows (step := 48) (j := 7) w8210_0007_piece14 w8210_0007_piece15)

private theorem w8210_0008_piece16 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 16=true := by decide +kernel
private theorem w8210_0008_piece17 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 17=true := by decide +kernel
private theorem w8210_0008 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 8=true :=
  (join_windows (step := 48) (j := 8) w8210_0008_piece16 w8210_0008_piece17)

private theorem w8210_0009_piece18 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 18=true := by decide +kernel
private theorem w8210_0009_piece19 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 48 19=true := by decide +kernel
private theorem w8210_0009 : Machine.window 10 1 Numbers.base8210 PriceData.ledger8210 96 9=true :=
  (join_windows (step := 48) (j := 9) w8210_0009_piece18 w8210_0009_piece19)

theorem batch8210_0000 : Machine.batch 10 1 Numbers.base8210 PriceData.ledger8210 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8210_0000) w8210_0001) w8210_0002) w8210_0003) w8210_0004) w8210_0005) w8210_0006) w8210_0007) w8210_0008) w8210_0009)

private theorem w8218_0000_piece0 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 0=true := by decide +kernel
private theorem w8218_0000_piece1 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 1=true := by decide +kernel
private theorem w8218_0000 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 0=true :=
  (join_windows (step := 48) (j := 0) w8218_0000_piece0 w8218_0000_piece1)

private theorem w8218_0001_piece2 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 2=true := by decide +kernel
private theorem w8218_0001_piece3 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 3=true := by decide +kernel
private theorem w8218_0001 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 1=true :=
  (join_windows (step := 48) (j := 1) w8218_0001_piece2 w8218_0001_piece3)

private theorem w8218_0002_piece4 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 4=true := by decide +kernel
private theorem w8218_0002_piece5 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 5=true := by decide +kernel
private theorem w8218_0002 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 2=true :=
  (join_windows (step := 48) (j := 2) w8218_0002_piece4 w8218_0002_piece5)

private theorem w8218_0003_piece6 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 6=true := by decide +kernel
private theorem w8218_0003_piece7 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 7=true := by decide +kernel
private theorem w8218_0003 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 3=true :=
  (join_windows (step := 48) (j := 3) w8218_0003_piece6 w8218_0003_piece7)

private theorem w8218_0004_piece8 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 8=true := by decide +kernel
private theorem w8218_0004_piece9 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 9=true := by decide +kernel
private theorem w8218_0004 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 4=true :=
  (join_windows (step := 48) (j := 4) w8218_0004_piece8 w8218_0004_piece9)

private theorem w8218_0005_piece10 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 10=true := by decide +kernel
private theorem w8218_0005_piece11 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 11=true := by decide +kernel
private theorem w8218_0005 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 5=true :=
  (join_windows (step := 48) (j := 5) w8218_0005_piece10 w8218_0005_piece11)

private theorem w8218_0006_piece12 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 12=true := by decide +kernel
private theorem w8218_0006_piece13 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 13=true := by decide +kernel
private theorem w8218_0006 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 6=true :=
  (join_windows (step := 48) (j := 6) w8218_0006_piece12 w8218_0006_piece13)

private theorem w8218_0007_piece14 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 14=true := by decide +kernel
private theorem w8218_0007_piece15 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 15=true := by decide +kernel
private theorem w8218_0007 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 7=true :=
  (join_windows (step := 48) (j := 7) w8218_0007_piece14 w8218_0007_piece15)

private theorem w8218_0008_piece16 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 16=true := by decide +kernel
private theorem w8218_0008_piece17 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 17=true := by decide +kernel
private theorem w8218_0008 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 8=true :=
  (join_windows (step := 48) (j := 8) w8218_0008_piece16 w8218_0008_piece17)

private theorem w8218_0009_piece18 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 18=true := by decide +kernel
private theorem w8218_0009_piece19 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 48 19=true := by decide +kernel
private theorem w8218_0009 : Machine.window 10 1 Numbers.base8218 PriceData.ledger8218 96 9=true :=
  (join_windows (step := 48) (j := 9) w8218_0009_piece18 w8218_0009_piece19)

theorem batch8218_0000 : Machine.batch 10 1 Numbers.base8218 PriceData.ledger8218 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8218_0000) w8218_0001) w8218_0002) w8218_0003) w8218_0004) w8218_0005) w8218_0006) w8218_0007) w8218_0008) w8218_0009)

private theorem w8220_0000_piece0 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 0=true := by decide +kernel
private theorem w8220_0000_piece1 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 1=true := by decide +kernel
private theorem w8220_0000 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 0=true :=
  (join_windows (step := 48) (j := 0) w8220_0000_piece0 w8220_0000_piece1)

private theorem w8220_0001_piece2 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 2=true := by decide +kernel
private theorem w8220_0001_piece3 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 3=true := by decide +kernel
private theorem w8220_0001 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 1=true :=
  (join_windows (step := 48) (j := 1) w8220_0001_piece2 w8220_0001_piece3)

private theorem w8220_0002_piece4 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 4=true := by decide +kernel
private theorem w8220_0002_piece5 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 5=true := by decide +kernel
private theorem w8220_0002 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 2=true :=
  (join_windows (step := 48) (j := 2) w8220_0002_piece4 w8220_0002_piece5)

private theorem w8220_0003_piece6 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 6=true := by decide +kernel
private theorem w8220_0003_piece7 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 7=true := by decide +kernel
private theorem w8220_0003 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 3=true :=
  (join_windows (step := 48) (j := 3) w8220_0003_piece6 w8220_0003_piece7)

private theorem w8220_0004_piece8 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 8=true := by decide +kernel
private theorem w8220_0004_piece9 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 9=true := by decide +kernel
private theorem w8220_0004 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 4=true :=
  (join_windows (step := 48) (j := 4) w8220_0004_piece8 w8220_0004_piece9)

private theorem w8220_0005_piece10 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 10=true := by decide +kernel
private theorem w8220_0005_piece11 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 11=true := by decide +kernel
private theorem w8220_0005 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 5=true :=
  (join_windows (step := 48) (j := 5) w8220_0005_piece10 w8220_0005_piece11)

private theorem w8220_0006_piece12 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 12=true := by decide +kernel
private theorem w8220_0006_piece13 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 13=true := by decide +kernel
private theorem w8220_0006 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 6=true :=
  (join_windows (step := 48) (j := 6) w8220_0006_piece12 w8220_0006_piece13)

private theorem w8220_0007_piece14 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 14=true := by decide +kernel
private theorem w8220_0007_piece15 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 15=true := by decide +kernel
private theorem w8220_0007 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 7=true :=
  (join_windows (step := 48) (j := 7) w8220_0007_piece14 w8220_0007_piece15)

private theorem w8220_0008_piece16 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 16=true := by decide +kernel
private theorem w8220_0008_piece17 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 17=true := by decide +kernel
private theorem w8220_0008 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 8=true :=
  (join_windows (step := 48) (j := 8) w8220_0008_piece16 w8220_0008_piece17)

private theorem w8220_0009_piece18 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 18=true := by decide +kernel
private theorem w8220_0009_piece19 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 48 19=true := by decide +kernel
private theorem w8220_0009 : Machine.window 10 1 Numbers.base8220 PriceData.ledger8220 96 9=true :=
  (join_windows (step := 48) (j := 9) w8220_0009_piece18 w8220_0009_piece19)

theorem batch8220_0000 : Machine.batch 10 1 Numbers.base8220 PriceData.ledger8220 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8220_0000) w8220_0001) w8220_0002) w8220_0003) w8220_0004) w8220_0005) w8220_0006) w8220_0007) w8220_0008) w8220_0009)

private theorem w8191_0000_piece0 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 0=true := by decide +kernel
private theorem w8191_0000_piece1 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 1=true := by decide +kernel
private theorem w8191_0000 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 0=true :=
  (join_windows (step := 48) (j := 0) w8191_0000_piece0 w8191_0000_piece1)

private theorem w8191_0001_piece2 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 2=true := by decide +kernel
private theorem w8191_0001_piece3 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 3=true := by decide +kernel
private theorem w8191_0001 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 1=true :=
  (join_windows (step := 48) (j := 1) w8191_0001_piece2 w8191_0001_piece3)

private theorem w8191_0002_piece4 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 4=true := by decide +kernel
private theorem w8191_0002_piece5 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 5=true := by decide +kernel
private theorem w8191_0002 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 2=true :=
  (join_windows (step := 48) (j := 2) w8191_0002_piece4 w8191_0002_piece5)

private theorem w8191_0003_piece6 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 6=true := by decide +kernel
private theorem w8191_0003_piece7 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 7=true := by decide +kernel
private theorem w8191_0003 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 3=true :=
  (join_windows (step := 48) (j := 3) w8191_0003_piece6 w8191_0003_piece7)

private theorem w8191_0004_piece8 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 8=true := by decide +kernel
private theorem w8191_0004_piece9 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 9=true := by decide +kernel
private theorem w8191_0004 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 4=true :=
  (join_windows (step := 48) (j := 4) w8191_0004_piece8 w8191_0004_piece9)

private theorem w8191_0005_piece10 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 10=true := by decide +kernel
private theorem w8191_0005_piece11 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 11=true := by decide +kernel
private theorem w8191_0005 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 5=true :=
  (join_windows (step := 48) (j := 5) w8191_0005_piece10 w8191_0005_piece11)

private theorem w8191_0006_piece12 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 12=true := by decide +kernel
private theorem w8191_0006_piece13 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 13=true := by decide +kernel
private theorem w8191_0006 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 6=true :=
  (join_windows (step := 48) (j := 6) w8191_0006_piece12 w8191_0006_piece13)

private theorem w8191_0007_piece14 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 14=true := by decide +kernel
private theorem w8191_0007_piece15 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 15=true := by decide +kernel
private theorem w8191_0007 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 7=true :=
  (join_windows (step := 48) (j := 7) w8191_0007_piece14 w8191_0007_piece15)

private theorem w8191_0008_piece16 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 16=true := by decide +kernel
private theorem w8191_0008_piece17 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 17=true := by decide +kernel
private theorem w8191_0008 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 8=true :=
  (join_windows (step := 48) (j := 8) w8191_0008_piece16 w8191_0008_piece17)

private theorem w8191_0009_piece18 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 18=true := by decide +kernel
private theorem w8191_0009_piece19 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 19=true := by decide +kernel
private theorem w8191_0009 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 9=true :=
  (join_windows (step := 48) (j := 9) w8191_0009_piece18 w8191_0009_piece19)

private theorem w8191_0010_piece20 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 20=true := by decide +kernel
private theorem w8191_0010_piece21 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 21=true := by decide +kernel
private theorem w8191_0010 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 10=true :=
  (join_windows (step := 48) (j := 10) w8191_0010_piece20 w8191_0010_piece21)

private theorem w8191_0011_piece22 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 22=true := by decide +kernel
private theorem w8191_0011_piece23 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 48 23=true := by decide +kernel
private theorem w8191_0011 : Machine.window 9 1 Numbers.base8191 PriceData.ledger8191 96 11=true :=
  (join_windows (step := 48) (j := 11) w8191_0011_piece22 w8191_0011_piece23)

theorem batch8191_0000 : Machine.batch 9 1 Numbers.base8191 PriceData.ledger8191 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8191_0000) w8191_0001) w8191_0002) w8191_0003) w8191_0004) w8191_0005) w8191_0006) w8191_0007) w8191_0008) w8191_0009) w8191_0010) w8191_0011)

end Levine.BookPair.IntegerChecks
