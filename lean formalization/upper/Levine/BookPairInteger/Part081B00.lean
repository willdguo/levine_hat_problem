import Levine.BookPairNumbers.Part081
import Levine.BookPairPriceData.Part081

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

private theorem w8257_0000_piece0 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 0=true := by decide +kernel
private theorem w8257_0000_piece1 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 1=true := by decide +kernel
private theorem w8257_0000 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 0=true :=
  (join_windows (step := 48) (j := 0) w8257_0000_piece0 w8257_0000_piece1)

private theorem w8257_0001_piece2 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 2=true := by decide +kernel
private theorem w8257_0001_piece3 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 3=true := by decide +kernel
private theorem w8257_0001 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 1=true :=
  (join_windows (step := 48) (j := 1) w8257_0001_piece2 w8257_0001_piece3)

private theorem w8257_0002_piece4 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 4=true := by decide +kernel
private theorem w8257_0002_piece5 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 5=true := by decide +kernel
private theorem w8257_0002 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 2=true :=
  (join_windows (step := 48) (j := 2) w8257_0002_piece4 w8257_0002_piece5)

private theorem w8257_0003_piece6 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 6=true := by decide +kernel
private theorem w8257_0003_piece7 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 7=true := by decide +kernel
private theorem w8257_0003 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 3=true :=
  (join_windows (step := 48) (j := 3) w8257_0003_piece6 w8257_0003_piece7)

private theorem w8257_0004_piece8 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 8=true := by decide +kernel
private theorem w8257_0004_piece9 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 9=true := by decide +kernel
private theorem w8257_0004 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 4=true :=
  (join_windows (step := 48) (j := 4) w8257_0004_piece8 w8257_0004_piece9)

private theorem w8257_0005_piece10 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 10=true := by decide +kernel
private theorem w8257_0005_piece11 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 11=true := by decide +kernel
private theorem w8257_0005 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 5=true :=
  (join_windows (step := 48) (j := 5) w8257_0005_piece10 w8257_0005_piece11)

private theorem w8257_0006_piece12 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 12=true := by decide +kernel
private theorem w8257_0006_piece13 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 13=true := by decide +kernel
private theorem w8257_0006 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 6=true :=
  (join_windows (step := 48) (j := 6) w8257_0006_piece12 w8257_0006_piece13)

private theorem w8257_0007_piece14 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 14=true := by decide +kernel
private theorem w8257_0007_piece15 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 15=true := by decide +kernel
private theorem w8257_0007 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 7=true :=
  (join_windows (step := 48) (j := 7) w8257_0007_piece14 w8257_0007_piece15)

private theorem w8257_0008_piece16 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 16=true := by decide +kernel
private theorem w8257_0008_piece17 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 17=true := by decide +kernel
private theorem w8257_0008 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 8=true :=
  (join_windows (step := 48) (j := 8) w8257_0008_piece16 w8257_0008_piece17)

private theorem w8257_0009_piece18 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 18=true := by decide +kernel
private theorem w8257_0009_piece19 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 48 19=true := by decide +kernel
private theorem w8257_0009 : Machine.window 10 2 Numbers.base8257 PriceData.ledger8257 96 9=true :=
  (join_windows (step := 48) (j := 9) w8257_0009_piece18 w8257_0009_piece19)

theorem batch8257_0000 : Machine.batch 10 2 Numbers.base8257 PriceData.ledger8257 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8257_0000) w8257_0001) w8257_0002) w8257_0003) w8257_0004) w8257_0005) w8257_0006) w8257_0007) w8257_0008) w8257_0009)

private theorem w8251_0000_piece0 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 0=true := by decide +kernel
private theorem w8251_0000_piece1 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 1=true := by decide +kernel
private theorem w8251_0000 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 0=true :=
  (join_windows (step := 48) (j := 0) w8251_0000_piece0 w8251_0000_piece1)

private theorem w8251_0001_piece2 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 2=true := by decide +kernel
private theorem w8251_0001_piece3 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 3=true := by decide +kernel
private theorem w8251_0001 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 1=true :=
  (join_windows (step := 48) (j := 1) w8251_0001_piece2 w8251_0001_piece3)

private theorem w8251_0002_piece4 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 4=true := by decide +kernel
private theorem w8251_0002_piece5 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 5=true := by decide +kernel
private theorem w8251_0002 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 2=true :=
  (join_windows (step := 48) (j := 2) w8251_0002_piece4 w8251_0002_piece5)

private theorem w8251_0003_piece6 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 6=true := by decide +kernel
private theorem w8251_0003_piece7 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 7=true := by decide +kernel
private theorem w8251_0003 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 3=true :=
  (join_windows (step := 48) (j := 3) w8251_0003_piece6 w8251_0003_piece7)

private theorem w8251_0004_piece8 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 8=true := by decide +kernel
private theorem w8251_0004_piece9 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 9=true := by decide +kernel
private theorem w8251_0004 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 4=true :=
  (join_windows (step := 48) (j := 4) w8251_0004_piece8 w8251_0004_piece9)

private theorem w8251_0005_piece10 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 10=true := by decide +kernel
private theorem w8251_0005_piece11 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 11=true := by decide +kernel
private theorem w8251_0005 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 5=true :=
  (join_windows (step := 48) (j := 5) w8251_0005_piece10 w8251_0005_piece11)

private theorem w8251_0006_piece12 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 12=true := by decide +kernel
private theorem w8251_0006_piece13 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 13=true := by decide +kernel
private theorem w8251_0006 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 6=true :=
  (join_windows (step := 48) (j := 6) w8251_0006_piece12 w8251_0006_piece13)

private theorem w8251_0007_piece14 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 14=true := by decide +kernel
private theorem w8251_0007_piece15 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 15=true := by decide +kernel
private theorem w8251_0007 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 7=true :=
  (join_windows (step := 48) (j := 7) w8251_0007_piece14 w8251_0007_piece15)

private theorem w8251_0008_piece16 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 16=true := by decide +kernel
private theorem w8251_0008_piece17 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 17=true := by decide +kernel
private theorem w8251_0008 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 8=true :=
  (join_windows (step := 48) (j := 8) w8251_0008_piece16 w8251_0008_piece17)

private theorem w8251_0009_piece18 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 18=true := by decide +kernel
private theorem w8251_0009_piece19 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 48 19=true := by decide +kernel
private theorem w8251_0009 : Machine.window 10 2 Numbers.base8251 PriceData.ledger8251 96 9=true :=
  (join_windows (step := 48) (j := 9) w8251_0009_piece18 w8251_0009_piece19)

theorem batch8251_0000 : Machine.batch 10 2 Numbers.base8251 PriceData.ledger8251 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8251_0000) w8251_0001) w8251_0002) w8251_0003) w8251_0004) w8251_0005) w8251_0006) w8251_0007) w8251_0008) w8251_0009)

private theorem w8253_0000_piece0 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 0=true := by decide +kernel
private theorem w8253_0000_piece1 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 1=true := by decide +kernel
private theorem w8253_0000 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 0=true :=
  (join_windows (step := 48) (j := 0) w8253_0000_piece0 w8253_0000_piece1)

private theorem w8253_0001_piece2 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 2=true := by decide +kernel
private theorem w8253_0001_piece3 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 3=true := by decide +kernel
private theorem w8253_0001 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 1=true :=
  (join_windows (step := 48) (j := 1) w8253_0001_piece2 w8253_0001_piece3)

private theorem w8253_0002_piece4 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 4=true := by decide +kernel
private theorem w8253_0002_piece5 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 5=true := by decide +kernel
private theorem w8253_0002 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 2=true :=
  (join_windows (step := 48) (j := 2) w8253_0002_piece4 w8253_0002_piece5)

private theorem w8253_0003_piece6 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 6=true := by decide +kernel
private theorem w8253_0003_piece7 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 7=true := by decide +kernel
private theorem w8253_0003 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 3=true :=
  (join_windows (step := 48) (j := 3) w8253_0003_piece6 w8253_0003_piece7)

private theorem w8253_0004_piece8 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 8=true := by decide +kernel
private theorem w8253_0004_piece9 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 9=true := by decide +kernel
private theorem w8253_0004 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 4=true :=
  (join_windows (step := 48) (j := 4) w8253_0004_piece8 w8253_0004_piece9)

private theorem w8253_0005_piece10 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 10=true := by decide +kernel
private theorem w8253_0005_piece11 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 11=true := by decide +kernel
private theorem w8253_0005 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 5=true :=
  (join_windows (step := 48) (j := 5) w8253_0005_piece10 w8253_0005_piece11)

private theorem w8253_0006_piece12 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 12=true := by decide +kernel
private theorem w8253_0006_piece13 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 13=true := by decide +kernel
private theorem w8253_0006 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 6=true :=
  (join_windows (step := 48) (j := 6) w8253_0006_piece12 w8253_0006_piece13)

private theorem w8253_0007_piece14 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 14=true := by decide +kernel
private theorem w8253_0007_piece15 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 15=true := by decide +kernel
private theorem w8253_0007 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 7=true :=
  (join_windows (step := 48) (j := 7) w8253_0007_piece14 w8253_0007_piece15)

private theorem w8253_0008_piece16 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 16=true := by decide +kernel
private theorem w8253_0008_piece17 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 17=true := by decide +kernel
private theorem w8253_0008 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 8=true :=
  (join_windows (step := 48) (j := 8) w8253_0008_piece16 w8253_0008_piece17)

private theorem w8253_0009_piece18 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 18=true := by decide +kernel
private theorem w8253_0009_piece19 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 19=true := by decide +kernel
private theorem w8253_0009 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 9=true :=
  (join_windows (step := 48) (j := 9) w8253_0009_piece18 w8253_0009_piece19)

private theorem w8253_0010_piece20 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 20=true := by decide +kernel
private theorem w8253_0010_piece21 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 48 21=true := by decide +kernel
private theorem w8253_0010 : Machine.window 10 2 Numbers.base8253 PriceData.ledger8253 96 10=true :=
  (join_windows (step := 48) (j := 10) w8253_0010_piece20 w8253_0010_piece21)

theorem batch8253_0000 : Machine.batch 10 2 Numbers.base8253 PriceData.ledger8253 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8253_0000) w8253_0001) w8253_0002) w8253_0003) w8253_0004) w8253_0005) w8253_0006) w8253_0007) w8253_0008) w8253_0009) w8253_0010)

private theorem w8263_0000_piece0 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 0=true := by decide +kernel
private theorem w8263_0000_piece1 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 1=true := by decide +kernel
private theorem w8263_0000 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 0=true :=
  (join_windows (step := 48) (j := 0) w8263_0000_piece0 w8263_0000_piece1)

private theorem w8263_0001_piece2 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 2=true := by decide +kernel
private theorem w8263_0001_piece3 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 3=true := by decide +kernel
private theorem w8263_0001 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 1=true :=
  (join_windows (step := 48) (j := 1) w8263_0001_piece2 w8263_0001_piece3)

private theorem w8263_0002_piece4 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 4=true := by decide +kernel
private theorem w8263_0002_piece5 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 5=true := by decide +kernel
private theorem w8263_0002 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 2=true :=
  (join_windows (step := 48) (j := 2) w8263_0002_piece4 w8263_0002_piece5)

private theorem w8263_0003_piece6 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 6=true := by decide +kernel
private theorem w8263_0003_piece7 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 7=true := by decide +kernel
private theorem w8263_0003 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 3=true :=
  (join_windows (step := 48) (j := 3) w8263_0003_piece6 w8263_0003_piece7)

private theorem w8263_0004_piece8 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 8=true := by decide +kernel
private theorem w8263_0004_piece9 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 9=true := by decide +kernel
private theorem w8263_0004 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 4=true :=
  (join_windows (step := 48) (j := 4) w8263_0004_piece8 w8263_0004_piece9)

private theorem w8263_0005_piece10 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 10=true := by decide +kernel
private theorem w8263_0005_piece11 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 11=true := by decide +kernel
private theorem w8263_0005 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 5=true :=
  (join_windows (step := 48) (j := 5) w8263_0005_piece10 w8263_0005_piece11)

private theorem w8263_0006_piece12 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 12=true := by decide +kernel
private theorem w8263_0006_piece13 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 13=true := by decide +kernel
private theorem w8263_0006 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 6=true :=
  (join_windows (step := 48) (j := 6) w8263_0006_piece12 w8263_0006_piece13)

private theorem w8263_0007_piece14 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 14=true := by decide +kernel
private theorem w8263_0007_piece15 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 15=true := by decide +kernel
private theorem w8263_0007 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 7=true :=
  (join_windows (step := 48) (j := 7) w8263_0007_piece14 w8263_0007_piece15)

private theorem w8263_0008_piece16 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 16=true := by decide +kernel
private theorem w8263_0008_piece17 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 17=true := by decide +kernel
private theorem w8263_0008 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 8=true :=
  (join_windows (step := 48) (j := 8) w8263_0008_piece16 w8263_0008_piece17)

private theorem w8263_0009_piece18 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 18=true := by decide +kernel
private theorem w8263_0009_piece19 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 19=true := by decide +kernel
private theorem w8263_0009 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 9=true :=
  (join_windows (step := 48) (j := 9) w8263_0009_piece18 w8263_0009_piece19)

private theorem w8263_0010_piece20 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 20=true := by decide +kernel
private theorem w8263_0010_piece21 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 48 21=true := by decide +kernel
private theorem w8263_0010 : Machine.window 10 2 Numbers.base8263 PriceData.ledger8263 96 10=true :=
  (join_windows (step := 48) (j := 10) w8263_0010_piece20 w8263_0010_piece21)

theorem batch8263_0000 : Machine.batch 10 2 Numbers.base8263 PriceData.ledger8263 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8263_0000) w8263_0001) w8263_0002) w8263_0003) w8263_0004) w8263_0005) w8263_0006) w8263_0007) w8263_0008) w8263_0009) w8263_0010)

private theorem w8252_0000_piece0 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 0=true := by decide +kernel
private theorem w8252_0000_piece1 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 1=true := by decide +kernel
private theorem w8252_0000 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 0=true :=
  (join_windows (step := 48) (j := 0) w8252_0000_piece0 w8252_0000_piece1)

private theorem w8252_0001_piece2 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 2=true := by decide +kernel
private theorem w8252_0001_piece3 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 3=true := by decide +kernel
private theorem w8252_0001 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 1=true :=
  (join_windows (step := 48) (j := 1) w8252_0001_piece2 w8252_0001_piece3)

private theorem w8252_0002_piece4 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 4=true := by decide +kernel
private theorem w8252_0002_piece5 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 5=true := by decide +kernel
private theorem w8252_0002 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 2=true :=
  (join_windows (step := 48) (j := 2) w8252_0002_piece4 w8252_0002_piece5)

private theorem w8252_0003_piece6 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 6=true := by decide +kernel
private theorem w8252_0003_piece7 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 7=true := by decide +kernel
private theorem w8252_0003 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 3=true :=
  (join_windows (step := 48) (j := 3) w8252_0003_piece6 w8252_0003_piece7)

private theorem w8252_0004_piece8 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 8=true := by decide +kernel
private theorem w8252_0004_piece9 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 9=true := by decide +kernel
private theorem w8252_0004 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 4=true :=
  (join_windows (step := 48) (j := 4) w8252_0004_piece8 w8252_0004_piece9)

private theorem w8252_0005_piece10 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 10=true := by decide +kernel
private theorem w8252_0005_piece11 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 11=true := by decide +kernel
private theorem w8252_0005 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 5=true :=
  (join_windows (step := 48) (j := 5) w8252_0005_piece10 w8252_0005_piece11)

private theorem w8252_0006_piece12 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 12=true := by decide +kernel
private theorem w8252_0006_piece13 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 13=true := by decide +kernel
private theorem w8252_0006 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 6=true :=
  (join_windows (step := 48) (j := 6) w8252_0006_piece12 w8252_0006_piece13)

private theorem w8252_0007_piece14 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 14=true := by decide +kernel
private theorem w8252_0007_piece15 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 15=true := by decide +kernel
private theorem w8252_0007 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 7=true :=
  (join_windows (step := 48) (j := 7) w8252_0007_piece14 w8252_0007_piece15)

private theorem w8252_0008_piece16 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 16=true := by decide +kernel
private theorem w8252_0008_piece17 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 17=true := by decide +kernel
private theorem w8252_0008 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 8=true :=
  (join_windows (step := 48) (j := 8) w8252_0008_piece16 w8252_0008_piece17)

private theorem w8252_0009_piece18 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 18=true := by decide +kernel
private theorem w8252_0009_piece19 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 19=true := by decide +kernel
private theorem w8252_0009 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 9=true :=
  (join_windows (step := 48) (j := 9) w8252_0009_piece18 w8252_0009_piece19)

private theorem w8252_0010_piece20 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 20=true := by decide +kernel
private theorem w8252_0010_piece21 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 48 21=true := by decide +kernel
private theorem w8252_0010 : Machine.window 10 2 Numbers.base8252 PriceData.ledger8252 96 10=true :=
  (join_windows (step := 48) (j := 10) w8252_0010_piece20 w8252_0010_piece21)

theorem batch8252_0000 : Machine.batch 10 2 Numbers.base8252 PriceData.ledger8252 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8252_0000) w8252_0001) w8252_0002) w8252_0003) w8252_0004) w8252_0005) w8252_0006) w8252_0007) w8252_0008) w8252_0009) w8252_0010)

private theorem w8249_0000_piece0 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 0=true := by decide +kernel
private theorem w8249_0000_piece1 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 1=true := by decide +kernel
private theorem w8249_0000 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 0=true :=
  (join_windows (step := 48) (j := 0) w8249_0000_piece0 w8249_0000_piece1)

private theorem w8249_0001_piece2 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 2=true := by decide +kernel
private theorem w8249_0001_piece3 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 3=true := by decide +kernel
private theorem w8249_0001 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 1=true :=
  (join_windows (step := 48) (j := 1) w8249_0001_piece2 w8249_0001_piece3)

private theorem w8249_0002_piece4 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 4=true := by decide +kernel
private theorem w8249_0002_piece5 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 5=true := by decide +kernel
private theorem w8249_0002 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 2=true :=
  (join_windows (step := 48) (j := 2) w8249_0002_piece4 w8249_0002_piece5)

private theorem w8249_0003_piece6 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 6=true := by decide +kernel
private theorem w8249_0003_piece7 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 7=true := by decide +kernel
private theorem w8249_0003 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 3=true :=
  (join_windows (step := 48) (j := 3) w8249_0003_piece6 w8249_0003_piece7)

private theorem w8249_0004_piece8 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 8=true := by decide +kernel
private theorem w8249_0004_piece9 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 9=true := by decide +kernel
private theorem w8249_0004 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 4=true :=
  (join_windows (step := 48) (j := 4) w8249_0004_piece8 w8249_0004_piece9)

private theorem w8249_0005_piece10 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 10=true := by decide +kernel
private theorem w8249_0005_piece11 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 11=true := by decide +kernel
private theorem w8249_0005 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 5=true :=
  (join_windows (step := 48) (j := 5) w8249_0005_piece10 w8249_0005_piece11)

private theorem w8249_0006_piece12 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 12=true := by decide +kernel
private theorem w8249_0006_piece13 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 13=true := by decide +kernel
private theorem w8249_0006 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 6=true :=
  (join_windows (step := 48) (j := 6) w8249_0006_piece12 w8249_0006_piece13)

private theorem w8249_0007_piece14 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 14=true := by decide +kernel
private theorem w8249_0007_piece15 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 15=true := by decide +kernel
private theorem w8249_0007 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 7=true :=
  (join_windows (step := 48) (j := 7) w8249_0007_piece14 w8249_0007_piece15)

private theorem w8249_0008_piece16 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 16=true := by decide +kernel
private theorem w8249_0008_piece17 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 17=true := by decide +kernel
private theorem w8249_0008 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 8=true :=
  (join_windows (step := 48) (j := 8) w8249_0008_piece16 w8249_0008_piece17)

private theorem w8249_0009_piece18 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 18=true := by decide +kernel
private theorem w8249_0009_piece19 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 19=true := by decide +kernel
private theorem w8249_0009 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 9=true :=
  (join_windows (step := 48) (j := 9) w8249_0009_piece18 w8249_0009_piece19)

private theorem w8249_0010_piece20 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 20=true := by decide +kernel
private theorem w8249_0010_piece21 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 48 21=true := by decide +kernel
private theorem w8249_0010 : Machine.window 10 2 Numbers.base8249 PriceData.ledger8249 96 10=true :=
  (join_windows (step := 48) (j := 10) w8249_0010_piece20 w8249_0010_piece21)

theorem batch8249_0000 : Machine.batch 10 2 Numbers.base8249 PriceData.ledger8249 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8249_0000) w8249_0001) w8249_0002) w8249_0003) w8249_0004) w8249_0005) w8249_0006) w8249_0007) w8249_0008) w8249_0009) w8249_0010)

private theorem w8256_0000_piece0 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 0=true := by decide +kernel
private theorem w8256_0000_piece1 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 1=true := by decide +kernel
private theorem w8256_0000 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 0=true :=
  (join_windows (step := 48) (j := 0) w8256_0000_piece0 w8256_0000_piece1)

private theorem w8256_0001_piece2 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 2=true := by decide +kernel
private theorem w8256_0001_piece3 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 3=true := by decide +kernel
private theorem w8256_0001 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 1=true :=
  (join_windows (step := 48) (j := 1) w8256_0001_piece2 w8256_0001_piece3)

private theorem w8256_0002_piece4 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 4=true := by decide +kernel
private theorem w8256_0002_piece5 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 5=true := by decide +kernel
private theorem w8256_0002 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 2=true :=
  (join_windows (step := 48) (j := 2) w8256_0002_piece4 w8256_0002_piece5)

private theorem w8256_0003_piece6 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 6=true := by decide +kernel
private theorem w8256_0003_piece7 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 7=true := by decide +kernel
private theorem w8256_0003 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 3=true :=
  (join_windows (step := 48) (j := 3) w8256_0003_piece6 w8256_0003_piece7)

private theorem w8256_0004_piece8 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 8=true := by decide +kernel
private theorem w8256_0004_piece9 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 9=true := by decide +kernel
private theorem w8256_0004 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 4=true :=
  (join_windows (step := 48) (j := 4) w8256_0004_piece8 w8256_0004_piece9)

private theorem w8256_0005_piece10 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 10=true := by decide +kernel
private theorem w8256_0005_piece11 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 11=true := by decide +kernel
private theorem w8256_0005 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 5=true :=
  (join_windows (step := 48) (j := 5) w8256_0005_piece10 w8256_0005_piece11)

private theorem w8256_0006_piece12 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 12=true := by decide +kernel
private theorem w8256_0006_piece13 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 13=true := by decide +kernel
private theorem w8256_0006 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 6=true :=
  (join_windows (step := 48) (j := 6) w8256_0006_piece12 w8256_0006_piece13)

private theorem w8256_0007_piece14 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 14=true := by decide +kernel
private theorem w8256_0007_piece15 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 15=true := by decide +kernel
private theorem w8256_0007 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 7=true :=
  (join_windows (step := 48) (j := 7) w8256_0007_piece14 w8256_0007_piece15)

private theorem w8256_0008_piece16 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 16=true := by decide +kernel
private theorem w8256_0008_piece17 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 17=true := by decide +kernel
private theorem w8256_0008 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 8=true :=
  (join_windows (step := 48) (j := 8) w8256_0008_piece16 w8256_0008_piece17)

private theorem w8256_0009_piece18 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 18=true := by decide +kernel
private theorem w8256_0009_piece19 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 19=true := by decide +kernel
private theorem w8256_0009 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 9=true :=
  (join_windows (step := 48) (j := 9) w8256_0009_piece18 w8256_0009_piece19)

private theorem w8256_0010_piece20 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 20=true := by decide +kernel
private theorem w8256_0010_piece21 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 48 21=true := by decide +kernel
private theorem w8256_0010 : Machine.window 10 2 Numbers.base8256 PriceData.ledger8256 96 10=true :=
  (join_windows (step := 48) (j := 10) w8256_0010_piece20 w8256_0010_piece21)

theorem batch8256_0000 : Machine.batch 10 2 Numbers.base8256 PriceData.ledger8256 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8256_0000) w8256_0001) w8256_0002) w8256_0003) w8256_0004) w8256_0005) w8256_0006) w8256_0007) w8256_0008) w8256_0009) w8256_0010)

end Levine.BookPair.IntegerChecks
