import Levine.BookPairNumbers.Part083
import Levine.BookPairPriceData.Part083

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

private theorem w8293_0000_piece0 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 0=true := by decide +kernel
private theorem w8293_0000_piece1 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 1=true := by decide +kernel
private theorem w8293_0000 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 0=true :=
  (join_windows (step := 48) (j := 0) w8293_0000_piece0 w8293_0000_piece1)

private theorem w8293_0001_piece2 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 2=true := by decide +kernel
private theorem w8293_0001_piece3 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 3=true := by decide +kernel
private theorem w8293_0001 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 1=true :=
  (join_windows (step := 48) (j := 1) w8293_0001_piece2 w8293_0001_piece3)

private theorem w8293_0002_piece4 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 4=true := by decide +kernel
private theorem w8293_0002_piece5 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 5=true := by decide +kernel
private theorem w8293_0002 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 2=true :=
  (join_windows (step := 48) (j := 2) w8293_0002_piece4 w8293_0002_piece5)

private theorem w8293_0003_piece6 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 6=true := by decide +kernel
private theorem w8293_0003_piece7 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 7=true := by decide +kernel
private theorem w8293_0003 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 3=true :=
  (join_windows (step := 48) (j := 3) w8293_0003_piece6 w8293_0003_piece7)

private theorem w8293_0004_piece8 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 8=true := by decide +kernel
private theorem w8293_0004_piece9 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 9=true := by decide +kernel
private theorem w8293_0004 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 4=true :=
  (join_windows (step := 48) (j := 4) w8293_0004_piece8 w8293_0004_piece9)

private theorem w8293_0005_piece10 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 10=true := by decide +kernel
private theorem w8293_0005_piece11 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 11=true := by decide +kernel
private theorem w8293_0005 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 5=true :=
  (join_windows (step := 48) (j := 5) w8293_0005_piece10 w8293_0005_piece11)

private theorem w8293_0006_piece12 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 12=true := by decide +kernel
private theorem w8293_0006_piece13 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 13=true := by decide +kernel
private theorem w8293_0006 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 6=true :=
  (join_windows (step := 48) (j := 6) w8293_0006_piece12 w8293_0006_piece13)

private theorem w8293_0007_piece14 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 14=true := by decide +kernel
private theorem w8293_0007_piece15 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 15=true := by decide +kernel
private theorem w8293_0007 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 7=true :=
  (join_windows (step := 48) (j := 7) w8293_0007_piece14 w8293_0007_piece15)

private theorem w8293_0008_piece16 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 16=true := by decide +kernel
private theorem w8293_0008_piece17 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 48 17=true := by decide +kernel
private theorem w8293_0008 : Machine.window 9 2 Numbers.base8293 PriceData.ledger8293 96 8=true :=
  (join_windows (step := 48) (j := 8) w8293_0008_piece16 w8293_0008_piece17)

theorem batch8293_0000 : Machine.batch 9 2 Numbers.base8293 PriceData.ledger8293 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8293_0000) w8293_0001) w8293_0002) w8293_0003) w8293_0004) w8293_0005) w8293_0006) w8293_0007) w8293_0008)

private theorem w8292_0000_piece0 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 0=true := by decide +kernel
private theorem w8292_0000_piece1 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 1=true := by decide +kernel
private theorem w8292_0000 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 0=true :=
  (join_windows (step := 48) (j := 0) w8292_0000_piece0 w8292_0000_piece1)

private theorem w8292_0001_piece2 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 2=true := by decide +kernel
private theorem w8292_0001_piece3 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 3=true := by decide +kernel
private theorem w8292_0001 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 1=true :=
  (join_windows (step := 48) (j := 1) w8292_0001_piece2 w8292_0001_piece3)

private theorem w8292_0002_piece4 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 4=true := by decide +kernel
private theorem w8292_0002_piece5 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 5=true := by decide +kernel
private theorem w8292_0002 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 2=true :=
  (join_windows (step := 48) (j := 2) w8292_0002_piece4 w8292_0002_piece5)

private theorem w8292_0003_piece6 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 6=true := by decide +kernel
private theorem w8292_0003_piece7 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 7=true := by decide +kernel
private theorem w8292_0003 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 3=true :=
  (join_windows (step := 48) (j := 3) w8292_0003_piece6 w8292_0003_piece7)

private theorem w8292_0004_piece8 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 8=true := by decide +kernel
private theorem w8292_0004_piece9 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 9=true := by decide +kernel
private theorem w8292_0004 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 4=true :=
  (join_windows (step := 48) (j := 4) w8292_0004_piece8 w8292_0004_piece9)

private theorem w8292_0005_piece10 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 10=true := by decide +kernel
private theorem w8292_0005_piece11 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 11=true := by decide +kernel
private theorem w8292_0005 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 5=true :=
  (join_windows (step := 48) (j := 5) w8292_0005_piece10 w8292_0005_piece11)

private theorem w8292_0006_piece12 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 12=true := by decide +kernel
private theorem w8292_0006_piece13 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 13=true := by decide +kernel
private theorem w8292_0006 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 6=true :=
  (join_windows (step := 48) (j := 6) w8292_0006_piece12 w8292_0006_piece13)

private theorem w8292_0007_piece14 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 14=true := by decide +kernel
private theorem w8292_0007_piece15 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 15=true := by decide +kernel
private theorem w8292_0007 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 7=true :=
  (join_windows (step := 48) (j := 7) w8292_0007_piece14 w8292_0007_piece15)

private theorem w8292_0008_piece16 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 16=true := by decide +kernel
private theorem w8292_0008_piece17 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 48 17=true := by decide +kernel
private theorem w8292_0008 : Machine.window 9 2 Numbers.base8292 PriceData.ledger8292 96 8=true :=
  (join_windows (step := 48) (j := 8) w8292_0008_piece16 w8292_0008_piece17)

theorem batch8292_0000 : Machine.batch 9 2 Numbers.base8292 PriceData.ledger8292 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8292_0000) w8292_0001) w8292_0002) w8292_0003) w8292_0004) w8292_0005) w8292_0006) w8292_0007) w8292_0008)

private theorem w8308_0000_piece0 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 0=true := by decide +kernel
private theorem w8308_0000_piece1 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 1=true := by decide +kernel
private theorem w8308_0000 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 0=true :=
  (join_windows (step := 48) (j := 0) w8308_0000_piece0 w8308_0000_piece1)

private theorem w8308_0001_piece2 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 2=true := by decide +kernel
private theorem w8308_0001_piece3 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 3=true := by decide +kernel
private theorem w8308_0001 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 1=true :=
  (join_windows (step := 48) (j := 1) w8308_0001_piece2 w8308_0001_piece3)

private theorem w8308_0002_piece4 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 4=true := by decide +kernel
private theorem w8308_0002_piece5 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 5=true := by decide +kernel
private theorem w8308_0002 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 2=true :=
  (join_windows (step := 48) (j := 2) w8308_0002_piece4 w8308_0002_piece5)

private theorem w8308_0003_piece6 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 6=true := by decide +kernel
private theorem w8308_0003_piece7 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 7=true := by decide +kernel
private theorem w8308_0003 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 3=true :=
  (join_windows (step := 48) (j := 3) w8308_0003_piece6 w8308_0003_piece7)

private theorem w8308_0004_piece8 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 8=true := by decide +kernel
private theorem w8308_0004_piece9 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 9=true := by decide +kernel
private theorem w8308_0004 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 4=true :=
  (join_windows (step := 48) (j := 4) w8308_0004_piece8 w8308_0004_piece9)

private theorem w8308_0005_piece10 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 10=true := by decide +kernel
private theorem w8308_0005_piece11 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 11=true := by decide +kernel
private theorem w8308_0005 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 5=true :=
  (join_windows (step := 48) (j := 5) w8308_0005_piece10 w8308_0005_piece11)

private theorem w8308_0006_piece12 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 12=true := by decide +kernel
private theorem w8308_0006_piece13 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 13=true := by decide +kernel
private theorem w8308_0006 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 6=true :=
  (join_windows (step := 48) (j := 6) w8308_0006_piece12 w8308_0006_piece13)

private theorem w8308_0007_piece14 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 14=true := by decide +kernel
private theorem w8308_0007_piece15 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 15=true := by decide +kernel
private theorem w8308_0007 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 7=true :=
  (join_windows (step := 48) (j := 7) w8308_0007_piece14 w8308_0007_piece15)

private theorem w8308_0008_piece16 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 16=true := by decide +kernel
private theorem w8308_0008_piece17 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 48 17=true := by decide +kernel
private theorem w8308_0008 : Machine.window 9 2 Numbers.base8308 PriceData.ledger8308 96 8=true :=
  (join_windows (step := 48) (j := 8) w8308_0008_piece16 w8308_0008_piece17)

theorem batch8308_0000 : Machine.batch 9 2 Numbers.base8308 PriceData.ledger8308 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8308_0000) w8308_0001) w8308_0002) w8308_0003) w8308_0004) w8308_0005) w8308_0006) w8308_0007) w8308_0008)

private theorem w8291_0000_piece0 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 0=true := by decide +kernel
private theorem w8291_0000_piece1 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 1=true := by decide +kernel
private theorem w8291_0000 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 0=true :=
  (join_windows (step := 48) (j := 0) w8291_0000_piece0 w8291_0000_piece1)

private theorem w8291_0001_piece2 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 2=true := by decide +kernel
private theorem w8291_0001_piece3 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 3=true := by decide +kernel
private theorem w8291_0001 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 1=true :=
  (join_windows (step := 48) (j := 1) w8291_0001_piece2 w8291_0001_piece3)

private theorem w8291_0002_piece4 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 4=true := by decide +kernel
private theorem w8291_0002_piece5 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 5=true := by decide +kernel
private theorem w8291_0002 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 2=true :=
  (join_windows (step := 48) (j := 2) w8291_0002_piece4 w8291_0002_piece5)

private theorem w8291_0003_piece6 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 6=true := by decide +kernel
private theorem w8291_0003_piece7 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 7=true := by decide +kernel
private theorem w8291_0003 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 3=true :=
  (join_windows (step := 48) (j := 3) w8291_0003_piece6 w8291_0003_piece7)

private theorem w8291_0004_piece8 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 8=true := by decide +kernel
private theorem w8291_0004_piece9 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 9=true := by decide +kernel
private theorem w8291_0004 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 4=true :=
  (join_windows (step := 48) (j := 4) w8291_0004_piece8 w8291_0004_piece9)

private theorem w8291_0005_piece10 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 10=true := by decide +kernel
private theorem w8291_0005_piece11 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 11=true := by decide +kernel
private theorem w8291_0005 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 5=true :=
  (join_windows (step := 48) (j := 5) w8291_0005_piece10 w8291_0005_piece11)

private theorem w8291_0006_piece12 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 12=true := by decide +kernel
private theorem w8291_0006_piece13 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 13=true := by decide +kernel
private theorem w8291_0006 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 6=true :=
  (join_windows (step := 48) (j := 6) w8291_0006_piece12 w8291_0006_piece13)

private theorem w8291_0007_piece14 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 14=true := by decide +kernel
private theorem w8291_0007_piece15 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 15=true := by decide +kernel
private theorem w8291_0007 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 7=true :=
  (join_windows (step := 48) (j := 7) w8291_0007_piece14 w8291_0007_piece15)

private theorem w8291_0008_piece16 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 16=true := by decide +kernel
private theorem w8291_0008_piece17 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 48 17=true := by decide +kernel
private theorem w8291_0008 : Machine.window 9 2 Numbers.base8291 PriceData.ledger8291 96 8=true :=
  (join_windows (step := 48) (j := 8) w8291_0008_piece16 w8291_0008_piece17)

theorem batch8291_0000 : Machine.batch 9 2 Numbers.base8291 PriceData.ledger8291 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8291_0000) w8291_0001) w8291_0002) w8291_0003) w8291_0004) w8291_0005) w8291_0006) w8291_0007) w8291_0008)

private theorem w8309_0000_piece0 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 0=true := by decide +kernel
private theorem w8309_0000_piece1 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 1=true := by decide +kernel
private theorem w8309_0000 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 0=true :=
  (join_windows (step := 48) (j := 0) w8309_0000_piece0 w8309_0000_piece1)

private theorem w8309_0001_piece2 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 2=true := by decide +kernel
private theorem w8309_0001_piece3 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 3=true := by decide +kernel
private theorem w8309_0001 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 1=true :=
  (join_windows (step := 48) (j := 1) w8309_0001_piece2 w8309_0001_piece3)

private theorem w8309_0002_piece4 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 4=true := by decide +kernel
private theorem w8309_0002_piece5 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 5=true := by decide +kernel
private theorem w8309_0002 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 2=true :=
  (join_windows (step := 48) (j := 2) w8309_0002_piece4 w8309_0002_piece5)

private theorem w8309_0003_piece6 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 6=true := by decide +kernel
private theorem w8309_0003_piece7 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 7=true := by decide +kernel
private theorem w8309_0003 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 3=true :=
  (join_windows (step := 48) (j := 3) w8309_0003_piece6 w8309_0003_piece7)

private theorem w8309_0004_piece8 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 8=true := by decide +kernel
private theorem w8309_0004_piece9 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 9=true := by decide +kernel
private theorem w8309_0004 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 4=true :=
  (join_windows (step := 48) (j := 4) w8309_0004_piece8 w8309_0004_piece9)

private theorem w8309_0005_piece10 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 10=true := by decide +kernel
private theorem w8309_0005_piece11 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 11=true := by decide +kernel
private theorem w8309_0005 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 5=true :=
  (join_windows (step := 48) (j := 5) w8309_0005_piece10 w8309_0005_piece11)

private theorem w8309_0006_piece12 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 12=true := by decide +kernel
private theorem w8309_0006_piece13 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 13=true := by decide +kernel
private theorem w8309_0006 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 6=true :=
  (join_windows (step := 48) (j := 6) w8309_0006_piece12 w8309_0006_piece13)

private theorem w8309_0007_piece14 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 14=true := by decide +kernel
private theorem w8309_0007_piece15 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 15=true := by decide +kernel
private theorem w8309_0007 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 7=true :=
  (join_windows (step := 48) (j := 7) w8309_0007_piece14 w8309_0007_piece15)

private theorem w8309_0008_piece16 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 16=true := by decide +kernel
private theorem w8309_0008_piece17 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 48 17=true := by decide +kernel
private theorem w8309_0008 : Machine.window 9 2 Numbers.base8309 PriceData.ledger8309 96 8=true :=
  (join_windows (step := 48) (j := 8) w8309_0008_piece16 w8309_0008_piece17)

theorem batch8309_0000 : Machine.batch 9 2 Numbers.base8309 PriceData.ledger8309 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8309_0000) w8309_0001) w8309_0002) w8309_0003) w8309_0004) w8309_0005) w8309_0006) w8309_0007) w8309_0008)

private theorem w8318_0000_piece0 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 0=true := by decide +kernel
private theorem w8318_0000_piece1 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 1=true := by decide +kernel
private theorem w8318_0000 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 0=true :=
  (join_windows (step := 48) (j := 0) w8318_0000_piece0 w8318_0000_piece1)

private theorem w8318_0001_piece2 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 2=true := by decide +kernel
private theorem w8318_0001_piece3 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 3=true := by decide +kernel
private theorem w8318_0001 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 1=true :=
  (join_windows (step := 48) (j := 1) w8318_0001_piece2 w8318_0001_piece3)

private theorem w8318_0002_piece4 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 4=true := by decide +kernel
private theorem w8318_0002_piece5 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 5=true := by decide +kernel
private theorem w8318_0002 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 2=true :=
  (join_windows (step := 48) (j := 2) w8318_0002_piece4 w8318_0002_piece5)

private theorem w8318_0003_piece6 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 6=true := by decide +kernel
private theorem w8318_0003_piece7 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 7=true := by decide +kernel
private theorem w8318_0003 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 3=true :=
  (join_windows (step := 48) (j := 3) w8318_0003_piece6 w8318_0003_piece7)

private theorem w8318_0004_piece8 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 8=true := by decide +kernel
private theorem w8318_0004_piece9 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 9=true := by decide +kernel
private theorem w8318_0004 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 4=true :=
  (join_windows (step := 48) (j := 4) w8318_0004_piece8 w8318_0004_piece9)

private theorem w8318_0005_piece10 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 10=true := by decide +kernel
private theorem w8318_0005_piece11 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 11=true := by decide +kernel
private theorem w8318_0005 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 5=true :=
  (join_windows (step := 48) (j := 5) w8318_0005_piece10 w8318_0005_piece11)

private theorem w8318_0006_piece12 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 12=true := by decide +kernel
private theorem w8318_0006_piece13 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 13=true := by decide +kernel
private theorem w8318_0006 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 6=true :=
  (join_windows (step := 48) (j := 6) w8318_0006_piece12 w8318_0006_piece13)

private theorem w8318_0007_piece14 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 14=true := by decide +kernel
private theorem w8318_0007_piece15 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 15=true := by decide +kernel
private theorem w8318_0007 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 7=true :=
  (join_windows (step := 48) (j := 7) w8318_0007_piece14 w8318_0007_piece15)

private theorem w8318_0008_piece16 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 16=true := by decide +kernel
private theorem w8318_0008_piece17 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 48 17=true := by decide +kernel
private theorem w8318_0008 : Machine.window 9 2 Numbers.base8318 PriceData.ledger8318 96 8=true :=
  (join_windows (step := 48) (j := 8) w8318_0008_piece16 w8318_0008_piece17)

theorem batch8318_0000 : Machine.batch 9 2 Numbers.base8318 PriceData.ledger8318 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8318_0000) w8318_0001) w8318_0002) w8318_0003) w8318_0004) w8318_0005) w8318_0006) w8318_0007) w8318_0008)

private theorem w8305_0000_piece0 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 0=true := by decide +kernel
private theorem w8305_0000_piece1 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 1=true := by decide +kernel
private theorem w8305_0000 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 0=true :=
  (join_windows (step := 48) (j := 0) w8305_0000_piece0 w8305_0000_piece1)

private theorem w8305_0001_piece2 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 2=true := by decide +kernel
private theorem w8305_0001_piece3 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 3=true := by decide +kernel
private theorem w8305_0001 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 1=true :=
  (join_windows (step := 48) (j := 1) w8305_0001_piece2 w8305_0001_piece3)

private theorem w8305_0002_piece4 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 4=true := by decide +kernel
private theorem w8305_0002_piece5 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 5=true := by decide +kernel
private theorem w8305_0002 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 2=true :=
  (join_windows (step := 48) (j := 2) w8305_0002_piece4 w8305_0002_piece5)

private theorem w8305_0003_piece6 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 6=true := by decide +kernel
private theorem w8305_0003_piece7 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 7=true := by decide +kernel
private theorem w8305_0003 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 3=true :=
  (join_windows (step := 48) (j := 3) w8305_0003_piece6 w8305_0003_piece7)

private theorem w8305_0004_piece8 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 8=true := by decide +kernel
private theorem w8305_0004_piece9 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 9=true := by decide +kernel
private theorem w8305_0004 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 4=true :=
  (join_windows (step := 48) (j := 4) w8305_0004_piece8 w8305_0004_piece9)

private theorem w8305_0005_piece10 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 10=true := by decide +kernel
private theorem w8305_0005_piece11 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 11=true := by decide +kernel
private theorem w8305_0005 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 5=true :=
  (join_windows (step := 48) (j := 5) w8305_0005_piece10 w8305_0005_piece11)

private theorem w8305_0006_piece12 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 12=true := by decide +kernel
private theorem w8305_0006_piece13 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 13=true := by decide +kernel
private theorem w8305_0006 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 6=true :=
  (join_windows (step := 48) (j := 6) w8305_0006_piece12 w8305_0006_piece13)

private theorem w8305_0007_piece14 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 14=true := by decide +kernel
private theorem w8305_0007_piece15 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 15=true := by decide +kernel
private theorem w8305_0007 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 7=true :=
  (join_windows (step := 48) (j := 7) w8305_0007_piece14 w8305_0007_piece15)

private theorem w8305_0008_piece16 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 16=true := by decide +kernel
private theorem w8305_0008_piece17 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 17=true := by decide +kernel
private theorem w8305_0008 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 8=true :=
  (join_windows (step := 48) (j := 8) w8305_0008_piece16 w8305_0008_piece17)

private theorem w8305_0009_piece18 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 18=true := by decide +kernel
private theorem w8305_0009_piece19 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 19=true := by decide +kernel
private theorem w8305_0009 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 9=true :=
  (join_windows (step := 48) (j := 9) w8305_0009_piece18 w8305_0009_piece19)

private theorem w8305_0010_piece20 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 20=true := by decide +kernel
private theorem w8305_0010_piece21 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 21=true := by decide +kernel
private theorem w8305_0010 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 10=true :=
  (join_windows (step := 48) (j := 10) w8305_0010_piece20 w8305_0010_piece21)

private theorem w8305_0011_piece22 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 22=true := by decide +kernel
private theorem w8305_0011_piece23 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 23=true := by decide +kernel
private theorem w8305_0011 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 11=true :=
  (join_windows (step := 48) (j := 11) w8305_0011_piece22 w8305_0011_piece23)

private theorem w8305_0012_piece24 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 24=true := by decide +kernel
private theorem w8305_0012_piece25 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 48 25=true := by decide +kernel
private theorem w8305_0012 : Machine.window 9 2 Numbers.base8305 PriceData.ledger8305 96 12=true :=
  (join_windows (step := 48) (j := 12) w8305_0012_piece24 w8305_0012_piece25)

theorem batch8305_0000 : Machine.batch 9 2 Numbers.base8305 PriceData.ledger8305 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8305_0000) w8305_0001) w8305_0002) w8305_0003) w8305_0004) w8305_0005) w8305_0006) w8305_0007) w8305_0008) w8305_0009) w8305_0010) w8305_0011) w8305_0012)

end Levine.BookPair.IntegerChecks
