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

private theorem w8250_0000_piece0 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 0=true := by decide +kernel
private theorem w8250_0000_piece1 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 1=true := by decide +kernel
private theorem w8250_0000 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 0=true :=
  (join_windows (step := 48) (j := 0) w8250_0000_piece0 w8250_0000_piece1)

private theorem w8250_0001_piece2 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 2=true := by decide +kernel
private theorem w8250_0001_piece3 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 3=true := by decide +kernel
private theorem w8250_0001 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 1=true :=
  (join_windows (step := 48) (j := 1) w8250_0001_piece2 w8250_0001_piece3)

private theorem w8250_0002_piece4 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 4=true := by decide +kernel
private theorem w8250_0002_piece5 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 5=true := by decide +kernel
private theorem w8250_0002 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 2=true :=
  (join_windows (step := 48) (j := 2) w8250_0002_piece4 w8250_0002_piece5)

private theorem w8250_0003_piece6 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 6=true := by decide +kernel
private theorem w8250_0003_piece7 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 7=true := by decide +kernel
private theorem w8250_0003 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 3=true :=
  (join_windows (step := 48) (j := 3) w8250_0003_piece6 w8250_0003_piece7)

private theorem w8250_0004_piece8 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 8=true := by decide +kernel
private theorem w8250_0004_piece9 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 9=true := by decide +kernel
private theorem w8250_0004 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 4=true :=
  (join_windows (step := 48) (j := 4) w8250_0004_piece8 w8250_0004_piece9)

private theorem w8250_0005_piece10 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 10=true := by decide +kernel
private theorem w8250_0005_piece11 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 11=true := by decide +kernel
private theorem w8250_0005 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 5=true :=
  (join_windows (step := 48) (j := 5) w8250_0005_piece10 w8250_0005_piece11)

private theorem w8250_0006_piece12 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 12=true := by decide +kernel
private theorem w8250_0006_piece13 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 13=true := by decide +kernel
private theorem w8250_0006 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 6=true :=
  (join_windows (step := 48) (j := 6) w8250_0006_piece12 w8250_0006_piece13)

private theorem w8250_0007_piece14 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 14=true := by decide +kernel
private theorem w8250_0007_piece15 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 15=true := by decide +kernel
private theorem w8250_0007 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 7=true :=
  (join_windows (step := 48) (j := 7) w8250_0007_piece14 w8250_0007_piece15)

private theorem w8250_0008_piece16 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 16=true := by decide +kernel
private theorem w8250_0008_piece17 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 17=true := by decide +kernel
private theorem w8250_0008 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 8=true :=
  (join_windows (step := 48) (j := 8) w8250_0008_piece16 w8250_0008_piece17)

private theorem w8250_0009_piece18 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 18=true := by decide +kernel
private theorem w8250_0009_piece19 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 19=true := by decide +kernel
private theorem w8250_0009 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 9=true :=
  (join_windows (step := 48) (j := 9) w8250_0009_piece18 w8250_0009_piece19)

private theorem w8250_0010_piece20 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 20=true := by decide +kernel
private theorem w8250_0010_piece21 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 48 21=true := by decide +kernel
private theorem w8250_0010 : Machine.window 10 2 Numbers.base8250 PriceData.ledger8250 96 10=true :=
  (join_windows (step := 48) (j := 10) w8250_0010_piece20 w8250_0010_piece21)

theorem batch8250_0000 : Machine.batch 10 2 Numbers.base8250 PriceData.ledger8250 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8250_0000) w8250_0001) w8250_0002) w8250_0003) w8250_0004) w8250_0005) w8250_0006) w8250_0007) w8250_0008) w8250_0009) w8250_0010)

private theorem w8255_0000_piece0 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 0=true := by decide +kernel
private theorem w8255_0000_piece1 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 1=true := by decide +kernel
private theorem w8255_0000 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 0=true :=
  (join_windows (step := 48) (j := 0) w8255_0000_piece0 w8255_0000_piece1)

private theorem w8255_0001_piece2 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 2=true := by decide +kernel
private theorem w8255_0001_piece3 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 3=true := by decide +kernel
private theorem w8255_0001 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 1=true :=
  (join_windows (step := 48) (j := 1) w8255_0001_piece2 w8255_0001_piece3)

private theorem w8255_0002_piece4 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 4=true := by decide +kernel
private theorem w8255_0002_piece5 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 5=true := by decide +kernel
private theorem w8255_0002 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 2=true :=
  (join_windows (step := 48) (j := 2) w8255_0002_piece4 w8255_0002_piece5)

private theorem w8255_0003_piece6 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 6=true := by decide +kernel
private theorem w8255_0003_piece7 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 7=true := by decide +kernel
private theorem w8255_0003 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 3=true :=
  (join_windows (step := 48) (j := 3) w8255_0003_piece6 w8255_0003_piece7)

private theorem w8255_0004_piece8 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 8=true := by decide +kernel
private theorem w8255_0004_piece9 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 9=true := by decide +kernel
private theorem w8255_0004 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 4=true :=
  (join_windows (step := 48) (j := 4) w8255_0004_piece8 w8255_0004_piece9)

private theorem w8255_0005_piece10 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 10=true := by decide +kernel
private theorem w8255_0005_piece11 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 11=true := by decide +kernel
private theorem w8255_0005 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 5=true :=
  (join_windows (step := 48) (j := 5) w8255_0005_piece10 w8255_0005_piece11)

private theorem w8255_0006_piece12 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 12=true := by decide +kernel
private theorem w8255_0006_piece13 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 13=true := by decide +kernel
private theorem w8255_0006 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 6=true :=
  (join_windows (step := 48) (j := 6) w8255_0006_piece12 w8255_0006_piece13)

private theorem w8255_0007_piece14 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 14=true := by decide +kernel
private theorem w8255_0007_piece15 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 15=true := by decide +kernel
private theorem w8255_0007 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 7=true :=
  (join_windows (step := 48) (j := 7) w8255_0007_piece14 w8255_0007_piece15)

private theorem w8255_0008_piece16 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 16=true := by decide +kernel
private theorem w8255_0008_piece17 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 17=true := by decide +kernel
private theorem w8255_0008 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 8=true :=
  (join_windows (step := 48) (j := 8) w8255_0008_piece16 w8255_0008_piece17)

private theorem w8255_0009_piece18 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 18=true := by decide +kernel
private theorem w8255_0009_piece19 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 19=true := by decide +kernel
private theorem w8255_0009 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 9=true :=
  (join_windows (step := 48) (j := 9) w8255_0009_piece18 w8255_0009_piece19)

private theorem w8255_0010_piece20 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 20=true := by decide +kernel
private theorem w8255_0010_piece21 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 48 21=true := by decide +kernel
private theorem w8255_0010 : Machine.window 10 2 Numbers.base8255 PriceData.ledger8255 96 10=true :=
  (join_windows (step := 48) (j := 10) w8255_0010_piece20 w8255_0010_piece21)

theorem batch8255_0000 : Machine.batch 10 2 Numbers.base8255 PriceData.ledger8255 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8255_0000) w8255_0001) w8255_0002) w8255_0003) w8255_0004) w8255_0005) w8255_0006) w8255_0007) w8255_0008) w8255_0009) w8255_0010)

private theorem w8258_0000_piece0 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 0=true := by decide +kernel
private theorem w8258_0000_piece1 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 1=true := by decide +kernel
private theorem w8258_0000 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 0=true :=
  (join_windows (step := 48) (j := 0) w8258_0000_piece0 w8258_0000_piece1)

private theorem w8258_0001_piece2 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 2=true := by decide +kernel
private theorem w8258_0001_piece3 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 3=true := by decide +kernel
private theorem w8258_0001 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 1=true :=
  (join_windows (step := 48) (j := 1) w8258_0001_piece2 w8258_0001_piece3)

private theorem w8258_0002_piece4 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 4=true := by decide +kernel
private theorem w8258_0002_piece5 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 5=true := by decide +kernel
private theorem w8258_0002 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 2=true :=
  (join_windows (step := 48) (j := 2) w8258_0002_piece4 w8258_0002_piece5)

private theorem w8258_0003_piece6 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 6=true := by decide +kernel
private theorem w8258_0003_piece7 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 7=true := by decide +kernel
private theorem w8258_0003 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 3=true :=
  (join_windows (step := 48) (j := 3) w8258_0003_piece6 w8258_0003_piece7)

private theorem w8258_0004_piece8 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 8=true := by decide +kernel
private theorem w8258_0004_piece9 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 9=true := by decide +kernel
private theorem w8258_0004 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 4=true :=
  (join_windows (step := 48) (j := 4) w8258_0004_piece8 w8258_0004_piece9)

private theorem w8258_0005_piece10 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 10=true := by decide +kernel
private theorem w8258_0005_piece11 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 11=true := by decide +kernel
private theorem w8258_0005 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 5=true :=
  (join_windows (step := 48) (j := 5) w8258_0005_piece10 w8258_0005_piece11)

private theorem w8258_0006_piece12 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 12=true := by decide +kernel
private theorem w8258_0006_piece13 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 13=true := by decide +kernel
private theorem w8258_0006 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 6=true :=
  (join_windows (step := 48) (j := 6) w8258_0006_piece12 w8258_0006_piece13)

private theorem w8258_0007_piece14 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 14=true := by decide +kernel
private theorem w8258_0007_piece15 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 15=true := by decide +kernel
private theorem w8258_0007 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 7=true :=
  (join_windows (step := 48) (j := 7) w8258_0007_piece14 w8258_0007_piece15)

private theorem w8258_0008_piece16 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 16=true := by decide +kernel
private theorem w8258_0008_piece17 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 17=true := by decide +kernel
private theorem w8258_0008 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 8=true :=
  (join_windows (step := 48) (j := 8) w8258_0008_piece16 w8258_0008_piece17)

private theorem w8258_0009_piece18 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 18=true := by decide +kernel
private theorem w8258_0009_piece19 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 19=true := by decide +kernel
private theorem w8258_0009 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 9=true :=
  (join_windows (step := 48) (j := 9) w8258_0009_piece18 w8258_0009_piece19)

private theorem w8258_0010_piece20 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 20=true := by decide +kernel
private theorem w8258_0010_piece21 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 21=true := by decide +kernel
private theorem w8258_0010 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 10=true :=
  (join_windows (step := 48) (j := 10) w8258_0010_piece20 w8258_0010_piece21)

private theorem w8258_0011_piece22 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 22=true := by decide +kernel
private theorem w8258_0011_piece23 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 48 23=true := by decide +kernel
private theorem w8258_0011 : Machine.window 10 2 Numbers.base8258 PriceData.ledger8258 96 11=true :=
  (join_windows (step := 48) (j := 11) w8258_0011_piece22 w8258_0011_piece23)

theorem batch8258_0000 : Machine.batch 10 2 Numbers.base8258 PriceData.ledger8258 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8258_0000) w8258_0001) w8258_0002) w8258_0003) w8258_0004) w8258_0005) w8258_0006) w8258_0007) w8258_0008) w8258_0009) w8258_0010) w8258_0011)

private theorem w8254_0000_piece0 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 0=true := by decide +kernel
private theorem w8254_0000_piece1 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 1=true := by decide +kernel
private theorem w8254_0000 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 0=true :=
  (join_windows (step := 48) (j := 0) w8254_0000_piece0 w8254_0000_piece1)

private theorem w8254_0001_piece2 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 2=true := by decide +kernel
private theorem w8254_0001_piece3 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 3=true := by decide +kernel
private theorem w8254_0001 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 1=true :=
  (join_windows (step := 48) (j := 1) w8254_0001_piece2 w8254_0001_piece3)

private theorem w8254_0002_piece4 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 4=true := by decide +kernel
private theorem w8254_0002_piece5 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 5=true := by decide +kernel
private theorem w8254_0002 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 2=true :=
  (join_windows (step := 48) (j := 2) w8254_0002_piece4 w8254_0002_piece5)

private theorem w8254_0003_piece6 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 6=true := by decide +kernel
private theorem w8254_0003_piece7 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 7=true := by decide +kernel
private theorem w8254_0003 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 3=true :=
  (join_windows (step := 48) (j := 3) w8254_0003_piece6 w8254_0003_piece7)

private theorem w8254_0004_piece8 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 8=true := by decide +kernel
private theorem w8254_0004_piece9 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 9=true := by decide +kernel
private theorem w8254_0004 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 4=true :=
  (join_windows (step := 48) (j := 4) w8254_0004_piece8 w8254_0004_piece9)

private theorem w8254_0005_piece10 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 10=true := by decide +kernel
private theorem w8254_0005_piece11 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 11=true := by decide +kernel
private theorem w8254_0005 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 5=true :=
  (join_windows (step := 48) (j := 5) w8254_0005_piece10 w8254_0005_piece11)

private theorem w8254_0006_piece12 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 12=true := by decide +kernel
private theorem w8254_0006_piece13 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 13=true := by decide +kernel
private theorem w8254_0006 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 6=true :=
  (join_windows (step := 48) (j := 6) w8254_0006_piece12 w8254_0006_piece13)

private theorem w8254_0007_piece14 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 14=true := by decide +kernel
private theorem w8254_0007_piece15 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 15=true := by decide +kernel
private theorem w8254_0007 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 7=true :=
  (join_windows (step := 48) (j := 7) w8254_0007_piece14 w8254_0007_piece15)

private theorem w8254_0008_piece16 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 16=true := by decide +kernel
private theorem w8254_0008_piece17 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 17=true := by decide +kernel
private theorem w8254_0008 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 8=true :=
  (join_windows (step := 48) (j := 8) w8254_0008_piece16 w8254_0008_piece17)

private theorem w8254_0009_piece18 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 18=true := by decide +kernel
private theorem w8254_0009_piece19 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 19=true := by decide +kernel
private theorem w8254_0009 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 9=true :=
  (join_windows (step := 48) (j := 9) w8254_0009_piece18 w8254_0009_piece19)

private theorem w8254_0010_piece20 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 20=true := by decide +kernel
private theorem w8254_0010_piece21 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 21=true := by decide +kernel
private theorem w8254_0010 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 10=true :=
  (join_windows (step := 48) (j := 10) w8254_0010_piece20 w8254_0010_piece21)

private theorem w8254_0011_piece22 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 22=true := by decide +kernel
private theorem w8254_0011_piece23 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 48 23=true := by decide +kernel
private theorem w8254_0011 : Machine.window 10 2 Numbers.base8254 PriceData.ledger8254 96 11=true :=
  (join_windows (step := 48) (j := 11) w8254_0011_piece22 w8254_0011_piece23)

theorem batch8254_0000 : Machine.batch 10 2 Numbers.base8254 PriceData.ledger8254 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8254_0000) w8254_0001) w8254_0002) w8254_0003) w8254_0004) w8254_0005) w8254_0006) w8254_0007) w8254_0008) w8254_0009) w8254_0010) w8254_0011)

private theorem w8259_0000_piece0 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 0=true := by decide +kernel
private theorem w8259_0000_piece1 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 1=true := by decide +kernel
private theorem w8259_0000 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 0=true :=
  (join_windows (step := 48) (j := 0) w8259_0000_piece0 w8259_0000_piece1)

private theorem w8259_0001_piece2 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 2=true := by decide +kernel
private theorem w8259_0001_piece3 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 3=true := by decide +kernel
private theorem w8259_0001 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 1=true :=
  (join_windows (step := 48) (j := 1) w8259_0001_piece2 w8259_0001_piece3)

private theorem w8259_0002_piece4 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 4=true := by decide +kernel
private theorem w8259_0002_piece5 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 5=true := by decide +kernel
private theorem w8259_0002 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 2=true :=
  (join_windows (step := 48) (j := 2) w8259_0002_piece4 w8259_0002_piece5)

private theorem w8259_0003_piece6 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 6=true := by decide +kernel
private theorem w8259_0003_piece7 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 7=true := by decide +kernel
private theorem w8259_0003 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 3=true :=
  (join_windows (step := 48) (j := 3) w8259_0003_piece6 w8259_0003_piece7)

private theorem w8259_0004_piece8 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 8=true := by decide +kernel
private theorem w8259_0004_piece9 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 9=true := by decide +kernel
private theorem w8259_0004 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 4=true :=
  (join_windows (step := 48) (j := 4) w8259_0004_piece8 w8259_0004_piece9)

private theorem w8259_0005_piece10 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 10=true := by decide +kernel
private theorem w8259_0005_piece11 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 11=true := by decide +kernel
private theorem w8259_0005 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 5=true :=
  (join_windows (step := 48) (j := 5) w8259_0005_piece10 w8259_0005_piece11)

private theorem w8259_0006_piece12 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 12=true := by decide +kernel
private theorem w8259_0006_piece13 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 13=true := by decide +kernel
private theorem w8259_0006 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 6=true :=
  (join_windows (step := 48) (j := 6) w8259_0006_piece12 w8259_0006_piece13)

private theorem w8259_0007_piece14 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 14=true := by decide +kernel
private theorem w8259_0007_piece15 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 15=true := by decide +kernel
private theorem w8259_0007 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 7=true :=
  (join_windows (step := 48) (j := 7) w8259_0007_piece14 w8259_0007_piece15)

private theorem w8259_0008_piece16 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 16=true := by decide +kernel
private theorem w8259_0008_piece17 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 17=true := by decide +kernel
private theorem w8259_0008 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 8=true :=
  (join_windows (step := 48) (j := 8) w8259_0008_piece16 w8259_0008_piece17)

private theorem w8259_0009_piece18 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 18=true := by decide +kernel
private theorem w8259_0009_piece19 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 19=true := by decide +kernel
private theorem w8259_0009 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 9=true :=
  (join_windows (step := 48) (j := 9) w8259_0009_piece18 w8259_0009_piece19)

private theorem w8259_0010_piece20 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 20=true := by decide +kernel
private theorem w8259_0010_piece21 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 21=true := by decide +kernel
private theorem w8259_0010 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 10=true :=
  (join_windows (step := 48) (j := 10) w8259_0010_piece20 w8259_0010_piece21)

private theorem w8259_0011_piece22 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 22=true := by decide +kernel
private theorem w8259_0011_piece23 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 23=true := by decide +kernel
private theorem w8259_0011 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 11=true :=
  (join_windows (step := 48) (j := 11) w8259_0011_piece22 w8259_0011_piece23)

private theorem w8259_0012_piece24 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 24=true := by decide +kernel
private theorem w8259_0012_piece25 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 48 25=true := by decide +kernel
private theorem w8259_0012 : Machine.window 10 2 Numbers.base8259 PriceData.ledger8259 96 12=true :=
  (join_windows (step := 48) (j := 12) w8259_0012_piece24 w8259_0012_piece25)

theorem batch8259_0000 : Machine.batch 10 2 Numbers.base8259 PriceData.ledger8259 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8259_0000) w8259_0001) w8259_0002) w8259_0003) w8259_0004) w8259_0005) w8259_0006) w8259_0007) w8259_0008) w8259_0009) w8259_0010) w8259_0011) w8259_0012)

end Levine.BookPair.IntegerChecks
