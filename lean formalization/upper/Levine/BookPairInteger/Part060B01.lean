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

private theorem w5551_0000_piece0 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 0=true := by decide +kernel
private theorem w5551_0000_piece1 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 1=true := by decide +kernel
private theorem w5551_0000 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 0=true :=
  (join_windows (step := 48) (j := 0) w5551_0000_piece0 w5551_0000_piece1)

private theorem w5551_0001_piece2 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 2=true := by decide +kernel
private theorem w5551_0001_piece3 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 3=true := by decide +kernel
private theorem w5551_0001 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 1=true :=
  (join_windows (step := 48) (j := 1) w5551_0001_piece2 w5551_0001_piece3)

private theorem w5551_0002_piece4 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 4=true := by decide +kernel
private theorem w5551_0002_piece5 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 5=true := by decide +kernel
private theorem w5551_0002 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 2=true :=
  (join_windows (step := 48) (j := 2) w5551_0002_piece4 w5551_0002_piece5)

private theorem w5551_0003_piece6 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 6=true := by decide +kernel
private theorem w5551_0003_piece7 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 7=true := by decide +kernel
private theorem w5551_0003 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 3=true :=
  (join_windows (step := 48) (j := 3) w5551_0003_piece6 w5551_0003_piece7)

private theorem w5551_0004_piece8 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 8=true := by decide +kernel
private theorem w5551_0004_piece9 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 9=true := by decide +kernel
private theorem w5551_0004 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 4=true :=
  (join_windows (step := 48) (j := 4) w5551_0004_piece8 w5551_0004_piece9)

private theorem w5551_0005_piece10 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 10=true := by decide +kernel
private theorem w5551_0005_piece11 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 11=true := by decide +kernel
private theorem w5551_0005 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 5=true :=
  (join_windows (step := 48) (j := 5) w5551_0005_piece10 w5551_0005_piece11)

private theorem w5551_0006_piece12 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 12=true := by decide +kernel
private theorem w5551_0006_piece13 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 13=true := by decide +kernel
private theorem w5551_0006 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 6=true :=
  (join_windows (step := 48) (j := 6) w5551_0006_piece12 w5551_0006_piece13)

private theorem w5551_0007_piece14 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 14=true := by decide +kernel
private theorem w5551_0007_piece15 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 15=true := by decide +kernel
private theorem w5551_0007 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 7=true :=
  (join_windows (step := 48) (j := 7) w5551_0007_piece14 w5551_0007_piece15)

private theorem w5551_0008_piece16 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 16=true := by decide +kernel
private theorem w5551_0008_piece17 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 48 17=true := by decide +kernel
private theorem w5551_0008 : Machine.window 9 0 Numbers.base5551 PriceData.ledger5551 96 8=true :=
  (join_windows (step := 48) (j := 8) w5551_0008_piece16 w5551_0008_piece17)

theorem batch5551_0000 : Machine.batch 9 0 Numbers.base5551 PriceData.ledger5551 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5551_0000) w5551_0001) w5551_0002) w5551_0003) w5551_0004) w5551_0005) w5551_0006) w5551_0007) w5551_0008)

private theorem w5553_0000_piece0 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 0=true := by decide +kernel
private theorem w5553_0000_piece1 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 1=true := by decide +kernel
private theorem w5553_0000 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 0=true :=
  (join_windows (step := 48) (j := 0) w5553_0000_piece0 w5553_0000_piece1)

private theorem w5553_0001_piece2 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 2=true := by decide +kernel
private theorem w5553_0001_piece3 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 3=true := by decide +kernel
private theorem w5553_0001 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 1=true :=
  (join_windows (step := 48) (j := 1) w5553_0001_piece2 w5553_0001_piece3)

private theorem w5553_0002_piece4 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 4=true := by decide +kernel
private theorem w5553_0002_piece5 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 5=true := by decide +kernel
private theorem w5553_0002 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 2=true :=
  (join_windows (step := 48) (j := 2) w5553_0002_piece4 w5553_0002_piece5)

private theorem w5553_0003_piece6 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 6=true := by decide +kernel
private theorem w5553_0003_piece7 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 7=true := by decide +kernel
private theorem w5553_0003 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 3=true :=
  (join_windows (step := 48) (j := 3) w5553_0003_piece6 w5553_0003_piece7)

private theorem w5553_0004_piece8 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 8=true := by decide +kernel
private theorem w5553_0004_piece9 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 9=true := by decide +kernel
private theorem w5553_0004 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 4=true :=
  (join_windows (step := 48) (j := 4) w5553_0004_piece8 w5553_0004_piece9)

private theorem w5553_0005_piece10 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 10=true := by decide +kernel
private theorem w5553_0005_piece11 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 11=true := by decide +kernel
private theorem w5553_0005 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 5=true :=
  (join_windows (step := 48) (j := 5) w5553_0005_piece10 w5553_0005_piece11)

private theorem w5553_0006_piece12 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 12=true := by decide +kernel
private theorem w5553_0006_piece13 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 13=true := by decide +kernel
private theorem w5553_0006 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 6=true :=
  (join_windows (step := 48) (j := 6) w5553_0006_piece12 w5553_0006_piece13)

private theorem w5553_0007_piece14 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 14=true := by decide +kernel
private theorem w5553_0007_piece15 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 15=true := by decide +kernel
private theorem w5553_0007 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 7=true :=
  (join_windows (step := 48) (j := 7) w5553_0007_piece14 w5553_0007_piece15)

private theorem w5553_0008_piece16 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 16=true := by decide +kernel
private theorem w5553_0008_piece17 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 48 17=true := by decide +kernel
private theorem w5553_0008 : Machine.window 9 0 Numbers.base5553 PriceData.ledger5553 96 8=true :=
  (join_windows (step := 48) (j := 8) w5553_0008_piece16 w5553_0008_piece17)

theorem batch5553_0000 : Machine.batch 9 0 Numbers.base5553 PriceData.ledger5553 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5553_0000) w5553_0001) w5553_0002) w5553_0003) w5553_0004) w5553_0005) w5553_0006) w5553_0007) w5553_0008)

private theorem w5563_0000_piece0 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 0=true := by decide +kernel
private theorem w5563_0000_piece1 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 1=true := by decide +kernel
private theorem w5563_0000 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 0=true :=
  (join_windows (step := 48) (j := 0) w5563_0000_piece0 w5563_0000_piece1)

private theorem w5563_0001_piece2 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 2=true := by decide +kernel
private theorem w5563_0001_piece3 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 3=true := by decide +kernel
private theorem w5563_0001 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 1=true :=
  (join_windows (step := 48) (j := 1) w5563_0001_piece2 w5563_0001_piece3)

private theorem w5563_0002_piece4 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 4=true := by decide +kernel
private theorem w5563_0002_piece5 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 5=true := by decide +kernel
private theorem w5563_0002 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 2=true :=
  (join_windows (step := 48) (j := 2) w5563_0002_piece4 w5563_0002_piece5)

private theorem w5563_0003_piece6 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 6=true := by decide +kernel
private theorem w5563_0003_piece7 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 7=true := by decide +kernel
private theorem w5563_0003 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 3=true :=
  (join_windows (step := 48) (j := 3) w5563_0003_piece6 w5563_0003_piece7)

private theorem w5563_0004_piece8 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 8=true := by decide +kernel
private theorem w5563_0004_piece9 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 9=true := by decide +kernel
private theorem w5563_0004 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 4=true :=
  (join_windows (step := 48) (j := 4) w5563_0004_piece8 w5563_0004_piece9)

private theorem w5563_0005_piece10 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 10=true := by decide +kernel
private theorem w5563_0005_piece11 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 11=true := by decide +kernel
private theorem w5563_0005 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 5=true :=
  (join_windows (step := 48) (j := 5) w5563_0005_piece10 w5563_0005_piece11)

private theorem w5563_0006_piece12 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 12=true := by decide +kernel
private theorem w5563_0006_piece13 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 13=true := by decide +kernel
private theorem w5563_0006 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 6=true :=
  (join_windows (step := 48) (j := 6) w5563_0006_piece12 w5563_0006_piece13)

private theorem w5563_0007_piece14 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 14=true := by decide +kernel
private theorem w5563_0007_piece15 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 15=true := by decide +kernel
private theorem w5563_0007 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 7=true :=
  (join_windows (step := 48) (j := 7) w5563_0007_piece14 w5563_0007_piece15)

private theorem w5563_0008_piece16 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 16=true := by decide +kernel
private theorem w5563_0008_piece17 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 48 17=true := by decide +kernel
private theorem w5563_0008 : Machine.window 9 0 Numbers.base5563 PriceData.ledger5563 96 8=true :=
  (join_windows (step := 48) (j := 8) w5563_0008_piece16 w5563_0008_piece17)

theorem batch5563_0000 : Machine.batch 9 0 Numbers.base5563 PriceData.ledger5563 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5563_0000) w5563_0001) w5563_0002) w5563_0003) w5563_0004) w5563_0005) w5563_0006) w5563_0007) w5563_0008)

private theorem w5264_0000_piece0 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 0=true := by decide +kernel
private theorem w5264_0000_piece1 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 1=true := by decide +kernel
private theorem w5264_0000 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 0=true :=
  (join_windows (step := 48) (j := 0) w5264_0000_piece0 w5264_0000_piece1)

private theorem w5264_0001_piece2 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 2=true := by decide +kernel
private theorem w5264_0001_piece3 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 3=true := by decide +kernel
private theorem w5264_0001 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 1=true :=
  (join_windows (step := 48) (j := 1) w5264_0001_piece2 w5264_0001_piece3)

private theorem w5264_0002_piece4 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 4=true := by decide +kernel
private theorem w5264_0002_piece5 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 5=true := by decide +kernel
private theorem w5264_0002 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 2=true :=
  (join_windows (step := 48) (j := 2) w5264_0002_piece4 w5264_0002_piece5)

private theorem w5264_0003_piece6 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 6=true := by decide +kernel
private theorem w5264_0003_piece7 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 7=true := by decide +kernel
private theorem w5264_0003 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 3=true :=
  (join_windows (step := 48) (j := 3) w5264_0003_piece6 w5264_0003_piece7)

private theorem w5264_0004_piece8 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 8=true := by decide +kernel
private theorem w5264_0004_piece9 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 9=true := by decide +kernel
private theorem w5264_0004 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 4=true :=
  (join_windows (step := 48) (j := 4) w5264_0004_piece8 w5264_0004_piece9)

private theorem w5264_0005_piece10 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 10=true := by decide +kernel
private theorem w5264_0005_piece11 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 11=true := by decide +kernel
private theorem w5264_0005 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 5=true :=
  (join_windows (step := 48) (j := 5) w5264_0005_piece10 w5264_0005_piece11)

private theorem w5264_0006_piece12 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 12=true := by decide +kernel
private theorem w5264_0006_piece13 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 13=true := by decide +kernel
private theorem w5264_0006 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 6=true :=
  (join_windows (step := 48) (j := 6) w5264_0006_piece12 w5264_0006_piece13)

private theorem w5264_0007_piece14 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 14=true := by decide +kernel
private theorem w5264_0007_piece15 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 15=true := by decide +kernel
private theorem w5264_0007 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 7=true :=
  (join_windows (step := 48) (j := 7) w5264_0007_piece14 w5264_0007_piece15)

private theorem w5264_0008_piece16 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 16=true := by decide +kernel
private theorem w5264_0008_piece17 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 48 17=true := by decide +kernel
private theorem w5264_0008 : Machine.window 9 0 Numbers.base5264 PriceData.ledger5264 96 8=true :=
  (join_windows (step := 48) (j := 8) w5264_0008_piece16 w5264_0008_piece17)

theorem batch5264_0000 : Machine.batch 9 0 Numbers.base5264 PriceData.ledger5264 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5264_0000) w5264_0001) w5264_0002) w5264_0003) w5264_0004) w5264_0005) w5264_0006) w5264_0007) w5264_0008)

private theorem w5205_0000_piece0 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 0=true := by decide +kernel
private theorem w5205_0000_piece1 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 1=true := by decide +kernel
private theorem w5205_0000 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 0=true :=
  (join_windows (step := 48) (j := 0) w5205_0000_piece0 w5205_0000_piece1)

private theorem w5205_0001_piece2 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 2=true := by decide +kernel
private theorem w5205_0001_piece3 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 3=true := by decide +kernel
private theorem w5205_0001 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 1=true :=
  (join_windows (step := 48) (j := 1) w5205_0001_piece2 w5205_0001_piece3)

private theorem w5205_0002_piece4 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 4=true := by decide +kernel
private theorem w5205_0002_piece5 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 5=true := by decide +kernel
private theorem w5205_0002 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 2=true :=
  (join_windows (step := 48) (j := 2) w5205_0002_piece4 w5205_0002_piece5)

private theorem w5205_0003_piece6 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 6=true := by decide +kernel
private theorem w5205_0003_piece7 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 7=true := by decide +kernel
private theorem w5205_0003 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 3=true :=
  (join_windows (step := 48) (j := 3) w5205_0003_piece6 w5205_0003_piece7)

private theorem w5205_0004_piece8 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 8=true := by decide +kernel
private theorem w5205_0004_piece9 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 9=true := by decide +kernel
private theorem w5205_0004 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 4=true :=
  (join_windows (step := 48) (j := 4) w5205_0004_piece8 w5205_0004_piece9)

private theorem w5205_0005_piece10 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 10=true := by decide +kernel
private theorem w5205_0005_piece11 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 11=true := by decide +kernel
private theorem w5205_0005 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 5=true :=
  (join_windows (step := 48) (j := 5) w5205_0005_piece10 w5205_0005_piece11)

private theorem w5205_0006_piece12 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 12=true := by decide +kernel
private theorem w5205_0006_piece13 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 13=true := by decide +kernel
private theorem w5205_0006 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 6=true :=
  (join_windows (step := 48) (j := 6) w5205_0006_piece12 w5205_0006_piece13)

private theorem w5205_0007_piece14 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 14=true := by decide +kernel
private theorem w5205_0007_piece15 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 15=true := by decide +kernel
private theorem w5205_0007 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 7=true :=
  (join_windows (step := 48) (j := 7) w5205_0007_piece14 w5205_0007_piece15)

private theorem w5205_0008_piece16 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 16=true := by decide +kernel
private theorem w5205_0008_piece17 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 48 17=true := by decide +kernel
private theorem w5205_0008 : Machine.window 9 0 Numbers.base5205 PriceData.ledger5205 96 8=true :=
  (join_windows (step := 48) (j := 8) w5205_0008_piece16 w5205_0008_piece17)

theorem batch5205_0000 : Machine.batch 9 0 Numbers.base5205 PriceData.ledger5205 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5205_0000) w5205_0001) w5205_0002) w5205_0003) w5205_0004) w5205_0005) w5205_0006) w5205_0007) w5205_0008)

private theorem w4878_0000_piece0 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 0=true := by decide +kernel
private theorem w4878_0000_piece1 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 1=true := by decide +kernel
private theorem w4878_0000 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 0=true :=
  (join_windows (step := 48) (j := 0) w4878_0000_piece0 w4878_0000_piece1)

private theorem w4878_0001_piece2 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 2=true := by decide +kernel
private theorem w4878_0001_piece3 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 3=true := by decide +kernel
private theorem w4878_0001 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 1=true :=
  (join_windows (step := 48) (j := 1) w4878_0001_piece2 w4878_0001_piece3)

private theorem w4878_0002_piece4 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 4=true := by decide +kernel
private theorem w4878_0002_piece5 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 5=true := by decide +kernel
private theorem w4878_0002 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 2=true :=
  (join_windows (step := 48) (j := 2) w4878_0002_piece4 w4878_0002_piece5)

private theorem w4878_0003_piece6 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 6=true := by decide +kernel
private theorem w4878_0003_piece7 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 7=true := by decide +kernel
private theorem w4878_0003 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 3=true :=
  (join_windows (step := 48) (j := 3) w4878_0003_piece6 w4878_0003_piece7)

private theorem w4878_0004_piece8 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 8=true := by decide +kernel
private theorem w4878_0004_piece9 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 9=true := by decide +kernel
private theorem w4878_0004 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 4=true :=
  (join_windows (step := 48) (j := 4) w4878_0004_piece8 w4878_0004_piece9)

private theorem w4878_0005_piece10 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 10=true := by decide +kernel
private theorem w4878_0005_piece11 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 11=true := by decide +kernel
private theorem w4878_0005 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 5=true :=
  (join_windows (step := 48) (j := 5) w4878_0005_piece10 w4878_0005_piece11)

private theorem w4878_0006_piece12 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 12=true := by decide +kernel
private theorem w4878_0006_piece13 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 13=true := by decide +kernel
private theorem w4878_0006 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 6=true :=
  (join_windows (step := 48) (j := 6) w4878_0006_piece12 w4878_0006_piece13)

private theorem w4878_0007_piece14 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 14=true := by decide +kernel
private theorem w4878_0007_piece15 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 15=true := by decide +kernel
private theorem w4878_0007 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 7=true :=
  (join_windows (step := 48) (j := 7) w4878_0007_piece14 w4878_0007_piece15)

private theorem w4878_0008_piece16 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 16=true := by decide +kernel
private theorem w4878_0008_piece17 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 17=true := by decide +kernel
private theorem w4878_0008 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 8=true :=
  (join_windows (step := 48) (j := 8) w4878_0008_piece16 w4878_0008_piece17)

private theorem w4878_0009_piece18 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 18=true := by decide +kernel
private theorem w4878_0009_piece19 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 48 19=true := by decide +kernel
private theorem w4878_0009 : Machine.window 10 0 Numbers.base4878 PriceData.ledger4878 96 9=true :=
  (join_windows (step := 48) (j := 9) w4878_0009_piece18 w4878_0009_piece19)

theorem batch4878_0000 : Machine.batch 10 0 Numbers.base4878 PriceData.ledger4878 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w4878_0000) w4878_0001) w4878_0002) w4878_0003) w4878_0004) w4878_0005) w4878_0006) w4878_0007) w4878_0008) w4878_0009)

private theorem w5251_0000_piece0 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 0=true := by decide +kernel
private theorem w5251_0000_piece1 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 1=true := by decide +kernel
private theorem w5251_0000 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 0=true :=
  (join_windows (step := 48) (j := 0) w5251_0000_piece0 w5251_0000_piece1)

private theorem w5251_0001_piece2 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 2=true := by decide +kernel
private theorem w5251_0001_piece3 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 3=true := by decide +kernel
private theorem w5251_0001 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 1=true :=
  (join_windows (step := 48) (j := 1) w5251_0001_piece2 w5251_0001_piece3)

private theorem w5251_0002_piece4 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 4=true := by decide +kernel
private theorem w5251_0002_piece5 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 5=true := by decide +kernel
private theorem w5251_0002 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 2=true :=
  (join_windows (step := 48) (j := 2) w5251_0002_piece4 w5251_0002_piece5)

private theorem w5251_0003_piece6 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 6=true := by decide +kernel
private theorem w5251_0003_piece7 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 7=true := by decide +kernel
private theorem w5251_0003 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 3=true :=
  (join_windows (step := 48) (j := 3) w5251_0003_piece6 w5251_0003_piece7)

private theorem w5251_0004_piece8 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 8=true := by decide +kernel
private theorem w5251_0004_piece9 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 9=true := by decide +kernel
private theorem w5251_0004 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 4=true :=
  (join_windows (step := 48) (j := 4) w5251_0004_piece8 w5251_0004_piece9)

private theorem w5251_0005_piece10 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 10=true := by decide +kernel
private theorem w5251_0005_piece11 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 11=true := by decide +kernel
private theorem w5251_0005 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 5=true :=
  (join_windows (step := 48) (j := 5) w5251_0005_piece10 w5251_0005_piece11)

private theorem w5251_0006_piece12 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 12=true := by decide +kernel
private theorem w5251_0006_piece13 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 13=true := by decide +kernel
private theorem w5251_0006 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 6=true :=
  (join_windows (step := 48) (j := 6) w5251_0006_piece12 w5251_0006_piece13)

private theorem w5251_0007_piece14 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 14=true := by decide +kernel
private theorem w5251_0007_piece15 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 15=true := by decide +kernel
private theorem w5251_0007 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 7=true :=
  (join_windows (step := 48) (j := 7) w5251_0007_piece14 w5251_0007_piece15)

private theorem w5251_0008_piece16 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 16=true := by decide +kernel
private theorem w5251_0008_piece17 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 17=true := by decide +kernel
private theorem w5251_0008 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 8=true :=
  (join_windows (step := 48) (j := 8) w5251_0008_piece16 w5251_0008_piece17)

private theorem w5251_0009_piece18 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 18=true := by decide +kernel
private theorem w5251_0009_piece19 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 19=true := by decide +kernel
private theorem w5251_0009 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 9=true :=
  (join_windows (step := 48) (j := 9) w5251_0009_piece18 w5251_0009_piece19)

private theorem w5251_0010_piece20 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 20=true := by decide +kernel
private theorem w5251_0010_piece21 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 21=true := by decide +kernel
private theorem w5251_0010 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 10=true :=
  (join_windows (step := 48) (j := 10) w5251_0010_piece20 w5251_0010_piece21)

private theorem w5251_0011_piece22 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 22=true := by decide +kernel
private theorem w5251_0011_piece23 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 23=true := by decide +kernel
private theorem w5251_0011 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 11=true :=
  (join_windows (step := 48) (j := 11) w5251_0011_piece22 w5251_0011_piece23)

private theorem w5251_0012_piece24 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 24=true := by decide +kernel
private theorem w5251_0012_piece25 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 48 25=true := by decide +kernel
private theorem w5251_0012 : Machine.window 9 0 Numbers.base5251 PriceData.ledger5251 96 12=true :=
  (join_windows (step := 48) (j := 12) w5251_0012_piece24 w5251_0012_piece25)

theorem batch5251_0000 : Machine.batch 9 0 Numbers.base5251 PriceData.ledger5251 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w5251_0000) w5251_0001) w5251_0002) w5251_0003) w5251_0004) w5251_0005) w5251_0006) w5251_0007) w5251_0008) w5251_0009) w5251_0010) w5251_0011) w5251_0012)

end Levine.BookPair.IntegerChecks
