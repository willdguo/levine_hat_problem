import Levine.BookPairNumbers.Part046
import Levine.BookPairPriceData.Part046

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

private theorem w1188_0000_piece0 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 0=true := by decide +kernel
private theorem w1188_0000_piece1 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 1=true := by decide +kernel
private theorem w1188_0000 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 0=true :=
  (join_windows (step := 48) (j := 0) w1188_0000_piece0 w1188_0000_piece1)

private theorem w1188_0001_piece2 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 2=true := by decide +kernel
private theorem w1188_0001_piece3 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 3=true := by decide +kernel
private theorem w1188_0001 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 1=true :=
  (join_windows (step := 48) (j := 1) w1188_0001_piece2 w1188_0001_piece3)

private theorem w1188_0002_piece4 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 4=true := by decide +kernel
private theorem w1188_0002_piece5 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 5=true := by decide +kernel
private theorem w1188_0002 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 2=true :=
  (join_windows (step := 48) (j := 2) w1188_0002_piece4 w1188_0002_piece5)

private theorem w1188_0003_piece6 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 6=true := by decide +kernel
private theorem w1188_0003_piece7 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 7=true := by decide +kernel
private theorem w1188_0003 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 3=true :=
  (join_windows (step := 48) (j := 3) w1188_0003_piece6 w1188_0003_piece7)

private theorem w1188_0004_piece8 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 8=true := by decide +kernel
private theorem w1188_0004_piece9 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 9=true := by decide +kernel
private theorem w1188_0004 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 4=true :=
  (join_windows (step := 48) (j := 4) w1188_0004_piece8 w1188_0004_piece9)

private theorem w1188_0005_piece10 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 10=true := by decide +kernel
private theorem w1188_0005_piece11 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 11=true := by decide +kernel
private theorem w1188_0005 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 5=true :=
  (join_windows (step := 48) (j := 5) w1188_0005_piece10 w1188_0005_piece11)

private theorem w1188_0006_piece12 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 12=true := by decide +kernel
private theorem w1188_0006_piece13 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 13=true := by decide +kernel
private theorem w1188_0006 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 6=true :=
  (join_windows (step := 48) (j := 6) w1188_0006_piece12 w1188_0006_piece13)

private theorem w1188_0007_piece14 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 14=true := by decide +kernel
private theorem w1188_0007_piece15 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 15=true := by decide +kernel
private theorem w1188_0007 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 7=true :=
  (join_windows (step := 48) (j := 7) w1188_0007_piece14 w1188_0007_piece15)

private theorem w1188_0008_piece16 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 16=true := by decide +kernel
private theorem w1188_0008_piece17 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 17=true := by decide +kernel
private theorem w1188_0008 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 8=true :=
  (join_windows (step := 48) (j := 8) w1188_0008_piece16 w1188_0008_piece17)

private theorem w1188_0009_piece18 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 18=true := by decide +kernel
private theorem w1188_0009_piece19 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 19=true := by decide +kernel
private theorem w1188_0009 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 9=true :=
  (join_windows (step := 48) (j := 9) w1188_0009_piece18 w1188_0009_piece19)

private theorem w1188_0010_piece20 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 20=true := by decide +kernel
private theorem w1188_0010_piece21 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 21=true := by decide +kernel
private theorem w1188_0010 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 10=true :=
  (join_windows (step := 48) (j := 10) w1188_0010_piece20 w1188_0010_piece21)

private theorem w1188_0011_piece22 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 22=true := by decide +kernel
private theorem w1188_0011_piece23 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 23=true := by decide +kernel
private theorem w1188_0011 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 11=true :=
  (join_windows (step := 48) (j := 11) w1188_0011_piece22 w1188_0011_piece23)

private theorem w1188_0012_piece24 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 24=true := by decide +kernel
private theorem w1188_0012_piece25 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 48 25=true := by decide +kernel
private theorem w1188_0012 : Machine.window 9 0 Numbers.base1188 PriceData.ledger1188 96 12=true :=
  (join_windows (step := 48) (j := 12) w1188_0012_piece24 w1188_0012_piece25)

theorem batch1188_0000 : Machine.batch 9 0 Numbers.base1188 PriceData.ledger1188 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1188_0000) w1188_0001) w1188_0002) w1188_0003) w1188_0004) w1188_0005) w1188_0006) w1188_0007) w1188_0008) w1188_0009) w1188_0010) w1188_0011) w1188_0012)

private theorem w1145_0000_piece0 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 0=true := by decide +kernel
private theorem w1145_0000_piece1 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 1=true := by decide +kernel
private theorem w1145_0000 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 0=true :=
  (join_windows (step := 48) (j := 0) w1145_0000_piece0 w1145_0000_piece1)

private theorem w1145_0001_piece2 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 2=true := by decide +kernel
private theorem w1145_0001_piece3 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 3=true := by decide +kernel
private theorem w1145_0001 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 1=true :=
  (join_windows (step := 48) (j := 1) w1145_0001_piece2 w1145_0001_piece3)

private theorem w1145_0002_piece4 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 4=true := by decide +kernel
private theorem w1145_0002_piece5 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 5=true := by decide +kernel
private theorem w1145_0002 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 2=true :=
  (join_windows (step := 48) (j := 2) w1145_0002_piece4 w1145_0002_piece5)

private theorem w1145_0003_piece6 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 6=true := by decide +kernel
private theorem w1145_0003_piece7 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 7=true := by decide +kernel
private theorem w1145_0003 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 3=true :=
  (join_windows (step := 48) (j := 3) w1145_0003_piece6 w1145_0003_piece7)

private theorem w1145_0004_piece8 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 8=true := by decide +kernel
private theorem w1145_0004_piece9 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 9=true := by decide +kernel
private theorem w1145_0004 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 4=true :=
  (join_windows (step := 48) (j := 4) w1145_0004_piece8 w1145_0004_piece9)

private theorem w1145_0005_piece10 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 10=true := by decide +kernel
private theorem w1145_0005_piece11 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 11=true := by decide +kernel
private theorem w1145_0005 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 5=true :=
  (join_windows (step := 48) (j := 5) w1145_0005_piece10 w1145_0005_piece11)

private theorem w1145_0006_piece12 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 12=true := by decide +kernel
private theorem w1145_0006_piece13 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 13=true := by decide +kernel
private theorem w1145_0006 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 6=true :=
  (join_windows (step := 48) (j := 6) w1145_0006_piece12 w1145_0006_piece13)

private theorem w1145_0007_piece14 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 14=true := by decide +kernel
private theorem w1145_0007_piece15 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 15=true := by decide +kernel
private theorem w1145_0007 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 7=true :=
  (join_windows (step := 48) (j := 7) w1145_0007_piece14 w1145_0007_piece15)

private theorem w1145_0008_piece16 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 16=true := by decide +kernel
private theorem w1145_0008_piece17 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 17=true := by decide +kernel
private theorem w1145_0008 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 8=true :=
  (join_windows (step := 48) (j := 8) w1145_0008_piece16 w1145_0008_piece17)

private theorem w1145_0009_piece18 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 18=true := by decide +kernel
private theorem w1145_0009_piece19 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 19=true := by decide +kernel
private theorem w1145_0009 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 9=true :=
  (join_windows (step := 48) (j := 9) w1145_0009_piece18 w1145_0009_piece19)

private theorem w1145_0010_piece20 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 20=true := by decide +kernel
private theorem w1145_0010_piece21 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 21=true := by decide +kernel
private theorem w1145_0010 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 10=true :=
  (join_windows (step := 48) (j := 10) w1145_0010_piece20 w1145_0010_piece21)

private theorem w1145_0011_piece22 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 22=true := by decide +kernel
private theorem w1145_0011_piece23 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 23=true := by decide +kernel
private theorem w1145_0011 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 11=true :=
  (join_windows (step := 48) (j := 11) w1145_0011_piece22 w1145_0011_piece23)

private theorem w1145_0012_piece24 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 24=true := by decide +kernel
private theorem w1145_0012_piece25 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 48 25=true := by decide +kernel
private theorem w1145_0012 : Machine.window 9 0 Numbers.base1145 PriceData.ledger1145 96 12=true :=
  (join_windows (step := 48) (j := 12) w1145_0012_piece24 w1145_0012_piece25)

theorem batch1145_0000 : Machine.batch 9 0 Numbers.base1145 PriceData.ledger1145 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1145_0000) w1145_0001) w1145_0002) w1145_0003) w1145_0004) w1145_0005) w1145_0006) w1145_0007) w1145_0008) w1145_0009) w1145_0010) w1145_0011) w1145_0012)

end Levine.BookPair.IntegerChecks
