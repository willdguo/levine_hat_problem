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

private theorem w8296_0000_piece0 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 0=true := by decide +kernel
private theorem w8296_0000_piece1 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 1=true := by decide +kernel
private theorem w8296_0000 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 0=true :=
  (join_windows (step := 48) (j := 0) w8296_0000_piece0 w8296_0000_piece1)

private theorem w8296_0001_piece2 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 2=true := by decide +kernel
private theorem w8296_0001_piece3 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 3=true := by decide +kernel
private theorem w8296_0001 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 1=true :=
  (join_windows (step := 48) (j := 1) w8296_0001_piece2 w8296_0001_piece3)

private theorem w8296_0002_piece4 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 4=true := by decide +kernel
private theorem w8296_0002_piece5 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 5=true := by decide +kernel
private theorem w8296_0002 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 2=true :=
  (join_windows (step := 48) (j := 2) w8296_0002_piece4 w8296_0002_piece5)

private theorem w8296_0003_piece6 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 6=true := by decide +kernel
private theorem w8296_0003_piece7 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 7=true := by decide +kernel
private theorem w8296_0003 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 3=true :=
  (join_windows (step := 48) (j := 3) w8296_0003_piece6 w8296_0003_piece7)

private theorem w8296_0004_piece8 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 8=true := by decide +kernel
private theorem w8296_0004_piece9 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 9=true := by decide +kernel
private theorem w8296_0004 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 4=true :=
  (join_windows (step := 48) (j := 4) w8296_0004_piece8 w8296_0004_piece9)

private theorem w8296_0005_piece10 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 10=true := by decide +kernel
private theorem w8296_0005_piece11 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 11=true := by decide +kernel
private theorem w8296_0005 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 5=true :=
  (join_windows (step := 48) (j := 5) w8296_0005_piece10 w8296_0005_piece11)

private theorem w8296_0006_piece12 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 12=true := by decide +kernel
private theorem w8296_0006_piece13 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 13=true := by decide +kernel
private theorem w8296_0006 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 6=true :=
  (join_windows (step := 48) (j := 6) w8296_0006_piece12 w8296_0006_piece13)

private theorem w8296_0007_piece14 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 14=true := by decide +kernel
private theorem w8296_0007_piece15 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 48 15=true := by decide +kernel
private theorem w8296_0007 : Machine.window 9 2 Numbers.base8296 PriceData.ledger8296 96 7=true :=
  (join_windows (step := 48) (j := 7) w8296_0007_piece14 w8296_0007_piece15)

theorem batch8296_0000 : Machine.batch 9 2 Numbers.base8296 PriceData.ledger8296 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8296_0000) w8296_0001) w8296_0002) w8296_0003) w8296_0004) w8296_0005) w8296_0006) w8296_0007)

private theorem w8298_0000_piece0 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 0=true := by decide +kernel
private theorem w8298_0000_piece1 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 1=true := by decide +kernel
private theorem w8298_0000 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 0=true :=
  (join_windows (step := 48) (j := 0) w8298_0000_piece0 w8298_0000_piece1)

private theorem w8298_0001_piece2 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 2=true := by decide +kernel
private theorem w8298_0001_piece3 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 3=true := by decide +kernel
private theorem w8298_0001 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 1=true :=
  (join_windows (step := 48) (j := 1) w8298_0001_piece2 w8298_0001_piece3)

private theorem w8298_0002_piece4 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 4=true := by decide +kernel
private theorem w8298_0002_piece5 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 5=true := by decide +kernel
private theorem w8298_0002 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 2=true :=
  (join_windows (step := 48) (j := 2) w8298_0002_piece4 w8298_0002_piece5)

private theorem w8298_0003_piece6 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 6=true := by decide +kernel
private theorem w8298_0003_piece7 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 7=true := by decide +kernel
private theorem w8298_0003 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 3=true :=
  (join_windows (step := 48) (j := 3) w8298_0003_piece6 w8298_0003_piece7)

private theorem w8298_0004_piece8 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 8=true := by decide +kernel
private theorem w8298_0004_piece9 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 9=true := by decide +kernel
private theorem w8298_0004 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 4=true :=
  (join_windows (step := 48) (j := 4) w8298_0004_piece8 w8298_0004_piece9)

private theorem w8298_0005_piece10 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 10=true := by decide +kernel
private theorem w8298_0005_piece11 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 11=true := by decide +kernel
private theorem w8298_0005 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 5=true :=
  (join_windows (step := 48) (j := 5) w8298_0005_piece10 w8298_0005_piece11)

private theorem w8298_0006_piece12 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 12=true := by decide +kernel
private theorem w8298_0006_piece13 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 13=true := by decide +kernel
private theorem w8298_0006 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 6=true :=
  (join_windows (step := 48) (j := 6) w8298_0006_piece12 w8298_0006_piece13)

private theorem w8298_0007_piece14 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 14=true := by decide +kernel
private theorem w8298_0007_piece15 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 48 15=true := by decide +kernel
private theorem w8298_0007 : Machine.window 9 2 Numbers.base8298 PriceData.ledger8298 96 7=true :=
  (join_windows (step := 48) (j := 7) w8298_0007_piece14 w8298_0007_piece15)

theorem batch8298_0000 : Machine.batch 9 2 Numbers.base8298 PriceData.ledger8298 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8298_0000) w8298_0001) w8298_0002) w8298_0003) w8298_0004) w8298_0005) w8298_0006) w8298_0007)

private theorem w8300_0000_piece0 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 0=true := by decide +kernel
private theorem w8300_0000_piece1 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 1=true := by decide +kernel
private theorem w8300_0000 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 0=true :=
  (join_windows (step := 48) (j := 0) w8300_0000_piece0 w8300_0000_piece1)

private theorem w8300_0001_piece2 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 2=true := by decide +kernel
private theorem w8300_0001_piece3 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 3=true := by decide +kernel
private theorem w8300_0001 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 1=true :=
  (join_windows (step := 48) (j := 1) w8300_0001_piece2 w8300_0001_piece3)

private theorem w8300_0002_piece4 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 4=true := by decide +kernel
private theorem w8300_0002_piece5 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 5=true := by decide +kernel
private theorem w8300_0002 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 2=true :=
  (join_windows (step := 48) (j := 2) w8300_0002_piece4 w8300_0002_piece5)

private theorem w8300_0003_piece6 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 6=true := by decide +kernel
private theorem w8300_0003_piece7 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 7=true := by decide +kernel
private theorem w8300_0003 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 3=true :=
  (join_windows (step := 48) (j := 3) w8300_0003_piece6 w8300_0003_piece7)

private theorem w8300_0004_piece8 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 8=true := by decide +kernel
private theorem w8300_0004_piece9 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 9=true := by decide +kernel
private theorem w8300_0004 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 4=true :=
  (join_windows (step := 48) (j := 4) w8300_0004_piece8 w8300_0004_piece9)

private theorem w8300_0005_piece10 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 10=true := by decide +kernel
private theorem w8300_0005_piece11 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 11=true := by decide +kernel
private theorem w8300_0005 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 5=true :=
  (join_windows (step := 48) (j := 5) w8300_0005_piece10 w8300_0005_piece11)

private theorem w8300_0006_piece12 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 12=true := by decide +kernel
private theorem w8300_0006_piece13 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 13=true := by decide +kernel
private theorem w8300_0006 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 6=true :=
  (join_windows (step := 48) (j := 6) w8300_0006_piece12 w8300_0006_piece13)

private theorem w8300_0007_piece14 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 14=true := by decide +kernel
private theorem w8300_0007_piece15 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 48 15=true := by decide +kernel
private theorem w8300_0007 : Machine.window 9 2 Numbers.base8300 PriceData.ledger8300 96 7=true :=
  (join_windows (step := 48) (j := 7) w8300_0007_piece14 w8300_0007_piece15)

theorem batch8300_0000 : Machine.batch 9 2 Numbers.base8300 PriceData.ledger8300 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8300_0000) w8300_0001) w8300_0002) w8300_0003) w8300_0004) w8300_0005) w8300_0006) w8300_0007)

private theorem w8306_0000_piece0 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 0=true := by decide +kernel
private theorem w8306_0000_piece1 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 1=true := by decide +kernel
private theorem w8306_0000 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 0=true :=
  (join_windows (step := 48) (j := 0) w8306_0000_piece0 w8306_0000_piece1)

private theorem w8306_0001_piece2 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 2=true := by decide +kernel
private theorem w8306_0001_piece3 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 3=true := by decide +kernel
private theorem w8306_0001 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 1=true :=
  (join_windows (step := 48) (j := 1) w8306_0001_piece2 w8306_0001_piece3)

private theorem w8306_0002_piece4 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 4=true := by decide +kernel
private theorem w8306_0002_piece5 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 5=true := by decide +kernel
private theorem w8306_0002 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 2=true :=
  (join_windows (step := 48) (j := 2) w8306_0002_piece4 w8306_0002_piece5)

private theorem w8306_0003_piece6 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 6=true := by decide +kernel
private theorem w8306_0003_piece7 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 7=true := by decide +kernel
private theorem w8306_0003 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 3=true :=
  (join_windows (step := 48) (j := 3) w8306_0003_piece6 w8306_0003_piece7)

private theorem w8306_0004_piece8 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 8=true := by decide +kernel
private theorem w8306_0004_piece9 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 9=true := by decide +kernel
private theorem w8306_0004 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 4=true :=
  (join_windows (step := 48) (j := 4) w8306_0004_piece8 w8306_0004_piece9)

private theorem w8306_0005_piece10 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 10=true := by decide +kernel
private theorem w8306_0005_piece11 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 11=true := by decide +kernel
private theorem w8306_0005 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 5=true :=
  (join_windows (step := 48) (j := 5) w8306_0005_piece10 w8306_0005_piece11)

private theorem w8306_0006_piece12 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 12=true := by decide +kernel
private theorem w8306_0006_piece13 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 13=true := by decide +kernel
private theorem w8306_0006 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 6=true :=
  (join_windows (step := 48) (j := 6) w8306_0006_piece12 w8306_0006_piece13)

private theorem w8306_0007_piece14 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 14=true := by decide +kernel
private theorem w8306_0007_piece15 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 48 15=true := by decide +kernel
private theorem w8306_0007 : Machine.window 9 2 Numbers.base8306 PriceData.ledger8306 96 7=true :=
  (join_windows (step := 48) (j := 7) w8306_0007_piece14 w8306_0007_piece15)

theorem batch8306_0000 : Machine.batch 9 2 Numbers.base8306 PriceData.ledger8306 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8306_0000) w8306_0001) w8306_0002) w8306_0003) w8306_0004) w8306_0005) w8306_0006) w8306_0007)

private theorem w8304_0000_piece0 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 0=true := by decide +kernel
private theorem w8304_0000_piece1 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 1=true := by decide +kernel
private theorem w8304_0000 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 0=true :=
  (join_windows (step := 48) (j := 0) w8304_0000_piece0 w8304_0000_piece1)

private theorem w8304_0001_piece2 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 2=true := by decide +kernel
private theorem w8304_0001_piece3 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 3=true := by decide +kernel
private theorem w8304_0001 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 1=true :=
  (join_windows (step := 48) (j := 1) w8304_0001_piece2 w8304_0001_piece3)

private theorem w8304_0002_piece4 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 4=true := by decide +kernel
private theorem w8304_0002_piece5 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 5=true := by decide +kernel
private theorem w8304_0002 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 2=true :=
  (join_windows (step := 48) (j := 2) w8304_0002_piece4 w8304_0002_piece5)

private theorem w8304_0003_piece6 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 6=true := by decide +kernel
private theorem w8304_0003_piece7 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 7=true := by decide +kernel
private theorem w8304_0003 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 3=true :=
  (join_windows (step := 48) (j := 3) w8304_0003_piece6 w8304_0003_piece7)

private theorem w8304_0004_piece8 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 8=true := by decide +kernel
private theorem w8304_0004_piece9 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 9=true := by decide +kernel
private theorem w8304_0004 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 4=true :=
  (join_windows (step := 48) (j := 4) w8304_0004_piece8 w8304_0004_piece9)

private theorem w8304_0005_piece10 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 10=true := by decide +kernel
private theorem w8304_0005_piece11 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 11=true := by decide +kernel
private theorem w8304_0005 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 5=true :=
  (join_windows (step := 48) (j := 5) w8304_0005_piece10 w8304_0005_piece11)

private theorem w8304_0006_piece12 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 12=true := by decide +kernel
private theorem w8304_0006_piece13 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 13=true := by decide +kernel
private theorem w8304_0006 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 6=true :=
  (join_windows (step := 48) (j := 6) w8304_0006_piece12 w8304_0006_piece13)

private theorem w8304_0007_piece14 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 14=true := by decide +kernel
private theorem w8304_0007_piece15 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 15=true := by decide +kernel
private theorem w8304_0007 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 7=true :=
  (join_windows (step := 48) (j := 7) w8304_0007_piece14 w8304_0007_piece15)

private theorem w8304_0008_piece16 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 16=true := by decide +kernel
private theorem w8304_0008_piece17 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 48 17=true := by decide +kernel
private theorem w8304_0008 : Machine.window 9 2 Numbers.base8304 PriceData.ledger8304 96 8=true :=
  (join_windows (step := 48) (j := 8) w8304_0008_piece16 w8304_0008_piece17)

theorem batch8304_0000 : Machine.batch 9 2 Numbers.base8304 PriceData.ledger8304 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8304_0000) w8304_0001) w8304_0002) w8304_0003) w8304_0004) w8304_0005) w8304_0006) w8304_0007) w8304_0008)

private theorem w8311_0000_piece0 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 0=true := by decide +kernel
private theorem w8311_0000_piece1 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 1=true := by decide +kernel
private theorem w8311_0000 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 0=true :=
  (join_windows (step := 48) (j := 0) w8311_0000_piece0 w8311_0000_piece1)

private theorem w8311_0001_piece2 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 2=true := by decide +kernel
private theorem w8311_0001_piece3 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 3=true := by decide +kernel
private theorem w8311_0001 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 1=true :=
  (join_windows (step := 48) (j := 1) w8311_0001_piece2 w8311_0001_piece3)

private theorem w8311_0002_piece4 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 4=true := by decide +kernel
private theorem w8311_0002_piece5 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 5=true := by decide +kernel
private theorem w8311_0002 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 2=true :=
  (join_windows (step := 48) (j := 2) w8311_0002_piece4 w8311_0002_piece5)

private theorem w8311_0003_piece6 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 6=true := by decide +kernel
private theorem w8311_0003_piece7 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 7=true := by decide +kernel
private theorem w8311_0003 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 3=true :=
  (join_windows (step := 48) (j := 3) w8311_0003_piece6 w8311_0003_piece7)

private theorem w8311_0004_piece8 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 8=true := by decide +kernel
private theorem w8311_0004_piece9 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 9=true := by decide +kernel
private theorem w8311_0004 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 4=true :=
  (join_windows (step := 48) (j := 4) w8311_0004_piece8 w8311_0004_piece9)

private theorem w8311_0005_piece10 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 10=true := by decide +kernel
private theorem w8311_0005_piece11 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 11=true := by decide +kernel
private theorem w8311_0005 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 5=true :=
  (join_windows (step := 48) (j := 5) w8311_0005_piece10 w8311_0005_piece11)

private theorem w8311_0006_piece12 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 12=true := by decide +kernel
private theorem w8311_0006_piece13 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 13=true := by decide +kernel
private theorem w8311_0006 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 6=true :=
  (join_windows (step := 48) (j := 6) w8311_0006_piece12 w8311_0006_piece13)

private theorem w8311_0007_piece14 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 14=true := by decide +kernel
private theorem w8311_0007_piece15 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 15=true := by decide +kernel
private theorem w8311_0007 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 7=true :=
  (join_windows (step := 48) (j := 7) w8311_0007_piece14 w8311_0007_piece15)

private theorem w8311_0008_piece16 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 16=true := by decide +kernel
private theorem w8311_0008_piece17 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 48 17=true := by decide +kernel
private theorem w8311_0008 : Machine.window 9 2 Numbers.base8311 PriceData.ledger8311 96 8=true :=
  (join_windows (step := 48) (j := 8) w8311_0008_piece16 w8311_0008_piece17)

theorem batch8311_0000 : Machine.batch 9 2 Numbers.base8311 PriceData.ledger8311 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8311_0000) w8311_0001) w8311_0002) w8311_0003) w8311_0004) w8311_0005) w8311_0006) w8311_0007) w8311_0008)

private theorem w8290_0000_piece0 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 0=true := by decide +kernel
private theorem w8290_0000_piece1 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 1=true := by decide +kernel
private theorem w8290_0000 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 0=true :=
  (join_windows (step := 48) (j := 0) w8290_0000_piece0 w8290_0000_piece1)

private theorem w8290_0001_piece2 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 2=true := by decide +kernel
private theorem w8290_0001_piece3 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 3=true := by decide +kernel
private theorem w8290_0001 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 1=true :=
  (join_windows (step := 48) (j := 1) w8290_0001_piece2 w8290_0001_piece3)

private theorem w8290_0002_piece4 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 4=true := by decide +kernel
private theorem w8290_0002_piece5 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 5=true := by decide +kernel
private theorem w8290_0002 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 2=true :=
  (join_windows (step := 48) (j := 2) w8290_0002_piece4 w8290_0002_piece5)

private theorem w8290_0003_piece6 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 6=true := by decide +kernel
private theorem w8290_0003_piece7 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 7=true := by decide +kernel
private theorem w8290_0003 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 3=true :=
  (join_windows (step := 48) (j := 3) w8290_0003_piece6 w8290_0003_piece7)

private theorem w8290_0004_piece8 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 8=true := by decide +kernel
private theorem w8290_0004_piece9 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 9=true := by decide +kernel
private theorem w8290_0004 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 4=true :=
  (join_windows (step := 48) (j := 4) w8290_0004_piece8 w8290_0004_piece9)

private theorem w8290_0005_piece10 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 10=true := by decide +kernel
private theorem w8290_0005_piece11 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 11=true := by decide +kernel
private theorem w8290_0005 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 5=true :=
  (join_windows (step := 48) (j := 5) w8290_0005_piece10 w8290_0005_piece11)

private theorem w8290_0006_piece12 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 12=true := by decide +kernel
private theorem w8290_0006_piece13 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 13=true := by decide +kernel
private theorem w8290_0006 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 6=true :=
  (join_windows (step := 48) (j := 6) w8290_0006_piece12 w8290_0006_piece13)

private theorem w8290_0007_piece14 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 14=true := by decide +kernel
private theorem w8290_0007_piece15 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 15=true := by decide +kernel
private theorem w8290_0007 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 7=true :=
  (join_windows (step := 48) (j := 7) w8290_0007_piece14 w8290_0007_piece15)

private theorem w8290_0008_piece16 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 16=true := by decide +kernel
private theorem w8290_0008_piece17 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 48 17=true := by decide +kernel
private theorem w8290_0008 : Machine.window 9 2 Numbers.base8290 PriceData.ledger8290 96 8=true :=
  (join_windows (step := 48) (j := 8) w8290_0008_piece16 w8290_0008_piece17)

theorem batch8290_0000 : Machine.batch 9 2 Numbers.base8290 PriceData.ledger8290 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8290_0000) w8290_0001) w8290_0002) w8290_0003) w8290_0004) w8290_0005) w8290_0006) w8290_0007) w8290_0008)

private theorem w8315_0000_piece0 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 0=true := by decide +kernel
private theorem w8315_0000_piece1 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 1=true := by decide +kernel
private theorem w8315_0000 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 0=true :=
  (join_windows (step := 48) (j := 0) w8315_0000_piece0 w8315_0000_piece1)

private theorem w8315_0001_piece2 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 2=true := by decide +kernel
private theorem w8315_0001_piece3 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 3=true := by decide +kernel
private theorem w8315_0001 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 1=true :=
  (join_windows (step := 48) (j := 1) w8315_0001_piece2 w8315_0001_piece3)

private theorem w8315_0002_piece4 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 4=true := by decide +kernel
private theorem w8315_0002_piece5 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 5=true := by decide +kernel
private theorem w8315_0002 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 2=true :=
  (join_windows (step := 48) (j := 2) w8315_0002_piece4 w8315_0002_piece5)

private theorem w8315_0003_piece6 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 6=true := by decide +kernel
private theorem w8315_0003_piece7 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 7=true := by decide +kernel
private theorem w8315_0003 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 3=true :=
  (join_windows (step := 48) (j := 3) w8315_0003_piece6 w8315_0003_piece7)

private theorem w8315_0004_piece8 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 8=true := by decide +kernel
private theorem w8315_0004_piece9 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 9=true := by decide +kernel
private theorem w8315_0004 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 4=true :=
  (join_windows (step := 48) (j := 4) w8315_0004_piece8 w8315_0004_piece9)

private theorem w8315_0005_piece10 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 10=true := by decide +kernel
private theorem w8315_0005_piece11 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 11=true := by decide +kernel
private theorem w8315_0005 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 5=true :=
  (join_windows (step := 48) (j := 5) w8315_0005_piece10 w8315_0005_piece11)

private theorem w8315_0006_piece12 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 12=true := by decide +kernel
private theorem w8315_0006_piece13 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 13=true := by decide +kernel
private theorem w8315_0006 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 6=true :=
  (join_windows (step := 48) (j := 6) w8315_0006_piece12 w8315_0006_piece13)

private theorem w8315_0007_piece14 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 14=true := by decide +kernel
private theorem w8315_0007_piece15 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 15=true := by decide +kernel
private theorem w8315_0007 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 7=true :=
  (join_windows (step := 48) (j := 7) w8315_0007_piece14 w8315_0007_piece15)

private theorem w8315_0008_piece16 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 16=true := by decide +kernel
private theorem w8315_0008_piece17 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 48 17=true := by decide +kernel
private theorem w8315_0008 : Machine.window 9 2 Numbers.base8315 PriceData.ledger8315 96 8=true :=
  (join_windows (step := 48) (j := 8) w8315_0008_piece16 w8315_0008_piece17)

theorem batch8315_0000 : Machine.batch 9 2 Numbers.base8315 PriceData.ledger8315 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8315_0000) w8315_0001) w8315_0002) w8315_0003) w8315_0004) w8315_0005) w8315_0006) w8315_0007) w8315_0008)

private theorem w8297_0000_piece0 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 0=true := by decide +kernel
private theorem w8297_0000_piece1 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 1=true := by decide +kernel
private theorem w8297_0000 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 0=true :=
  (join_windows (step := 48) (j := 0) w8297_0000_piece0 w8297_0000_piece1)

private theorem w8297_0001_piece2 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 2=true := by decide +kernel
private theorem w8297_0001_piece3 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 3=true := by decide +kernel
private theorem w8297_0001 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 1=true :=
  (join_windows (step := 48) (j := 1) w8297_0001_piece2 w8297_0001_piece3)

private theorem w8297_0002_piece4 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 4=true := by decide +kernel
private theorem w8297_0002_piece5 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 5=true := by decide +kernel
private theorem w8297_0002 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 2=true :=
  (join_windows (step := 48) (j := 2) w8297_0002_piece4 w8297_0002_piece5)

private theorem w8297_0003_piece6 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 6=true := by decide +kernel
private theorem w8297_0003_piece7 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 7=true := by decide +kernel
private theorem w8297_0003 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 3=true :=
  (join_windows (step := 48) (j := 3) w8297_0003_piece6 w8297_0003_piece7)

private theorem w8297_0004_piece8 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 8=true := by decide +kernel
private theorem w8297_0004_piece9 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 9=true := by decide +kernel
private theorem w8297_0004 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 4=true :=
  (join_windows (step := 48) (j := 4) w8297_0004_piece8 w8297_0004_piece9)

private theorem w8297_0005_piece10 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 10=true := by decide +kernel
private theorem w8297_0005_piece11 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 11=true := by decide +kernel
private theorem w8297_0005 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 5=true :=
  (join_windows (step := 48) (j := 5) w8297_0005_piece10 w8297_0005_piece11)

private theorem w8297_0006_piece12 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 12=true := by decide +kernel
private theorem w8297_0006_piece13 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 13=true := by decide +kernel
private theorem w8297_0006 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 6=true :=
  (join_windows (step := 48) (j := 6) w8297_0006_piece12 w8297_0006_piece13)

private theorem w8297_0007_piece14 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 14=true := by decide +kernel
private theorem w8297_0007_piece15 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 15=true := by decide +kernel
private theorem w8297_0007 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 7=true :=
  (join_windows (step := 48) (j := 7) w8297_0007_piece14 w8297_0007_piece15)

private theorem w8297_0008_piece16 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 16=true := by decide +kernel
private theorem w8297_0008_piece17 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 48 17=true := by decide +kernel
private theorem w8297_0008 : Machine.window 9 2 Numbers.base8297 PriceData.ledger8297 96 8=true :=
  (join_windows (step := 48) (j := 8) w8297_0008_piece16 w8297_0008_piece17)

theorem batch8297_0000 : Machine.batch 9 2 Numbers.base8297 PriceData.ledger8297 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8297_0000) w8297_0001) w8297_0002) w8297_0003) w8297_0004) w8297_0005) w8297_0006) w8297_0007) w8297_0008)

end Levine.BookPair.IntegerChecks
