import Levine.BookPairNumbers.Part047
import Levine.BookPairPriceData.Part047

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

private theorem w1317_0000_piece0 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 0=true := by decide +kernel
private theorem w1317_0000_piece1 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 1=true := by decide +kernel
private theorem w1317_0000 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 0=true :=
  (join_windows (step := 48) (j := 0) w1317_0000_piece0 w1317_0000_piece1)

private theorem w1317_0001_piece2 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 2=true := by decide +kernel
private theorem w1317_0001_piece3 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 3=true := by decide +kernel
private theorem w1317_0001 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 1=true :=
  (join_windows (step := 48) (j := 1) w1317_0001_piece2 w1317_0001_piece3)

private theorem w1317_0002_piece4 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 4=true := by decide +kernel
private theorem w1317_0002_piece5 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 5=true := by decide +kernel
private theorem w1317_0002 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 2=true :=
  (join_windows (step := 48) (j := 2) w1317_0002_piece4 w1317_0002_piece5)

private theorem w1317_0003_piece6 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 6=true := by decide +kernel
private theorem w1317_0003_piece7 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 7=true := by decide +kernel
private theorem w1317_0003 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 3=true :=
  (join_windows (step := 48) (j := 3) w1317_0003_piece6 w1317_0003_piece7)

private theorem w1317_0004_piece8 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 8=true := by decide +kernel
private theorem w1317_0004_piece9 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 9=true := by decide +kernel
private theorem w1317_0004 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 4=true :=
  (join_windows (step := 48) (j := 4) w1317_0004_piece8 w1317_0004_piece9)

private theorem w1317_0005_piece10 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 10=true := by decide +kernel
private theorem w1317_0005_piece11 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 11=true := by decide +kernel
private theorem w1317_0005 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 5=true :=
  (join_windows (step := 48) (j := 5) w1317_0005_piece10 w1317_0005_piece11)

private theorem w1317_0006_piece12 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 12=true := by decide +kernel
private theorem w1317_0006_piece13 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 13=true := by decide +kernel
private theorem w1317_0006 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 6=true :=
  (join_windows (step := 48) (j := 6) w1317_0006_piece12 w1317_0006_piece13)

private theorem w1317_0007_piece14 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 14=true := by decide +kernel
private theorem w1317_0007_piece15 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 48 15=true := by decide +kernel
private theorem w1317_0007 : Machine.window 8 0 Numbers.base1317 PriceData.ledger1317 96 7=true :=
  (join_windows (step := 48) (j := 7) w1317_0007_piece14 w1317_0007_piece15)

theorem batch1317_0000 : Machine.batch 8 0 Numbers.base1317 PriceData.ledger1317 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1317_0000) w1317_0001) w1317_0002) w1317_0003) w1317_0004) w1317_0005) w1317_0006) w1317_0007)

private theorem w1271_0000_piece0 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 0=true := by decide +kernel
private theorem w1271_0000_piece1 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 1=true := by decide +kernel
private theorem w1271_0000 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 0=true :=
  (join_windows (step := 48) (j := 0) w1271_0000_piece0 w1271_0000_piece1)

private theorem w1271_0001_piece2 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 2=true := by decide +kernel
private theorem w1271_0001_piece3 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 3=true := by decide +kernel
private theorem w1271_0001 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 1=true :=
  (join_windows (step := 48) (j := 1) w1271_0001_piece2 w1271_0001_piece3)

private theorem w1271_0002_piece4 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 4=true := by decide +kernel
private theorem w1271_0002_piece5 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 5=true := by decide +kernel
private theorem w1271_0002 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 2=true :=
  (join_windows (step := 48) (j := 2) w1271_0002_piece4 w1271_0002_piece5)

private theorem w1271_0003_piece6 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 6=true := by decide +kernel
private theorem w1271_0003_piece7 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 7=true := by decide +kernel
private theorem w1271_0003 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 3=true :=
  (join_windows (step := 48) (j := 3) w1271_0003_piece6 w1271_0003_piece7)

private theorem w1271_0004_piece8 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 8=true := by decide +kernel
private theorem w1271_0004_piece9 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 9=true := by decide +kernel
private theorem w1271_0004 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 4=true :=
  (join_windows (step := 48) (j := 4) w1271_0004_piece8 w1271_0004_piece9)

private theorem w1271_0005_piece10 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 10=true := by decide +kernel
private theorem w1271_0005_piece11 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 11=true := by decide +kernel
private theorem w1271_0005 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 5=true :=
  (join_windows (step := 48) (j := 5) w1271_0005_piece10 w1271_0005_piece11)

private theorem w1271_0006_piece12 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 12=true := by decide +kernel
private theorem w1271_0006_piece13 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 13=true := by decide +kernel
private theorem w1271_0006 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 6=true :=
  (join_windows (step := 48) (j := 6) w1271_0006_piece12 w1271_0006_piece13)

private theorem w1271_0007_piece14 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 14=true := by decide +kernel
private theorem w1271_0007_piece15 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 15=true := by decide +kernel
private theorem w1271_0007 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 7=true :=
  (join_windows (step := 48) (j := 7) w1271_0007_piece14 w1271_0007_piece15)

private theorem w1271_0008_piece16 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 16=true := by decide +kernel
private theorem w1271_0008_piece17 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 48 17=true := by decide +kernel
private theorem w1271_0008 : Machine.window 9 0 Numbers.base1271 PriceData.ledger1271 96 8=true :=
  (join_windows (step := 48) (j := 8) w1271_0008_piece16 w1271_0008_piece17)

theorem batch1271_0000 : Machine.batch 9 0 Numbers.base1271 PriceData.ledger1271 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1271_0000) w1271_0001) w1271_0002) w1271_0003) w1271_0004) w1271_0005) w1271_0006) w1271_0007) w1271_0008)

private theorem w1236_0000_piece0 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 0=true := by decide +kernel
private theorem w1236_0000_piece1 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 1=true := by decide +kernel
private theorem w1236_0000 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 0=true :=
  (join_windows (step := 48) (j := 0) w1236_0000_piece0 w1236_0000_piece1)

private theorem w1236_0001_piece2 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 2=true := by decide +kernel
private theorem w1236_0001_piece3 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 3=true := by decide +kernel
private theorem w1236_0001 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 1=true :=
  (join_windows (step := 48) (j := 1) w1236_0001_piece2 w1236_0001_piece3)

private theorem w1236_0002_piece4 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 4=true := by decide +kernel
private theorem w1236_0002_piece5 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 5=true := by decide +kernel
private theorem w1236_0002 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 2=true :=
  (join_windows (step := 48) (j := 2) w1236_0002_piece4 w1236_0002_piece5)

private theorem w1236_0003_piece6 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 6=true := by decide +kernel
private theorem w1236_0003_piece7 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 7=true := by decide +kernel
private theorem w1236_0003 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 3=true :=
  (join_windows (step := 48) (j := 3) w1236_0003_piece6 w1236_0003_piece7)

private theorem w1236_0004_piece8 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 8=true := by decide +kernel
private theorem w1236_0004_piece9 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 9=true := by decide +kernel
private theorem w1236_0004 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 4=true :=
  (join_windows (step := 48) (j := 4) w1236_0004_piece8 w1236_0004_piece9)

private theorem w1236_0005_piece10 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 10=true := by decide +kernel
private theorem w1236_0005_piece11 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 11=true := by decide +kernel
private theorem w1236_0005 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 5=true :=
  (join_windows (step := 48) (j := 5) w1236_0005_piece10 w1236_0005_piece11)

private theorem w1236_0006_piece12 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 12=true := by decide +kernel
private theorem w1236_0006_piece13 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 13=true := by decide +kernel
private theorem w1236_0006 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 6=true :=
  (join_windows (step := 48) (j := 6) w1236_0006_piece12 w1236_0006_piece13)

private theorem w1236_0007_piece14 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 14=true := by decide +kernel
private theorem w1236_0007_piece15 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 15=true := by decide +kernel
private theorem w1236_0007 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 7=true :=
  (join_windows (step := 48) (j := 7) w1236_0007_piece14 w1236_0007_piece15)

private theorem w1236_0008_piece16 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 16=true := by decide +kernel
private theorem w1236_0008_piece17 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 17=true := by decide +kernel
private theorem w1236_0008 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 8=true :=
  (join_windows (step := 48) (j := 8) w1236_0008_piece16 w1236_0008_piece17)

private theorem w1236_0009_piece18 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 18=true := by decide +kernel
private theorem w1236_0009_piece19 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 48 19=true := by decide +kernel
private theorem w1236_0009 : Machine.window 9 0 Numbers.base1236 PriceData.ledger1236 96 9=true :=
  (join_windows (step := 48) (j := 9) w1236_0009_piece18 w1236_0009_piece19)

theorem batch1236_0000 : Machine.batch 9 0 Numbers.base1236 PriceData.ledger1236 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1236_0000) w1236_0001) w1236_0002) w1236_0003) w1236_0004) w1236_0005) w1236_0006) w1236_0007) w1236_0008) w1236_0009)

private theorem w1229_0000_piece0 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 0=true := by decide +kernel
private theorem w1229_0000_piece1 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 1=true := by decide +kernel
private theorem w1229_0000 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 0=true :=
  (join_windows (step := 48) (j := 0) w1229_0000_piece0 w1229_0000_piece1)

private theorem w1229_0001_piece2 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 2=true := by decide +kernel
private theorem w1229_0001_piece3 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 3=true := by decide +kernel
private theorem w1229_0001 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 1=true :=
  (join_windows (step := 48) (j := 1) w1229_0001_piece2 w1229_0001_piece3)

private theorem w1229_0002_piece4 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 4=true := by decide +kernel
private theorem w1229_0002_piece5 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 5=true := by decide +kernel
private theorem w1229_0002 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 2=true :=
  (join_windows (step := 48) (j := 2) w1229_0002_piece4 w1229_0002_piece5)

private theorem w1229_0003_piece6 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 6=true := by decide +kernel
private theorem w1229_0003_piece7 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 7=true := by decide +kernel
private theorem w1229_0003 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 3=true :=
  (join_windows (step := 48) (j := 3) w1229_0003_piece6 w1229_0003_piece7)

private theorem w1229_0004_piece8 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 8=true := by decide +kernel
private theorem w1229_0004_piece9 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 9=true := by decide +kernel
private theorem w1229_0004 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 4=true :=
  (join_windows (step := 48) (j := 4) w1229_0004_piece8 w1229_0004_piece9)

private theorem w1229_0005_piece10 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 10=true := by decide +kernel
private theorem w1229_0005_piece11 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 11=true := by decide +kernel
private theorem w1229_0005 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 5=true :=
  (join_windows (step := 48) (j := 5) w1229_0005_piece10 w1229_0005_piece11)

private theorem w1229_0006_piece12 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 12=true := by decide +kernel
private theorem w1229_0006_piece13 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 13=true := by decide +kernel
private theorem w1229_0006 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 6=true :=
  (join_windows (step := 48) (j := 6) w1229_0006_piece12 w1229_0006_piece13)

private theorem w1229_0007_piece14 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 14=true := by decide +kernel
private theorem w1229_0007_piece15 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 15=true := by decide +kernel
private theorem w1229_0007 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 7=true :=
  (join_windows (step := 48) (j := 7) w1229_0007_piece14 w1229_0007_piece15)

private theorem w1229_0008_piece16 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 16=true := by decide +kernel
private theorem w1229_0008_piece17 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 17=true := by decide +kernel
private theorem w1229_0008 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 8=true :=
  (join_windows (step := 48) (j := 8) w1229_0008_piece16 w1229_0008_piece17)

private theorem w1229_0009_piece18 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 18=true := by decide +kernel
private theorem w1229_0009_piece19 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 48 19=true := by decide +kernel
private theorem w1229_0009 : Machine.window 9 0 Numbers.base1229 PriceData.ledger1229 96 9=true :=
  (join_windows (step := 48) (j := 9) w1229_0009_piece18 w1229_0009_piece19)

theorem batch1229_0000 : Machine.batch 9 0 Numbers.base1229 PriceData.ledger1229 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1229_0000) w1229_0001) w1229_0002) w1229_0003) w1229_0004) w1229_0005) w1229_0006) w1229_0007) w1229_0008) w1229_0009)

private theorem w1244_0000_piece0 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 0=true := by decide +kernel
private theorem w1244_0000_piece1 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 1=true := by decide +kernel
private theorem w1244_0000 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 0=true :=
  (join_windows (step := 48) (j := 0) w1244_0000_piece0 w1244_0000_piece1)

private theorem w1244_0001_piece2 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 2=true := by decide +kernel
private theorem w1244_0001_piece3 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 3=true := by decide +kernel
private theorem w1244_0001 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 1=true :=
  (join_windows (step := 48) (j := 1) w1244_0001_piece2 w1244_0001_piece3)

private theorem w1244_0002_piece4 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 4=true := by decide +kernel
private theorem w1244_0002_piece5 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 5=true := by decide +kernel
private theorem w1244_0002 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 2=true :=
  (join_windows (step := 48) (j := 2) w1244_0002_piece4 w1244_0002_piece5)

private theorem w1244_0003_piece6 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 6=true := by decide +kernel
private theorem w1244_0003_piece7 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 7=true := by decide +kernel
private theorem w1244_0003 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 3=true :=
  (join_windows (step := 48) (j := 3) w1244_0003_piece6 w1244_0003_piece7)

private theorem w1244_0004_piece8 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 8=true := by decide +kernel
private theorem w1244_0004_piece9 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 9=true := by decide +kernel
private theorem w1244_0004 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 4=true :=
  (join_windows (step := 48) (j := 4) w1244_0004_piece8 w1244_0004_piece9)

private theorem w1244_0005_piece10 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 10=true := by decide +kernel
private theorem w1244_0005_piece11 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 11=true := by decide +kernel
private theorem w1244_0005 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 5=true :=
  (join_windows (step := 48) (j := 5) w1244_0005_piece10 w1244_0005_piece11)

private theorem w1244_0006_piece12 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 12=true := by decide +kernel
private theorem w1244_0006_piece13 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 13=true := by decide +kernel
private theorem w1244_0006 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 6=true :=
  (join_windows (step := 48) (j := 6) w1244_0006_piece12 w1244_0006_piece13)

private theorem w1244_0007_piece14 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 14=true := by decide +kernel
private theorem w1244_0007_piece15 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 15=true := by decide +kernel
private theorem w1244_0007 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 7=true :=
  (join_windows (step := 48) (j := 7) w1244_0007_piece14 w1244_0007_piece15)

private theorem w1244_0008_piece16 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 16=true := by decide +kernel
private theorem w1244_0008_piece17 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 17=true := by decide +kernel
private theorem w1244_0008 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 8=true :=
  (join_windows (step := 48) (j := 8) w1244_0008_piece16 w1244_0008_piece17)

private theorem w1244_0009_piece18 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 18=true := by decide +kernel
private theorem w1244_0009_piece19 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 48 19=true := by decide +kernel
private theorem w1244_0009 : Machine.window 9 0 Numbers.base1244 PriceData.ledger1244 96 9=true :=
  (join_windows (step := 48) (j := 9) w1244_0009_piece18 w1244_0009_piece19)

theorem batch1244_0000 : Machine.batch 9 0 Numbers.base1244 PriceData.ledger1244 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1244_0000) w1244_0001) w1244_0002) w1244_0003) w1244_0004) w1244_0005) w1244_0006) w1244_0007) w1244_0008) w1244_0009)

private theorem w1267_0000_piece0 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 0=true := by decide +kernel
private theorem w1267_0000_piece1 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 1=true := by decide +kernel
private theorem w1267_0000 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 0=true :=
  (join_windows (step := 48) (j := 0) w1267_0000_piece0 w1267_0000_piece1)

private theorem w1267_0001_piece2 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 2=true := by decide +kernel
private theorem w1267_0001_piece3 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 3=true := by decide +kernel
private theorem w1267_0001 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 1=true :=
  (join_windows (step := 48) (j := 1) w1267_0001_piece2 w1267_0001_piece3)

private theorem w1267_0002_piece4 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 4=true := by decide +kernel
private theorem w1267_0002_piece5 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 5=true := by decide +kernel
private theorem w1267_0002 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 2=true :=
  (join_windows (step := 48) (j := 2) w1267_0002_piece4 w1267_0002_piece5)

private theorem w1267_0003_piece6 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 6=true := by decide +kernel
private theorem w1267_0003_piece7 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 7=true := by decide +kernel
private theorem w1267_0003 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 3=true :=
  (join_windows (step := 48) (j := 3) w1267_0003_piece6 w1267_0003_piece7)

private theorem w1267_0004_piece8 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 8=true := by decide +kernel
private theorem w1267_0004_piece9 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 9=true := by decide +kernel
private theorem w1267_0004 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 4=true :=
  (join_windows (step := 48) (j := 4) w1267_0004_piece8 w1267_0004_piece9)

private theorem w1267_0005_piece10 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 10=true := by decide +kernel
private theorem w1267_0005_piece11 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 11=true := by decide +kernel
private theorem w1267_0005 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 5=true :=
  (join_windows (step := 48) (j := 5) w1267_0005_piece10 w1267_0005_piece11)

private theorem w1267_0006_piece12 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 12=true := by decide +kernel
private theorem w1267_0006_piece13 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 13=true := by decide +kernel
private theorem w1267_0006 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 6=true :=
  (join_windows (step := 48) (j := 6) w1267_0006_piece12 w1267_0006_piece13)

private theorem w1267_0007_piece14 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 14=true := by decide +kernel
private theorem w1267_0007_piece15 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 15=true := by decide +kernel
private theorem w1267_0007 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 7=true :=
  (join_windows (step := 48) (j := 7) w1267_0007_piece14 w1267_0007_piece15)

private theorem w1267_0008_piece16 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 16=true := by decide +kernel
private theorem w1267_0008_piece17 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 17=true := by decide +kernel
private theorem w1267_0008 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 8=true :=
  (join_windows (step := 48) (j := 8) w1267_0008_piece16 w1267_0008_piece17)

private theorem w1267_0009_piece18 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 18=true := by decide +kernel
private theorem w1267_0009_piece19 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 48 19=true := by decide +kernel
private theorem w1267_0009 : Machine.window 9 0 Numbers.base1267 PriceData.ledger1267 96 9=true :=
  (join_windows (step := 48) (j := 9) w1267_0009_piece18 w1267_0009_piece19)

theorem batch1267_0000 : Machine.batch 9 0 Numbers.base1267 PriceData.ledger1267 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1267_0000) w1267_0001) w1267_0002) w1267_0003) w1267_0004) w1267_0005) w1267_0006) w1267_0007) w1267_0008) w1267_0009)

private theorem w1242_0000_piece0 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 0=true := by decide +kernel
private theorem w1242_0000_piece1 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 1=true := by decide +kernel
private theorem w1242_0000 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 0=true :=
  (join_windows (step := 48) (j := 0) w1242_0000_piece0 w1242_0000_piece1)

private theorem w1242_0001_piece2 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 2=true := by decide +kernel
private theorem w1242_0001_piece3 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 3=true := by decide +kernel
private theorem w1242_0001 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 1=true :=
  (join_windows (step := 48) (j := 1) w1242_0001_piece2 w1242_0001_piece3)

private theorem w1242_0002_piece4 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 4=true := by decide +kernel
private theorem w1242_0002_piece5 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 5=true := by decide +kernel
private theorem w1242_0002 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 2=true :=
  (join_windows (step := 48) (j := 2) w1242_0002_piece4 w1242_0002_piece5)

private theorem w1242_0003_piece6 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 6=true := by decide +kernel
private theorem w1242_0003_piece7 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 7=true := by decide +kernel
private theorem w1242_0003 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 3=true :=
  (join_windows (step := 48) (j := 3) w1242_0003_piece6 w1242_0003_piece7)

private theorem w1242_0004_piece8 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 8=true := by decide +kernel
private theorem w1242_0004_piece9 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 9=true := by decide +kernel
private theorem w1242_0004 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 4=true :=
  (join_windows (step := 48) (j := 4) w1242_0004_piece8 w1242_0004_piece9)

private theorem w1242_0005_piece10 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 10=true := by decide +kernel
private theorem w1242_0005_piece11 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 11=true := by decide +kernel
private theorem w1242_0005 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 5=true :=
  (join_windows (step := 48) (j := 5) w1242_0005_piece10 w1242_0005_piece11)

private theorem w1242_0006_piece12 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 12=true := by decide +kernel
private theorem w1242_0006_piece13 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 13=true := by decide +kernel
private theorem w1242_0006 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 6=true :=
  (join_windows (step := 48) (j := 6) w1242_0006_piece12 w1242_0006_piece13)

private theorem w1242_0007_piece14 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 14=true := by decide +kernel
private theorem w1242_0007_piece15 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 15=true := by decide +kernel
private theorem w1242_0007 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 7=true :=
  (join_windows (step := 48) (j := 7) w1242_0007_piece14 w1242_0007_piece15)

private theorem w1242_0008_piece16 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 16=true := by decide +kernel
private theorem w1242_0008_piece17 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 17=true := by decide +kernel
private theorem w1242_0008 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 8=true :=
  (join_windows (step := 48) (j := 8) w1242_0008_piece16 w1242_0008_piece17)

private theorem w1242_0009_piece18 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 18=true := by decide +kernel
private theorem w1242_0009_piece19 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 19=true := by decide +kernel
private theorem w1242_0009 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 9=true :=
  (join_windows (step := 48) (j := 9) w1242_0009_piece18 w1242_0009_piece19)

private theorem w1242_0010_piece20 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 20=true := by decide +kernel
private theorem w1242_0010_piece21 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 48 21=true := by decide +kernel
private theorem w1242_0010 : Machine.window 9 0 Numbers.base1242 PriceData.ledger1242 96 10=true :=
  (join_windows (step := 48) (j := 10) w1242_0010_piece20 w1242_0010_piece21)

theorem batch1242_0000 : Machine.batch 9 0 Numbers.base1242 PriceData.ledger1242 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1242_0000) w1242_0001) w1242_0002) w1242_0003) w1242_0004) w1242_0005) w1242_0006) w1242_0007) w1242_0008) w1242_0009) w1242_0010)

end Levine.BookPair.IntegerChecks
