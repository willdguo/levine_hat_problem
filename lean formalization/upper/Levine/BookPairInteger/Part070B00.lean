import Levine.BookPairNumbers.Part070
import Levine.BookPairPriceData.Part070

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

private theorem w8151_0000_piece0 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 0=true := by decide +kernel
private theorem w8151_0000_piece1 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 1=true := by decide +kernel
private theorem w8151_0000 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 0=true :=
  (join_windows (step := 48) (j := 0) w8151_0000_piece0 w8151_0000_piece1)

private theorem w8151_0001_piece2 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 2=true := by decide +kernel
private theorem w8151_0001_piece3 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 3=true := by decide +kernel
private theorem w8151_0001 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 1=true :=
  (join_windows (step := 48) (j := 1) w8151_0001_piece2 w8151_0001_piece3)

private theorem w8151_0002_piece4 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 4=true := by decide +kernel
private theorem w8151_0002_piece5 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 5=true := by decide +kernel
private theorem w8151_0002 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 2=true :=
  (join_windows (step := 48) (j := 2) w8151_0002_piece4 w8151_0002_piece5)

private theorem w8151_0003_piece6 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 6=true := by decide +kernel
private theorem w8151_0003_piece7 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 7=true := by decide +kernel
private theorem w8151_0003 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 3=true :=
  (join_windows (step := 48) (j := 3) w8151_0003_piece6 w8151_0003_piece7)

private theorem w8151_0004_piece8 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 8=true := by decide +kernel
private theorem w8151_0004_piece9 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 9=true := by decide +kernel
private theorem w8151_0004 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 4=true :=
  (join_windows (step := 48) (j := 4) w8151_0004_piece8 w8151_0004_piece9)

private theorem w8151_0005_piece10 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 10=true := by decide +kernel
private theorem w8151_0005_piece11 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 11=true := by decide +kernel
private theorem w8151_0005 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 5=true :=
  (join_windows (step := 48) (j := 5) w8151_0005_piece10 w8151_0005_piece11)

private theorem w8151_0006_piece12 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 12=true := by decide +kernel
private theorem w8151_0006_piece13 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 13=true := by decide +kernel
private theorem w8151_0006 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 6=true :=
  (join_windows (step := 48) (j := 6) w8151_0006_piece12 w8151_0006_piece13)

private theorem w8151_0007_piece14 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 14=true := by decide +kernel
private theorem w8151_0007_piece15 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 15=true := by decide +kernel
private theorem w8151_0007 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 7=true :=
  (join_windows (step := 48) (j := 7) w8151_0007_piece14 w8151_0007_piece15)

private theorem w8151_0008_piece16 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 16=true := by decide +kernel
private theorem w8151_0008_piece17 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 17=true := by decide +kernel
private theorem w8151_0008 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 8=true :=
  (join_windows (step := 48) (j := 8) w8151_0008_piece16 w8151_0008_piece17)

private theorem w8151_0009_piece18 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 18=true := by decide +kernel
private theorem w8151_0009_piece19 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 48 19=true := by decide +kernel
private theorem w8151_0009 : Machine.window 10 1 Numbers.base8151 PriceData.ledger8151 96 9=true :=
  (join_windows (step := 48) (j := 9) w8151_0009_piece18 w8151_0009_piece19)

theorem batch8151_0000 : Machine.batch 10 1 Numbers.base8151 PriceData.ledger8151 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8151_0000) w8151_0001) w8151_0002) w8151_0003) w8151_0004) w8151_0005) w8151_0006) w8151_0007) w8151_0008) w8151_0009)

private theorem w8163_0000_piece0 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 0=true := by decide +kernel
private theorem w8163_0000_piece1 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 1=true := by decide +kernel
private theorem w8163_0000 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 0=true :=
  (join_windows (step := 48) (j := 0) w8163_0000_piece0 w8163_0000_piece1)

private theorem w8163_0001_piece2 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 2=true := by decide +kernel
private theorem w8163_0001_piece3 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 3=true := by decide +kernel
private theorem w8163_0001 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 1=true :=
  (join_windows (step := 48) (j := 1) w8163_0001_piece2 w8163_0001_piece3)

private theorem w8163_0002_piece4 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 4=true := by decide +kernel
private theorem w8163_0002_piece5 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 5=true := by decide +kernel
private theorem w8163_0002 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 2=true :=
  (join_windows (step := 48) (j := 2) w8163_0002_piece4 w8163_0002_piece5)

private theorem w8163_0003_piece6 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 6=true := by decide +kernel
private theorem w8163_0003_piece7 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 7=true := by decide +kernel
private theorem w8163_0003 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 3=true :=
  (join_windows (step := 48) (j := 3) w8163_0003_piece6 w8163_0003_piece7)

private theorem w8163_0004_piece8 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 8=true := by decide +kernel
private theorem w8163_0004_piece9 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 9=true := by decide +kernel
private theorem w8163_0004 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 4=true :=
  (join_windows (step := 48) (j := 4) w8163_0004_piece8 w8163_0004_piece9)

private theorem w8163_0005_piece10 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 10=true := by decide +kernel
private theorem w8163_0005_piece11 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 11=true := by decide +kernel
private theorem w8163_0005 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 5=true :=
  (join_windows (step := 48) (j := 5) w8163_0005_piece10 w8163_0005_piece11)

private theorem w8163_0006_piece12 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 12=true := by decide +kernel
private theorem w8163_0006_piece13 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 13=true := by decide +kernel
private theorem w8163_0006 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 6=true :=
  (join_windows (step := 48) (j := 6) w8163_0006_piece12 w8163_0006_piece13)

private theorem w8163_0007_piece14 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 14=true := by decide +kernel
private theorem w8163_0007_piece15 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 15=true := by decide +kernel
private theorem w8163_0007 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 7=true :=
  (join_windows (step := 48) (j := 7) w8163_0007_piece14 w8163_0007_piece15)

private theorem w8163_0008_piece16 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 16=true := by decide +kernel
private theorem w8163_0008_piece17 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 17=true := by decide +kernel
private theorem w8163_0008 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 8=true :=
  (join_windows (step := 48) (j := 8) w8163_0008_piece16 w8163_0008_piece17)

private theorem w8163_0009_piece18 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 18=true := by decide +kernel
private theorem w8163_0009_piece19 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 48 19=true := by decide +kernel
private theorem w8163_0009 : Machine.window 10 1 Numbers.base8163 PriceData.ledger8163 96 9=true :=
  (join_windows (step := 48) (j := 9) w8163_0009_piece18 w8163_0009_piece19)

theorem batch8163_0000 : Machine.batch 10 1 Numbers.base8163 PriceData.ledger8163 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8163_0000) w8163_0001) w8163_0002) w8163_0003) w8163_0004) w8163_0005) w8163_0006) w8163_0007) w8163_0008) w8163_0009)

private theorem w8166_0000_piece0 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 0=true := by decide +kernel
private theorem w8166_0000_piece1 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 1=true := by decide +kernel
private theorem w8166_0000 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 0=true :=
  (join_windows (step := 48) (j := 0) w8166_0000_piece0 w8166_0000_piece1)

private theorem w8166_0001_piece2 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 2=true := by decide +kernel
private theorem w8166_0001_piece3 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 3=true := by decide +kernel
private theorem w8166_0001 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 1=true :=
  (join_windows (step := 48) (j := 1) w8166_0001_piece2 w8166_0001_piece3)

private theorem w8166_0002_piece4 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 4=true := by decide +kernel
private theorem w8166_0002_piece5 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 5=true := by decide +kernel
private theorem w8166_0002 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 2=true :=
  (join_windows (step := 48) (j := 2) w8166_0002_piece4 w8166_0002_piece5)

private theorem w8166_0003_piece6 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 6=true := by decide +kernel
private theorem w8166_0003_piece7 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 7=true := by decide +kernel
private theorem w8166_0003 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 3=true :=
  (join_windows (step := 48) (j := 3) w8166_0003_piece6 w8166_0003_piece7)

private theorem w8166_0004_piece8 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 8=true := by decide +kernel
private theorem w8166_0004_piece9 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 9=true := by decide +kernel
private theorem w8166_0004 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 4=true :=
  (join_windows (step := 48) (j := 4) w8166_0004_piece8 w8166_0004_piece9)

private theorem w8166_0005_piece10 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 10=true := by decide +kernel
private theorem w8166_0005_piece11 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 11=true := by decide +kernel
private theorem w8166_0005 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 5=true :=
  (join_windows (step := 48) (j := 5) w8166_0005_piece10 w8166_0005_piece11)

private theorem w8166_0006_piece12 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 12=true := by decide +kernel
private theorem w8166_0006_piece13 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 13=true := by decide +kernel
private theorem w8166_0006 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 6=true :=
  (join_windows (step := 48) (j := 6) w8166_0006_piece12 w8166_0006_piece13)

private theorem w8166_0007_piece14 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 14=true := by decide +kernel
private theorem w8166_0007_piece15 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 15=true := by decide +kernel
private theorem w8166_0007 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 7=true :=
  (join_windows (step := 48) (j := 7) w8166_0007_piece14 w8166_0007_piece15)

private theorem w8166_0008_piece16 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 16=true := by decide +kernel
private theorem w8166_0008_piece17 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 17=true := by decide +kernel
private theorem w8166_0008 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 8=true :=
  (join_windows (step := 48) (j := 8) w8166_0008_piece16 w8166_0008_piece17)

private theorem w8166_0009_piece18 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 18=true := by decide +kernel
private theorem w8166_0009_piece19 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 48 19=true := by decide +kernel
private theorem w8166_0009 : Machine.window 10 1 Numbers.base8166 PriceData.ledger8166 96 9=true :=
  (join_windows (step := 48) (j := 9) w8166_0009_piece18 w8166_0009_piece19)

theorem batch8166_0000 : Machine.batch 10 1 Numbers.base8166 PriceData.ledger8166 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8166_0000) w8166_0001) w8166_0002) w8166_0003) w8166_0004) w8166_0005) w8166_0006) w8166_0007) w8166_0008) w8166_0009)

private theorem w8161_0000_piece0 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 0=true := by decide +kernel
private theorem w8161_0000_piece1 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 1=true := by decide +kernel
private theorem w8161_0000 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 0=true :=
  (join_windows (step := 48) (j := 0) w8161_0000_piece0 w8161_0000_piece1)

private theorem w8161_0001_piece2 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 2=true := by decide +kernel
private theorem w8161_0001_piece3 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 3=true := by decide +kernel
private theorem w8161_0001 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 1=true :=
  (join_windows (step := 48) (j := 1) w8161_0001_piece2 w8161_0001_piece3)

private theorem w8161_0002_piece4 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 4=true := by decide +kernel
private theorem w8161_0002_piece5 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 5=true := by decide +kernel
private theorem w8161_0002 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 2=true :=
  (join_windows (step := 48) (j := 2) w8161_0002_piece4 w8161_0002_piece5)

private theorem w8161_0003_piece6 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 6=true := by decide +kernel
private theorem w8161_0003_piece7 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 7=true := by decide +kernel
private theorem w8161_0003 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 3=true :=
  (join_windows (step := 48) (j := 3) w8161_0003_piece6 w8161_0003_piece7)

private theorem w8161_0004_piece8 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 8=true := by decide +kernel
private theorem w8161_0004_piece9 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 9=true := by decide +kernel
private theorem w8161_0004 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 4=true :=
  (join_windows (step := 48) (j := 4) w8161_0004_piece8 w8161_0004_piece9)

private theorem w8161_0005_piece10 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 10=true := by decide +kernel
private theorem w8161_0005_piece11 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 11=true := by decide +kernel
private theorem w8161_0005 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 5=true :=
  (join_windows (step := 48) (j := 5) w8161_0005_piece10 w8161_0005_piece11)

private theorem w8161_0006_piece12 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 12=true := by decide +kernel
private theorem w8161_0006_piece13 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 13=true := by decide +kernel
private theorem w8161_0006 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 6=true :=
  (join_windows (step := 48) (j := 6) w8161_0006_piece12 w8161_0006_piece13)

private theorem w8161_0007_piece14 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 14=true := by decide +kernel
private theorem w8161_0007_piece15 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 15=true := by decide +kernel
private theorem w8161_0007 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 7=true :=
  (join_windows (step := 48) (j := 7) w8161_0007_piece14 w8161_0007_piece15)

private theorem w8161_0008_piece16 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 16=true := by decide +kernel
private theorem w8161_0008_piece17 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 17=true := by decide +kernel
private theorem w8161_0008 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 8=true :=
  (join_windows (step := 48) (j := 8) w8161_0008_piece16 w8161_0008_piece17)

private theorem w8161_0009_piece18 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 18=true := by decide +kernel
private theorem w8161_0009_piece19 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 19=true := by decide +kernel
private theorem w8161_0009 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 9=true :=
  (join_windows (step := 48) (j := 9) w8161_0009_piece18 w8161_0009_piece19)

private theorem w8161_0010_piece20 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 20=true := by decide +kernel
private theorem w8161_0010_piece21 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 48 21=true := by decide +kernel
private theorem w8161_0010 : Machine.window 10 1 Numbers.base8161 PriceData.ledger8161 96 10=true :=
  (join_windows (step := 48) (j := 10) w8161_0010_piece20 w8161_0010_piece21)

theorem batch8161_0000 : Machine.batch 10 1 Numbers.base8161 PriceData.ledger8161 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8161_0000) w8161_0001) w8161_0002) w8161_0003) w8161_0004) w8161_0005) w8161_0006) w8161_0007) w8161_0008) w8161_0009) w8161_0010)

private theorem w8159_0000_piece0 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 0=true := by decide +kernel
private theorem w8159_0000_piece1 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 1=true := by decide +kernel
private theorem w8159_0000 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 0=true :=
  (join_windows (step := 48) (j := 0) w8159_0000_piece0 w8159_0000_piece1)

private theorem w8159_0001_piece2 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 2=true := by decide +kernel
private theorem w8159_0001_piece3 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 3=true := by decide +kernel
private theorem w8159_0001 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 1=true :=
  (join_windows (step := 48) (j := 1) w8159_0001_piece2 w8159_0001_piece3)

private theorem w8159_0002_piece4 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 4=true := by decide +kernel
private theorem w8159_0002_piece5 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 5=true := by decide +kernel
private theorem w8159_0002 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 2=true :=
  (join_windows (step := 48) (j := 2) w8159_0002_piece4 w8159_0002_piece5)

private theorem w8159_0003_piece6 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 6=true := by decide +kernel
private theorem w8159_0003_piece7 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 7=true := by decide +kernel
private theorem w8159_0003 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 3=true :=
  (join_windows (step := 48) (j := 3) w8159_0003_piece6 w8159_0003_piece7)

private theorem w8159_0004_piece8 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 8=true := by decide +kernel
private theorem w8159_0004_piece9 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 9=true := by decide +kernel
private theorem w8159_0004 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 4=true :=
  (join_windows (step := 48) (j := 4) w8159_0004_piece8 w8159_0004_piece9)

private theorem w8159_0005_piece10 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 10=true := by decide +kernel
private theorem w8159_0005_piece11 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 11=true := by decide +kernel
private theorem w8159_0005 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 5=true :=
  (join_windows (step := 48) (j := 5) w8159_0005_piece10 w8159_0005_piece11)

private theorem w8159_0006_piece12 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 12=true := by decide +kernel
private theorem w8159_0006_piece13 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 13=true := by decide +kernel
private theorem w8159_0006 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 6=true :=
  (join_windows (step := 48) (j := 6) w8159_0006_piece12 w8159_0006_piece13)

private theorem w8159_0007_piece14 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 14=true := by decide +kernel
private theorem w8159_0007_piece15 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 15=true := by decide +kernel
private theorem w8159_0007 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 7=true :=
  (join_windows (step := 48) (j := 7) w8159_0007_piece14 w8159_0007_piece15)

private theorem w8159_0008_piece16 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 16=true := by decide +kernel
private theorem w8159_0008_piece17 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 17=true := by decide +kernel
private theorem w8159_0008 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 8=true :=
  (join_windows (step := 48) (j := 8) w8159_0008_piece16 w8159_0008_piece17)

private theorem w8159_0009_piece18 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 18=true := by decide +kernel
private theorem w8159_0009_piece19 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 19=true := by decide +kernel
private theorem w8159_0009 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 9=true :=
  (join_windows (step := 48) (j := 9) w8159_0009_piece18 w8159_0009_piece19)

private theorem w8159_0010_piece20 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 20=true := by decide +kernel
private theorem w8159_0010_piece21 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 48 21=true := by decide +kernel
private theorem w8159_0010 : Machine.window 10 1 Numbers.base8159 PriceData.ledger8159 96 10=true :=
  (join_windows (step := 48) (j := 10) w8159_0010_piece20 w8159_0010_piece21)

theorem batch8159_0000 : Machine.batch 10 1 Numbers.base8159 PriceData.ledger8159 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8159_0000) w8159_0001) w8159_0002) w8159_0003) w8159_0004) w8159_0005) w8159_0006) w8159_0007) w8159_0008) w8159_0009) w8159_0010)

private theorem w8152_0000_piece0 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 0=true := by decide +kernel
private theorem w8152_0000_piece1 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 1=true := by decide +kernel
private theorem w8152_0000_piece2 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 2=true := by decide +kernel
private theorem w8152_0000_piece3 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 3=true := by decide +kernel
private theorem w8152_0000 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8152_0000_piece0 w8152_0000_piece1) (join_windows (step := 24) (j := 1) w8152_0000_piece2 w8152_0000_piece3))

private theorem w8152_0001_piece4 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 4=true := by decide +kernel
private theorem w8152_0001_piece5 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 5=true := by decide +kernel
private theorem w8152_0001_piece6 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 6=true := by decide +kernel
private theorem w8152_0001_piece7 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 7=true := by decide +kernel
private theorem w8152_0001 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8152_0001_piece4 w8152_0001_piece5) (join_windows (step := 24) (j := 3) w8152_0001_piece6 w8152_0001_piece7))

private theorem w8152_0002_piece8 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 8=true := by decide +kernel
private theorem w8152_0002_piece9 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 9=true := by decide +kernel
private theorem w8152_0002_piece10 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 10=true := by decide +kernel
private theorem w8152_0002_piece11 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 11=true := by decide +kernel
private theorem w8152_0002 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8152_0002_piece8 w8152_0002_piece9) (join_windows (step := 24) (j := 5) w8152_0002_piece10 w8152_0002_piece11))

private theorem w8152_0003_piece12 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 12=true := by decide +kernel
private theorem w8152_0003_piece13 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 13=true := by decide +kernel
private theorem w8152_0003_piece14 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 14=true := by decide +kernel
private theorem w8152_0003_piece15 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 15=true := by decide +kernel
private theorem w8152_0003 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8152_0003_piece12 w8152_0003_piece13) (join_windows (step := 24) (j := 7) w8152_0003_piece14 w8152_0003_piece15))

private theorem w8152_0004_piece16 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 16=true := by decide +kernel
private theorem w8152_0004_piece17 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 17=true := by decide +kernel
private theorem w8152_0004_piece18 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 18=true := by decide +kernel
private theorem w8152_0004_piece19 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 19=true := by decide +kernel
private theorem w8152_0004 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8152_0004_piece16 w8152_0004_piece17) (join_windows (step := 24) (j := 9) w8152_0004_piece18 w8152_0004_piece19))

private theorem w8152_0005_piece20 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 20=true := by decide +kernel
private theorem w8152_0005_piece21 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 21=true := by decide +kernel
private theorem w8152_0005_piece22 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 22=true := by decide +kernel
private theorem w8152_0005_piece23 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 23=true := by decide +kernel
private theorem w8152_0005 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8152_0005_piece20 w8152_0005_piece21) (join_windows (step := 24) (j := 11) w8152_0005_piece22 w8152_0005_piece23))

private theorem w8152_0006_piece24 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 24=true := by decide +kernel
private theorem w8152_0006_piece25 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 25=true := by decide +kernel
private theorem w8152_0006_piece26 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 26=true := by decide +kernel
private theorem w8152_0006_piece27 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 27=true := by decide +kernel
private theorem w8152_0006 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8152_0006_piece24 w8152_0006_piece25) (join_windows (step := 24) (j := 13) w8152_0006_piece26 w8152_0006_piece27))

private theorem w8152_0007_piece28 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 28=true := by decide +kernel
private theorem w8152_0007_piece29 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 29=true := by decide +kernel
private theorem w8152_0007_piece30 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 30=true := by decide +kernel
private theorem w8152_0007_piece31 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 31=true := by decide +kernel
private theorem w8152_0007 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8152_0007_piece28 w8152_0007_piece29) (join_windows (step := 24) (j := 15) w8152_0007_piece30 w8152_0007_piece31))

private theorem w8152_0008_piece32 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 32=true := by decide +kernel
private theorem w8152_0008_piece33 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 33=true := by decide +kernel
private theorem w8152_0008_piece34 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 34=true := by decide +kernel
private theorem w8152_0008_piece35 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 35=true := by decide +kernel
private theorem w8152_0008 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8152_0008_piece32 w8152_0008_piece33) (join_windows (step := 24) (j := 17) w8152_0008_piece34 w8152_0008_piece35))

private theorem w8152_0009_piece36 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 36=true := by decide +kernel
private theorem w8152_0009_piece37 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 37=true := by decide +kernel
private theorem w8152_0009_piece38 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 38=true := by decide +kernel
private theorem w8152_0009_piece39 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 39=true := by decide +kernel
private theorem w8152_0009 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8152_0009_piece36 w8152_0009_piece37) (join_windows (step := 24) (j := 19) w8152_0009_piece38 w8152_0009_piece39))

private theorem w8152_0010_piece40 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 40=true := by decide +kernel
private theorem w8152_0010_piece41 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 41=true := by decide +kernel
private theorem w8152_0010_piece42 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 42=true := by decide +kernel
private theorem w8152_0010_piece43 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 43=true := by decide +kernel
private theorem w8152_0010 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8152_0010_piece40 w8152_0010_piece41) (join_windows (step := 24) (j := 21) w8152_0010_piece42 w8152_0010_piece43))

private theorem w8152_0011_piece44 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 44=true := by decide +kernel
private theorem w8152_0011_piece45 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 45=true := by decide +kernel
private theorem w8152_0011_piece46 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 46=true := by decide +kernel
private theorem w8152_0011_piece47 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 24 47=true := by decide +kernel
private theorem w8152_0011 : Machine.window 11 1 Numbers.base8152 PriceData.ledger8152 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8152_0011_piece44 w8152_0011_piece45) (join_windows (step := 24) (j := 23) w8152_0011_piece46 w8152_0011_piece47))

theorem batch8152_0000 : Machine.batch 11 1 Numbers.base8152 PriceData.ledger8152 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8152_0000) w8152_0001) w8152_0002) w8152_0003) w8152_0004) w8152_0005) w8152_0006) w8152_0007) w8152_0008) w8152_0009) w8152_0010) w8152_0011)

private theorem w8154_0000_piece0 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 0=true := by decide +kernel
private theorem w8154_0000_piece1 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 1=true := by decide +kernel
private theorem w8154_0000_piece2 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 2=true := by decide +kernel
private theorem w8154_0000_piece3 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 3=true := by decide +kernel
private theorem w8154_0000 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8154_0000_piece0 w8154_0000_piece1) (join_windows (step := 24) (j := 1) w8154_0000_piece2 w8154_0000_piece3))

private theorem w8154_0001_piece4 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 4=true := by decide +kernel
private theorem w8154_0001_piece5 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 5=true := by decide +kernel
private theorem w8154_0001_piece6 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 6=true := by decide +kernel
private theorem w8154_0001_piece7 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 7=true := by decide +kernel
private theorem w8154_0001 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8154_0001_piece4 w8154_0001_piece5) (join_windows (step := 24) (j := 3) w8154_0001_piece6 w8154_0001_piece7))

private theorem w8154_0002_piece8 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 8=true := by decide +kernel
private theorem w8154_0002_piece9 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 9=true := by decide +kernel
private theorem w8154_0002_piece10 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 10=true := by decide +kernel
private theorem w8154_0002_piece11 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 11=true := by decide +kernel
private theorem w8154_0002 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8154_0002_piece8 w8154_0002_piece9) (join_windows (step := 24) (j := 5) w8154_0002_piece10 w8154_0002_piece11))

private theorem w8154_0003_piece12 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 12=true := by decide +kernel
private theorem w8154_0003_piece13 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 13=true := by decide +kernel
private theorem w8154_0003_piece14 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 14=true := by decide +kernel
private theorem w8154_0003_piece15 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 15=true := by decide +kernel
private theorem w8154_0003 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8154_0003_piece12 w8154_0003_piece13) (join_windows (step := 24) (j := 7) w8154_0003_piece14 w8154_0003_piece15))

private theorem w8154_0004_piece16 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 16=true := by decide +kernel
private theorem w8154_0004_piece17 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 17=true := by decide +kernel
private theorem w8154_0004_piece18 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 18=true := by decide +kernel
private theorem w8154_0004_piece19 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 19=true := by decide +kernel
private theorem w8154_0004 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8154_0004_piece16 w8154_0004_piece17) (join_windows (step := 24) (j := 9) w8154_0004_piece18 w8154_0004_piece19))

private theorem w8154_0005_piece20 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 20=true := by decide +kernel
private theorem w8154_0005_piece21 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 21=true := by decide +kernel
private theorem w8154_0005_piece22 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 22=true := by decide +kernel
private theorem w8154_0005_piece23 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 23=true := by decide +kernel
private theorem w8154_0005 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8154_0005_piece20 w8154_0005_piece21) (join_windows (step := 24) (j := 11) w8154_0005_piece22 w8154_0005_piece23))

private theorem w8154_0006_piece24 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 24=true := by decide +kernel
private theorem w8154_0006_piece25 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 25=true := by decide +kernel
private theorem w8154_0006_piece26 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 26=true := by decide +kernel
private theorem w8154_0006_piece27 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 27=true := by decide +kernel
private theorem w8154_0006 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8154_0006_piece24 w8154_0006_piece25) (join_windows (step := 24) (j := 13) w8154_0006_piece26 w8154_0006_piece27))

private theorem w8154_0007_piece28 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 28=true := by decide +kernel
private theorem w8154_0007_piece29 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 29=true := by decide +kernel
private theorem w8154_0007_piece30 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 30=true := by decide +kernel
private theorem w8154_0007_piece31 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 31=true := by decide +kernel
private theorem w8154_0007 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8154_0007_piece28 w8154_0007_piece29) (join_windows (step := 24) (j := 15) w8154_0007_piece30 w8154_0007_piece31))

private theorem w8154_0008_piece32 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 32=true := by decide +kernel
private theorem w8154_0008_piece33 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 33=true := by decide +kernel
private theorem w8154_0008_piece34 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 34=true := by decide +kernel
private theorem w8154_0008_piece35 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 35=true := by decide +kernel
private theorem w8154_0008 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8154_0008_piece32 w8154_0008_piece33) (join_windows (step := 24) (j := 17) w8154_0008_piece34 w8154_0008_piece35))

private theorem w8154_0009_piece36 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 36=true := by decide +kernel
private theorem w8154_0009_piece37 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 37=true := by decide +kernel
private theorem w8154_0009_piece38 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 38=true := by decide +kernel
private theorem w8154_0009_piece39 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 39=true := by decide +kernel
private theorem w8154_0009 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8154_0009_piece36 w8154_0009_piece37) (join_windows (step := 24) (j := 19) w8154_0009_piece38 w8154_0009_piece39))

private theorem w8154_0010_piece40 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 40=true := by decide +kernel
private theorem w8154_0010_piece41 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 41=true := by decide +kernel
private theorem w8154_0010_piece42 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 42=true := by decide +kernel
private theorem w8154_0010_piece43 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 43=true := by decide +kernel
private theorem w8154_0010 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8154_0010_piece40 w8154_0010_piece41) (join_windows (step := 24) (j := 21) w8154_0010_piece42 w8154_0010_piece43))

private theorem w8154_0011_piece44 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 44=true := by decide +kernel
private theorem w8154_0011_piece45 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 45=true := by decide +kernel
private theorem w8154_0011_piece46 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 46=true := by decide +kernel
private theorem w8154_0011_piece47 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 24 47=true := by decide +kernel
private theorem w8154_0011 : Machine.window 11 1 Numbers.base8154 PriceData.ledger8154 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8154_0011_piece44 w8154_0011_piece45) (join_windows (step := 24) (j := 23) w8154_0011_piece46 w8154_0011_piece47))

theorem batch8154_0000 : Machine.batch 11 1 Numbers.base8154 PriceData.ledger8154 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8154_0000) w8154_0001) w8154_0002) w8154_0003) w8154_0004) w8154_0005) w8154_0006) w8154_0007) w8154_0008) w8154_0009) w8154_0010) w8154_0011)

end Levine.BookPair.IntegerChecks
