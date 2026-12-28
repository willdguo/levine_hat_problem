import Levine.BookPairNumbers.Part020
import Levine.BookPairPriceData.Part020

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

private theorem w0103_0000_piece0 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 0=true := by decide +kernel
private theorem w0103_0000_piece1 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 1=true := by decide +kernel
private theorem w0103_0000 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 0=true :=
  (join_windows (step := 48) (j := 0) w0103_0000_piece0 w0103_0000_piece1)

private theorem w0103_0001_piece2 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 2=true := by decide +kernel
private theorem w0103_0001_piece3 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 3=true := by decide +kernel
private theorem w0103_0001 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 1=true :=
  (join_windows (step := 48) (j := 1) w0103_0001_piece2 w0103_0001_piece3)

private theorem w0103_0002_piece4 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 4=true := by decide +kernel
private theorem w0103_0002_piece5 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 5=true := by decide +kernel
private theorem w0103_0002 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 2=true :=
  (join_windows (step := 48) (j := 2) w0103_0002_piece4 w0103_0002_piece5)

private theorem w0103_0003_piece6 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 6=true := by decide +kernel
private theorem w0103_0003_piece7 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 7=true := by decide +kernel
private theorem w0103_0003 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 3=true :=
  (join_windows (step := 48) (j := 3) w0103_0003_piece6 w0103_0003_piece7)

private theorem w0103_0004_piece8 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 8=true := by decide +kernel
private theorem w0103_0004_piece9 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 9=true := by decide +kernel
private theorem w0103_0004 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 4=true :=
  (join_windows (step := 48) (j := 4) w0103_0004_piece8 w0103_0004_piece9)

private theorem w0103_0005_piece10 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 10=true := by decide +kernel
private theorem w0103_0005_piece11 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 11=true := by decide +kernel
private theorem w0103_0005 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 5=true :=
  (join_windows (step := 48) (j := 5) w0103_0005_piece10 w0103_0005_piece11)

private theorem w0103_0006_piece12 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 12=true := by decide +kernel
private theorem w0103_0006_piece13 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 13=true := by decide +kernel
private theorem w0103_0006 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 6=true :=
  (join_windows (step := 48) (j := 6) w0103_0006_piece12 w0103_0006_piece13)

private theorem w0103_0007_piece14 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 14=true := by decide +kernel
private theorem w0103_0007_piece15 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 48 15=true := by decide +kernel
private theorem w0103_0007 : Machine.window 9 0 Numbers.base0103 PriceData.ledger0103 96 7=true :=
  (join_windows (step := 48) (j := 7) w0103_0007_piece14 w0103_0007_piece15)

theorem batch0103_0000 : Machine.batch 9 0 Numbers.base0103 PriceData.ledger0103 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0103_0000) w0103_0001) w0103_0002) w0103_0003) w0103_0004) w0103_0005) w0103_0006) w0103_0007)

private theorem w0100_0000_piece0 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 0=true := by decide +kernel
private theorem w0100_0000_piece1 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 1=true := by decide +kernel
private theorem w0100_0000 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 0=true :=
  (join_windows (step := 48) (j := 0) w0100_0000_piece0 w0100_0000_piece1)

private theorem w0100_0001_piece2 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 2=true := by decide +kernel
private theorem w0100_0001_piece3 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 3=true := by decide +kernel
private theorem w0100_0001 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 1=true :=
  (join_windows (step := 48) (j := 1) w0100_0001_piece2 w0100_0001_piece3)

private theorem w0100_0002_piece4 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 4=true := by decide +kernel
private theorem w0100_0002_piece5 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 5=true := by decide +kernel
private theorem w0100_0002 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 2=true :=
  (join_windows (step := 48) (j := 2) w0100_0002_piece4 w0100_0002_piece5)

private theorem w0100_0003_piece6 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 6=true := by decide +kernel
private theorem w0100_0003_piece7 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 7=true := by decide +kernel
private theorem w0100_0003 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 3=true :=
  (join_windows (step := 48) (j := 3) w0100_0003_piece6 w0100_0003_piece7)

private theorem w0100_0004_piece8 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 8=true := by decide +kernel
private theorem w0100_0004_piece9 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 9=true := by decide +kernel
private theorem w0100_0004 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 4=true :=
  (join_windows (step := 48) (j := 4) w0100_0004_piece8 w0100_0004_piece9)

private theorem w0100_0005_piece10 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 10=true := by decide +kernel
private theorem w0100_0005_piece11 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 11=true := by decide +kernel
private theorem w0100_0005 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 5=true :=
  (join_windows (step := 48) (j := 5) w0100_0005_piece10 w0100_0005_piece11)

private theorem w0100_0006_piece12 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 12=true := by decide +kernel
private theorem w0100_0006_piece13 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 13=true := by decide +kernel
private theorem w0100_0006 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 6=true :=
  (join_windows (step := 48) (j := 6) w0100_0006_piece12 w0100_0006_piece13)

private theorem w0100_0007_piece14 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 14=true := by decide +kernel
private theorem w0100_0007_piece15 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 15=true := by decide +kernel
private theorem w0100_0007 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 7=true :=
  (join_windows (step := 48) (j := 7) w0100_0007_piece14 w0100_0007_piece15)

private theorem w0100_0008_piece16 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 16=true := by decide +kernel
private theorem w0100_0008_piece17 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 17=true := by decide +kernel
private theorem w0100_0008 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 8=true :=
  (join_windows (step := 48) (j := 8) w0100_0008_piece16 w0100_0008_piece17)

private theorem w0100_0009_piece18 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 18=true := by decide +kernel
private theorem w0100_0009_piece19 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 19=true := by decide +kernel
private theorem w0100_0009 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 9=true :=
  (join_windows (step := 48) (j := 9) w0100_0009_piece18 w0100_0009_piece19)

private theorem w0100_0010_piece20 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 20=true := by decide +kernel
private theorem w0100_0010_piece21 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 48 21=true := by decide +kernel
private theorem w0100_0010 : Machine.window 9 0 Numbers.base0100 PriceData.ledger0100 96 10=true :=
  (join_windows (step := 48) (j := 10) w0100_0010_piece20 w0100_0010_piece21)

theorem batch0100_0000 : Machine.batch 9 0 Numbers.base0100 PriceData.ledger0100 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0100_0000) w0100_0001) w0100_0002) w0100_0003) w0100_0004) w0100_0005) w0100_0006) w0100_0007) w0100_0008) w0100_0009) w0100_0010)

private theorem w0104_0000_piece0 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 0=true := by decide +kernel
private theorem w0104_0000_piece1 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 1=true := by decide +kernel
private theorem w0104_0000 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 0=true :=
  (join_windows (step := 48) (j := 0) w0104_0000_piece0 w0104_0000_piece1)

private theorem w0104_0001_piece2 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 2=true := by decide +kernel
private theorem w0104_0001_piece3 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 3=true := by decide +kernel
private theorem w0104_0001 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 1=true :=
  (join_windows (step := 48) (j := 1) w0104_0001_piece2 w0104_0001_piece3)

private theorem w0104_0002_piece4 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 4=true := by decide +kernel
private theorem w0104_0002_piece5 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 5=true := by decide +kernel
private theorem w0104_0002 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 2=true :=
  (join_windows (step := 48) (j := 2) w0104_0002_piece4 w0104_0002_piece5)

private theorem w0104_0003_piece6 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 6=true := by decide +kernel
private theorem w0104_0003_piece7 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 7=true := by decide +kernel
private theorem w0104_0003 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 3=true :=
  (join_windows (step := 48) (j := 3) w0104_0003_piece6 w0104_0003_piece7)

private theorem w0104_0004_piece8 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 8=true := by decide +kernel
private theorem w0104_0004_piece9 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 9=true := by decide +kernel
private theorem w0104_0004 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 4=true :=
  (join_windows (step := 48) (j := 4) w0104_0004_piece8 w0104_0004_piece9)

private theorem w0104_0005_piece10 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 10=true := by decide +kernel
private theorem w0104_0005_piece11 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 11=true := by decide +kernel
private theorem w0104_0005 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 5=true :=
  (join_windows (step := 48) (j := 5) w0104_0005_piece10 w0104_0005_piece11)

private theorem w0104_0006_piece12 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 12=true := by decide +kernel
private theorem w0104_0006_piece13 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 13=true := by decide +kernel
private theorem w0104_0006 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 6=true :=
  (join_windows (step := 48) (j := 6) w0104_0006_piece12 w0104_0006_piece13)

private theorem w0104_0007_piece14 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 14=true := by decide +kernel
private theorem w0104_0007_piece15 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 15=true := by decide +kernel
private theorem w0104_0007 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 7=true :=
  (join_windows (step := 48) (j := 7) w0104_0007_piece14 w0104_0007_piece15)

private theorem w0104_0008_piece16 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 16=true := by decide +kernel
private theorem w0104_0008_piece17 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 17=true := by decide +kernel
private theorem w0104_0008 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 8=true :=
  (join_windows (step := 48) (j := 8) w0104_0008_piece16 w0104_0008_piece17)

private theorem w0104_0009_piece18 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 18=true := by decide +kernel
private theorem w0104_0009_piece19 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 19=true := by decide +kernel
private theorem w0104_0009 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 9=true :=
  (join_windows (step := 48) (j := 9) w0104_0009_piece18 w0104_0009_piece19)

private theorem w0104_0010_piece20 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 20=true := by decide +kernel
private theorem w0104_0010_piece21 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 48 21=true := by decide +kernel
private theorem w0104_0010 : Machine.window 10 0 Numbers.base0104 PriceData.ledger0104 96 10=true :=
  (join_windows (step := 48) (j := 10) w0104_0010_piece20 w0104_0010_piece21)

theorem batch0104_0000 : Machine.batch 10 0 Numbers.base0104 PriceData.ledger0104 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0104_0000) w0104_0001) w0104_0002) w0104_0003) w0104_0004) w0104_0005) w0104_0006) w0104_0007) w0104_0008) w0104_0009) w0104_0010)

private theorem w0101_0000_piece0 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 0=true := by decide +kernel
private theorem w0101_0000_piece1 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 1=true := by decide +kernel
private theorem w0101_0000 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 0=true :=
  (join_windows (step := 48) (j := 0) w0101_0000_piece0 w0101_0000_piece1)

private theorem w0101_0001_piece2 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 2=true := by decide +kernel
private theorem w0101_0001_piece3 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 3=true := by decide +kernel
private theorem w0101_0001 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 1=true :=
  (join_windows (step := 48) (j := 1) w0101_0001_piece2 w0101_0001_piece3)

private theorem w0101_0002_piece4 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 4=true := by decide +kernel
private theorem w0101_0002_piece5 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 5=true := by decide +kernel
private theorem w0101_0002 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 2=true :=
  (join_windows (step := 48) (j := 2) w0101_0002_piece4 w0101_0002_piece5)

private theorem w0101_0003_piece6 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 6=true := by decide +kernel
private theorem w0101_0003_piece7 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 7=true := by decide +kernel
private theorem w0101_0003 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 3=true :=
  (join_windows (step := 48) (j := 3) w0101_0003_piece6 w0101_0003_piece7)

private theorem w0101_0004_piece8 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 8=true := by decide +kernel
private theorem w0101_0004_piece9 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 9=true := by decide +kernel
private theorem w0101_0004 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 4=true :=
  (join_windows (step := 48) (j := 4) w0101_0004_piece8 w0101_0004_piece9)

private theorem w0101_0005_piece10 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 10=true := by decide +kernel
private theorem w0101_0005_piece11 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 11=true := by decide +kernel
private theorem w0101_0005 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 5=true :=
  (join_windows (step := 48) (j := 5) w0101_0005_piece10 w0101_0005_piece11)

private theorem w0101_0006_piece12 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 12=true := by decide +kernel
private theorem w0101_0006_piece13 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 13=true := by decide +kernel
private theorem w0101_0006 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 6=true :=
  (join_windows (step := 48) (j := 6) w0101_0006_piece12 w0101_0006_piece13)

private theorem w0101_0007_piece14 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 14=true := by decide +kernel
private theorem w0101_0007_piece15 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 15=true := by decide +kernel
private theorem w0101_0007 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 7=true :=
  (join_windows (step := 48) (j := 7) w0101_0007_piece14 w0101_0007_piece15)

private theorem w0101_0008_piece16 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 16=true := by decide +kernel
private theorem w0101_0008_piece17 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 17=true := by decide +kernel
private theorem w0101_0008 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 8=true :=
  (join_windows (step := 48) (j := 8) w0101_0008_piece16 w0101_0008_piece17)

private theorem w0101_0009_piece18 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 18=true := by decide +kernel
private theorem w0101_0009_piece19 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 19=true := by decide +kernel
private theorem w0101_0009 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 9=true :=
  (join_windows (step := 48) (j := 9) w0101_0009_piece18 w0101_0009_piece19)

private theorem w0101_0010_piece20 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 20=true := by decide +kernel
private theorem w0101_0010_piece21 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 48 21=true := by decide +kernel
private theorem w0101_0010 : Machine.window 10 0 Numbers.base0101 PriceData.ledger0101 96 10=true :=
  (join_windows (step := 48) (j := 10) w0101_0010_piece20 w0101_0010_piece21)

theorem batch0101_0000 : Machine.batch 10 0 Numbers.base0101 PriceData.ledger0101 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0101_0000) w0101_0001) w0101_0002) w0101_0003) w0101_0004) w0101_0005) w0101_0006) w0101_0007) w0101_0008) w0101_0009) w0101_0010)

private theorem w0102_0000_piece0 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 0=true := by decide +kernel
private theorem w0102_0000_piece1 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 1=true := by decide +kernel
private theorem w0102_0000_piece2 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 2=true := by decide +kernel
private theorem w0102_0000_piece3 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 3=true := by decide +kernel
private theorem w0102_0000 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0102_0000_piece0 w0102_0000_piece1) (join_windows (step := 24) (j := 1) w0102_0000_piece2 w0102_0000_piece3))

private theorem w0102_0001_piece4 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 4=true := by decide +kernel
private theorem w0102_0001_piece5 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 5=true := by decide +kernel
private theorem w0102_0001_piece6 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 6=true := by decide +kernel
private theorem w0102_0001_piece7 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 7=true := by decide +kernel
private theorem w0102_0001 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0102_0001_piece4 w0102_0001_piece5) (join_windows (step := 24) (j := 3) w0102_0001_piece6 w0102_0001_piece7))

private theorem w0102_0002_piece8 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 8=true := by decide +kernel
private theorem w0102_0002_piece9 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 9=true := by decide +kernel
private theorem w0102_0002_piece10 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 10=true := by decide +kernel
private theorem w0102_0002_piece11 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 11=true := by decide +kernel
private theorem w0102_0002 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0102_0002_piece8 w0102_0002_piece9) (join_windows (step := 24) (j := 5) w0102_0002_piece10 w0102_0002_piece11))

private theorem w0102_0003_piece12 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 12=true := by decide +kernel
private theorem w0102_0003_piece13 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 13=true := by decide +kernel
private theorem w0102_0003_piece14 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 14=true := by decide +kernel
private theorem w0102_0003_piece15 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 15=true := by decide +kernel
private theorem w0102_0003 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0102_0003_piece12 w0102_0003_piece13) (join_windows (step := 24) (j := 7) w0102_0003_piece14 w0102_0003_piece15))

private theorem w0102_0004_piece16 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 16=true := by decide +kernel
private theorem w0102_0004_piece17 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 17=true := by decide +kernel
private theorem w0102_0004_piece18 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 18=true := by decide +kernel
private theorem w0102_0004_piece19 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 19=true := by decide +kernel
private theorem w0102_0004 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0102_0004_piece16 w0102_0004_piece17) (join_windows (step := 24) (j := 9) w0102_0004_piece18 w0102_0004_piece19))

private theorem w0102_0005_piece20 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 20=true := by decide +kernel
private theorem w0102_0005_piece21 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 21=true := by decide +kernel
private theorem w0102_0005_piece22 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 22=true := by decide +kernel
private theorem w0102_0005_piece23 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 23=true := by decide +kernel
private theorem w0102_0005 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0102_0005_piece20 w0102_0005_piece21) (join_windows (step := 24) (j := 11) w0102_0005_piece22 w0102_0005_piece23))

private theorem w0102_0006_piece24 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 24=true := by decide +kernel
private theorem w0102_0006_piece25 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 25=true := by decide +kernel
private theorem w0102_0006_piece26 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 26=true := by decide +kernel
private theorem w0102_0006_piece27 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 27=true := by decide +kernel
private theorem w0102_0006 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0102_0006_piece24 w0102_0006_piece25) (join_windows (step := 24) (j := 13) w0102_0006_piece26 w0102_0006_piece27))

private theorem w0102_0007_piece28 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 28=true := by decide +kernel
private theorem w0102_0007_piece29 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 29=true := by decide +kernel
private theorem w0102_0007_piece30 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 30=true := by decide +kernel
private theorem w0102_0007_piece31 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 31=true := by decide +kernel
private theorem w0102_0007 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0102_0007_piece28 w0102_0007_piece29) (join_windows (step := 24) (j := 15) w0102_0007_piece30 w0102_0007_piece31))

private theorem w0102_0008_piece32 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 32=true := by decide +kernel
private theorem w0102_0008_piece33 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 33=true := by decide +kernel
private theorem w0102_0008_piece34 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 34=true := by decide +kernel
private theorem w0102_0008_piece35 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 35=true := by decide +kernel
private theorem w0102_0008 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0102_0008_piece32 w0102_0008_piece33) (join_windows (step := 24) (j := 17) w0102_0008_piece34 w0102_0008_piece35))

private theorem w0102_0009_piece36 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 36=true := by decide +kernel
private theorem w0102_0009_piece37 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 37=true := by decide +kernel
private theorem w0102_0009_piece38 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 38=true := by decide +kernel
private theorem w0102_0009_piece39 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 39=true := by decide +kernel
private theorem w0102_0009 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0102_0009_piece36 w0102_0009_piece37) (join_windows (step := 24) (j := 19) w0102_0009_piece38 w0102_0009_piece39))

private theorem w0102_0010_piece40 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 40=true := by decide +kernel
private theorem w0102_0010_piece41 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 41=true := by decide +kernel
private theorem w0102_0010_piece42 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 42=true := by decide +kernel
private theorem w0102_0010_piece43 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 43=true := by decide +kernel
private theorem w0102_0010 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0102_0010_piece40 w0102_0010_piece41) (join_windows (step := 24) (j := 21) w0102_0010_piece42 w0102_0010_piece43))

private theorem w0102_0011_piece44 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 44=true := by decide +kernel
private theorem w0102_0011_piece45 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 45=true := by decide +kernel
private theorem w0102_0011_piece46 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 46=true := by decide +kernel
private theorem w0102_0011_piece47 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 47=true := by decide +kernel
private theorem w0102_0011 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0102_0011_piece44 w0102_0011_piece45) (join_windows (step := 24) (j := 23) w0102_0011_piece46 w0102_0011_piece47))

private theorem w0102_0012_piece48 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 48=true := by decide +kernel
private theorem w0102_0012_piece49 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 49=true := by decide +kernel
private theorem w0102_0012_piece50 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 50=true := by decide +kernel
private theorem w0102_0012_piece51 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 51=true := by decide +kernel
private theorem w0102_0012 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0102_0012_piece48 w0102_0012_piece49) (join_windows (step := 24) (j := 25) w0102_0012_piece50 w0102_0012_piece51))

private theorem w0102_0013_piece52 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 52=true := by decide +kernel
private theorem w0102_0013_piece53 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 53=true := by decide +kernel
private theorem w0102_0013_piece54 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 54=true := by decide +kernel
private theorem w0102_0013_piece55 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 24 55=true := by decide +kernel
private theorem w0102_0013 : Machine.window 11 0 Numbers.base0102 PriceData.ledger0102 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0102_0013_piece52 w0102_0013_piece53) (join_windows (step := 24) (j := 27) w0102_0013_piece54 w0102_0013_piece55))

theorem batch0102_0000 : Machine.batch 11 0 Numbers.base0102 PriceData.ledger0102 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0102_0000) w0102_0001) w0102_0002) w0102_0003) w0102_0004) w0102_0005) w0102_0006) w0102_0007) w0102_0008) w0102_0009) w0102_0010) w0102_0011) w0102_0012) w0102_0013)

end Levine.BookPair.IntegerChecks
