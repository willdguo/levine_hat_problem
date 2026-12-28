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

private theorem w8337_0000_piece0 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 0=true := by decide +kernel
private theorem w8337_0000_piece1 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 1=true := by decide +kernel
private theorem w8337_0000 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 0=true :=
  (join_windows (step := 48) (j := 0) w8337_0000_piece0 w8337_0000_piece1)

private theorem w8337_0001_piece2 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 2=true := by decide +kernel
private theorem w8337_0001_piece3 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 3=true := by decide +kernel
private theorem w8337_0001 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 1=true :=
  (join_windows (step := 48) (j := 1) w8337_0001_piece2 w8337_0001_piece3)

private theorem w8337_0002_piece4 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 4=true := by decide +kernel
private theorem w8337_0002_piece5 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 5=true := by decide +kernel
private theorem w8337_0002 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 2=true :=
  (join_windows (step := 48) (j := 2) w8337_0002_piece4 w8337_0002_piece5)

private theorem w8337_0003_piece6 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 6=true := by decide +kernel
private theorem w8337_0003_piece7 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 7=true := by decide +kernel
private theorem w8337_0003 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 3=true :=
  (join_windows (step := 48) (j := 3) w8337_0003_piece6 w8337_0003_piece7)

private theorem w8337_0004_piece8 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 8=true := by decide +kernel
private theorem w8337_0004_piece9 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 9=true := by decide +kernel
private theorem w8337_0004 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 4=true :=
  (join_windows (step := 48) (j := 4) w8337_0004_piece8 w8337_0004_piece9)

private theorem w8337_0005_piece10 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 10=true := by decide +kernel
private theorem w8337_0005_piece11 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 11=true := by decide +kernel
private theorem w8337_0005 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 5=true :=
  (join_windows (step := 48) (j := 5) w8337_0005_piece10 w8337_0005_piece11)

private theorem w8337_0006_piece12 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 12=true := by decide +kernel
private theorem w8337_0006_piece13 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 13=true := by decide +kernel
private theorem w8337_0006 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 6=true :=
  (join_windows (step := 48) (j := 6) w8337_0006_piece12 w8337_0006_piece13)

private theorem w8337_0007_piece14 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 14=true := by decide +kernel
private theorem w8337_0007_piece15 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 48 15=true := by decide +kernel
private theorem w8337_0007 : Machine.window 9 2 Numbers.base8337 PriceData.ledger8337 96 7=true :=
  (join_windows (step := 48) (j := 7) w8337_0007_piece14 w8337_0007_piece15)

theorem batch8337_0000 : Machine.batch 9 2 Numbers.base8337 PriceData.ledger8337 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8337_0000) w8337_0001) w8337_0002) w8337_0003) w8337_0004) w8337_0005) w8337_0006) w8337_0007)

private theorem w8340_0000_piece0 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 0=true := by decide +kernel
private theorem w8340_0000_piece1 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 1=true := by decide +kernel
private theorem w8340_0000 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 0=true :=
  (join_windows (step := 48) (j := 0) w8340_0000_piece0 w8340_0000_piece1)

private theorem w8340_0001_piece2 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 2=true := by decide +kernel
private theorem w8340_0001_piece3 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 3=true := by decide +kernel
private theorem w8340_0001 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 1=true :=
  (join_windows (step := 48) (j := 1) w8340_0001_piece2 w8340_0001_piece3)

private theorem w8340_0002_piece4 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 4=true := by decide +kernel
private theorem w8340_0002_piece5 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 5=true := by decide +kernel
private theorem w8340_0002 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 2=true :=
  (join_windows (step := 48) (j := 2) w8340_0002_piece4 w8340_0002_piece5)

private theorem w8340_0003_piece6 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 6=true := by decide +kernel
private theorem w8340_0003_piece7 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 7=true := by decide +kernel
private theorem w8340_0003 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 3=true :=
  (join_windows (step := 48) (j := 3) w8340_0003_piece6 w8340_0003_piece7)

private theorem w8340_0004_piece8 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 8=true := by decide +kernel
private theorem w8340_0004_piece9 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 9=true := by decide +kernel
private theorem w8340_0004 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 4=true :=
  (join_windows (step := 48) (j := 4) w8340_0004_piece8 w8340_0004_piece9)

private theorem w8340_0005_piece10 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 10=true := by decide +kernel
private theorem w8340_0005_piece11 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 11=true := by decide +kernel
private theorem w8340_0005 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 5=true :=
  (join_windows (step := 48) (j := 5) w8340_0005_piece10 w8340_0005_piece11)

private theorem w8340_0006_piece12 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 12=true := by decide +kernel
private theorem w8340_0006_piece13 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 13=true := by decide +kernel
private theorem w8340_0006 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 6=true :=
  (join_windows (step := 48) (j := 6) w8340_0006_piece12 w8340_0006_piece13)

private theorem w8340_0007_piece14 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 14=true := by decide +kernel
private theorem w8340_0007_piece15 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 48 15=true := by decide +kernel
private theorem w8340_0007 : Machine.window 9 2 Numbers.base8340 PriceData.ledger8340 96 7=true :=
  (join_windows (step := 48) (j := 7) w8340_0007_piece14 w8340_0007_piece15)

theorem batch8340_0000 : Machine.batch 9 2 Numbers.base8340 PriceData.ledger8340 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8340_0000) w8340_0001) w8340_0002) w8340_0003) w8340_0004) w8340_0005) w8340_0006) w8340_0007)

private theorem w8319_0000_piece0 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 0=true := by decide +kernel
private theorem w8319_0000_piece1 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 1=true := by decide +kernel
private theorem w8319_0000 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 0=true :=
  (join_windows (step := 48) (j := 0) w8319_0000_piece0 w8319_0000_piece1)

private theorem w8319_0001_piece2 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 2=true := by decide +kernel
private theorem w8319_0001_piece3 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 3=true := by decide +kernel
private theorem w8319_0001 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 1=true :=
  (join_windows (step := 48) (j := 1) w8319_0001_piece2 w8319_0001_piece3)

private theorem w8319_0002_piece4 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 4=true := by decide +kernel
private theorem w8319_0002_piece5 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 5=true := by decide +kernel
private theorem w8319_0002 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 2=true :=
  (join_windows (step := 48) (j := 2) w8319_0002_piece4 w8319_0002_piece5)

private theorem w8319_0003_piece6 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 6=true := by decide +kernel
private theorem w8319_0003_piece7 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 7=true := by decide +kernel
private theorem w8319_0003 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 3=true :=
  (join_windows (step := 48) (j := 3) w8319_0003_piece6 w8319_0003_piece7)

private theorem w8319_0004_piece8 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 8=true := by decide +kernel
private theorem w8319_0004_piece9 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 9=true := by decide +kernel
private theorem w8319_0004 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 4=true :=
  (join_windows (step := 48) (j := 4) w8319_0004_piece8 w8319_0004_piece9)

private theorem w8319_0005_piece10 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 10=true := by decide +kernel
private theorem w8319_0005_piece11 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 11=true := by decide +kernel
private theorem w8319_0005 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 5=true :=
  (join_windows (step := 48) (j := 5) w8319_0005_piece10 w8319_0005_piece11)

private theorem w8319_0006_piece12 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 12=true := by decide +kernel
private theorem w8319_0006_piece13 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 13=true := by decide +kernel
private theorem w8319_0006 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 6=true :=
  (join_windows (step := 48) (j := 6) w8319_0006_piece12 w8319_0006_piece13)

private theorem w8319_0007_piece14 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 14=true := by decide +kernel
private theorem w8319_0007_piece15 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 48 15=true := by decide +kernel
private theorem w8319_0007 : Machine.window 9 2 Numbers.base8319 PriceData.ledger8319 96 7=true :=
  (join_windows (step := 48) (j := 7) w8319_0007_piece14 w8319_0007_piece15)

theorem batch8319_0000 : Machine.batch 9 2 Numbers.base8319 PriceData.ledger8319 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8319_0000) w8319_0001) w8319_0002) w8319_0003) w8319_0004) w8319_0005) w8319_0006) w8319_0007)

private theorem w8326_0000_piece0 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 0=true := by decide +kernel
private theorem w8326_0000_piece1 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 1=true := by decide +kernel
private theorem w8326_0000 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 0=true :=
  (join_windows (step := 48) (j := 0) w8326_0000_piece0 w8326_0000_piece1)

private theorem w8326_0001_piece2 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 2=true := by decide +kernel
private theorem w8326_0001_piece3 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 3=true := by decide +kernel
private theorem w8326_0001 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 1=true :=
  (join_windows (step := 48) (j := 1) w8326_0001_piece2 w8326_0001_piece3)

private theorem w8326_0002_piece4 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 4=true := by decide +kernel
private theorem w8326_0002_piece5 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 5=true := by decide +kernel
private theorem w8326_0002 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 2=true :=
  (join_windows (step := 48) (j := 2) w8326_0002_piece4 w8326_0002_piece5)

private theorem w8326_0003_piece6 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 6=true := by decide +kernel
private theorem w8326_0003_piece7 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 7=true := by decide +kernel
private theorem w8326_0003 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 3=true :=
  (join_windows (step := 48) (j := 3) w8326_0003_piece6 w8326_0003_piece7)

private theorem w8326_0004_piece8 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 8=true := by decide +kernel
private theorem w8326_0004_piece9 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 9=true := by decide +kernel
private theorem w8326_0004 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 4=true :=
  (join_windows (step := 48) (j := 4) w8326_0004_piece8 w8326_0004_piece9)

private theorem w8326_0005_piece10 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 10=true := by decide +kernel
private theorem w8326_0005_piece11 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 11=true := by decide +kernel
private theorem w8326_0005 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 5=true :=
  (join_windows (step := 48) (j := 5) w8326_0005_piece10 w8326_0005_piece11)

private theorem w8326_0006_piece12 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 12=true := by decide +kernel
private theorem w8326_0006_piece13 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 13=true := by decide +kernel
private theorem w8326_0006 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 6=true :=
  (join_windows (step := 48) (j := 6) w8326_0006_piece12 w8326_0006_piece13)

private theorem w8326_0007_piece14 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 14=true := by decide +kernel
private theorem w8326_0007_piece15 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 48 15=true := by decide +kernel
private theorem w8326_0007 : Machine.window 9 2 Numbers.base8326 PriceData.ledger8326 96 7=true :=
  (join_windows (step := 48) (j := 7) w8326_0007_piece14 w8326_0007_piece15)

theorem batch8326_0000 : Machine.batch 9 2 Numbers.base8326 PriceData.ledger8326 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8326_0000) w8326_0001) w8326_0002) w8326_0003) w8326_0004) w8326_0005) w8326_0006) w8326_0007)

private theorem w8349_0000_piece0 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 0=true := by decide +kernel
private theorem w8349_0000_piece1 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 1=true := by decide +kernel
private theorem w8349_0000 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 0=true :=
  (join_windows (step := 48) (j := 0) w8349_0000_piece0 w8349_0000_piece1)

private theorem w8349_0001_piece2 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 2=true := by decide +kernel
private theorem w8349_0001_piece3 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 3=true := by decide +kernel
private theorem w8349_0001 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 1=true :=
  (join_windows (step := 48) (j := 1) w8349_0001_piece2 w8349_0001_piece3)

private theorem w8349_0002_piece4 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 4=true := by decide +kernel
private theorem w8349_0002_piece5 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 5=true := by decide +kernel
private theorem w8349_0002 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 2=true :=
  (join_windows (step := 48) (j := 2) w8349_0002_piece4 w8349_0002_piece5)

private theorem w8349_0003_piece6 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 6=true := by decide +kernel
private theorem w8349_0003_piece7 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 7=true := by decide +kernel
private theorem w8349_0003 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 3=true :=
  (join_windows (step := 48) (j := 3) w8349_0003_piece6 w8349_0003_piece7)

private theorem w8349_0004_piece8 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 8=true := by decide +kernel
private theorem w8349_0004_piece9 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 9=true := by decide +kernel
private theorem w8349_0004 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 4=true :=
  (join_windows (step := 48) (j := 4) w8349_0004_piece8 w8349_0004_piece9)

private theorem w8349_0005_piece10 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 10=true := by decide +kernel
private theorem w8349_0005_piece11 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 11=true := by decide +kernel
private theorem w8349_0005 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 5=true :=
  (join_windows (step := 48) (j := 5) w8349_0005_piece10 w8349_0005_piece11)

private theorem w8349_0006_piece12 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 12=true := by decide +kernel
private theorem w8349_0006_piece13 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 13=true := by decide +kernel
private theorem w8349_0006 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 6=true :=
  (join_windows (step := 48) (j := 6) w8349_0006_piece12 w8349_0006_piece13)

private theorem w8349_0007_piece14 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 14=true := by decide +kernel
private theorem w8349_0007_piece15 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 48 15=true := by decide +kernel
private theorem w8349_0007 : Machine.window 9 2 Numbers.base8349 PriceData.ledger8349 96 7=true :=
  (join_windows (step := 48) (j := 7) w8349_0007_piece14 w8349_0007_piece15)

theorem batch8349_0000 : Machine.batch 9 2 Numbers.base8349 PriceData.ledger8349 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8349_0000) w8349_0001) w8349_0002) w8349_0003) w8349_0004) w8349_0005) w8349_0006) w8349_0007)

private theorem w8322_0000_piece0 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 0=true := by decide +kernel
private theorem w8322_0000_piece1 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 1=true := by decide +kernel
private theorem w8322_0000 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 0=true :=
  (join_windows (step := 48) (j := 0) w8322_0000_piece0 w8322_0000_piece1)

private theorem w8322_0001_piece2 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 2=true := by decide +kernel
private theorem w8322_0001_piece3 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 3=true := by decide +kernel
private theorem w8322_0001 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 1=true :=
  (join_windows (step := 48) (j := 1) w8322_0001_piece2 w8322_0001_piece3)

private theorem w8322_0002_piece4 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 4=true := by decide +kernel
private theorem w8322_0002_piece5 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 5=true := by decide +kernel
private theorem w8322_0002 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 2=true :=
  (join_windows (step := 48) (j := 2) w8322_0002_piece4 w8322_0002_piece5)

private theorem w8322_0003_piece6 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 6=true := by decide +kernel
private theorem w8322_0003_piece7 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 7=true := by decide +kernel
private theorem w8322_0003 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 3=true :=
  (join_windows (step := 48) (j := 3) w8322_0003_piece6 w8322_0003_piece7)

private theorem w8322_0004_piece8 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 8=true := by decide +kernel
private theorem w8322_0004_piece9 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 9=true := by decide +kernel
private theorem w8322_0004 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 4=true :=
  (join_windows (step := 48) (j := 4) w8322_0004_piece8 w8322_0004_piece9)

private theorem w8322_0005_piece10 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 10=true := by decide +kernel
private theorem w8322_0005_piece11 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 11=true := by decide +kernel
private theorem w8322_0005 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 5=true :=
  (join_windows (step := 48) (j := 5) w8322_0005_piece10 w8322_0005_piece11)

private theorem w8322_0006_piece12 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 12=true := by decide +kernel
private theorem w8322_0006_piece13 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 13=true := by decide +kernel
private theorem w8322_0006 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 6=true :=
  (join_windows (step := 48) (j := 6) w8322_0006_piece12 w8322_0006_piece13)

private theorem w8322_0007_piece14 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 14=true := by decide +kernel
private theorem w8322_0007_piece15 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 15=true := by decide +kernel
private theorem w8322_0007 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 7=true :=
  (join_windows (step := 48) (j := 7) w8322_0007_piece14 w8322_0007_piece15)

private theorem w8322_0008_piece16 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 16=true := by decide +kernel
private theorem w8322_0008_piece17 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 48 17=true := by decide +kernel
private theorem w8322_0008 : Machine.window 9 2 Numbers.base8322 PriceData.ledger8322 96 8=true :=
  (join_windows (step := 48) (j := 8) w8322_0008_piece16 w8322_0008_piece17)

theorem batch8322_0000 : Machine.batch 9 2 Numbers.base8322 PriceData.ledger8322 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8322_0000) w8322_0001) w8322_0002) w8322_0003) w8322_0004) w8322_0005) w8322_0006) w8322_0007) w8322_0008)

private theorem w8327_0000_piece0 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 0=true := by decide +kernel
private theorem w8327_0000_piece1 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 1=true := by decide +kernel
private theorem w8327_0000 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 0=true :=
  (join_windows (step := 48) (j := 0) w8327_0000_piece0 w8327_0000_piece1)

private theorem w8327_0001_piece2 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 2=true := by decide +kernel
private theorem w8327_0001_piece3 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 3=true := by decide +kernel
private theorem w8327_0001 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 1=true :=
  (join_windows (step := 48) (j := 1) w8327_0001_piece2 w8327_0001_piece3)

private theorem w8327_0002_piece4 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 4=true := by decide +kernel
private theorem w8327_0002_piece5 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 5=true := by decide +kernel
private theorem w8327_0002 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 2=true :=
  (join_windows (step := 48) (j := 2) w8327_0002_piece4 w8327_0002_piece5)

private theorem w8327_0003_piece6 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 6=true := by decide +kernel
private theorem w8327_0003_piece7 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 7=true := by decide +kernel
private theorem w8327_0003 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 3=true :=
  (join_windows (step := 48) (j := 3) w8327_0003_piece6 w8327_0003_piece7)

private theorem w8327_0004_piece8 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 8=true := by decide +kernel
private theorem w8327_0004_piece9 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 9=true := by decide +kernel
private theorem w8327_0004 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 4=true :=
  (join_windows (step := 48) (j := 4) w8327_0004_piece8 w8327_0004_piece9)

private theorem w8327_0005_piece10 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 10=true := by decide +kernel
private theorem w8327_0005_piece11 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 11=true := by decide +kernel
private theorem w8327_0005 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 5=true :=
  (join_windows (step := 48) (j := 5) w8327_0005_piece10 w8327_0005_piece11)

private theorem w8327_0006_piece12 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 12=true := by decide +kernel
private theorem w8327_0006_piece13 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 13=true := by decide +kernel
private theorem w8327_0006 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 6=true :=
  (join_windows (step := 48) (j := 6) w8327_0006_piece12 w8327_0006_piece13)

private theorem w8327_0007_piece14 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 14=true := by decide +kernel
private theorem w8327_0007_piece15 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 15=true := by decide +kernel
private theorem w8327_0007 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 7=true :=
  (join_windows (step := 48) (j := 7) w8327_0007_piece14 w8327_0007_piece15)

private theorem w8327_0008_piece16 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 16=true := by decide +kernel
private theorem w8327_0008_piece17 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 48 17=true := by decide +kernel
private theorem w8327_0008 : Machine.window 9 2 Numbers.base8327 PriceData.ledger8327 96 8=true :=
  (join_windows (step := 48) (j := 8) w8327_0008_piece16 w8327_0008_piece17)

theorem batch8327_0000 : Machine.batch 9 2 Numbers.base8327 PriceData.ledger8327 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8327_0000) w8327_0001) w8327_0002) w8327_0003) w8327_0004) w8327_0005) w8327_0006) w8327_0007) w8327_0008)

private theorem w8321_0000_piece0 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 0=true := by decide +kernel
private theorem w8321_0000_piece1 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 1=true := by decide +kernel
private theorem w8321_0000 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 0=true :=
  (join_windows (step := 48) (j := 0) w8321_0000_piece0 w8321_0000_piece1)

private theorem w8321_0001_piece2 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 2=true := by decide +kernel
private theorem w8321_0001_piece3 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 3=true := by decide +kernel
private theorem w8321_0001 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 1=true :=
  (join_windows (step := 48) (j := 1) w8321_0001_piece2 w8321_0001_piece3)

private theorem w8321_0002_piece4 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 4=true := by decide +kernel
private theorem w8321_0002_piece5 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 5=true := by decide +kernel
private theorem w8321_0002 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 2=true :=
  (join_windows (step := 48) (j := 2) w8321_0002_piece4 w8321_0002_piece5)

private theorem w8321_0003_piece6 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 6=true := by decide +kernel
private theorem w8321_0003_piece7 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 7=true := by decide +kernel
private theorem w8321_0003 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 3=true :=
  (join_windows (step := 48) (j := 3) w8321_0003_piece6 w8321_0003_piece7)

private theorem w8321_0004_piece8 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 8=true := by decide +kernel
private theorem w8321_0004_piece9 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 9=true := by decide +kernel
private theorem w8321_0004 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 4=true :=
  (join_windows (step := 48) (j := 4) w8321_0004_piece8 w8321_0004_piece9)

private theorem w8321_0005_piece10 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 10=true := by decide +kernel
private theorem w8321_0005_piece11 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 11=true := by decide +kernel
private theorem w8321_0005 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 5=true :=
  (join_windows (step := 48) (j := 5) w8321_0005_piece10 w8321_0005_piece11)

private theorem w8321_0006_piece12 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 12=true := by decide +kernel
private theorem w8321_0006_piece13 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 13=true := by decide +kernel
private theorem w8321_0006 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 6=true :=
  (join_windows (step := 48) (j := 6) w8321_0006_piece12 w8321_0006_piece13)

private theorem w8321_0007_piece14 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 14=true := by decide +kernel
private theorem w8321_0007_piece15 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 15=true := by decide +kernel
private theorem w8321_0007 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 7=true :=
  (join_windows (step := 48) (j := 7) w8321_0007_piece14 w8321_0007_piece15)

private theorem w8321_0008_piece16 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 16=true := by decide +kernel
private theorem w8321_0008_piece17 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 48 17=true := by decide +kernel
private theorem w8321_0008 : Machine.window 9 2 Numbers.base8321 PriceData.ledger8321 96 8=true :=
  (join_windows (step := 48) (j := 8) w8321_0008_piece16 w8321_0008_piece17)

theorem batch8321_0000 : Machine.batch 9 2 Numbers.base8321 PriceData.ledger8321 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8321_0000) w8321_0001) w8321_0002) w8321_0003) w8321_0004) w8321_0005) w8321_0006) w8321_0007) w8321_0008)

private theorem w8325_0000_piece0 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 0=true := by decide +kernel
private theorem w8325_0000_piece1 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 1=true := by decide +kernel
private theorem w8325_0000 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 0=true :=
  (join_windows (step := 48) (j := 0) w8325_0000_piece0 w8325_0000_piece1)

private theorem w8325_0001_piece2 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 2=true := by decide +kernel
private theorem w8325_0001_piece3 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 3=true := by decide +kernel
private theorem w8325_0001 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 1=true :=
  (join_windows (step := 48) (j := 1) w8325_0001_piece2 w8325_0001_piece3)

private theorem w8325_0002_piece4 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 4=true := by decide +kernel
private theorem w8325_0002_piece5 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 5=true := by decide +kernel
private theorem w8325_0002 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 2=true :=
  (join_windows (step := 48) (j := 2) w8325_0002_piece4 w8325_0002_piece5)

private theorem w8325_0003_piece6 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 6=true := by decide +kernel
private theorem w8325_0003_piece7 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 7=true := by decide +kernel
private theorem w8325_0003 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 3=true :=
  (join_windows (step := 48) (j := 3) w8325_0003_piece6 w8325_0003_piece7)

private theorem w8325_0004_piece8 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 8=true := by decide +kernel
private theorem w8325_0004_piece9 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 9=true := by decide +kernel
private theorem w8325_0004 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 4=true :=
  (join_windows (step := 48) (j := 4) w8325_0004_piece8 w8325_0004_piece9)

private theorem w8325_0005_piece10 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 10=true := by decide +kernel
private theorem w8325_0005_piece11 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 11=true := by decide +kernel
private theorem w8325_0005 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 5=true :=
  (join_windows (step := 48) (j := 5) w8325_0005_piece10 w8325_0005_piece11)

private theorem w8325_0006_piece12 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 12=true := by decide +kernel
private theorem w8325_0006_piece13 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 13=true := by decide +kernel
private theorem w8325_0006 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 6=true :=
  (join_windows (step := 48) (j := 6) w8325_0006_piece12 w8325_0006_piece13)

private theorem w8325_0007_piece14 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 14=true := by decide +kernel
private theorem w8325_0007_piece15 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 15=true := by decide +kernel
private theorem w8325_0007 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 7=true :=
  (join_windows (step := 48) (j := 7) w8325_0007_piece14 w8325_0007_piece15)

private theorem w8325_0008_piece16 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 16=true := by decide +kernel
private theorem w8325_0008_piece17 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 48 17=true := by decide +kernel
private theorem w8325_0008 : Machine.window 9 2 Numbers.base8325 PriceData.ledger8325 96 8=true :=
  (join_windows (step := 48) (j := 8) w8325_0008_piece16 w8325_0008_piece17)

theorem batch8325_0000 : Machine.batch 9 2 Numbers.base8325 PriceData.ledger8325 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8325_0000) w8325_0001) w8325_0002) w8325_0003) w8325_0004) w8325_0005) w8325_0006) w8325_0007) w8325_0008)

end Levine.BookPair.IntegerChecks
