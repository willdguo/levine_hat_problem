import Levine.BookPairNumbers.Part054
import Levine.BookPairPriceData.Part054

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

private theorem w2454_0000_piece0 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 0=true := by decide +kernel
private theorem w2454_0000_piece1 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 1=true := by decide +kernel
private theorem w2454_0000 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 0=true :=
  (join_windows (step := 48) (j := 0) w2454_0000_piece0 w2454_0000_piece1)

private theorem w2454_0001_piece2 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 2=true := by decide +kernel
private theorem w2454_0001_piece3 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 3=true := by decide +kernel
private theorem w2454_0001 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 1=true :=
  (join_windows (step := 48) (j := 1) w2454_0001_piece2 w2454_0001_piece3)

private theorem w2454_0002_piece4 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 4=true := by decide +kernel
private theorem w2454_0002_piece5 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 5=true := by decide +kernel
private theorem w2454_0002 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 2=true :=
  (join_windows (step := 48) (j := 2) w2454_0002_piece4 w2454_0002_piece5)

private theorem w2454_0003_piece6 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 6=true := by decide +kernel
private theorem w2454_0003_piece7 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 7=true := by decide +kernel
private theorem w2454_0003 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 3=true :=
  (join_windows (step := 48) (j := 3) w2454_0003_piece6 w2454_0003_piece7)

private theorem w2454_0004_piece8 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 8=true := by decide +kernel
private theorem w2454_0004_piece9 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 9=true := by decide +kernel
private theorem w2454_0004 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 4=true :=
  (join_windows (step := 48) (j := 4) w2454_0004_piece8 w2454_0004_piece9)

private theorem w2454_0005_piece10 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 10=true := by decide +kernel
private theorem w2454_0005_piece11 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 11=true := by decide +kernel
private theorem w2454_0005 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 5=true :=
  (join_windows (step := 48) (j := 5) w2454_0005_piece10 w2454_0005_piece11)

private theorem w2454_0006_piece12 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 12=true := by decide +kernel
private theorem w2454_0006_piece13 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 13=true := by decide +kernel
private theorem w2454_0006 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 6=true :=
  (join_windows (step := 48) (j := 6) w2454_0006_piece12 w2454_0006_piece13)

private theorem w2454_0007_piece14 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 14=true := by decide +kernel
private theorem w2454_0007_piece15 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 15=true := by decide +kernel
private theorem w2454_0007 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 7=true :=
  (join_windows (step := 48) (j := 7) w2454_0007_piece14 w2454_0007_piece15)

private theorem w2454_0008_piece16 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 16=true := by decide +kernel
private theorem w2454_0008_piece17 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 17=true := by decide +kernel
private theorem w2454_0008 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 8=true :=
  (join_windows (step := 48) (j := 8) w2454_0008_piece16 w2454_0008_piece17)

private theorem w2454_0009_piece18 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 18=true := by decide +kernel
private theorem w2454_0009_piece19 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 48 19=true := by decide +kernel
private theorem w2454_0009 : Machine.window 10 0 Numbers.base2454 PriceData.ledger2454 96 9=true :=
  (join_windows (step := 48) (j := 9) w2454_0009_piece18 w2454_0009_piece19)

theorem batch2454_0000 : Machine.batch 10 0 Numbers.base2454 PriceData.ledger2454 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2454_0000) w2454_0001) w2454_0002) w2454_0003) w2454_0004) w2454_0005) w2454_0006) w2454_0007) w2454_0008) w2454_0009)

private theorem w2364_0000_piece0 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 0=true := by decide +kernel
private theorem w2364_0000_piece1 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 1=true := by decide +kernel
private theorem w2364_0000 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 0=true :=
  (join_windows (step := 48) (j := 0) w2364_0000_piece0 w2364_0000_piece1)

private theorem w2364_0001_piece2 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 2=true := by decide +kernel
private theorem w2364_0001_piece3 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 3=true := by decide +kernel
private theorem w2364_0001 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 1=true :=
  (join_windows (step := 48) (j := 1) w2364_0001_piece2 w2364_0001_piece3)

private theorem w2364_0002_piece4 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 4=true := by decide +kernel
private theorem w2364_0002_piece5 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 5=true := by decide +kernel
private theorem w2364_0002 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 2=true :=
  (join_windows (step := 48) (j := 2) w2364_0002_piece4 w2364_0002_piece5)

private theorem w2364_0003_piece6 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 6=true := by decide +kernel
private theorem w2364_0003_piece7 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 7=true := by decide +kernel
private theorem w2364_0003 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 3=true :=
  (join_windows (step := 48) (j := 3) w2364_0003_piece6 w2364_0003_piece7)

private theorem w2364_0004_piece8 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 8=true := by decide +kernel
private theorem w2364_0004_piece9 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 9=true := by decide +kernel
private theorem w2364_0004 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 4=true :=
  (join_windows (step := 48) (j := 4) w2364_0004_piece8 w2364_0004_piece9)

private theorem w2364_0005_piece10 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 10=true := by decide +kernel
private theorem w2364_0005_piece11 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 11=true := by decide +kernel
private theorem w2364_0005 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 5=true :=
  (join_windows (step := 48) (j := 5) w2364_0005_piece10 w2364_0005_piece11)

private theorem w2364_0006_piece12 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 12=true := by decide +kernel
private theorem w2364_0006_piece13 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 13=true := by decide +kernel
private theorem w2364_0006 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 6=true :=
  (join_windows (step := 48) (j := 6) w2364_0006_piece12 w2364_0006_piece13)

private theorem w2364_0007_piece14 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 14=true := by decide +kernel
private theorem w2364_0007_piece15 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 15=true := by decide +kernel
private theorem w2364_0007 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 7=true :=
  (join_windows (step := 48) (j := 7) w2364_0007_piece14 w2364_0007_piece15)

private theorem w2364_0008_piece16 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 16=true := by decide +kernel
private theorem w2364_0008_piece17 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 17=true := by decide +kernel
private theorem w2364_0008 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 8=true :=
  (join_windows (step := 48) (j := 8) w2364_0008_piece16 w2364_0008_piece17)

private theorem w2364_0009_piece18 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 18=true := by decide +kernel
private theorem w2364_0009_piece19 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 19=true := by decide +kernel
private theorem w2364_0009 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 9=true :=
  (join_windows (step := 48) (j := 9) w2364_0009_piece18 w2364_0009_piece19)

private theorem w2364_0010_piece20 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 20=true := by decide +kernel
private theorem w2364_0010_piece21 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 48 21=true := by decide +kernel
private theorem w2364_0010 : Machine.window 10 0 Numbers.base2364 PriceData.ledger2364 96 10=true :=
  (join_windows (step := 48) (j := 10) w2364_0010_piece20 w2364_0010_piece21)

theorem batch2364_0000 : Machine.batch 10 0 Numbers.base2364 PriceData.ledger2364 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2364_0000) w2364_0001) w2364_0002) w2364_0003) w2364_0004) w2364_0005) w2364_0006) w2364_0007) w2364_0008) w2364_0009) w2364_0010)

private theorem w2362_0000_piece0 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 0=true := by decide +kernel
private theorem w2362_0000_piece1 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 1=true := by decide +kernel
private theorem w2362_0000 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 0=true :=
  (join_windows (step := 48) (j := 0) w2362_0000_piece0 w2362_0000_piece1)

private theorem w2362_0001_piece2 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 2=true := by decide +kernel
private theorem w2362_0001_piece3 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 3=true := by decide +kernel
private theorem w2362_0001 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 1=true :=
  (join_windows (step := 48) (j := 1) w2362_0001_piece2 w2362_0001_piece3)

private theorem w2362_0002_piece4 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 4=true := by decide +kernel
private theorem w2362_0002_piece5 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 5=true := by decide +kernel
private theorem w2362_0002 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 2=true :=
  (join_windows (step := 48) (j := 2) w2362_0002_piece4 w2362_0002_piece5)

private theorem w2362_0003_piece6 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 6=true := by decide +kernel
private theorem w2362_0003_piece7 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 7=true := by decide +kernel
private theorem w2362_0003 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 3=true :=
  (join_windows (step := 48) (j := 3) w2362_0003_piece6 w2362_0003_piece7)

private theorem w2362_0004_piece8 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 8=true := by decide +kernel
private theorem w2362_0004_piece9 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 9=true := by decide +kernel
private theorem w2362_0004 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 4=true :=
  (join_windows (step := 48) (j := 4) w2362_0004_piece8 w2362_0004_piece9)

private theorem w2362_0005_piece10 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 10=true := by decide +kernel
private theorem w2362_0005_piece11 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 11=true := by decide +kernel
private theorem w2362_0005 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 5=true :=
  (join_windows (step := 48) (j := 5) w2362_0005_piece10 w2362_0005_piece11)

private theorem w2362_0006_piece12 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 12=true := by decide +kernel
private theorem w2362_0006_piece13 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 13=true := by decide +kernel
private theorem w2362_0006 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 6=true :=
  (join_windows (step := 48) (j := 6) w2362_0006_piece12 w2362_0006_piece13)

private theorem w2362_0007_piece14 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 14=true := by decide +kernel
private theorem w2362_0007_piece15 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 15=true := by decide +kernel
private theorem w2362_0007 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 7=true :=
  (join_windows (step := 48) (j := 7) w2362_0007_piece14 w2362_0007_piece15)

private theorem w2362_0008_piece16 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 16=true := by decide +kernel
private theorem w2362_0008_piece17 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 17=true := by decide +kernel
private theorem w2362_0008 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 8=true :=
  (join_windows (step := 48) (j := 8) w2362_0008_piece16 w2362_0008_piece17)

private theorem w2362_0009_piece18 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 18=true := by decide +kernel
private theorem w2362_0009_piece19 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 19=true := by decide +kernel
private theorem w2362_0009 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 9=true :=
  (join_windows (step := 48) (j := 9) w2362_0009_piece18 w2362_0009_piece19)

private theorem w2362_0010_piece20 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 20=true := by decide +kernel
private theorem w2362_0010_piece21 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 48 21=true := by decide +kernel
private theorem w2362_0010 : Machine.window 10 0 Numbers.base2362 PriceData.ledger2362 96 10=true :=
  (join_windows (step := 48) (j := 10) w2362_0010_piece20 w2362_0010_piece21)

theorem batch2362_0000 : Machine.batch 10 0 Numbers.base2362 PriceData.ledger2362 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2362_0000) w2362_0001) w2362_0002) w2362_0003) w2362_0004) w2362_0005) w2362_0006) w2362_0007) w2362_0008) w2362_0009) w2362_0010)

private theorem w2361_0000_piece0 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 0=true := by decide +kernel
private theorem w2361_0000_piece1 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 1=true := by decide +kernel
private theorem w2361_0000 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 0=true :=
  (join_windows (step := 48) (j := 0) w2361_0000_piece0 w2361_0000_piece1)

private theorem w2361_0001_piece2 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 2=true := by decide +kernel
private theorem w2361_0001_piece3 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 3=true := by decide +kernel
private theorem w2361_0001 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 1=true :=
  (join_windows (step := 48) (j := 1) w2361_0001_piece2 w2361_0001_piece3)

private theorem w2361_0002_piece4 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 4=true := by decide +kernel
private theorem w2361_0002_piece5 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 5=true := by decide +kernel
private theorem w2361_0002 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 2=true :=
  (join_windows (step := 48) (j := 2) w2361_0002_piece4 w2361_0002_piece5)

private theorem w2361_0003_piece6 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 6=true := by decide +kernel
private theorem w2361_0003_piece7 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 7=true := by decide +kernel
private theorem w2361_0003 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 3=true :=
  (join_windows (step := 48) (j := 3) w2361_0003_piece6 w2361_0003_piece7)

private theorem w2361_0004_piece8 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 8=true := by decide +kernel
private theorem w2361_0004_piece9 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 9=true := by decide +kernel
private theorem w2361_0004 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 4=true :=
  (join_windows (step := 48) (j := 4) w2361_0004_piece8 w2361_0004_piece9)

private theorem w2361_0005_piece10 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 10=true := by decide +kernel
private theorem w2361_0005_piece11 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 11=true := by decide +kernel
private theorem w2361_0005 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 5=true :=
  (join_windows (step := 48) (j := 5) w2361_0005_piece10 w2361_0005_piece11)

private theorem w2361_0006_piece12 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 12=true := by decide +kernel
private theorem w2361_0006_piece13 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 13=true := by decide +kernel
private theorem w2361_0006 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 6=true :=
  (join_windows (step := 48) (j := 6) w2361_0006_piece12 w2361_0006_piece13)

private theorem w2361_0007_piece14 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 14=true := by decide +kernel
private theorem w2361_0007_piece15 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 15=true := by decide +kernel
private theorem w2361_0007 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 7=true :=
  (join_windows (step := 48) (j := 7) w2361_0007_piece14 w2361_0007_piece15)

private theorem w2361_0008_piece16 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 16=true := by decide +kernel
private theorem w2361_0008_piece17 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 17=true := by decide +kernel
private theorem w2361_0008 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 8=true :=
  (join_windows (step := 48) (j := 8) w2361_0008_piece16 w2361_0008_piece17)

private theorem w2361_0009_piece18 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 18=true := by decide +kernel
private theorem w2361_0009_piece19 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 19=true := by decide +kernel
private theorem w2361_0009 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 9=true :=
  (join_windows (step := 48) (j := 9) w2361_0009_piece18 w2361_0009_piece19)

private theorem w2361_0010_piece20 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 20=true := by decide +kernel
private theorem w2361_0010_piece21 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 48 21=true := by decide +kernel
private theorem w2361_0010 : Machine.window 10 0 Numbers.base2361 PriceData.ledger2361 96 10=true :=
  (join_windows (step := 48) (j := 10) w2361_0010_piece20 w2361_0010_piece21)

theorem batch2361_0000 : Machine.batch 10 0 Numbers.base2361 PriceData.ledger2361 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2361_0000) w2361_0001) w2361_0002) w2361_0003) w2361_0004) w2361_0005) w2361_0006) w2361_0007) w2361_0008) w2361_0009) w2361_0010)

private theorem w2363_0000_piece0 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 0=true := by decide +kernel
private theorem w2363_0000_piece1 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 1=true := by decide +kernel
private theorem w2363_0000 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 0=true :=
  (join_windows (step := 48) (j := 0) w2363_0000_piece0 w2363_0000_piece1)

private theorem w2363_0001_piece2 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 2=true := by decide +kernel
private theorem w2363_0001_piece3 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 3=true := by decide +kernel
private theorem w2363_0001 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 1=true :=
  (join_windows (step := 48) (j := 1) w2363_0001_piece2 w2363_0001_piece3)

private theorem w2363_0002_piece4 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 4=true := by decide +kernel
private theorem w2363_0002_piece5 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 5=true := by decide +kernel
private theorem w2363_0002 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 2=true :=
  (join_windows (step := 48) (j := 2) w2363_0002_piece4 w2363_0002_piece5)

private theorem w2363_0003_piece6 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 6=true := by decide +kernel
private theorem w2363_0003_piece7 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 7=true := by decide +kernel
private theorem w2363_0003 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 3=true :=
  (join_windows (step := 48) (j := 3) w2363_0003_piece6 w2363_0003_piece7)

private theorem w2363_0004_piece8 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 8=true := by decide +kernel
private theorem w2363_0004_piece9 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 9=true := by decide +kernel
private theorem w2363_0004 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 4=true :=
  (join_windows (step := 48) (j := 4) w2363_0004_piece8 w2363_0004_piece9)

private theorem w2363_0005_piece10 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 10=true := by decide +kernel
private theorem w2363_0005_piece11 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 11=true := by decide +kernel
private theorem w2363_0005 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 5=true :=
  (join_windows (step := 48) (j := 5) w2363_0005_piece10 w2363_0005_piece11)

private theorem w2363_0006_piece12 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 12=true := by decide +kernel
private theorem w2363_0006_piece13 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 13=true := by decide +kernel
private theorem w2363_0006 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 6=true :=
  (join_windows (step := 48) (j := 6) w2363_0006_piece12 w2363_0006_piece13)

private theorem w2363_0007_piece14 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 14=true := by decide +kernel
private theorem w2363_0007_piece15 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 15=true := by decide +kernel
private theorem w2363_0007 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 7=true :=
  (join_windows (step := 48) (j := 7) w2363_0007_piece14 w2363_0007_piece15)

private theorem w2363_0008_piece16 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 16=true := by decide +kernel
private theorem w2363_0008_piece17 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 17=true := by decide +kernel
private theorem w2363_0008 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 8=true :=
  (join_windows (step := 48) (j := 8) w2363_0008_piece16 w2363_0008_piece17)

private theorem w2363_0009_piece18 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 18=true := by decide +kernel
private theorem w2363_0009_piece19 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 19=true := by decide +kernel
private theorem w2363_0009 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 9=true :=
  (join_windows (step := 48) (j := 9) w2363_0009_piece18 w2363_0009_piece19)

private theorem w2363_0010_piece20 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 20=true := by decide +kernel
private theorem w2363_0010_piece21 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 48 21=true := by decide +kernel
private theorem w2363_0010 : Machine.window 10 0 Numbers.base2363 PriceData.ledger2363 96 10=true :=
  (join_windows (step := 48) (j := 10) w2363_0010_piece20 w2363_0010_piece21)

theorem batch2363_0000 : Machine.batch 10 0 Numbers.base2363 PriceData.ledger2363 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2363_0000) w2363_0001) w2363_0002) w2363_0003) w2363_0004) w2363_0005) w2363_0006) w2363_0007) w2363_0008) w2363_0009) w2363_0010)

private theorem w2308_0000_piece0 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 0=true := by decide +kernel
private theorem w2308_0000_piece1 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 1=true := by decide +kernel
private theorem w2308_0000 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 0=true :=
  (join_windows (step := 48) (j := 0) w2308_0000_piece0 w2308_0000_piece1)

private theorem w2308_0001_piece2 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 2=true := by decide +kernel
private theorem w2308_0001_piece3 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 3=true := by decide +kernel
private theorem w2308_0001 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 1=true :=
  (join_windows (step := 48) (j := 1) w2308_0001_piece2 w2308_0001_piece3)

private theorem w2308_0002_piece4 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 4=true := by decide +kernel
private theorem w2308_0002_piece5 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 5=true := by decide +kernel
private theorem w2308_0002 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 2=true :=
  (join_windows (step := 48) (j := 2) w2308_0002_piece4 w2308_0002_piece5)

private theorem w2308_0003_piece6 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 6=true := by decide +kernel
private theorem w2308_0003_piece7 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 7=true := by decide +kernel
private theorem w2308_0003 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 3=true :=
  (join_windows (step := 48) (j := 3) w2308_0003_piece6 w2308_0003_piece7)

private theorem w2308_0004_piece8 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 8=true := by decide +kernel
private theorem w2308_0004_piece9 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 9=true := by decide +kernel
private theorem w2308_0004 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 4=true :=
  (join_windows (step := 48) (j := 4) w2308_0004_piece8 w2308_0004_piece9)

private theorem w2308_0005_piece10 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 10=true := by decide +kernel
private theorem w2308_0005_piece11 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 11=true := by decide +kernel
private theorem w2308_0005 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 5=true :=
  (join_windows (step := 48) (j := 5) w2308_0005_piece10 w2308_0005_piece11)

private theorem w2308_0006_piece12 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 12=true := by decide +kernel
private theorem w2308_0006_piece13 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 13=true := by decide +kernel
private theorem w2308_0006 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 6=true :=
  (join_windows (step := 48) (j := 6) w2308_0006_piece12 w2308_0006_piece13)

private theorem w2308_0007_piece14 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 14=true := by decide +kernel
private theorem w2308_0007_piece15 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 15=true := by decide +kernel
private theorem w2308_0007 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 7=true :=
  (join_windows (step := 48) (j := 7) w2308_0007_piece14 w2308_0007_piece15)

private theorem w2308_0008_piece16 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 16=true := by decide +kernel
private theorem w2308_0008_piece17 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 17=true := by decide +kernel
private theorem w2308_0008 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 8=true :=
  (join_windows (step := 48) (j := 8) w2308_0008_piece16 w2308_0008_piece17)

private theorem w2308_0009_piece18 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 18=true := by decide +kernel
private theorem w2308_0009_piece19 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 19=true := by decide +kernel
private theorem w2308_0009 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 9=true :=
  (join_windows (step := 48) (j := 9) w2308_0009_piece18 w2308_0009_piece19)

private theorem w2308_0010_piece20 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 20=true := by decide +kernel
private theorem w2308_0010_piece21 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 48 21=true := by decide +kernel
private theorem w2308_0010 : Machine.window 10 0 Numbers.base2308 PriceData.ledger2308 96 10=true :=
  (join_windows (step := 48) (j := 10) w2308_0010_piece20 w2308_0010_piece21)

theorem batch2308_0000 : Machine.batch 10 0 Numbers.base2308 PriceData.ledger2308 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2308_0000) w2308_0001) w2308_0002) w2308_0003) w2308_0004) w2308_0005) w2308_0006) w2308_0007) w2308_0008) w2308_0009) w2308_0010)

private theorem w2307_0000_piece0 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 0=true := by decide +kernel
private theorem w2307_0000_piece1 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 1=true := by decide +kernel
private theorem w2307_0000 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 0=true :=
  (join_windows (step := 48) (j := 0) w2307_0000_piece0 w2307_0000_piece1)

private theorem w2307_0001_piece2 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 2=true := by decide +kernel
private theorem w2307_0001_piece3 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 3=true := by decide +kernel
private theorem w2307_0001 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 1=true :=
  (join_windows (step := 48) (j := 1) w2307_0001_piece2 w2307_0001_piece3)

private theorem w2307_0002_piece4 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 4=true := by decide +kernel
private theorem w2307_0002_piece5 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 5=true := by decide +kernel
private theorem w2307_0002 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 2=true :=
  (join_windows (step := 48) (j := 2) w2307_0002_piece4 w2307_0002_piece5)

private theorem w2307_0003_piece6 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 6=true := by decide +kernel
private theorem w2307_0003_piece7 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 7=true := by decide +kernel
private theorem w2307_0003 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 3=true :=
  (join_windows (step := 48) (j := 3) w2307_0003_piece6 w2307_0003_piece7)

private theorem w2307_0004_piece8 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 8=true := by decide +kernel
private theorem w2307_0004_piece9 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 9=true := by decide +kernel
private theorem w2307_0004 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 4=true :=
  (join_windows (step := 48) (j := 4) w2307_0004_piece8 w2307_0004_piece9)

private theorem w2307_0005_piece10 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 10=true := by decide +kernel
private theorem w2307_0005_piece11 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 11=true := by decide +kernel
private theorem w2307_0005 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 5=true :=
  (join_windows (step := 48) (j := 5) w2307_0005_piece10 w2307_0005_piece11)

private theorem w2307_0006_piece12 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 12=true := by decide +kernel
private theorem w2307_0006_piece13 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 13=true := by decide +kernel
private theorem w2307_0006 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 6=true :=
  (join_windows (step := 48) (j := 6) w2307_0006_piece12 w2307_0006_piece13)

private theorem w2307_0007_piece14 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 14=true := by decide +kernel
private theorem w2307_0007_piece15 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 15=true := by decide +kernel
private theorem w2307_0007 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 7=true :=
  (join_windows (step := 48) (j := 7) w2307_0007_piece14 w2307_0007_piece15)

private theorem w2307_0008_piece16 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 16=true := by decide +kernel
private theorem w2307_0008_piece17 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 17=true := by decide +kernel
private theorem w2307_0008 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 8=true :=
  (join_windows (step := 48) (j := 8) w2307_0008_piece16 w2307_0008_piece17)

private theorem w2307_0009_piece18 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 18=true := by decide +kernel
private theorem w2307_0009_piece19 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 19=true := by decide +kernel
private theorem w2307_0009 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 9=true :=
  (join_windows (step := 48) (j := 9) w2307_0009_piece18 w2307_0009_piece19)

private theorem w2307_0010_piece20 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 20=true := by decide +kernel
private theorem w2307_0010_piece21 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 48 21=true := by decide +kernel
private theorem w2307_0010 : Machine.window 10 0 Numbers.base2307 PriceData.ledger2307 96 10=true :=
  (join_windows (step := 48) (j := 10) w2307_0010_piece20 w2307_0010_piece21)

theorem batch2307_0000 : Machine.batch 10 0 Numbers.base2307 PriceData.ledger2307 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2307_0000) w2307_0001) w2307_0002) w2307_0003) w2307_0004) w2307_0005) w2307_0006) w2307_0007) w2307_0008) w2307_0009) w2307_0010)

end Levine.BookPair.IntegerChecks
