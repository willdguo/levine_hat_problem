import Levine.BookPairNumbers.Part043
import Levine.BookPairPriceData.Part043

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

private theorem w1002_0000_piece0 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 0=true := by decide +kernel
private theorem w1002_0000_piece1 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 1=true := by decide +kernel
private theorem w1002_0000 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 0=true :=
  (join_windows (step := 48) (j := 0) w1002_0000_piece0 w1002_0000_piece1)

private theorem w1002_0001_piece2 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 2=true := by decide +kernel
private theorem w1002_0001_piece3 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 3=true := by decide +kernel
private theorem w1002_0001 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 1=true :=
  (join_windows (step := 48) (j := 1) w1002_0001_piece2 w1002_0001_piece3)

private theorem w1002_0002_piece4 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 4=true := by decide +kernel
private theorem w1002_0002_piece5 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 5=true := by decide +kernel
private theorem w1002_0002 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 2=true :=
  (join_windows (step := 48) (j := 2) w1002_0002_piece4 w1002_0002_piece5)

private theorem w1002_0003_piece6 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 6=true := by decide +kernel
private theorem w1002_0003_piece7 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 7=true := by decide +kernel
private theorem w1002_0003 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 3=true :=
  (join_windows (step := 48) (j := 3) w1002_0003_piece6 w1002_0003_piece7)

private theorem w1002_0004_piece8 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 8=true := by decide +kernel
private theorem w1002_0004_piece9 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 9=true := by decide +kernel
private theorem w1002_0004 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 4=true :=
  (join_windows (step := 48) (j := 4) w1002_0004_piece8 w1002_0004_piece9)

private theorem w1002_0005_piece10 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 10=true := by decide +kernel
private theorem w1002_0005_piece11 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 11=true := by decide +kernel
private theorem w1002_0005 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 5=true :=
  (join_windows (step := 48) (j := 5) w1002_0005_piece10 w1002_0005_piece11)

private theorem w1002_0006_piece12 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 12=true := by decide +kernel
private theorem w1002_0006_piece13 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 13=true := by decide +kernel
private theorem w1002_0006 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 6=true :=
  (join_windows (step := 48) (j := 6) w1002_0006_piece12 w1002_0006_piece13)

private theorem w1002_0007_piece14 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 14=true := by decide +kernel
private theorem w1002_0007_piece15 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 15=true := by decide +kernel
private theorem w1002_0007 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 7=true :=
  (join_windows (step := 48) (j := 7) w1002_0007_piece14 w1002_0007_piece15)

private theorem w1002_0008_piece16 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 16=true := by decide +kernel
private theorem w1002_0008_piece17 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 17=true := by decide +kernel
private theorem w1002_0008 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 8=true :=
  (join_windows (step := 48) (j := 8) w1002_0008_piece16 w1002_0008_piece17)

private theorem w1002_0009_piece18 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 18=true := by decide +kernel
private theorem w1002_0009_piece19 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 19=true := by decide +kernel
private theorem w1002_0009 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 9=true :=
  (join_windows (step := 48) (j := 9) w1002_0009_piece18 w1002_0009_piece19)

private theorem w1002_0010_piece20 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 20=true := by decide +kernel
private theorem w1002_0010_piece21 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 48 21=true := by decide +kernel
private theorem w1002_0010 : Machine.window 10 0 Numbers.base1002 PriceData.ledger1002 96 10=true :=
  (join_windows (step := 48) (j := 10) w1002_0010_piece20 w1002_0010_piece21)

theorem batch1002_0000 : Machine.batch 10 0 Numbers.base1002 PriceData.ledger1002 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1002_0000) w1002_0001) w1002_0002) w1002_0003) w1002_0004) w1002_0005) w1002_0006) w1002_0007) w1002_0008) w1002_0009) w1002_0010)

private theorem w1001_0000_piece0 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 0=true := by decide +kernel
private theorem w1001_0000_piece1 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 1=true := by decide +kernel
private theorem w1001_0000 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 0=true :=
  (join_windows (step := 48) (j := 0) w1001_0000_piece0 w1001_0000_piece1)

private theorem w1001_0001_piece2 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 2=true := by decide +kernel
private theorem w1001_0001_piece3 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 3=true := by decide +kernel
private theorem w1001_0001 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 1=true :=
  (join_windows (step := 48) (j := 1) w1001_0001_piece2 w1001_0001_piece3)

private theorem w1001_0002_piece4 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 4=true := by decide +kernel
private theorem w1001_0002_piece5 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 5=true := by decide +kernel
private theorem w1001_0002 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 2=true :=
  (join_windows (step := 48) (j := 2) w1001_0002_piece4 w1001_0002_piece5)

private theorem w1001_0003_piece6 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 6=true := by decide +kernel
private theorem w1001_0003_piece7 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 7=true := by decide +kernel
private theorem w1001_0003 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 3=true :=
  (join_windows (step := 48) (j := 3) w1001_0003_piece6 w1001_0003_piece7)

private theorem w1001_0004_piece8 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 8=true := by decide +kernel
private theorem w1001_0004_piece9 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 9=true := by decide +kernel
private theorem w1001_0004 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 4=true :=
  (join_windows (step := 48) (j := 4) w1001_0004_piece8 w1001_0004_piece9)

private theorem w1001_0005_piece10 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 10=true := by decide +kernel
private theorem w1001_0005_piece11 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 11=true := by decide +kernel
private theorem w1001_0005 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 5=true :=
  (join_windows (step := 48) (j := 5) w1001_0005_piece10 w1001_0005_piece11)

private theorem w1001_0006_piece12 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 12=true := by decide +kernel
private theorem w1001_0006_piece13 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 13=true := by decide +kernel
private theorem w1001_0006 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 6=true :=
  (join_windows (step := 48) (j := 6) w1001_0006_piece12 w1001_0006_piece13)

private theorem w1001_0007_piece14 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 14=true := by decide +kernel
private theorem w1001_0007_piece15 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 15=true := by decide +kernel
private theorem w1001_0007 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 7=true :=
  (join_windows (step := 48) (j := 7) w1001_0007_piece14 w1001_0007_piece15)

private theorem w1001_0008_piece16 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 16=true := by decide +kernel
private theorem w1001_0008_piece17 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 17=true := by decide +kernel
private theorem w1001_0008 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 8=true :=
  (join_windows (step := 48) (j := 8) w1001_0008_piece16 w1001_0008_piece17)

private theorem w1001_0009_piece18 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 18=true := by decide +kernel
private theorem w1001_0009_piece19 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 19=true := by decide +kernel
private theorem w1001_0009 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 9=true :=
  (join_windows (step := 48) (j := 9) w1001_0009_piece18 w1001_0009_piece19)

private theorem w1001_0010_piece20 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 20=true := by decide +kernel
private theorem w1001_0010_piece21 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 48 21=true := by decide +kernel
private theorem w1001_0010 : Machine.window 9 0 Numbers.base1001 PriceData.ledger1001 96 10=true :=
  (join_windows (step := 48) (j := 10) w1001_0010_piece20 w1001_0010_piece21)

theorem batch1001_0000 : Machine.batch 9 0 Numbers.base1001 PriceData.ledger1001 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1001_0000) w1001_0001) w1001_0002) w1001_0003) w1001_0004) w1001_0005) w1001_0006) w1001_0007) w1001_0008) w1001_0009) w1001_0010)

private theorem w1008_0000_piece0 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 0=true := by decide +kernel
private theorem w1008_0000_piece1 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 1=true := by decide +kernel
private theorem w1008_0000 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 0=true :=
  (join_windows (step := 48) (j := 0) w1008_0000_piece0 w1008_0000_piece1)

private theorem w1008_0001_piece2 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 2=true := by decide +kernel
private theorem w1008_0001_piece3 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 3=true := by decide +kernel
private theorem w1008_0001 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 1=true :=
  (join_windows (step := 48) (j := 1) w1008_0001_piece2 w1008_0001_piece3)

private theorem w1008_0002_piece4 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 4=true := by decide +kernel
private theorem w1008_0002_piece5 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 5=true := by decide +kernel
private theorem w1008_0002 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 2=true :=
  (join_windows (step := 48) (j := 2) w1008_0002_piece4 w1008_0002_piece5)

private theorem w1008_0003_piece6 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 6=true := by decide +kernel
private theorem w1008_0003_piece7 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 7=true := by decide +kernel
private theorem w1008_0003 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 3=true :=
  (join_windows (step := 48) (j := 3) w1008_0003_piece6 w1008_0003_piece7)

private theorem w1008_0004_piece8 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 8=true := by decide +kernel
private theorem w1008_0004_piece9 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 9=true := by decide +kernel
private theorem w1008_0004 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 4=true :=
  (join_windows (step := 48) (j := 4) w1008_0004_piece8 w1008_0004_piece9)

private theorem w1008_0005_piece10 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 10=true := by decide +kernel
private theorem w1008_0005_piece11 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 11=true := by decide +kernel
private theorem w1008_0005 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 5=true :=
  (join_windows (step := 48) (j := 5) w1008_0005_piece10 w1008_0005_piece11)

private theorem w1008_0006_piece12 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 12=true := by decide +kernel
private theorem w1008_0006_piece13 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 13=true := by decide +kernel
private theorem w1008_0006 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 6=true :=
  (join_windows (step := 48) (j := 6) w1008_0006_piece12 w1008_0006_piece13)

private theorem w1008_0007_piece14 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 14=true := by decide +kernel
private theorem w1008_0007_piece15 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 15=true := by decide +kernel
private theorem w1008_0007 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 7=true :=
  (join_windows (step := 48) (j := 7) w1008_0007_piece14 w1008_0007_piece15)

private theorem w1008_0008_piece16 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 16=true := by decide +kernel
private theorem w1008_0008_piece17 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 17=true := by decide +kernel
private theorem w1008_0008 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 8=true :=
  (join_windows (step := 48) (j := 8) w1008_0008_piece16 w1008_0008_piece17)

private theorem w1008_0009_piece18 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 18=true := by decide +kernel
private theorem w1008_0009_piece19 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 19=true := by decide +kernel
private theorem w1008_0009 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 9=true :=
  (join_windows (step := 48) (j := 9) w1008_0009_piece18 w1008_0009_piece19)

private theorem w1008_0010_piece20 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 20=true := by decide +kernel
private theorem w1008_0010_piece21 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 21=true := by decide +kernel
private theorem w1008_0010 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 10=true :=
  (join_windows (step := 48) (j := 10) w1008_0010_piece20 w1008_0010_piece21)

private theorem w1008_0011_piece22 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 22=true := by decide +kernel
private theorem w1008_0011_piece23 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 48 23=true := by decide +kernel
private theorem w1008_0011 : Machine.window 10 0 Numbers.base1008 PriceData.ledger1008 96 11=true :=
  (join_windows (step := 48) (j := 11) w1008_0011_piece22 w1008_0011_piece23)

theorem batch1008_0000 : Machine.batch 10 0 Numbers.base1008 PriceData.ledger1008 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1008_0000) w1008_0001) w1008_0002) w1008_0003) w1008_0004) w1008_0005) w1008_0006) w1008_0007) w1008_0008) w1008_0009) w1008_0010) w1008_0011)

private theorem w0996_0000_piece0 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 0=true := by decide +kernel
private theorem w0996_0000_piece1 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 1=true := by decide +kernel
private theorem w0996_0000 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 0=true :=
  (join_windows (step := 48) (j := 0) w0996_0000_piece0 w0996_0000_piece1)

private theorem w0996_0001_piece2 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 2=true := by decide +kernel
private theorem w0996_0001_piece3 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 3=true := by decide +kernel
private theorem w0996_0001 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 1=true :=
  (join_windows (step := 48) (j := 1) w0996_0001_piece2 w0996_0001_piece3)

private theorem w0996_0002_piece4 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 4=true := by decide +kernel
private theorem w0996_0002_piece5 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 5=true := by decide +kernel
private theorem w0996_0002 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 2=true :=
  (join_windows (step := 48) (j := 2) w0996_0002_piece4 w0996_0002_piece5)

private theorem w0996_0003_piece6 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 6=true := by decide +kernel
private theorem w0996_0003_piece7 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 7=true := by decide +kernel
private theorem w0996_0003 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 3=true :=
  (join_windows (step := 48) (j := 3) w0996_0003_piece6 w0996_0003_piece7)

private theorem w0996_0004_piece8 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 8=true := by decide +kernel
private theorem w0996_0004_piece9 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 9=true := by decide +kernel
private theorem w0996_0004 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 4=true :=
  (join_windows (step := 48) (j := 4) w0996_0004_piece8 w0996_0004_piece9)

private theorem w0996_0005_piece10 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 10=true := by decide +kernel
private theorem w0996_0005_piece11 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 11=true := by decide +kernel
private theorem w0996_0005 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 5=true :=
  (join_windows (step := 48) (j := 5) w0996_0005_piece10 w0996_0005_piece11)

private theorem w0996_0006_piece12 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 12=true := by decide +kernel
private theorem w0996_0006_piece13 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 13=true := by decide +kernel
private theorem w0996_0006 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 6=true :=
  (join_windows (step := 48) (j := 6) w0996_0006_piece12 w0996_0006_piece13)

private theorem w0996_0007_piece14 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 14=true := by decide +kernel
private theorem w0996_0007_piece15 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 15=true := by decide +kernel
private theorem w0996_0007 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 7=true :=
  (join_windows (step := 48) (j := 7) w0996_0007_piece14 w0996_0007_piece15)

private theorem w0996_0008_piece16 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 16=true := by decide +kernel
private theorem w0996_0008_piece17 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 17=true := by decide +kernel
private theorem w0996_0008 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 8=true :=
  (join_windows (step := 48) (j := 8) w0996_0008_piece16 w0996_0008_piece17)

private theorem w0996_0009_piece18 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 18=true := by decide +kernel
private theorem w0996_0009_piece19 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 19=true := by decide +kernel
private theorem w0996_0009 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 9=true :=
  (join_windows (step := 48) (j := 9) w0996_0009_piece18 w0996_0009_piece19)

private theorem w0996_0010_piece20 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 20=true := by decide +kernel
private theorem w0996_0010_piece21 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 21=true := by decide +kernel
private theorem w0996_0010 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 10=true :=
  (join_windows (step := 48) (j := 10) w0996_0010_piece20 w0996_0010_piece21)

private theorem w0996_0011_piece22 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 22=true := by decide +kernel
private theorem w0996_0011_piece23 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 23=true := by decide +kernel
private theorem w0996_0011 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 11=true :=
  (join_windows (step := 48) (j := 11) w0996_0011_piece22 w0996_0011_piece23)

private theorem w0996_0012_piece24 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 24=true := by decide +kernel
private theorem w0996_0012_piece25 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 48 25=true := by decide +kernel
private theorem w0996_0012 : Machine.window 10 0 Numbers.base0996 PriceData.ledger0996 96 12=true :=
  (join_windows (step := 48) (j := 12) w0996_0012_piece24 w0996_0012_piece25)

theorem batch0996_0000 : Machine.batch 10 0 Numbers.base0996 PriceData.ledger0996 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0996_0000) w0996_0001) w0996_0002) w0996_0003) w0996_0004) w0996_0005) w0996_0006) w0996_0007) w0996_0008) w0996_0009) w0996_0010) w0996_0011) w0996_0012)

private theorem w0994_0000_piece0 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 0=true := by decide +kernel
private theorem w0994_0000_piece1 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 1=true := by decide +kernel
private theorem w0994_0000 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 0=true :=
  (join_windows (step := 48) (j := 0) w0994_0000_piece0 w0994_0000_piece1)

private theorem w0994_0001_piece2 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 2=true := by decide +kernel
private theorem w0994_0001_piece3 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 3=true := by decide +kernel
private theorem w0994_0001 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 1=true :=
  (join_windows (step := 48) (j := 1) w0994_0001_piece2 w0994_0001_piece3)

private theorem w0994_0002_piece4 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 4=true := by decide +kernel
private theorem w0994_0002_piece5 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 5=true := by decide +kernel
private theorem w0994_0002 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 2=true :=
  (join_windows (step := 48) (j := 2) w0994_0002_piece4 w0994_0002_piece5)

private theorem w0994_0003_piece6 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 6=true := by decide +kernel
private theorem w0994_0003_piece7 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 7=true := by decide +kernel
private theorem w0994_0003 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 3=true :=
  (join_windows (step := 48) (j := 3) w0994_0003_piece6 w0994_0003_piece7)

private theorem w0994_0004_piece8 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 8=true := by decide +kernel
private theorem w0994_0004_piece9 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 9=true := by decide +kernel
private theorem w0994_0004 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 4=true :=
  (join_windows (step := 48) (j := 4) w0994_0004_piece8 w0994_0004_piece9)

private theorem w0994_0005_piece10 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 10=true := by decide +kernel
private theorem w0994_0005_piece11 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 11=true := by decide +kernel
private theorem w0994_0005 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 5=true :=
  (join_windows (step := 48) (j := 5) w0994_0005_piece10 w0994_0005_piece11)

private theorem w0994_0006_piece12 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 12=true := by decide +kernel
private theorem w0994_0006_piece13 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 13=true := by decide +kernel
private theorem w0994_0006 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 6=true :=
  (join_windows (step := 48) (j := 6) w0994_0006_piece12 w0994_0006_piece13)

private theorem w0994_0007_piece14 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 14=true := by decide +kernel
private theorem w0994_0007_piece15 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 15=true := by decide +kernel
private theorem w0994_0007 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 7=true :=
  (join_windows (step := 48) (j := 7) w0994_0007_piece14 w0994_0007_piece15)

private theorem w0994_0008_piece16 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 16=true := by decide +kernel
private theorem w0994_0008_piece17 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 17=true := by decide +kernel
private theorem w0994_0008 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 8=true :=
  (join_windows (step := 48) (j := 8) w0994_0008_piece16 w0994_0008_piece17)

private theorem w0994_0009_piece18 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 18=true := by decide +kernel
private theorem w0994_0009_piece19 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 19=true := by decide +kernel
private theorem w0994_0009 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 9=true :=
  (join_windows (step := 48) (j := 9) w0994_0009_piece18 w0994_0009_piece19)

private theorem w0994_0010_piece20 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 20=true := by decide +kernel
private theorem w0994_0010_piece21 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 21=true := by decide +kernel
private theorem w0994_0010 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 10=true :=
  (join_windows (step := 48) (j := 10) w0994_0010_piece20 w0994_0010_piece21)

private theorem w0994_0011_piece22 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 22=true := by decide +kernel
private theorem w0994_0011_piece23 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 23=true := by decide +kernel
private theorem w0994_0011 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 11=true :=
  (join_windows (step := 48) (j := 11) w0994_0011_piece22 w0994_0011_piece23)

private theorem w0994_0012_piece24 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 24=true := by decide +kernel
private theorem w0994_0012_piece25 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 25=true := by decide +kernel
private theorem w0994_0012 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 12=true :=
  (join_windows (step := 48) (j := 12) w0994_0012_piece24 w0994_0012_piece25)

private theorem w0994_0013_piece26 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 26=true := by decide +kernel
private theorem w0994_0013_piece27 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 27=true := by decide +kernel
private theorem w0994_0013 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 13=true :=
  (join_windows (step := 48) (j := 13) w0994_0013_piece26 w0994_0013_piece27)

private theorem w0994_0014_piece28 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 28=true := by decide +kernel
private theorem w0994_0014_piece29 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 29=true := by decide +kernel
private theorem w0994_0014 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 14=true :=
  (join_windows (step := 48) (j := 14) w0994_0014_piece28 w0994_0014_piece29)

private theorem w0994_0015_piece30 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 30=true := by decide +kernel
private theorem w0994_0015_piece31 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 31=true := by decide +kernel
private theorem w0994_0015 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 15=true :=
  (join_windows (step := 48) (j := 15) w0994_0015_piece30 w0994_0015_piece31)

private theorem w0994_0016_piece32 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 32=true := by decide +kernel
private theorem w0994_0016_piece33 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 48 33=true := by decide +kernel
private theorem w0994_0016 : Machine.window 8 0 Numbers.base0994 PriceData.ledger0994 96 16=true :=
  (join_windows (step := 48) (j := 16) w0994_0016_piece32 w0994_0016_piece33)

theorem batch0994_0000 : Machine.batch 8 0 Numbers.base0994 PriceData.ledger0994 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0994_0000) w0994_0001) w0994_0002) w0994_0003) w0994_0004) w0994_0005) w0994_0006) w0994_0007) w0994_0008) w0994_0009) w0994_0010) w0994_0011) w0994_0012) w0994_0013) w0994_0014) w0994_0015) w0994_0016)

end Levine.BookPair.IntegerChecks
