import Levine.BookPairNumbers.Part084
import Levine.BookPairPriceData.Part084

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

private theorem w8336_0000_piece0 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 0=true := by decide +kernel
private theorem w8336_0000_piece1 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 1=true := by decide +kernel
private theorem w8336_0000 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 0=true :=
  (join_windows (step := 48) (j := 0) w8336_0000_piece0 w8336_0000_piece1)

private theorem w8336_0001_piece2 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 2=true := by decide +kernel
private theorem w8336_0001_piece3 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 3=true := by decide +kernel
private theorem w8336_0001 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 1=true :=
  (join_windows (step := 48) (j := 1) w8336_0001_piece2 w8336_0001_piece3)

private theorem w8336_0002_piece4 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 4=true := by decide +kernel
private theorem w8336_0002_piece5 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 5=true := by decide +kernel
private theorem w8336_0002 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 2=true :=
  (join_windows (step := 48) (j := 2) w8336_0002_piece4 w8336_0002_piece5)

private theorem w8336_0003_piece6 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 6=true := by decide +kernel
private theorem w8336_0003_piece7 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 7=true := by decide +kernel
private theorem w8336_0003 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 3=true :=
  (join_windows (step := 48) (j := 3) w8336_0003_piece6 w8336_0003_piece7)

private theorem w8336_0004_piece8 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 8=true := by decide +kernel
private theorem w8336_0004_piece9 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 9=true := by decide +kernel
private theorem w8336_0004 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 4=true :=
  (join_windows (step := 48) (j := 4) w8336_0004_piece8 w8336_0004_piece9)

private theorem w8336_0005_piece10 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 10=true := by decide +kernel
private theorem w8336_0005_piece11 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 11=true := by decide +kernel
private theorem w8336_0005 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 5=true :=
  (join_windows (step := 48) (j := 5) w8336_0005_piece10 w8336_0005_piece11)

private theorem w8336_0006_piece12 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 12=true := by decide +kernel
private theorem w8336_0006_piece13 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 13=true := by decide +kernel
private theorem w8336_0006 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 6=true :=
  (join_windows (step := 48) (j := 6) w8336_0006_piece12 w8336_0006_piece13)

private theorem w8336_0007_piece14 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 14=true := by decide +kernel
private theorem w8336_0007_piece15 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 15=true := by decide +kernel
private theorem w8336_0007 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 7=true :=
  (join_windows (step := 48) (j := 7) w8336_0007_piece14 w8336_0007_piece15)

private theorem w8336_0008_piece16 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 16=true := by decide +kernel
private theorem w8336_0008_piece17 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 48 17=true := by decide +kernel
private theorem w8336_0008 : Machine.window 9 2 Numbers.base8336 PriceData.ledger8336 96 8=true :=
  (join_windows (step := 48) (j := 8) w8336_0008_piece16 w8336_0008_piece17)

theorem batch8336_0000 : Machine.batch 9 2 Numbers.base8336 PriceData.ledger8336 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8336_0000) w8336_0001) w8336_0002) w8336_0003) w8336_0004) w8336_0005) w8336_0006) w8336_0007) w8336_0008)

private theorem w8344_0000_piece0 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 0=true := by decide +kernel
private theorem w8344_0000_piece1 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 1=true := by decide +kernel
private theorem w8344_0000 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 0=true :=
  (join_windows (step := 48) (j := 0) w8344_0000_piece0 w8344_0000_piece1)

private theorem w8344_0001_piece2 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 2=true := by decide +kernel
private theorem w8344_0001_piece3 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 3=true := by decide +kernel
private theorem w8344_0001 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 1=true :=
  (join_windows (step := 48) (j := 1) w8344_0001_piece2 w8344_0001_piece3)

private theorem w8344_0002_piece4 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 4=true := by decide +kernel
private theorem w8344_0002_piece5 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 5=true := by decide +kernel
private theorem w8344_0002 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 2=true :=
  (join_windows (step := 48) (j := 2) w8344_0002_piece4 w8344_0002_piece5)

private theorem w8344_0003_piece6 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 6=true := by decide +kernel
private theorem w8344_0003_piece7 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 7=true := by decide +kernel
private theorem w8344_0003 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 3=true :=
  (join_windows (step := 48) (j := 3) w8344_0003_piece6 w8344_0003_piece7)

private theorem w8344_0004_piece8 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 8=true := by decide +kernel
private theorem w8344_0004_piece9 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 9=true := by decide +kernel
private theorem w8344_0004 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 4=true :=
  (join_windows (step := 48) (j := 4) w8344_0004_piece8 w8344_0004_piece9)

private theorem w8344_0005_piece10 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 10=true := by decide +kernel
private theorem w8344_0005_piece11 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 11=true := by decide +kernel
private theorem w8344_0005 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 5=true :=
  (join_windows (step := 48) (j := 5) w8344_0005_piece10 w8344_0005_piece11)

private theorem w8344_0006_piece12 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 12=true := by decide +kernel
private theorem w8344_0006_piece13 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 13=true := by decide +kernel
private theorem w8344_0006 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 6=true :=
  (join_windows (step := 48) (j := 6) w8344_0006_piece12 w8344_0006_piece13)

private theorem w8344_0007_piece14 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 14=true := by decide +kernel
private theorem w8344_0007_piece15 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 15=true := by decide +kernel
private theorem w8344_0007 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 7=true :=
  (join_windows (step := 48) (j := 7) w8344_0007_piece14 w8344_0007_piece15)

private theorem w8344_0008_piece16 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 16=true := by decide +kernel
private theorem w8344_0008_piece17 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 48 17=true := by decide +kernel
private theorem w8344_0008 : Machine.window 9 2 Numbers.base8344 PriceData.ledger8344 96 8=true :=
  (join_windows (step := 48) (j := 8) w8344_0008_piece16 w8344_0008_piece17)

theorem batch8344_0000 : Machine.batch 9 2 Numbers.base8344 PriceData.ledger8344 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8344_0000) w8344_0001) w8344_0002) w8344_0003) w8344_0004) w8344_0005) w8344_0006) w8344_0007) w8344_0008)

private theorem w8339_0000_piece0 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 0=true := by decide +kernel
private theorem w8339_0000_piece1 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 1=true := by decide +kernel
private theorem w8339_0000 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 0=true :=
  (join_windows (step := 48) (j := 0) w8339_0000_piece0 w8339_0000_piece1)

private theorem w8339_0001_piece2 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 2=true := by decide +kernel
private theorem w8339_0001_piece3 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 3=true := by decide +kernel
private theorem w8339_0001 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 1=true :=
  (join_windows (step := 48) (j := 1) w8339_0001_piece2 w8339_0001_piece3)

private theorem w8339_0002_piece4 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 4=true := by decide +kernel
private theorem w8339_0002_piece5 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 5=true := by decide +kernel
private theorem w8339_0002 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 2=true :=
  (join_windows (step := 48) (j := 2) w8339_0002_piece4 w8339_0002_piece5)

private theorem w8339_0003_piece6 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 6=true := by decide +kernel
private theorem w8339_0003_piece7 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 7=true := by decide +kernel
private theorem w8339_0003 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 3=true :=
  (join_windows (step := 48) (j := 3) w8339_0003_piece6 w8339_0003_piece7)

private theorem w8339_0004_piece8 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 8=true := by decide +kernel
private theorem w8339_0004_piece9 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 9=true := by decide +kernel
private theorem w8339_0004 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 4=true :=
  (join_windows (step := 48) (j := 4) w8339_0004_piece8 w8339_0004_piece9)

private theorem w8339_0005_piece10 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 10=true := by decide +kernel
private theorem w8339_0005_piece11 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 11=true := by decide +kernel
private theorem w8339_0005 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 5=true :=
  (join_windows (step := 48) (j := 5) w8339_0005_piece10 w8339_0005_piece11)

private theorem w8339_0006_piece12 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 12=true := by decide +kernel
private theorem w8339_0006_piece13 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 13=true := by decide +kernel
private theorem w8339_0006 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 6=true :=
  (join_windows (step := 48) (j := 6) w8339_0006_piece12 w8339_0006_piece13)

private theorem w8339_0007_piece14 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 14=true := by decide +kernel
private theorem w8339_0007_piece15 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 15=true := by decide +kernel
private theorem w8339_0007 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 7=true :=
  (join_windows (step := 48) (j := 7) w8339_0007_piece14 w8339_0007_piece15)

private theorem w8339_0008_piece16 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 16=true := by decide +kernel
private theorem w8339_0008_piece17 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 48 17=true := by decide +kernel
private theorem w8339_0008 : Machine.window 9 2 Numbers.base8339 PriceData.ledger8339 96 8=true :=
  (join_windows (step := 48) (j := 8) w8339_0008_piece16 w8339_0008_piece17)

theorem batch8339_0000 : Machine.batch 9 2 Numbers.base8339 PriceData.ledger8339 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8339_0000) w8339_0001) w8339_0002) w8339_0003) w8339_0004) w8339_0005) w8339_0006) w8339_0007) w8339_0008)

private theorem w8324_0000_piece0 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 0=true := by decide +kernel
private theorem w8324_0000_piece1 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 1=true := by decide +kernel
private theorem w8324_0000 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 0=true :=
  (join_windows (step := 48) (j := 0) w8324_0000_piece0 w8324_0000_piece1)

private theorem w8324_0001_piece2 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 2=true := by decide +kernel
private theorem w8324_0001_piece3 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 3=true := by decide +kernel
private theorem w8324_0001 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 1=true :=
  (join_windows (step := 48) (j := 1) w8324_0001_piece2 w8324_0001_piece3)

private theorem w8324_0002_piece4 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 4=true := by decide +kernel
private theorem w8324_0002_piece5 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 5=true := by decide +kernel
private theorem w8324_0002 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 2=true :=
  (join_windows (step := 48) (j := 2) w8324_0002_piece4 w8324_0002_piece5)

private theorem w8324_0003_piece6 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 6=true := by decide +kernel
private theorem w8324_0003_piece7 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 7=true := by decide +kernel
private theorem w8324_0003 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 3=true :=
  (join_windows (step := 48) (j := 3) w8324_0003_piece6 w8324_0003_piece7)

private theorem w8324_0004_piece8 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 8=true := by decide +kernel
private theorem w8324_0004_piece9 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 9=true := by decide +kernel
private theorem w8324_0004 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 4=true :=
  (join_windows (step := 48) (j := 4) w8324_0004_piece8 w8324_0004_piece9)

private theorem w8324_0005_piece10 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 10=true := by decide +kernel
private theorem w8324_0005_piece11 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 11=true := by decide +kernel
private theorem w8324_0005 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 5=true :=
  (join_windows (step := 48) (j := 5) w8324_0005_piece10 w8324_0005_piece11)

private theorem w8324_0006_piece12 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 12=true := by decide +kernel
private theorem w8324_0006_piece13 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 13=true := by decide +kernel
private theorem w8324_0006 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 6=true :=
  (join_windows (step := 48) (j := 6) w8324_0006_piece12 w8324_0006_piece13)

private theorem w8324_0007_piece14 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 14=true := by decide +kernel
private theorem w8324_0007_piece15 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 15=true := by decide +kernel
private theorem w8324_0007 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 7=true :=
  (join_windows (step := 48) (j := 7) w8324_0007_piece14 w8324_0007_piece15)

private theorem w8324_0008_piece16 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 16=true := by decide +kernel
private theorem w8324_0008_piece17 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 48 17=true := by decide +kernel
private theorem w8324_0008 : Machine.window 9 2 Numbers.base8324 PriceData.ledger8324 96 8=true :=
  (join_windows (step := 48) (j := 8) w8324_0008_piece16 w8324_0008_piece17)

theorem batch8324_0000 : Machine.batch 9 2 Numbers.base8324 PriceData.ledger8324 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8324_0000) w8324_0001) w8324_0002) w8324_0003) w8324_0004) w8324_0005) w8324_0006) w8324_0007) w8324_0008)

private theorem w8334_0000_piece0 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 0=true := by decide +kernel
private theorem w8334_0000_piece1 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 1=true := by decide +kernel
private theorem w8334_0000 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 0=true :=
  (join_windows (step := 48) (j := 0) w8334_0000_piece0 w8334_0000_piece1)

private theorem w8334_0001_piece2 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 2=true := by decide +kernel
private theorem w8334_0001_piece3 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 3=true := by decide +kernel
private theorem w8334_0001 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 1=true :=
  (join_windows (step := 48) (j := 1) w8334_0001_piece2 w8334_0001_piece3)

private theorem w8334_0002_piece4 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 4=true := by decide +kernel
private theorem w8334_0002_piece5 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 5=true := by decide +kernel
private theorem w8334_0002 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 2=true :=
  (join_windows (step := 48) (j := 2) w8334_0002_piece4 w8334_0002_piece5)

private theorem w8334_0003_piece6 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 6=true := by decide +kernel
private theorem w8334_0003_piece7 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 7=true := by decide +kernel
private theorem w8334_0003 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 3=true :=
  (join_windows (step := 48) (j := 3) w8334_0003_piece6 w8334_0003_piece7)

private theorem w8334_0004_piece8 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 8=true := by decide +kernel
private theorem w8334_0004_piece9 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 9=true := by decide +kernel
private theorem w8334_0004 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 4=true :=
  (join_windows (step := 48) (j := 4) w8334_0004_piece8 w8334_0004_piece9)

private theorem w8334_0005_piece10 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 10=true := by decide +kernel
private theorem w8334_0005_piece11 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 11=true := by decide +kernel
private theorem w8334_0005 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 5=true :=
  (join_windows (step := 48) (j := 5) w8334_0005_piece10 w8334_0005_piece11)

private theorem w8334_0006_piece12 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 12=true := by decide +kernel
private theorem w8334_0006_piece13 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 13=true := by decide +kernel
private theorem w8334_0006 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 6=true :=
  (join_windows (step := 48) (j := 6) w8334_0006_piece12 w8334_0006_piece13)

private theorem w8334_0007_piece14 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 14=true := by decide +kernel
private theorem w8334_0007_piece15 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 15=true := by decide +kernel
private theorem w8334_0007 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 7=true :=
  (join_windows (step := 48) (j := 7) w8334_0007_piece14 w8334_0007_piece15)

private theorem w8334_0008_piece16 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 16=true := by decide +kernel
private theorem w8334_0008_piece17 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 17=true := by decide +kernel
private theorem w8334_0008 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 8=true :=
  (join_windows (step := 48) (j := 8) w8334_0008_piece16 w8334_0008_piece17)

private theorem w8334_0009_piece18 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 18=true := by decide +kernel
private theorem w8334_0009_piece19 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 19=true := by decide +kernel
private theorem w8334_0009 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 9=true :=
  (join_windows (step := 48) (j := 9) w8334_0009_piece18 w8334_0009_piece19)

private theorem w8334_0010_piece20 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 20=true := by decide +kernel
private theorem w8334_0010_piece21 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 48 21=true := by decide +kernel
private theorem w8334_0010 : Machine.window 9 2 Numbers.base8334 PriceData.ledger8334 96 10=true :=
  (join_windows (step := 48) (j := 10) w8334_0010_piece20 w8334_0010_piece21)

theorem batch8334_0000 : Machine.batch 9 2 Numbers.base8334 PriceData.ledger8334 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8334_0000) w8334_0001) w8334_0002) w8334_0003) w8334_0004) w8334_0005) w8334_0006) w8334_0007) w8334_0008) w8334_0009) w8334_0010)

private theorem w8346_0000_piece0 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 0=true := by decide +kernel
private theorem w8346_0000_piece1 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 1=true := by decide +kernel
private theorem w8346_0000 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 0=true :=
  (join_windows (step := 48) (j := 0) w8346_0000_piece0 w8346_0000_piece1)

private theorem w8346_0001_piece2 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 2=true := by decide +kernel
private theorem w8346_0001_piece3 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 3=true := by decide +kernel
private theorem w8346_0001 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 1=true :=
  (join_windows (step := 48) (j := 1) w8346_0001_piece2 w8346_0001_piece3)

private theorem w8346_0002_piece4 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 4=true := by decide +kernel
private theorem w8346_0002_piece5 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 5=true := by decide +kernel
private theorem w8346_0002 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 2=true :=
  (join_windows (step := 48) (j := 2) w8346_0002_piece4 w8346_0002_piece5)

private theorem w8346_0003_piece6 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 6=true := by decide +kernel
private theorem w8346_0003_piece7 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 7=true := by decide +kernel
private theorem w8346_0003 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 3=true :=
  (join_windows (step := 48) (j := 3) w8346_0003_piece6 w8346_0003_piece7)

private theorem w8346_0004_piece8 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 8=true := by decide +kernel
private theorem w8346_0004_piece9 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 9=true := by decide +kernel
private theorem w8346_0004 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 4=true :=
  (join_windows (step := 48) (j := 4) w8346_0004_piece8 w8346_0004_piece9)

private theorem w8346_0005_piece10 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 10=true := by decide +kernel
private theorem w8346_0005_piece11 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 11=true := by decide +kernel
private theorem w8346_0005 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 5=true :=
  (join_windows (step := 48) (j := 5) w8346_0005_piece10 w8346_0005_piece11)

private theorem w8346_0006_piece12 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 12=true := by decide +kernel
private theorem w8346_0006_piece13 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 13=true := by decide +kernel
private theorem w8346_0006 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 6=true :=
  (join_windows (step := 48) (j := 6) w8346_0006_piece12 w8346_0006_piece13)

private theorem w8346_0007_piece14 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 14=true := by decide +kernel
private theorem w8346_0007_piece15 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 15=true := by decide +kernel
private theorem w8346_0007 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 7=true :=
  (join_windows (step := 48) (j := 7) w8346_0007_piece14 w8346_0007_piece15)

private theorem w8346_0008_piece16 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 16=true := by decide +kernel
private theorem w8346_0008_piece17 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 17=true := by decide +kernel
private theorem w8346_0008 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 8=true :=
  (join_windows (step := 48) (j := 8) w8346_0008_piece16 w8346_0008_piece17)

private theorem w8346_0009_piece18 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 18=true := by decide +kernel
private theorem w8346_0009_piece19 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 19=true := by decide +kernel
private theorem w8346_0009 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 9=true :=
  (join_windows (step := 48) (j := 9) w8346_0009_piece18 w8346_0009_piece19)

private theorem w8346_0010_piece20 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 20=true := by decide +kernel
private theorem w8346_0010_piece21 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 21=true := by decide +kernel
private theorem w8346_0010 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 10=true :=
  (join_windows (step := 48) (j := 10) w8346_0010_piece20 w8346_0010_piece21)

private theorem w8346_0011_piece22 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 22=true := by decide +kernel
private theorem w8346_0011_piece23 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 48 23=true := by decide +kernel
private theorem w8346_0011 : Machine.window 9 2 Numbers.base8346 PriceData.ledger8346 96 11=true :=
  (join_windows (step := 48) (j := 11) w8346_0011_piece22 w8346_0011_piece23)

theorem batch8346_0000 : Machine.batch 9 2 Numbers.base8346 PriceData.ledger8346 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8346_0000) w8346_0001) w8346_0002) w8346_0003) w8346_0004) w8346_0005) w8346_0006) w8346_0007) w8346_0008) w8346_0009) w8346_0010) w8346_0011)

private theorem w8328_0000_piece0 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 0=true := by decide +kernel
private theorem w8328_0000_piece1 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 1=true := by decide +kernel
private theorem w8328_0000 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 0=true :=
  (join_windows (step := 48) (j := 0) w8328_0000_piece0 w8328_0000_piece1)

private theorem w8328_0001_piece2 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 2=true := by decide +kernel
private theorem w8328_0001_piece3 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 3=true := by decide +kernel
private theorem w8328_0001 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 1=true :=
  (join_windows (step := 48) (j := 1) w8328_0001_piece2 w8328_0001_piece3)

private theorem w8328_0002_piece4 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 4=true := by decide +kernel
private theorem w8328_0002_piece5 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 5=true := by decide +kernel
private theorem w8328_0002 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 2=true :=
  (join_windows (step := 48) (j := 2) w8328_0002_piece4 w8328_0002_piece5)

private theorem w8328_0003_piece6 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 6=true := by decide +kernel
private theorem w8328_0003_piece7 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 7=true := by decide +kernel
private theorem w8328_0003 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 3=true :=
  (join_windows (step := 48) (j := 3) w8328_0003_piece6 w8328_0003_piece7)

private theorem w8328_0004_piece8 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 8=true := by decide +kernel
private theorem w8328_0004_piece9 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 9=true := by decide +kernel
private theorem w8328_0004 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 4=true :=
  (join_windows (step := 48) (j := 4) w8328_0004_piece8 w8328_0004_piece9)

private theorem w8328_0005_piece10 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 10=true := by decide +kernel
private theorem w8328_0005_piece11 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 11=true := by decide +kernel
private theorem w8328_0005 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 5=true :=
  (join_windows (step := 48) (j := 5) w8328_0005_piece10 w8328_0005_piece11)

private theorem w8328_0006_piece12 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 12=true := by decide +kernel
private theorem w8328_0006_piece13 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 13=true := by decide +kernel
private theorem w8328_0006 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 6=true :=
  (join_windows (step := 48) (j := 6) w8328_0006_piece12 w8328_0006_piece13)

private theorem w8328_0007_piece14 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 14=true := by decide +kernel
private theorem w8328_0007_piece15 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 15=true := by decide +kernel
private theorem w8328_0007 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 7=true :=
  (join_windows (step := 48) (j := 7) w8328_0007_piece14 w8328_0007_piece15)

private theorem w8328_0008_piece16 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 16=true := by decide +kernel
private theorem w8328_0008_piece17 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 17=true := by decide +kernel
private theorem w8328_0008 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 8=true :=
  (join_windows (step := 48) (j := 8) w8328_0008_piece16 w8328_0008_piece17)

private theorem w8328_0009_piece18 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 18=true := by decide +kernel
private theorem w8328_0009_piece19 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 19=true := by decide +kernel
private theorem w8328_0009 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 9=true :=
  (join_windows (step := 48) (j := 9) w8328_0009_piece18 w8328_0009_piece19)

private theorem w8328_0010_piece20 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 20=true := by decide +kernel
private theorem w8328_0010_piece21 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 21=true := by decide +kernel
private theorem w8328_0010 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 10=true :=
  (join_windows (step := 48) (j := 10) w8328_0010_piece20 w8328_0010_piece21)

private theorem w8328_0011_piece22 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 22=true := by decide +kernel
private theorem w8328_0011_piece23 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 23=true := by decide +kernel
private theorem w8328_0011 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 11=true :=
  (join_windows (step := 48) (j := 11) w8328_0011_piece22 w8328_0011_piece23)

private theorem w8328_0012_piece24 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 24=true := by decide +kernel
private theorem w8328_0012_piece25 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 48 25=true := by decide +kernel
private theorem w8328_0012 : Machine.window 9 2 Numbers.base8328 PriceData.ledger8328 96 12=true :=
  (join_windows (step := 48) (j := 12) w8328_0012_piece24 w8328_0012_piece25)

theorem batch8328_0000 : Machine.batch 9 2 Numbers.base8328 PriceData.ledger8328 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8328_0000) w8328_0001) w8328_0002) w8328_0003) w8328_0004) w8328_0005) w8328_0006) w8328_0007) w8328_0008) w8328_0009) w8328_0010) w8328_0011) w8328_0012)

end Levine.BookPair.IntegerChecks
