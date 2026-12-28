import Levine.BookPairNumbers.Part066
import Levine.BookPairPriceData.Part066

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

private theorem w8132_0000_piece0 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 0=true := by decide +kernel
private theorem w8132_0000_piece1 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 1=true := by decide +kernel
private theorem w8132_0000 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 0=true :=
  (join_windows (step := 48) (j := 0) w8132_0000_piece0 w8132_0000_piece1)

private theorem w8132_0001_piece2 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 2=true := by decide +kernel
private theorem w8132_0001_piece3 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 3=true := by decide +kernel
private theorem w8132_0001 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 1=true :=
  (join_windows (step := 48) (j := 1) w8132_0001_piece2 w8132_0001_piece3)

private theorem w8132_0002_piece4 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 4=true := by decide +kernel
private theorem w8132_0002_piece5 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 5=true := by decide +kernel
private theorem w8132_0002 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 2=true :=
  (join_windows (step := 48) (j := 2) w8132_0002_piece4 w8132_0002_piece5)

private theorem w8132_0003_piece6 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 6=true := by decide +kernel
private theorem w8132_0003_piece7 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 7=true := by decide +kernel
private theorem w8132_0003 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 3=true :=
  (join_windows (step := 48) (j := 3) w8132_0003_piece6 w8132_0003_piece7)

private theorem w8132_0004_piece8 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 8=true := by decide +kernel
private theorem w8132_0004_piece9 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 9=true := by decide +kernel
private theorem w8132_0004 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 4=true :=
  (join_windows (step := 48) (j := 4) w8132_0004_piece8 w8132_0004_piece9)

private theorem w8132_0005_piece10 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 10=true := by decide +kernel
private theorem w8132_0005_piece11 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 11=true := by decide +kernel
private theorem w8132_0005 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 5=true :=
  (join_windows (step := 48) (j := 5) w8132_0005_piece10 w8132_0005_piece11)

private theorem w8132_0006_piece12 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 12=true := by decide +kernel
private theorem w8132_0006_piece13 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 13=true := by decide +kernel
private theorem w8132_0006 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 6=true :=
  (join_windows (step := 48) (j := 6) w8132_0006_piece12 w8132_0006_piece13)

private theorem w8132_0007_piece14 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 14=true := by decide +kernel
private theorem w8132_0007_piece15 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 15=true := by decide +kernel
private theorem w8132_0007 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 7=true :=
  (join_windows (step := 48) (j := 7) w8132_0007_piece14 w8132_0007_piece15)

private theorem w8132_0008_piece16 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 16=true := by decide +kernel
private theorem w8132_0008_piece17 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 17=true := by decide +kernel
private theorem w8132_0008 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 8=true :=
  (join_windows (step := 48) (j := 8) w8132_0008_piece16 w8132_0008_piece17)

private theorem w8132_0009_piece18 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 18=true := by decide +kernel
private theorem w8132_0009_piece19 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 48 19=true := by decide +kernel
private theorem w8132_0009 : Machine.window 10 1 Numbers.base8132 PriceData.ledger8132 96 9=true :=
  (join_windows (step := 48) (j := 9) w8132_0009_piece18 w8132_0009_piece19)

theorem batch8132_0000 : Machine.batch 10 1 Numbers.base8132 PriceData.ledger8132 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8132_0000) w8132_0001) w8132_0002) w8132_0003) w8132_0004) w8132_0005) w8132_0006) w8132_0007) w8132_0008) w8132_0009)

end Levine.BookPair.IntegerChecks
