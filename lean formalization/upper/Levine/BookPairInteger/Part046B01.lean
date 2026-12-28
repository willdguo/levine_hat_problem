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

private theorem w1158_0000_piece0 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 0=true := by decide +kernel
private theorem w1158_0000_piece1 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 1=true := by decide +kernel
private theorem w1158_0000 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 0=true :=
  (join_windows (step := 48) (j := 0) w1158_0000_piece0 w1158_0000_piece1)

private theorem w1158_0001_piece2 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 2=true := by decide +kernel
private theorem w1158_0001_piece3 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 3=true := by decide +kernel
private theorem w1158_0001 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 1=true :=
  (join_windows (step := 48) (j := 1) w1158_0001_piece2 w1158_0001_piece3)

private theorem w1158_0002_piece4 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 4=true := by decide +kernel
private theorem w1158_0002_piece5 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 5=true := by decide +kernel
private theorem w1158_0002 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 2=true :=
  (join_windows (step := 48) (j := 2) w1158_0002_piece4 w1158_0002_piece5)

private theorem w1158_0003_piece6 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 6=true := by decide +kernel
private theorem w1158_0003_piece7 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 7=true := by decide +kernel
private theorem w1158_0003 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 3=true :=
  (join_windows (step := 48) (j := 3) w1158_0003_piece6 w1158_0003_piece7)

private theorem w1158_0004_piece8 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 8=true := by decide +kernel
private theorem w1158_0004_piece9 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 9=true := by decide +kernel
private theorem w1158_0004 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 4=true :=
  (join_windows (step := 48) (j := 4) w1158_0004_piece8 w1158_0004_piece9)

private theorem w1158_0005_piece10 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 10=true := by decide +kernel
private theorem w1158_0005_piece11 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 11=true := by decide +kernel
private theorem w1158_0005 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 5=true :=
  (join_windows (step := 48) (j := 5) w1158_0005_piece10 w1158_0005_piece11)

private theorem w1158_0006_piece12 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 12=true := by decide +kernel
private theorem w1158_0006_piece13 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 13=true := by decide +kernel
private theorem w1158_0006 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 6=true :=
  (join_windows (step := 48) (j := 6) w1158_0006_piece12 w1158_0006_piece13)

private theorem w1158_0007_piece14 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 14=true := by decide +kernel
private theorem w1158_0007_piece15 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 15=true := by decide +kernel
private theorem w1158_0007 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 7=true :=
  (join_windows (step := 48) (j := 7) w1158_0007_piece14 w1158_0007_piece15)

private theorem w1158_0008_piece16 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 16=true := by decide +kernel
private theorem w1158_0008_piece17 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 17=true := by decide +kernel
private theorem w1158_0008 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 8=true :=
  (join_windows (step := 48) (j := 8) w1158_0008_piece16 w1158_0008_piece17)

private theorem w1158_0009_piece18 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 18=true := by decide +kernel
private theorem w1158_0009_piece19 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 48 19=true := by decide +kernel
private theorem w1158_0009 : Machine.window 9 0 Numbers.base1158 PriceData.ledger1158 96 9=true :=
  (join_windows (step := 48) (j := 9) w1158_0009_piece18 w1158_0009_piece19)

theorem batch1158_0000 : Machine.batch 9 0 Numbers.base1158 PriceData.ledger1158 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1158_0000) w1158_0001) w1158_0002) w1158_0003) w1158_0004) w1158_0005) w1158_0006) w1158_0007) w1158_0008) w1158_0009)

private theorem w1214_0000_piece0 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 0=true := by decide +kernel
private theorem w1214_0000_piece1 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 1=true := by decide +kernel
private theorem w1214_0000 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 0=true :=
  (join_windows (step := 48) (j := 0) w1214_0000_piece0 w1214_0000_piece1)

private theorem w1214_0001_piece2 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 2=true := by decide +kernel
private theorem w1214_0001_piece3 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 3=true := by decide +kernel
private theorem w1214_0001 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 1=true :=
  (join_windows (step := 48) (j := 1) w1214_0001_piece2 w1214_0001_piece3)

private theorem w1214_0002_piece4 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 4=true := by decide +kernel
private theorem w1214_0002_piece5 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 5=true := by decide +kernel
private theorem w1214_0002 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 2=true :=
  (join_windows (step := 48) (j := 2) w1214_0002_piece4 w1214_0002_piece5)

private theorem w1214_0003_piece6 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 6=true := by decide +kernel
private theorem w1214_0003_piece7 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 7=true := by decide +kernel
private theorem w1214_0003 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 3=true :=
  (join_windows (step := 48) (j := 3) w1214_0003_piece6 w1214_0003_piece7)

private theorem w1214_0004_piece8 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 8=true := by decide +kernel
private theorem w1214_0004_piece9 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 9=true := by decide +kernel
private theorem w1214_0004 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 4=true :=
  (join_windows (step := 48) (j := 4) w1214_0004_piece8 w1214_0004_piece9)

private theorem w1214_0005_piece10 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 10=true := by decide +kernel
private theorem w1214_0005_piece11 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 11=true := by decide +kernel
private theorem w1214_0005 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 5=true :=
  (join_windows (step := 48) (j := 5) w1214_0005_piece10 w1214_0005_piece11)

private theorem w1214_0006_piece12 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 12=true := by decide +kernel
private theorem w1214_0006_piece13 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 13=true := by decide +kernel
private theorem w1214_0006 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 6=true :=
  (join_windows (step := 48) (j := 6) w1214_0006_piece12 w1214_0006_piece13)

private theorem w1214_0007_piece14 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 14=true := by decide +kernel
private theorem w1214_0007_piece15 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 15=true := by decide +kernel
private theorem w1214_0007 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 7=true :=
  (join_windows (step := 48) (j := 7) w1214_0007_piece14 w1214_0007_piece15)

private theorem w1214_0008_piece16 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 16=true := by decide +kernel
private theorem w1214_0008_piece17 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 17=true := by decide +kernel
private theorem w1214_0008 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 8=true :=
  (join_windows (step := 48) (j := 8) w1214_0008_piece16 w1214_0008_piece17)

private theorem w1214_0009_piece18 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 18=true := by decide +kernel
private theorem w1214_0009_piece19 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 19=true := by decide +kernel
private theorem w1214_0009 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 9=true :=
  (join_windows (step := 48) (j := 9) w1214_0009_piece18 w1214_0009_piece19)

private theorem w1214_0010_piece20 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 20=true := by decide +kernel
private theorem w1214_0010_piece21 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 48 21=true := by decide +kernel
private theorem w1214_0010 : Machine.window 9 0 Numbers.base1214 PriceData.ledger1214 96 10=true :=
  (join_windows (step := 48) (j := 10) w1214_0010_piece20 w1214_0010_piece21)

theorem batch1214_0000 : Machine.batch 9 0 Numbers.base1214 PriceData.ledger1214 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1214_0000) w1214_0001) w1214_0002) w1214_0003) w1214_0004) w1214_0005) w1214_0006) w1214_0007) w1214_0008) w1214_0009) w1214_0010)

private theorem w1226_0000_piece0 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 0=true := by decide +kernel
private theorem w1226_0000_piece1 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 1=true := by decide +kernel
private theorem w1226_0000 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 0=true :=
  (join_windows (step := 48) (j := 0) w1226_0000_piece0 w1226_0000_piece1)

private theorem w1226_0001_piece2 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 2=true := by decide +kernel
private theorem w1226_0001_piece3 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 3=true := by decide +kernel
private theorem w1226_0001 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 1=true :=
  (join_windows (step := 48) (j := 1) w1226_0001_piece2 w1226_0001_piece3)

private theorem w1226_0002_piece4 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 4=true := by decide +kernel
private theorem w1226_0002_piece5 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 5=true := by decide +kernel
private theorem w1226_0002 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 2=true :=
  (join_windows (step := 48) (j := 2) w1226_0002_piece4 w1226_0002_piece5)

private theorem w1226_0003_piece6 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 6=true := by decide +kernel
private theorem w1226_0003_piece7 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 7=true := by decide +kernel
private theorem w1226_0003 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 3=true :=
  (join_windows (step := 48) (j := 3) w1226_0003_piece6 w1226_0003_piece7)

private theorem w1226_0004_piece8 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 8=true := by decide +kernel
private theorem w1226_0004_piece9 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 9=true := by decide +kernel
private theorem w1226_0004 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 4=true :=
  (join_windows (step := 48) (j := 4) w1226_0004_piece8 w1226_0004_piece9)

private theorem w1226_0005_piece10 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 10=true := by decide +kernel
private theorem w1226_0005_piece11 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 11=true := by decide +kernel
private theorem w1226_0005 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 5=true :=
  (join_windows (step := 48) (j := 5) w1226_0005_piece10 w1226_0005_piece11)

private theorem w1226_0006_piece12 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 12=true := by decide +kernel
private theorem w1226_0006_piece13 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 13=true := by decide +kernel
private theorem w1226_0006 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 6=true :=
  (join_windows (step := 48) (j := 6) w1226_0006_piece12 w1226_0006_piece13)

private theorem w1226_0007_piece14 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 14=true := by decide +kernel
private theorem w1226_0007_piece15 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 15=true := by decide +kernel
private theorem w1226_0007 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 7=true :=
  (join_windows (step := 48) (j := 7) w1226_0007_piece14 w1226_0007_piece15)

private theorem w1226_0008_piece16 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 16=true := by decide +kernel
private theorem w1226_0008_piece17 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 17=true := by decide +kernel
private theorem w1226_0008 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 8=true :=
  (join_windows (step := 48) (j := 8) w1226_0008_piece16 w1226_0008_piece17)

private theorem w1226_0009_piece18 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 18=true := by decide +kernel
private theorem w1226_0009_piece19 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 19=true := by decide +kernel
private theorem w1226_0009 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 9=true :=
  (join_windows (step := 48) (j := 9) w1226_0009_piece18 w1226_0009_piece19)

private theorem w1226_0010_piece20 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 20=true := by decide +kernel
private theorem w1226_0010_piece21 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 48 21=true := by decide +kernel
private theorem w1226_0010 : Machine.window 9 0 Numbers.base1226 PriceData.ledger1226 96 10=true :=
  (join_windows (step := 48) (j := 10) w1226_0010_piece20 w1226_0010_piece21)

theorem batch1226_0000 : Machine.batch 9 0 Numbers.base1226 PriceData.ledger1226 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1226_0000) w1226_0001) w1226_0002) w1226_0003) w1226_0004) w1226_0005) w1226_0006) w1226_0007) w1226_0008) w1226_0009) w1226_0010)

private theorem w1146_0000_piece0 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 0=true := by decide +kernel
private theorem w1146_0000_piece1 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 1=true := by decide +kernel
private theorem w1146_0000 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 0=true :=
  (join_windows (step := 48) (j := 0) w1146_0000_piece0 w1146_0000_piece1)

private theorem w1146_0001_piece2 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 2=true := by decide +kernel
private theorem w1146_0001_piece3 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 3=true := by decide +kernel
private theorem w1146_0001 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 1=true :=
  (join_windows (step := 48) (j := 1) w1146_0001_piece2 w1146_0001_piece3)

private theorem w1146_0002_piece4 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 4=true := by decide +kernel
private theorem w1146_0002_piece5 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 5=true := by decide +kernel
private theorem w1146_0002 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 2=true :=
  (join_windows (step := 48) (j := 2) w1146_0002_piece4 w1146_0002_piece5)

private theorem w1146_0003_piece6 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 6=true := by decide +kernel
private theorem w1146_0003_piece7 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 7=true := by decide +kernel
private theorem w1146_0003 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 3=true :=
  (join_windows (step := 48) (j := 3) w1146_0003_piece6 w1146_0003_piece7)

private theorem w1146_0004_piece8 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 8=true := by decide +kernel
private theorem w1146_0004_piece9 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 9=true := by decide +kernel
private theorem w1146_0004 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 4=true :=
  (join_windows (step := 48) (j := 4) w1146_0004_piece8 w1146_0004_piece9)

private theorem w1146_0005_piece10 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 10=true := by decide +kernel
private theorem w1146_0005_piece11 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 11=true := by decide +kernel
private theorem w1146_0005 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 5=true :=
  (join_windows (step := 48) (j := 5) w1146_0005_piece10 w1146_0005_piece11)

private theorem w1146_0006_piece12 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 12=true := by decide +kernel
private theorem w1146_0006_piece13 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 13=true := by decide +kernel
private theorem w1146_0006 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 6=true :=
  (join_windows (step := 48) (j := 6) w1146_0006_piece12 w1146_0006_piece13)

private theorem w1146_0007_piece14 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 14=true := by decide +kernel
private theorem w1146_0007_piece15 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 15=true := by decide +kernel
private theorem w1146_0007 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 7=true :=
  (join_windows (step := 48) (j := 7) w1146_0007_piece14 w1146_0007_piece15)

private theorem w1146_0008_piece16 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 16=true := by decide +kernel
private theorem w1146_0008_piece17 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 17=true := by decide +kernel
private theorem w1146_0008 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 8=true :=
  (join_windows (step := 48) (j := 8) w1146_0008_piece16 w1146_0008_piece17)

private theorem w1146_0009_piece18 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 18=true := by decide +kernel
private theorem w1146_0009_piece19 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 19=true := by decide +kernel
private theorem w1146_0009 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 9=true :=
  (join_windows (step := 48) (j := 9) w1146_0009_piece18 w1146_0009_piece19)

private theorem w1146_0010_piece20 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 20=true := by decide +kernel
private theorem w1146_0010_piece21 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 48 21=true := by decide +kernel
private theorem w1146_0010 : Machine.window 10 0 Numbers.base1146 PriceData.ledger1146 96 10=true :=
  (join_windows (step := 48) (j := 10) w1146_0010_piece20 w1146_0010_piece21)

theorem batch1146_0000 : Machine.batch 10 0 Numbers.base1146 PriceData.ledger1146 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1146_0000) w1146_0001) w1146_0002) w1146_0003) w1146_0004) w1146_0005) w1146_0006) w1146_0007) w1146_0008) w1146_0009) w1146_0010)

private theorem w1194_0000_piece0 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 0=true := by decide +kernel
private theorem w1194_0000_piece1 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 1=true := by decide +kernel
private theorem w1194_0000 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 0=true :=
  (join_windows (step := 48) (j := 0) w1194_0000_piece0 w1194_0000_piece1)

private theorem w1194_0001_piece2 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 2=true := by decide +kernel
private theorem w1194_0001_piece3 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 3=true := by decide +kernel
private theorem w1194_0001 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 1=true :=
  (join_windows (step := 48) (j := 1) w1194_0001_piece2 w1194_0001_piece3)

private theorem w1194_0002_piece4 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 4=true := by decide +kernel
private theorem w1194_0002_piece5 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 5=true := by decide +kernel
private theorem w1194_0002 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 2=true :=
  (join_windows (step := 48) (j := 2) w1194_0002_piece4 w1194_0002_piece5)

private theorem w1194_0003_piece6 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 6=true := by decide +kernel
private theorem w1194_0003_piece7 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 7=true := by decide +kernel
private theorem w1194_0003 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 3=true :=
  (join_windows (step := 48) (j := 3) w1194_0003_piece6 w1194_0003_piece7)

private theorem w1194_0004_piece8 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 8=true := by decide +kernel
private theorem w1194_0004_piece9 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 9=true := by decide +kernel
private theorem w1194_0004 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 4=true :=
  (join_windows (step := 48) (j := 4) w1194_0004_piece8 w1194_0004_piece9)

private theorem w1194_0005_piece10 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 10=true := by decide +kernel
private theorem w1194_0005_piece11 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 11=true := by decide +kernel
private theorem w1194_0005 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 5=true :=
  (join_windows (step := 48) (j := 5) w1194_0005_piece10 w1194_0005_piece11)

private theorem w1194_0006_piece12 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 12=true := by decide +kernel
private theorem w1194_0006_piece13 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 13=true := by decide +kernel
private theorem w1194_0006 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 6=true :=
  (join_windows (step := 48) (j := 6) w1194_0006_piece12 w1194_0006_piece13)

private theorem w1194_0007_piece14 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 14=true := by decide +kernel
private theorem w1194_0007_piece15 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 15=true := by decide +kernel
private theorem w1194_0007 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 7=true :=
  (join_windows (step := 48) (j := 7) w1194_0007_piece14 w1194_0007_piece15)

private theorem w1194_0008_piece16 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 16=true := by decide +kernel
private theorem w1194_0008_piece17 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 17=true := by decide +kernel
private theorem w1194_0008 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 8=true :=
  (join_windows (step := 48) (j := 8) w1194_0008_piece16 w1194_0008_piece17)

private theorem w1194_0009_piece18 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 18=true := by decide +kernel
private theorem w1194_0009_piece19 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 19=true := by decide +kernel
private theorem w1194_0009 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 9=true :=
  (join_windows (step := 48) (j := 9) w1194_0009_piece18 w1194_0009_piece19)

private theorem w1194_0010_piece20 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 20=true := by decide +kernel
private theorem w1194_0010_piece21 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 21=true := by decide +kernel
private theorem w1194_0010 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 10=true :=
  (join_windows (step := 48) (j := 10) w1194_0010_piece20 w1194_0010_piece21)

private theorem w1194_0011_piece22 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 22=true := by decide +kernel
private theorem w1194_0011_piece23 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 48 23=true := by decide +kernel
private theorem w1194_0011 : Machine.window 9 0 Numbers.base1194 PriceData.ledger1194 96 11=true :=
  (join_windows (step := 48) (j := 11) w1194_0011_piece22 w1194_0011_piece23)

theorem batch1194_0000 : Machine.batch 9 0 Numbers.base1194 PriceData.ledger1194 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1194_0000) w1194_0001) w1194_0002) w1194_0003) w1194_0004) w1194_0005) w1194_0006) w1194_0007) w1194_0008) w1194_0009) w1194_0010) w1194_0011)

private theorem w1147_0000_piece0 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 0=true := by decide +kernel
private theorem w1147_0000_piece1 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 1=true := by decide +kernel
private theorem w1147_0000 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 0=true :=
  (join_windows (step := 48) (j := 0) w1147_0000_piece0 w1147_0000_piece1)

private theorem w1147_0001_piece2 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 2=true := by decide +kernel
private theorem w1147_0001_piece3 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 3=true := by decide +kernel
private theorem w1147_0001 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 1=true :=
  (join_windows (step := 48) (j := 1) w1147_0001_piece2 w1147_0001_piece3)

private theorem w1147_0002_piece4 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 4=true := by decide +kernel
private theorem w1147_0002_piece5 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 5=true := by decide +kernel
private theorem w1147_0002 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 2=true :=
  (join_windows (step := 48) (j := 2) w1147_0002_piece4 w1147_0002_piece5)

private theorem w1147_0003_piece6 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 6=true := by decide +kernel
private theorem w1147_0003_piece7 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 7=true := by decide +kernel
private theorem w1147_0003 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 3=true :=
  (join_windows (step := 48) (j := 3) w1147_0003_piece6 w1147_0003_piece7)

private theorem w1147_0004_piece8 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 8=true := by decide +kernel
private theorem w1147_0004_piece9 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 9=true := by decide +kernel
private theorem w1147_0004 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 4=true :=
  (join_windows (step := 48) (j := 4) w1147_0004_piece8 w1147_0004_piece9)

private theorem w1147_0005_piece10 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 10=true := by decide +kernel
private theorem w1147_0005_piece11 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 11=true := by decide +kernel
private theorem w1147_0005 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 5=true :=
  (join_windows (step := 48) (j := 5) w1147_0005_piece10 w1147_0005_piece11)

private theorem w1147_0006_piece12 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 12=true := by decide +kernel
private theorem w1147_0006_piece13 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 13=true := by decide +kernel
private theorem w1147_0006 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 6=true :=
  (join_windows (step := 48) (j := 6) w1147_0006_piece12 w1147_0006_piece13)

private theorem w1147_0007_piece14 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 14=true := by decide +kernel
private theorem w1147_0007_piece15 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 15=true := by decide +kernel
private theorem w1147_0007 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 7=true :=
  (join_windows (step := 48) (j := 7) w1147_0007_piece14 w1147_0007_piece15)

private theorem w1147_0008_piece16 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 16=true := by decide +kernel
private theorem w1147_0008_piece17 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 17=true := by decide +kernel
private theorem w1147_0008 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 8=true :=
  (join_windows (step := 48) (j := 8) w1147_0008_piece16 w1147_0008_piece17)

private theorem w1147_0009_piece18 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 18=true := by decide +kernel
private theorem w1147_0009_piece19 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 19=true := by decide +kernel
private theorem w1147_0009 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 9=true :=
  (join_windows (step := 48) (j := 9) w1147_0009_piece18 w1147_0009_piece19)

private theorem w1147_0010_piece20 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 20=true := by decide +kernel
private theorem w1147_0010_piece21 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 21=true := by decide +kernel
private theorem w1147_0010 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 10=true :=
  (join_windows (step := 48) (j := 10) w1147_0010_piece20 w1147_0010_piece21)

private theorem w1147_0011_piece22 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 22=true := by decide +kernel
private theorem w1147_0011_piece23 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 48 23=true := by decide +kernel
private theorem w1147_0011 : Machine.window 9 0 Numbers.base1147 PriceData.ledger1147 96 11=true :=
  (join_windows (step := 48) (j := 11) w1147_0011_piece22 w1147_0011_piece23)

theorem batch1147_0000 : Machine.batch 9 0 Numbers.base1147 PriceData.ledger1147 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1147_0000) w1147_0001) w1147_0002) w1147_0003) w1147_0004) w1147_0005) w1147_0006) w1147_0007) w1147_0008) w1147_0009) w1147_0010) w1147_0011)

end Levine.BookPair.IntegerChecks
