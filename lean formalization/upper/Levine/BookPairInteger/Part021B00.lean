import Levine.BookPairNumbers.Part021
import Levine.BookPairPriceData.Part021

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

private theorem w0111_0000_piece0 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 0=true := by decide +kernel
private theorem w0111_0000_piece1 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 1=true := by decide +kernel
private theorem w0111_0000 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 0=true :=
  (join_windows (step := 48) (j := 0) w0111_0000_piece0 w0111_0000_piece1)

private theorem w0111_0001_piece2 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 2=true := by decide +kernel
private theorem w0111_0001_piece3 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 3=true := by decide +kernel
private theorem w0111_0001 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 1=true :=
  (join_windows (step := 48) (j := 1) w0111_0001_piece2 w0111_0001_piece3)

private theorem w0111_0002_piece4 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 4=true := by decide +kernel
private theorem w0111_0002_piece5 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 5=true := by decide +kernel
private theorem w0111_0002 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 2=true :=
  (join_windows (step := 48) (j := 2) w0111_0002_piece4 w0111_0002_piece5)

private theorem w0111_0003_piece6 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 6=true := by decide +kernel
private theorem w0111_0003_piece7 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 7=true := by decide +kernel
private theorem w0111_0003 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 3=true :=
  (join_windows (step := 48) (j := 3) w0111_0003_piece6 w0111_0003_piece7)

private theorem w0111_0004_piece8 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 8=true := by decide +kernel
private theorem w0111_0004_piece9 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 9=true := by decide +kernel
private theorem w0111_0004 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 4=true :=
  (join_windows (step := 48) (j := 4) w0111_0004_piece8 w0111_0004_piece9)

private theorem w0111_0005_piece10 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 10=true := by decide +kernel
private theorem w0111_0005_piece11 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 11=true := by decide +kernel
private theorem w0111_0005 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 5=true :=
  (join_windows (step := 48) (j := 5) w0111_0005_piece10 w0111_0005_piece11)

private theorem w0111_0006_piece12 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 12=true := by decide +kernel
private theorem w0111_0006_piece13 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 13=true := by decide +kernel
private theorem w0111_0006 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 6=true :=
  (join_windows (step := 48) (j := 6) w0111_0006_piece12 w0111_0006_piece13)

private theorem w0111_0007_piece14 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 14=true := by decide +kernel
private theorem w0111_0007_piece15 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 15=true := by decide +kernel
private theorem w0111_0007 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 7=true :=
  (join_windows (step := 48) (j := 7) w0111_0007_piece14 w0111_0007_piece15)

private theorem w0111_0008_piece16 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 16=true := by decide +kernel
private theorem w0111_0008_piece17 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 17=true := by decide +kernel
private theorem w0111_0008 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 8=true :=
  (join_windows (step := 48) (j := 8) w0111_0008_piece16 w0111_0008_piece17)

private theorem w0111_0009_piece18 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 18=true := by decide +kernel
private theorem w0111_0009_piece19 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 48 19=true := by decide +kernel
private theorem w0111_0009 : Machine.window 10 0 Numbers.base0111 PriceData.ledger0111 96 9=true :=
  (join_windows (step := 48) (j := 9) w0111_0009_piece18 w0111_0009_piece19)

theorem batch0111_0000 : Machine.batch 10 0 Numbers.base0111 PriceData.ledger0111 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0111_0000) w0111_0001) w0111_0002) w0111_0003) w0111_0004) w0111_0005) w0111_0006) w0111_0007) w0111_0008) w0111_0009)

private theorem w0108_0000_piece0 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 0=true := by decide +kernel
private theorem w0108_0000_piece1 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 1=true := by decide +kernel
private theorem w0108_0000 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 0=true :=
  (join_windows (step := 48) (j := 0) w0108_0000_piece0 w0108_0000_piece1)

private theorem w0108_0001_piece2 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 2=true := by decide +kernel
private theorem w0108_0001_piece3 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 3=true := by decide +kernel
private theorem w0108_0001 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 1=true :=
  (join_windows (step := 48) (j := 1) w0108_0001_piece2 w0108_0001_piece3)

private theorem w0108_0002_piece4 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 4=true := by decide +kernel
private theorem w0108_0002_piece5 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 5=true := by decide +kernel
private theorem w0108_0002 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 2=true :=
  (join_windows (step := 48) (j := 2) w0108_0002_piece4 w0108_0002_piece5)

private theorem w0108_0003_piece6 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 6=true := by decide +kernel
private theorem w0108_0003_piece7 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 7=true := by decide +kernel
private theorem w0108_0003 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 3=true :=
  (join_windows (step := 48) (j := 3) w0108_0003_piece6 w0108_0003_piece7)

private theorem w0108_0004_piece8 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 8=true := by decide +kernel
private theorem w0108_0004_piece9 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 9=true := by decide +kernel
private theorem w0108_0004 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 4=true :=
  (join_windows (step := 48) (j := 4) w0108_0004_piece8 w0108_0004_piece9)

private theorem w0108_0005_piece10 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 10=true := by decide +kernel
private theorem w0108_0005_piece11 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 11=true := by decide +kernel
private theorem w0108_0005 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 5=true :=
  (join_windows (step := 48) (j := 5) w0108_0005_piece10 w0108_0005_piece11)

private theorem w0108_0006_piece12 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 12=true := by decide +kernel
private theorem w0108_0006_piece13 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 13=true := by decide +kernel
private theorem w0108_0006 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 6=true :=
  (join_windows (step := 48) (j := 6) w0108_0006_piece12 w0108_0006_piece13)

private theorem w0108_0007_piece14 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 14=true := by decide +kernel
private theorem w0108_0007_piece15 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 15=true := by decide +kernel
private theorem w0108_0007 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 7=true :=
  (join_windows (step := 48) (j := 7) w0108_0007_piece14 w0108_0007_piece15)

private theorem w0108_0008_piece16 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 16=true := by decide +kernel
private theorem w0108_0008_piece17 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 17=true := by decide +kernel
private theorem w0108_0008 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 8=true :=
  (join_windows (step := 48) (j := 8) w0108_0008_piece16 w0108_0008_piece17)

private theorem w0108_0009_piece18 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 18=true := by decide +kernel
private theorem w0108_0009_piece19 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 48 19=true := by decide +kernel
private theorem w0108_0009 : Machine.window 10 0 Numbers.base0108 PriceData.ledger0108 96 9=true :=
  (join_windows (step := 48) (j := 9) w0108_0009_piece18 w0108_0009_piece19)

theorem batch0108_0000 : Machine.batch 10 0 Numbers.base0108 PriceData.ledger0108 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0108_0000) w0108_0001) w0108_0002) w0108_0003) w0108_0004) w0108_0005) w0108_0006) w0108_0007) w0108_0008) w0108_0009)

private theorem w0110_0000_piece0 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 0=true := by decide +kernel
private theorem w0110_0000_piece1 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 1=true := by decide +kernel
private theorem w0110_0000 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 0=true :=
  (join_windows (step := 48) (j := 0) w0110_0000_piece0 w0110_0000_piece1)

private theorem w0110_0001_piece2 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 2=true := by decide +kernel
private theorem w0110_0001_piece3 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 3=true := by decide +kernel
private theorem w0110_0001 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 1=true :=
  (join_windows (step := 48) (j := 1) w0110_0001_piece2 w0110_0001_piece3)

private theorem w0110_0002_piece4 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 4=true := by decide +kernel
private theorem w0110_0002_piece5 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 5=true := by decide +kernel
private theorem w0110_0002 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 2=true :=
  (join_windows (step := 48) (j := 2) w0110_0002_piece4 w0110_0002_piece5)

private theorem w0110_0003_piece6 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 6=true := by decide +kernel
private theorem w0110_0003_piece7 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 7=true := by decide +kernel
private theorem w0110_0003 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 3=true :=
  (join_windows (step := 48) (j := 3) w0110_0003_piece6 w0110_0003_piece7)

private theorem w0110_0004_piece8 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 8=true := by decide +kernel
private theorem w0110_0004_piece9 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 9=true := by decide +kernel
private theorem w0110_0004 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 4=true :=
  (join_windows (step := 48) (j := 4) w0110_0004_piece8 w0110_0004_piece9)

private theorem w0110_0005_piece10 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 10=true := by decide +kernel
private theorem w0110_0005_piece11 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 11=true := by decide +kernel
private theorem w0110_0005 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 5=true :=
  (join_windows (step := 48) (j := 5) w0110_0005_piece10 w0110_0005_piece11)

private theorem w0110_0006_piece12 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 12=true := by decide +kernel
private theorem w0110_0006_piece13 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 13=true := by decide +kernel
private theorem w0110_0006 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 6=true :=
  (join_windows (step := 48) (j := 6) w0110_0006_piece12 w0110_0006_piece13)

private theorem w0110_0007_piece14 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 14=true := by decide +kernel
private theorem w0110_0007_piece15 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 15=true := by decide +kernel
private theorem w0110_0007 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 7=true :=
  (join_windows (step := 48) (j := 7) w0110_0007_piece14 w0110_0007_piece15)

private theorem w0110_0008_piece16 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 16=true := by decide +kernel
private theorem w0110_0008_piece17 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 17=true := by decide +kernel
private theorem w0110_0008 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 8=true :=
  (join_windows (step := 48) (j := 8) w0110_0008_piece16 w0110_0008_piece17)

private theorem w0110_0009_piece18 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 18=true := by decide +kernel
private theorem w0110_0009_piece19 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 19=true := by decide +kernel
private theorem w0110_0009 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 9=true :=
  (join_windows (step := 48) (j := 9) w0110_0009_piece18 w0110_0009_piece19)

private theorem w0110_0010_piece20 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 20=true := by decide +kernel
private theorem w0110_0010_piece21 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 48 21=true := by decide +kernel
private theorem w0110_0010 : Machine.window 10 0 Numbers.base0110 PriceData.ledger0110 96 10=true :=
  (join_windows (step := 48) (j := 10) w0110_0010_piece20 w0110_0010_piece21)

theorem batch0110_0000 : Machine.batch 10 0 Numbers.base0110 PriceData.ledger0110 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0110_0000) w0110_0001) w0110_0002) w0110_0003) w0110_0004) w0110_0005) w0110_0006) w0110_0007) w0110_0008) w0110_0009) w0110_0010)

private theorem w0106_0000_piece0 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 0=true := by decide +kernel
private theorem w0106_0000_piece1 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 1=true := by decide +kernel
private theorem w0106_0000 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 0=true :=
  (join_windows (step := 48) (j := 0) w0106_0000_piece0 w0106_0000_piece1)

private theorem w0106_0001_piece2 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 2=true := by decide +kernel
private theorem w0106_0001_piece3 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 3=true := by decide +kernel
private theorem w0106_0001 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 1=true :=
  (join_windows (step := 48) (j := 1) w0106_0001_piece2 w0106_0001_piece3)

private theorem w0106_0002_piece4 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 4=true := by decide +kernel
private theorem w0106_0002_piece5 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 5=true := by decide +kernel
private theorem w0106_0002 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 2=true :=
  (join_windows (step := 48) (j := 2) w0106_0002_piece4 w0106_0002_piece5)

private theorem w0106_0003_piece6 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 6=true := by decide +kernel
private theorem w0106_0003_piece7 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 7=true := by decide +kernel
private theorem w0106_0003 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 3=true :=
  (join_windows (step := 48) (j := 3) w0106_0003_piece6 w0106_0003_piece7)

private theorem w0106_0004_piece8 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 8=true := by decide +kernel
private theorem w0106_0004_piece9 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 9=true := by decide +kernel
private theorem w0106_0004 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 4=true :=
  (join_windows (step := 48) (j := 4) w0106_0004_piece8 w0106_0004_piece9)

private theorem w0106_0005_piece10 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 10=true := by decide +kernel
private theorem w0106_0005_piece11 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 11=true := by decide +kernel
private theorem w0106_0005 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 5=true :=
  (join_windows (step := 48) (j := 5) w0106_0005_piece10 w0106_0005_piece11)

private theorem w0106_0006_piece12 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 12=true := by decide +kernel
private theorem w0106_0006_piece13 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 13=true := by decide +kernel
private theorem w0106_0006 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 6=true :=
  (join_windows (step := 48) (j := 6) w0106_0006_piece12 w0106_0006_piece13)

private theorem w0106_0007_piece14 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 14=true := by decide +kernel
private theorem w0106_0007_piece15 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 15=true := by decide +kernel
private theorem w0106_0007 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 7=true :=
  (join_windows (step := 48) (j := 7) w0106_0007_piece14 w0106_0007_piece15)

private theorem w0106_0008_piece16 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 16=true := by decide +kernel
private theorem w0106_0008_piece17 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 17=true := by decide +kernel
private theorem w0106_0008 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 8=true :=
  (join_windows (step := 48) (j := 8) w0106_0008_piece16 w0106_0008_piece17)

private theorem w0106_0009_piece18 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 18=true := by decide +kernel
private theorem w0106_0009_piece19 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 19=true := by decide +kernel
private theorem w0106_0009 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 9=true :=
  (join_windows (step := 48) (j := 9) w0106_0009_piece18 w0106_0009_piece19)

private theorem w0106_0010_piece20 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 20=true := by decide +kernel
private theorem w0106_0010_piece21 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 48 21=true := by decide +kernel
private theorem w0106_0010 : Machine.window 10 0 Numbers.base0106 PriceData.ledger0106 96 10=true :=
  (join_windows (step := 48) (j := 10) w0106_0010_piece20 w0106_0010_piece21)

theorem batch0106_0000 : Machine.batch 10 0 Numbers.base0106 PriceData.ledger0106 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0106_0000) w0106_0001) w0106_0002) w0106_0003) w0106_0004) w0106_0005) w0106_0006) w0106_0007) w0106_0008) w0106_0009) w0106_0010)

private theorem w0121_0000_piece0 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 0=true := by decide +kernel
private theorem w0121_0000_piece1 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 1=true := by decide +kernel
private theorem w0121_0000 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 0=true :=
  (join_windows (step := 48) (j := 0) w0121_0000_piece0 w0121_0000_piece1)

private theorem w0121_0001_piece2 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 2=true := by decide +kernel
private theorem w0121_0001_piece3 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 3=true := by decide +kernel
private theorem w0121_0001 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 1=true :=
  (join_windows (step := 48) (j := 1) w0121_0001_piece2 w0121_0001_piece3)

private theorem w0121_0002_piece4 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 4=true := by decide +kernel
private theorem w0121_0002_piece5 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 5=true := by decide +kernel
private theorem w0121_0002 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 2=true :=
  (join_windows (step := 48) (j := 2) w0121_0002_piece4 w0121_0002_piece5)

private theorem w0121_0003_piece6 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 6=true := by decide +kernel
private theorem w0121_0003_piece7 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 7=true := by decide +kernel
private theorem w0121_0003 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 3=true :=
  (join_windows (step := 48) (j := 3) w0121_0003_piece6 w0121_0003_piece7)

private theorem w0121_0004_piece8 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 8=true := by decide +kernel
private theorem w0121_0004_piece9 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 9=true := by decide +kernel
private theorem w0121_0004 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 4=true :=
  (join_windows (step := 48) (j := 4) w0121_0004_piece8 w0121_0004_piece9)

private theorem w0121_0005_piece10 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 10=true := by decide +kernel
private theorem w0121_0005_piece11 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 11=true := by decide +kernel
private theorem w0121_0005 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 5=true :=
  (join_windows (step := 48) (j := 5) w0121_0005_piece10 w0121_0005_piece11)

private theorem w0121_0006_piece12 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 12=true := by decide +kernel
private theorem w0121_0006_piece13 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 13=true := by decide +kernel
private theorem w0121_0006 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 6=true :=
  (join_windows (step := 48) (j := 6) w0121_0006_piece12 w0121_0006_piece13)

private theorem w0121_0007_piece14 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 14=true := by decide +kernel
private theorem w0121_0007_piece15 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 15=true := by decide +kernel
private theorem w0121_0007 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 7=true :=
  (join_windows (step := 48) (j := 7) w0121_0007_piece14 w0121_0007_piece15)

private theorem w0121_0008_piece16 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 16=true := by decide +kernel
private theorem w0121_0008_piece17 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 17=true := by decide +kernel
private theorem w0121_0008 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 8=true :=
  (join_windows (step := 48) (j := 8) w0121_0008_piece16 w0121_0008_piece17)

private theorem w0121_0009_piece18 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 18=true := by decide +kernel
private theorem w0121_0009_piece19 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 19=true := by decide +kernel
private theorem w0121_0009 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 9=true :=
  (join_windows (step := 48) (j := 9) w0121_0009_piece18 w0121_0009_piece19)

private theorem w0121_0010_piece20 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 20=true := by decide +kernel
private theorem w0121_0010_piece21 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 48 21=true := by decide +kernel
private theorem w0121_0010 : Machine.window 10 0 Numbers.base0121 PriceData.ledger0121 96 10=true :=
  (join_windows (step := 48) (j := 10) w0121_0010_piece20 w0121_0010_piece21)

theorem batch0121_0000 : Machine.batch 10 0 Numbers.base0121 PriceData.ledger0121 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0121_0000) w0121_0001) w0121_0002) w0121_0003) w0121_0004) w0121_0005) w0121_0006) w0121_0007) w0121_0008) w0121_0009) w0121_0010)

private theorem w0112_0000_piece0 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 0=true := by decide +kernel
private theorem w0112_0000_piece1 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 1=true := by decide +kernel
private theorem w0112_0000_piece2 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 2=true := by decide +kernel
private theorem w0112_0000_piece3 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 3=true := by decide +kernel
private theorem w0112_0000 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0112_0000_piece0 w0112_0000_piece1) (join_windows (step := 24) (j := 1) w0112_0000_piece2 w0112_0000_piece3))

private theorem w0112_0001_piece4 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 4=true := by decide +kernel
private theorem w0112_0001_piece5 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 5=true := by decide +kernel
private theorem w0112_0001_piece6 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 6=true := by decide +kernel
private theorem w0112_0001_piece7 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 7=true := by decide +kernel
private theorem w0112_0001 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0112_0001_piece4 w0112_0001_piece5) (join_windows (step := 24) (j := 3) w0112_0001_piece6 w0112_0001_piece7))

private theorem w0112_0002_piece8 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 8=true := by decide +kernel
private theorem w0112_0002_piece9 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 9=true := by decide +kernel
private theorem w0112_0002_piece10 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 10=true := by decide +kernel
private theorem w0112_0002_piece11 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 11=true := by decide +kernel
private theorem w0112_0002 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0112_0002_piece8 w0112_0002_piece9) (join_windows (step := 24) (j := 5) w0112_0002_piece10 w0112_0002_piece11))

private theorem w0112_0003_piece12 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 12=true := by decide +kernel
private theorem w0112_0003_piece13 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 13=true := by decide +kernel
private theorem w0112_0003_piece14 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 14=true := by decide +kernel
private theorem w0112_0003_piece15 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 15=true := by decide +kernel
private theorem w0112_0003 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0112_0003_piece12 w0112_0003_piece13) (join_windows (step := 24) (j := 7) w0112_0003_piece14 w0112_0003_piece15))

private theorem w0112_0004_piece16 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 16=true := by decide +kernel
private theorem w0112_0004_piece17 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 17=true := by decide +kernel
private theorem w0112_0004_piece18 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 18=true := by decide +kernel
private theorem w0112_0004_piece19 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 19=true := by decide +kernel
private theorem w0112_0004 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0112_0004_piece16 w0112_0004_piece17) (join_windows (step := 24) (j := 9) w0112_0004_piece18 w0112_0004_piece19))

private theorem w0112_0005_piece20 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 20=true := by decide +kernel
private theorem w0112_0005_piece21 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 21=true := by decide +kernel
private theorem w0112_0005_piece22 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 22=true := by decide +kernel
private theorem w0112_0005_piece23 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 23=true := by decide +kernel
private theorem w0112_0005 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0112_0005_piece20 w0112_0005_piece21) (join_windows (step := 24) (j := 11) w0112_0005_piece22 w0112_0005_piece23))

private theorem w0112_0006_piece24 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 24=true := by decide +kernel
private theorem w0112_0006_piece25 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 25=true := by decide +kernel
private theorem w0112_0006_piece26 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 26=true := by decide +kernel
private theorem w0112_0006_piece27 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 27=true := by decide +kernel
private theorem w0112_0006 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0112_0006_piece24 w0112_0006_piece25) (join_windows (step := 24) (j := 13) w0112_0006_piece26 w0112_0006_piece27))

private theorem w0112_0007_piece28 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 28=true := by decide +kernel
private theorem w0112_0007_piece29 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 29=true := by decide +kernel
private theorem w0112_0007_piece30 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 30=true := by decide +kernel
private theorem w0112_0007_piece31 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 31=true := by decide +kernel
private theorem w0112_0007 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0112_0007_piece28 w0112_0007_piece29) (join_windows (step := 24) (j := 15) w0112_0007_piece30 w0112_0007_piece31))

private theorem w0112_0008_piece32 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 32=true := by decide +kernel
private theorem w0112_0008_piece33 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 33=true := by decide +kernel
private theorem w0112_0008_piece34 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 34=true := by decide +kernel
private theorem w0112_0008_piece35 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 35=true := by decide +kernel
private theorem w0112_0008 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0112_0008_piece32 w0112_0008_piece33) (join_windows (step := 24) (j := 17) w0112_0008_piece34 w0112_0008_piece35))

private theorem w0112_0009_piece36 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 36=true := by decide +kernel
private theorem w0112_0009_piece37 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 37=true := by decide +kernel
private theorem w0112_0009_piece38 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 38=true := by decide +kernel
private theorem w0112_0009_piece39 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 39=true := by decide +kernel
private theorem w0112_0009 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0112_0009_piece36 w0112_0009_piece37) (join_windows (step := 24) (j := 19) w0112_0009_piece38 w0112_0009_piece39))

private theorem w0112_0010_piece40 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 40=true := by decide +kernel
private theorem w0112_0010_piece41 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 41=true := by decide +kernel
private theorem w0112_0010_piece42 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 42=true := by decide +kernel
private theorem w0112_0010_piece43 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 43=true := by decide +kernel
private theorem w0112_0010 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0112_0010_piece40 w0112_0010_piece41) (join_windows (step := 24) (j := 21) w0112_0010_piece42 w0112_0010_piece43))

private theorem w0112_0011_piece44 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 44=true := by decide +kernel
private theorem w0112_0011_piece45 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 45=true := by decide +kernel
private theorem w0112_0011_piece46 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 46=true := by decide +kernel
private theorem w0112_0011_piece47 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 24 47=true := by decide +kernel
private theorem w0112_0011 : Machine.window 11 0 Numbers.base0112 PriceData.ledger0112 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0112_0011_piece44 w0112_0011_piece45) (join_windows (step := 24) (j := 23) w0112_0011_piece46 w0112_0011_piece47))

theorem batch0112_0000 : Machine.batch 11 0 Numbers.base0112 PriceData.ledger0112 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0112_0000) w0112_0001) w0112_0002) w0112_0003) w0112_0004) w0112_0005) w0112_0006) w0112_0007) w0112_0008) w0112_0009) w0112_0010) w0112_0011)

end Levine.BookPair.IntegerChecks
