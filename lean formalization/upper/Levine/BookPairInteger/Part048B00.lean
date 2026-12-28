import Levine.BookPairNumbers.Part048
import Levine.BookPairPriceData.Part048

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

private theorem w1354_0000_piece0 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 0=true := by decide +kernel
private theorem w1354_0000_piece1 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 1=true := by decide +kernel
private theorem w1354_0000 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 0=true :=
  (join_windows (step := 48) (j := 0) w1354_0000_piece0 w1354_0000_piece1)

private theorem w1354_0001_piece2 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 2=true := by decide +kernel
private theorem w1354_0001_piece3 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 3=true := by decide +kernel
private theorem w1354_0001 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 1=true :=
  (join_windows (step := 48) (j := 1) w1354_0001_piece2 w1354_0001_piece3)

private theorem w1354_0002_piece4 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 4=true := by decide +kernel
private theorem w1354_0002_piece5 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 5=true := by decide +kernel
private theorem w1354_0002 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 2=true :=
  (join_windows (step := 48) (j := 2) w1354_0002_piece4 w1354_0002_piece5)

private theorem w1354_0003_piece6 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 6=true := by decide +kernel
private theorem w1354_0003_piece7 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 7=true := by decide +kernel
private theorem w1354_0003 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 3=true :=
  (join_windows (step := 48) (j := 3) w1354_0003_piece6 w1354_0003_piece7)

private theorem w1354_0004_piece8 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 8=true := by decide +kernel
private theorem w1354_0004_piece9 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 9=true := by decide +kernel
private theorem w1354_0004 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 4=true :=
  (join_windows (step := 48) (j := 4) w1354_0004_piece8 w1354_0004_piece9)

private theorem w1354_0005_piece10 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 10=true := by decide +kernel
private theorem w1354_0005_piece11 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 11=true := by decide +kernel
private theorem w1354_0005 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 5=true :=
  (join_windows (step := 48) (j := 5) w1354_0005_piece10 w1354_0005_piece11)

private theorem w1354_0006_piece12 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 12=true := by decide +kernel
private theorem w1354_0006_piece13 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 13=true := by decide +kernel
private theorem w1354_0006 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 6=true :=
  (join_windows (step := 48) (j := 6) w1354_0006_piece12 w1354_0006_piece13)

private theorem w1354_0007_piece14 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 14=true := by decide +kernel
private theorem w1354_0007_piece15 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 48 15=true := by decide +kernel
private theorem w1354_0007 : Machine.window 8 0 Numbers.base1354 PriceData.ledger1354 96 7=true :=
  (join_windows (step := 48) (j := 7) w1354_0007_piece14 w1354_0007_piece15)

theorem batch1354_0000 : Machine.batch 8 0 Numbers.base1354 PriceData.ledger1354 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1354_0000) w1354_0001) w1354_0002) w1354_0003) w1354_0004) w1354_0005) w1354_0006) w1354_0007)

private theorem w1332_0000_piece0 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 0=true := by decide +kernel
private theorem w1332_0000_piece1 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 1=true := by decide +kernel
private theorem w1332_0000 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 0=true :=
  (join_windows (step := 48) (j := 0) w1332_0000_piece0 w1332_0000_piece1)

private theorem w1332_0001_piece2 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 2=true := by decide +kernel
private theorem w1332_0001_piece3 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 3=true := by decide +kernel
private theorem w1332_0001 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 1=true :=
  (join_windows (step := 48) (j := 1) w1332_0001_piece2 w1332_0001_piece3)

private theorem w1332_0002_piece4 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 4=true := by decide +kernel
private theorem w1332_0002_piece5 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 5=true := by decide +kernel
private theorem w1332_0002 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 2=true :=
  (join_windows (step := 48) (j := 2) w1332_0002_piece4 w1332_0002_piece5)

private theorem w1332_0003_piece6 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 6=true := by decide +kernel
private theorem w1332_0003_piece7 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 7=true := by decide +kernel
private theorem w1332_0003 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 3=true :=
  (join_windows (step := 48) (j := 3) w1332_0003_piece6 w1332_0003_piece7)

private theorem w1332_0004_piece8 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 8=true := by decide +kernel
private theorem w1332_0004_piece9 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 9=true := by decide +kernel
private theorem w1332_0004 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 4=true :=
  (join_windows (step := 48) (j := 4) w1332_0004_piece8 w1332_0004_piece9)

private theorem w1332_0005_piece10 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 10=true := by decide +kernel
private theorem w1332_0005_piece11 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 11=true := by decide +kernel
private theorem w1332_0005 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 5=true :=
  (join_windows (step := 48) (j := 5) w1332_0005_piece10 w1332_0005_piece11)

private theorem w1332_0006_piece12 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 12=true := by decide +kernel
private theorem w1332_0006_piece13 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 13=true := by decide +kernel
private theorem w1332_0006 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 6=true :=
  (join_windows (step := 48) (j := 6) w1332_0006_piece12 w1332_0006_piece13)

private theorem w1332_0007_piece14 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 14=true := by decide +kernel
private theorem w1332_0007_piece15 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 48 15=true := by decide +kernel
private theorem w1332_0007 : Machine.window 8 0 Numbers.base1332 PriceData.ledger1332 96 7=true :=
  (join_windows (step := 48) (j := 7) w1332_0007_piece14 w1332_0007_piece15)

theorem batch1332_0000 : Machine.batch 8 0 Numbers.base1332 PriceData.ledger1332 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1332_0000) w1332_0001) w1332_0002) w1332_0003) w1332_0004) w1332_0005) w1332_0006) w1332_0007)

private theorem w1356_0000_piece0 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 0=true := by decide +kernel
private theorem w1356_0000_piece1 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 1=true := by decide +kernel
private theorem w1356_0000 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 0=true :=
  (join_windows (step := 48) (j := 0) w1356_0000_piece0 w1356_0000_piece1)

private theorem w1356_0001_piece2 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 2=true := by decide +kernel
private theorem w1356_0001_piece3 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 3=true := by decide +kernel
private theorem w1356_0001 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 1=true :=
  (join_windows (step := 48) (j := 1) w1356_0001_piece2 w1356_0001_piece3)

private theorem w1356_0002_piece4 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 4=true := by decide +kernel
private theorem w1356_0002_piece5 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 5=true := by decide +kernel
private theorem w1356_0002 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 2=true :=
  (join_windows (step := 48) (j := 2) w1356_0002_piece4 w1356_0002_piece5)

private theorem w1356_0003_piece6 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 6=true := by decide +kernel
private theorem w1356_0003_piece7 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 7=true := by decide +kernel
private theorem w1356_0003 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 3=true :=
  (join_windows (step := 48) (j := 3) w1356_0003_piece6 w1356_0003_piece7)

private theorem w1356_0004_piece8 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 8=true := by decide +kernel
private theorem w1356_0004_piece9 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 9=true := by decide +kernel
private theorem w1356_0004 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 4=true :=
  (join_windows (step := 48) (j := 4) w1356_0004_piece8 w1356_0004_piece9)

private theorem w1356_0005_piece10 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 10=true := by decide +kernel
private theorem w1356_0005_piece11 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 11=true := by decide +kernel
private theorem w1356_0005 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 5=true :=
  (join_windows (step := 48) (j := 5) w1356_0005_piece10 w1356_0005_piece11)

private theorem w1356_0006_piece12 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 12=true := by decide +kernel
private theorem w1356_0006_piece13 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 13=true := by decide +kernel
private theorem w1356_0006 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 6=true :=
  (join_windows (step := 48) (j := 6) w1356_0006_piece12 w1356_0006_piece13)

private theorem w1356_0007_piece14 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 14=true := by decide +kernel
private theorem w1356_0007_piece15 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 48 15=true := by decide +kernel
private theorem w1356_0007 : Machine.window 8 0 Numbers.base1356 PriceData.ledger1356 96 7=true :=
  (join_windows (step := 48) (j := 7) w1356_0007_piece14 w1356_0007_piece15)

theorem batch1356_0000 : Machine.batch 8 0 Numbers.base1356 PriceData.ledger1356 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1356_0000) w1356_0001) w1356_0002) w1356_0003) w1356_0004) w1356_0005) w1356_0006) w1356_0007)

private theorem w1327_0000_piece0 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 0=true := by decide +kernel
private theorem w1327_0000_piece1 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 1=true := by decide +kernel
private theorem w1327_0000 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 0=true :=
  (join_windows (step := 48) (j := 0) w1327_0000_piece0 w1327_0000_piece1)

private theorem w1327_0001_piece2 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 2=true := by decide +kernel
private theorem w1327_0001_piece3 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 3=true := by decide +kernel
private theorem w1327_0001 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 1=true :=
  (join_windows (step := 48) (j := 1) w1327_0001_piece2 w1327_0001_piece3)

private theorem w1327_0002_piece4 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 4=true := by decide +kernel
private theorem w1327_0002_piece5 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 5=true := by decide +kernel
private theorem w1327_0002 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 2=true :=
  (join_windows (step := 48) (j := 2) w1327_0002_piece4 w1327_0002_piece5)

private theorem w1327_0003_piece6 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 6=true := by decide +kernel
private theorem w1327_0003_piece7 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 7=true := by decide +kernel
private theorem w1327_0003 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 3=true :=
  (join_windows (step := 48) (j := 3) w1327_0003_piece6 w1327_0003_piece7)

private theorem w1327_0004_piece8 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 8=true := by decide +kernel
private theorem w1327_0004_piece9 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 9=true := by decide +kernel
private theorem w1327_0004 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 4=true :=
  (join_windows (step := 48) (j := 4) w1327_0004_piece8 w1327_0004_piece9)

private theorem w1327_0005_piece10 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 10=true := by decide +kernel
private theorem w1327_0005_piece11 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 11=true := by decide +kernel
private theorem w1327_0005 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 5=true :=
  (join_windows (step := 48) (j := 5) w1327_0005_piece10 w1327_0005_piece11)

private theorem w1327_0006_piece12 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 12=true := by decide +kernel
private theorem w1327_0006_piece13 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 13=true := by decide +kernel
private theorem w1327_0006 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 6=true :=
  (join_windows (step := 48) (j := 6) w1327_0006_piece12 w1327_0006_piece13)

private theorem w1327_0007_piece14 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 14=true := by decide +kernel
private theorem w1327_0007_piece15 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 15=true := by decide +kernel
private theorem w1327_0007 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 7=true :=
  (join_windows (step := 48) (j := 7) w1327_0007_piece14 w1327_0007_piece15)

private theorem w1327_0008_piece16 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 16=true := by decide +kernel
private theorem w1327_0008_piece17 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 48 17=true := by decide +kernel
private theorem w1327_0008 : Machine.window 9 0 Numbers.base1327 PriceData.ledger1327 96 8=true :=
  (join_windows (step := 48) (j := 8) w1327_0008_piece16 w1327_0008_piece17)

theorem batch1327_0000 : Machine.batch 9 0 Numbers.base1327 PriceData.ledger1327 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1327_0000) w1327_0001) w1327_0002) w1327_0003) w1327_0004) w1327_0005) w1327_0006) w1327_0007) w1327_0008)

private theorem w1349_0000_piece0 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 0=true := by decide +kernel
private theorem w1349_0000_piece1 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 1=true := by decide +kernel
private theorem w1349_0000 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 0=true :=
  (join_windows (step := 48) (j := 0) w1349_0000_piece0 w1349_0000_piece1)

private theorem w1349_0001_piece2 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 2=true := by decide +kernel
private theorem w1349_0001_piece3 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 3=true := by decide +kernel
private theorem w1349_0001 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 1=true :=
  (join_windows (step := 48) (j := 1) w1349_0001_piece2 w1349_0001_piece3)

private theorem w1349_0002_piece4 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 4=true := by decide +kernel
private theorem w1349_0002_piece5 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 5=true := by decide +kernel
private theorem w1349_0002 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 2=true :=
  (join_windows (step := 48) (j := 2) w1349_0002_piece4 w1349_0002_piece5)

private theorem w1349_0003_piece6 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 6=true := by decide +kernel
private theorem w1349_0003_piece7 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 7=true := by decide +kernel
private theorem w1349_0003 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 3=true :=
  (join_windows (step := 48) (j := 3) w1349_0003_piece6 w1349_0003_piece7)

private theorem w1349_0004_piece8 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 8=true := by decide +kernel
private theorem w1349_0004_piece9 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 9=true := by decide +kernel
private theorem w1349_0004 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 4=true :=
  (join_windows (step := 48) (j := 4) w1349_0004_piece8 w1349_0004_piece9)

private theorem w1349_0005_piece10 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 10=true := by decide +kernel
private theorem w1349_0005_piece11 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 11=true := by decide +kernel
private theorem w1349_0005 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 5=true :=
  (join_windows (step := 48) (j := 5) w1349_0005_piece10 w1349_0005_piece11)

private theorem w1349_0006_piece12 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 12=true := by decide +kernel
private theorem w1349_0006_piece13 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 13=true := by decide +kernel
private theorem w1349_0006 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 6=true :=
  (join_windows (step := 48) (j := 6) w1349_0006_piece12 w1349_0006_piece13)

private theorem w1349_0007_piece14 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 14=true := by decide +kernel
private theorem w1349_0007_piece15 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 15=true := by decide +kernel
private theorem w1349_0007 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 7=true :=
  (join_windows (step := 48) (j := 7) w1349_0007_piece14 w1349_0007_piece15)

private theorem w1349_0008_piece16 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 16=true := by decide +kernel
private theorem w1349_0008_piece17 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 48 17=true := by decide +kernel
private theorem w1349_0008 : Machine.window 9 0 Numbers.base1349 PriceData.ledger1349 96 8=true :=
  (join_windows (step := 48) (j := 8) w1349_0008_piece16 w1349_0008_piece17)

theorem batch1349_0000 : Machine.batch 9 0 Numbers.base1349 PriceData.ledger1349 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1349_0000) w1349_0001) w1349_0002) w1349_0003) w1349_0004) w1349_0005) w1349_0006) w1349_0007) w1349_0008)

private theorem w1331_0000_piece0 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 0=true := by decide +kernel
private theorem w1331_0000_piece1 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 1=true := by decide +kernel
private theorem w1331_0000 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 0=true :=
  (join_windows (step := 48) (j := 0) w1331_0000_piece0 w1331_0000_piece1)

private theorem w1331_0001_piece2 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 2=true := by decide +kernel
private theorem w1331_0001_piece3 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 3=true := by decide +kernel
private theorem w1331_0001 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 1=true :=
  (join_windows (step := 48) (j := 1) w1331_0001_piece2 w1331_0001_piece3)

private theorem w1331_0002_piece4 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 4=true := by decide +kernel
private theorem w1331_0002_piece5 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 5=true := by decide +kernel
private theorem w1331_0002 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 2=true :=
  (join_windows (step := 48) (j := 2) w1331_0002_piece4 w1331_0002_piece5)

private theorem w1331_0003_piece6 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 6=true := by decide +kernel
private theorem w1331_0003_piece7 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 7=true := by decide +kernel
private theorem w1331_0003 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 3=true :=
  (join_windows (step := 48) (j := 3) w1331_0003_piece6 w1331_0003_piece7)

private theorem w1331_0004_piece8 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 8=true := by decide +kernel
private theorem w1331_0004_piece9 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 9=true := by decide +kernel
private theorem w1331_0004 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 4=true :=
  (join_windows (step := 48) (j := 4) w1331_0004_piece8 w1331_0004_piece9)

private theorem w1331_0005_piece10 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 10=true := by decide +kernel
private theorem w1331_0005_piece11 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 11=true := by decide +kernel
private theorem w1331_0005 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 5=true :=
  (join_windows (step := 48) (j := 5) w1331_0005_piece10 w1331_0005_piece11)

private theorem w1331_0006_piece12 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 12=true := by decide +kernel
private theorem w1331_0006_piece13 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 13=true := by decide +kernel
private theorem w1331_0006 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 6=true :=
  (join_windows (step := 48) (j := 6) w1331_0006_piece12 w1331_0006_piece13)

private theorem w1331_0007_piece14 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 14=true := by decide +kernel
private theorem w1331_0007_piece15 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 15=true := by decide +kernel
private theorem w1331_0007 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 7=true :=
  (join_windows (step := 48) (j := 7) w1331_0007_piece14 w1331_0007_piece15)

private theorem w1331_0008_piece16 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 16=true := by decide +kernel
private theorem w1331_0008_piece17 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 17=true := by decide +kernel
private theorem w1331_0008 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 8=true :=
  (join_windows (step := 48) (j := 8) w1331_0008_piece16 w1331_0008_piece17)

private theorem w1331_0009_piece18 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 18=true := by decide +kernel
private theorem w1331_0009_piece19 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 48 19=true := by decide +kernel
private theorem w1331_0009 : Machine.window 9 0 Numbers.base1331 PriceData.ledger1331 96 9=true :=
  (join_windows (step := 48) (j := 9) w1331_0009_piece18 w1331_0009_piece19)

theorem batch1331_0000 : Machine.batch 9 0 Numbers.base1331 PriceData.ledger1331 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1331_0000) w1331_0001) w1331_0002) w1331_0003) w1331_0004) w1331_0005) w1331_0006) w1331_0007) w1331_0008) w1331_0009)

private theorem w1353_0000_piece0 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 0=true := by decide +kernel
private theorem w1353_0000_piece1 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 1=true := by decide +kernel
private theorem w1353_0000 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 0=true :=
  (join_windows (step := 48) (j := 0) w1353_0000_piece0 w1353_0000_piece1)

private theorem w1353_0001_piece2 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 2=true := by decide +kernel
private theorem w1353_0001_piece3 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 3=true := by decide +kernel
private theorem w1353_0001 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 1=true :=
  (join_windows (step := 48) (j := 1) w1353_0001_piece2 w1353_0001_piece3)

private theorem w1353_0002_piece4 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 4=true := by decide +kernel
private theorem w1353_0002_piece5 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 5=true := by decide +kernel
private theorem w1353_0002 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 2=true :=
  (join_windows (step := 48) (j := 2) w1353_0002_piece4 w1353_0002_piece5)

private theorem w1353_0003_piece6 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 6=true := by decide +kernel
private theorem w1353_0003_piece7 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 7=true := by decide +kernel
private theorem w1353_0003 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 3=true :=
  (join_windows (step := 48) (j := 3) w1353_0003_piece6 w1353_0003_piece7)

private theorem w1353_0004_piece8 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 8=true := by decide +kernel
private theorem w1353_0004_piece9 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 9=true := by decide +kernel
private theorem w1353_0004 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 4=true :=
  (join_windows (step := 48) (j := 4) w1353_0004_piece8 w1353_0004_piece9)

private theorem w1353_0005_piece10 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 10=true := by decide +kernel
private theorem w1353_0005_piece11 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 11=true := by decide +kernel
private theorem w1353_0005 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 5=true :=
  (join_windows (step := 48) (j := 5) w1353_0005_piece10 w1353_0005_piece11)

private theorem w1353_0006_piece12 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 12=true := by decide +kernel
private theorem w1353_0006_piece13 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 13=true := by decide +kernel
private theorem w1353_0006 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 6=true :=
  (join_windows (step := 48) (j := 6) w1353_0006_piece12 w1353_0006_piece13)

private theorem w1353_0007_piece14 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 14=true := by decide +kernel
private theorem w1353_0007_piece15 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 15=true := by decide +kernel
private theorem w1353_0007 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 7=true :=
  (join_windows (step := 48) (j := 7) w1353_0007_piece14 w1353_0007_piece15)

private theorem w1353_0008_piece16 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 16=true := by decide +kernel
private theorem w1353_0008_piece17 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 17=true := by decide +kernel
private theorem w1353_0008 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 8=true :=
  (join_windows (step := 48) (j := 8) w1353_0008_piece16 w1353_0008_piece17)

private theorem w1353_0009_piece18 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 18=true := by decide +kernel
private theorem w1353_0009_piece19 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 48 19=true := by decide +kernel
private theorem w1353_0009 : Machine.window 9 0 Numbers.base1353 PriceData.ledger1353 96 9=true :=
  (join_windows (step := 48) (j := 9) w1353_0009_piece18 w1353_0009_piece19)

theorem batch1353_0000 : Machine.batch 9 0 Numbers.base1353 PriceData.ledger1353 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1353_0000) w1353_0001) w1353_0002) w1353_0003) w1353_0004) w1353_0005) w1353_0006) w1353_0007) w1353_0008) w1353_0009)

private theorem w1318_0000_piece0 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 0=true := by decide +kernel
private theorem w1318_0000_piece1 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 1=true := by decide +kernel
private theorem w1318_0000 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 0=true :=
  (join_windows (step := 48) (j := 0) w1318_0000_piece0 w1318_0000_piece1)

private theorem w1318_0001_piece2 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 2=true := by decide +kernel
private theorem w1318_0001_piece3 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 3=true := by decide +kernel
private theorem w1318_0001 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 1=true :=
  (join_windows (step := 48) (j := 1) w1318_0001_piece2 w1318_0001_piece3)

private theorem w1318_0002_piece4 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 4=true := by decide +kernel
private theorem w1318_0002_piece5 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 5=true := by decide +kernel
private theorem w1318_0002 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 2=true :=
  (join_windows (step := 48) (j := 2) w1318_0002_piece4 w1318_0002_piece5)

private theorem w1318_0003_piece6 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 6=true := by decide +kernel
private theorem w1318_0003_piece7 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 7=true := by decide +kernel
private theorem w1318_0003 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 3=true :=
  (join_windows (step := 48) (j := 3) w1318_0003_piece6 w1318_0003_piece7)

private theorem w1318_0004_piece8 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 8=true := by decide +kernel
private theorem w1318_0004_piece9 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 9=true := by decide +kernel
private theorem w1318_0004 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 4=true :=
  (join_windows (step := 48) (j := 4) w1318_0004_piece8 w1318_0004_piece9)

private theorem w1318_0005_piece10 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 10=true := by decide +kernel
private theorem w1318_0005_piece11 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 11=true := by decide +kernel
private theorem w1318_0005 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 5=true :=
  (join_windows (step := 48) (j := 5) w1318_0005_piece10 w1318_0005_piece11)

private theorem w1318_0006_piece12 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 12=true := by decide +kernel
private theorem w1318_0006_piece13 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 13=true := by decide +kernel
private theorem w1318_0006 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 6=true :=
  (join_windows (step := 48) (j := 6) w1318_0006_piece12 w1318_0006_piece13)

private theorem w1318_0007_piece14 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 14=true := by decide +kernel
private theorem w1318_0007_piece15 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 15=true := by decide +kernel
private theorem w1318_0007 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 7=true :=
  (join_windows (step := 48) (j := 7) w1318_0007_piece14 w1318_0007_piece15)

private theorem w1318_0008_piece16 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 16=true := by decide +kernel
private theorem w1318_0008_piece17 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 17=true := by decide +kernel
private theorem w1318_0008 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 8=true :=
  (join_windows (step := 48) (j := 8) w1318_0008_piece16 w1318_0008_piece17)

private theorem w1318_0009_piece18 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 18=true := by decide +kernel
private theorem w1318_0009_piece19 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 48 19=true := by decide +kernel
private theorem w1318_0009 : Machine.window 9 0 Numbers.base1318 PriceData.ledger1318 96 9=true :=
  (join_windows (step := 48) (j := 9) w1318_0009_piece18 w1318_0009_piece19)

theorem batch1318_0000 : Machine.batch 9 0 Numbers.base1318 PriceData.ledger1318 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1318_0000) w1318_0001) w1318_0002) w1318_0003) w1318_0004) w1318_0005) w1318_0006) w1318_0007) w1318_0008) w1318_0009)

end Levine.BookPair.IntegerChecks
