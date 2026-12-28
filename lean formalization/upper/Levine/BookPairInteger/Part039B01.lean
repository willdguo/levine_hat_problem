import Levine.BookPairNumbers.Part039
import Levine.BookPairPriceData.Part039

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

private theorem w0900_0000_piece0 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 0=true := by decide +kernel
private theorem w0900_0000_piece1 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 1=true := by decide +kernel
private theorem w0900_0000 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 0=true :=
  (join_windows (step := 48) (j := 0) w0900_0000_piece0 w0900_0000_piece1)

private theorem w0900_0001_piece2 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 2=true := by decide +kernel
private theorem w0900_0001_piece3 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 3=true := by decide +kernel
private theorem w0900_0001 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 1=true :=
  (join_windows (step := 48) (j := 1) w0900_0001_piece2 w0900_0001_piece3)

private theorem w0900_0002_piece4 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 4=true := by decide +kernel
private theorem w0900_0002_piece5 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 5=true := by decide +kernel
private theorem w0900_0002 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 2=true :=
  (join_windows (step := 48) (j := 2) w0900_0002_piece4 w0900_0002_piece5)

private theorem w0900_0003_piece6 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 6=true := by decide +kernel
private theorem w0900_0003_piece7 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 7=true := by decide +kernel
private theorem w0900_0003 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 3=true :=
  (join_windows (step := 48) (j := 3) w0900_0003_piece6 w0900_0003_piece7)

private theorem w0900_0004_piece8 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 8=true := by decide +kernel
private theorem w0900_0004_piece9 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 9=true := by decide +kernel
private theorem w0900_0004 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 4=true :=
  (join_windows (step := 48) (j := 4) w0900_0004_piece8 w0900_0004_piece9)

private theorem w0900_0005_piece10 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 10=true := by decide +kernel
private theorem w0900_0005_piece11 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 11=true := by decide +kernel
private theorem w0900_0005 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 5=true :=
  (join_windows (step := 48) (j := 5) w0900_0005_piece10 w0900_0005_piece11)

private theorem w0900_0006_piece12 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 12=true := by decide +kernel
private theorem w0900_0006_piece13 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 13=true := by decide +kernel
private theorem w0900_0006 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 6=true :=
  (join_windows (step := 48) (j := 6) w0900_0006_piece12 w0900_0006_piece13)

private theorem w0900_0007_piece14 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 14=true := by decide +kernel
private theorem w0900_0007_piece15 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 15=true := by decide +kernel
private theorem w0900_0007 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 7=true :=
  (join_windows (step := 48) (j := 7) w0900_0007_piece14 w0900_0007_piece15)

private theorem w0900_0008_piece16 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 16=true := by decide +kernel
private theorem w0900_0008_piece17 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 17=true := by decide +kernel
private theorem w0900_0008 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 8=true :=
  (join_windows (step := 48) (j := 8) w0900_0008_piece16 w0900_0008_piece17)

private theorem w0900_0009_piece18 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 18=true := by decide +kernel
private theorem w0900_0009_piece19 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 19=true := by decide +kernel
private theorem w0900_0009 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 9=true :=
  (join_windows (step := 48) (j := 9) w0900_0009_piece18 w0900_0009_piece19)

private theorem w0900_0010_piece20 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 20=true := by decide +kernel
private theorem w0900_0010_piece21 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 48 21=true := by decide +kernel
private theorem w0900_0010 : Machine.window 9 0 Numbers.base0900 PriceData.ledger0900 96 10=true :=
  (join_windows (step := 48) (j := 10) w0900_0010_piece20 w0900_0010_piece21)

theorem batch0900_0000 : Machine.batch 9 0 Numbers.base0900 PriceData.ledger0900 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0900_0000) w0900_0001) w0900_0002) w0900_0003) w0900_0004) w0900_0005) w0900_0006) w0900_0007) w0900_0008) w0900_0009) w0900_0010)

private theorem w0953_0000_piece0 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 0=true := by decide +kernel
private theorem w0953_0000_piece1 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 1=true := by decide +kernel
private theorem w0953_0000 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 0=true :=
  (join_windows (step := 48) (j := 0) w0953_0000_piece0 w0953_0000_piece1)

private theorem w0953_0001_piece2 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 2=true := by decide +kernel
private theorem w0953_0001_piece3 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 3=true := by decide +kernel
private theorem w0953_0001 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 1=true :=
  (join_windows (step := 48) (j := 1) w0953_0001_piece2 w0953_0001_piece3)

private theorem w0953_0002_piece4 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 4=true := by decide +kernel
private theorem w0953_0002_piece5 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 5=true := by decide +kernel
private theorem w0953_0002 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 2=true :=
  (join_windows (step := 48) (j := 2) w0953_0002_piece4 w0953_0002_piece5)

private theorem w0953_0003_piece6 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 6=true := by decide +kernel
private theorem w0953_0003_piece7 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 7=true := by decide +kernel
private theorem w0953_0003 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 3=true :=
  (join_windows (step := 48) (j := 3) w0953_0003_piece6 w0953_0003_piece7)

private theorem w0953_0004_piece8 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 8=true := by decide +kernel
private theorem w0953_0004_piece9 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 9=true := by decide +kernel
private theorem w0953_0004 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 4=true :=
  (join_windows (step := 48) (j := 4) w0953_0004_piece8 w0953_0004_piece9)

private theorem w0953_0005_piece10 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 10=true := by decide +kernel
private theorem w0953_0005_piece11 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 11=true := by decide +kernel
private theorem w0953_0005 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 5=true :=
  (join_windows (step := 48) (j := 5) w0953_0005_piece10 w0953_0005_piece11)

private theorem w0953_0006_piece12 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 12=true := by decide +kernel
private theorem w0953_0006_piece13 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 13=true := by decide +kernel
private theorem w0953_0006 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 6=true :=
  (join_windows (step := 48) (j := 6) w0953_0006_piece12 w0953_0006_piece13)

private theorem w0953_0007_piece14 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 14=true := by decide +kernel
private theorem w0953_0007_piece15 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 15=true := by decide +kernel
private theorem w0953_0007 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 7=true :=
  (join_windows (step := 48) (j := 7) w0953_0007_piece14 w0953_0007_piece15)

private theorem w0953_0008_piece16 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 16=true := by decide +kernel
private theorem w0953_0008_piece17 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 17=true := by decide +kernel
private theorem w0953_0008 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 8=true :=
  (join_windows (step := 48) (j := 8) w0953_0008_piece16 w0953_0008_piece17)

private theorem w0953_0009_piece18 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 18=true := by decide +kernel
private theorem w0953_0009_piece19 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 19=true := by decide +kernel
private theorem w0953_0009 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 9=true :=
  (join_windows (step := 48) (j := 9) w0953_0009_piece18 w0953_0009_piece19)

private theorem w0953_0010_piece20 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 20=true := by decide +kernel
private theorem w0953_0010_piece21 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 21=true := by decide +kernel
private theorem w0953_0010 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 10=true :=
  (join_windows (step := 48) (j := 10) w0953_0010_piece20 w0953_0010_piece21)

private theorem w0953_0011_piece22 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 22=true := by decide +kernel
private theorem w0953_0011_piece23 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 48 23=true := by decide +kernel
private theorem w0953_0011 : Machine.window 10 0 Numbers.base0953 PriceData.ledger0953 96 11=true :=
  (join_windows (step := 48) (j := 11) w0953_0011_piece22 w0953_0011_piece23)

theorem batch0953_0000 : Machine.batch 10 0 Numbers.base0953 PriceData.ledger0953 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0953_0000) w0953_0001) w0953_0002) w0953_0003) w0953_0004) w0953_0005) w0953_0006) w0953_0007) w0953_0008) w0953_0009) w0953_0010) w0953_0011)

private theorem w0945_0000_piece0 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 0=true := by decide +kernel
private theorem w0945_0000_piece1 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 1=true := by decide +kernel
private theorem w0945_0000 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 0=true :=
  (join_windows (step := 48) (j := 0) w0945_0000_piece0 w0945_0000_piece1)

private theorem w0945_0001_piece2 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 2=true := by decide +kernel
private theorem w0945_0001_piece3 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 3=true := by decide +kernel
private theorem w0945_0001 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 1=true :=
  (join_windows (step := 48) (j := 1) w0945_0001_piece2 w0945_0001_piece3)

private theorem w0945_0002_piece4 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 4=true := by decide +kernel
private theorem w0945_0002_piece5 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 5=true := by decide +kernel
private theorem w0945_0002 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 2=true :=
  (join_windows (step := 48) (j := 2) w0945_0002_piece4 w0945_0002_piece5)

private theorem w0945_0003_piece6 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 6=true := by decide +kernel
private theorem w0945_0003_piece7 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 7=true := by decide +kernel
private theorem w0945_0003 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 3=true :=
  (join_windows (step := 48) (j := 3) w0945_0003_piece6 w0945_0003_piece7)

private theorem w0945_0004_piece8 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 8=true := by decide +kernel
private theorem w0945_0004_piece9 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 9=true := by decide +kernel
private theorem w0945_0004 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 4=true :=
  (join_windows (step := 48) (j := 4) w0945_0004_piece8 w0945_0004_piece9)

private theorem w0945_0005_piece10 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 10=true := by decide +kernel
private theorem w0945_0005_piece11 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 11=true := by decide +kernel
private theorem w0945_0005 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 5=true :=
  (join_windows (step := 48) (j := 5) w0945_0005_piece10 w0945_0005_piece11)

private theorem w0945_0006_piece12 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 12=true := by decide +kernel
private theorem w0945_0006_piece13 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 13=true := by decide +kernel
private theorem w0945_0006 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 6=true :=
  (join_windows (step := 48) (j := 6) w0945_0006_piece12 w0945_0006_piece13)

private theorem w0945_0007_piece14 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 14=true := by decide +kernel
private theorem w0945_0007_piece15 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 15=true := by decide +kernel
private theorem w0945_0007 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 7=true :=
  (join_windows (step := 48) (j := 7) w0945_0007_piece14 w0945_0007_piece15)

private theorem w0945_0008_piece16 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 16=true := by decide +kernel
private theorem w0945_0008_piece17 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 17=true := by decide +kernel
private theorem w0945_0008 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 8=true :=
  (join_windows (step := 48) (j := 8) w0945_0008_piece16 w0945_0008_piece17)

private theorem w0945_0009_piece18 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 18=true := by decide +kernel
private theorem w0945_0009_piece19 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 19=true := by decide +kernel
private theorem w0945_0009 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 9=true :=
  (join_windows (step := 48) (j := 9) w0945_0009_piece18 w0945_0009_piece19)

private theorem w0945_0010_piece20 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 20=true := by decide +kernel
private theorem w0945_0010_piece21 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 21=true := by decide +kernel
private theorem w0945_0010 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 10=true :=
  (join_windows (step := 48) (j := 10) w0945_0010_piece20 w0945_0010_piece21)

private theorem w0945_0011_piece22 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 22=true := by decide +kernel
private theorem w0945_0011_piece23 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 48 23=true := by decide +kernel
private theorem w0945_0011 : Machine.window 10 0 Numbers.base0945 PriceData.ledger0945 96 11=true :=
  (join_windows (step := 48) (j := 11) w0945_0011_piece22 w0945_0011_piece23)

theorem batch0945_0000 : Machine.batch 10 0 Numbers.base0945 PriceData.ledger0945 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0945_0000) w0945_0001) w0945_0002) w0945_0003) w0945_0004) w0945_0005) w0945_0006) w0945_0007) w0945_0008) w0945_0009) w0945_0010) w0945_0011)

private theorem w0888_0000_piece0 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 0=true := by decide +kernel
private theorem w0888_0000_piece1 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 1=true := by decide +kernel
private theorem w0888_0000 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 0=true :=
  (join_windows (step := 48) (j := 0) w0888_0000_piece0 w0888_0000_piece1)

private theorem w0888_0001_piece2 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 2=true := by decide +kernel
private theorem w0888_0001_piece3 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 3=true := by decide +kernel
private theorem w0888_0001 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 1=true :=
  (join_windows (step := 48) (j := 1) w0888_0001_piece2 w0888_0001_piece3)

private theorem w0888_0002_piece4 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 4=true := by decide +kernel
private theorem w0888_0002_piece5 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 5=true := by decide +kernel
private theorem w0888_0002 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 2=true :=
  (join_windows (step := 48) (j := 2) w0888_0002_piece4 w0888_0002_piece5)

private theorem w0888_0003_piece6 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 6=true := by decide +kernel
private theorem w0888_0003_piece7 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 7=true := by decide +kernel
private theorem w0888_0003 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 3=true :=
  (join_windows (step := 48) (j := 3) w0888_0003_piece6 w0888_0003_piece7)

private theorem w0888_0004_piece8 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 8=true := by decide +kernel
private theorem w0888_0004_piece9 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 9=true := by decide +kernel
private theorem w0888_0004 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 4=true :=
  (join_windows (step := 48) (j := 4) w0888_0004_piece8 w0888_0004_piece9)

private theorem w0888_0005_piece10 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 10=true := by decide +kernel
private theorem w0888_0005_piece11 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 11=true := by decide +kernel
private theorem w0888_0005 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 5=true :=
  (join_windows (step := 48) (j := 5) w0888_0005_piece10 w0888_0005_piece11)

private theorem w0888_0006_piece12 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 12=true := by decide +kernel
private theorem w0888_0006_piece13 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 13=true := by decide +kernel
private theorem w0888_0006 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 6=true :=
  (join_windows (step := 48) (j := 6) w0888_0006_piece12 w0888_0006_piece13)

private theorem w0888_0007_piece14 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 14=true := by decide +kernel
private theorem w0888_0007_piece15 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 15=true := by decide +kernel
private theorem w0888_0007 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 7=true :=
  (join_windows (step := 48) (j := 7) w0888_0007_piece14 w0888_0007_piece15)

private theorem w0888_0008_piece16 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 16=true := by decide +kernel
private theorem w0888_0008_piece17 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 17=true := by decide +kernel
private theorem w0888_0008 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 8=true :=
  (join_windows (step := 48) (j := 8) w0888_0008_piece16 w0888_0008_piece17)

private theorem w0888_0009_piece18 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 18=true := by decide +kernel
private theorem w0888_0009_piece19 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 19=true := by decide +kernel
private theorem w0888_0009 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 9=true :=
  (join_windows (step := 48) (j := 9) w0888_0009_piece18 w0888_0009_piece19)

private theorem w0888_0010_piece20 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 20=true := by decide +kernel
private theorem w0888_0010_piece21 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 21=true := by decide +kernel
private theorem w0888_0010 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 10=true :=
  (join_windows (step := 48) (j := 10) w0888_0010_piece20 w0888_0010_piece21)

private theorem w0888_0011_piece22 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 22=true := by decide +kernel
private theorem w0888_0011_piece23 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 23=true := by decide +kernel
private theorem w0888_0011 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 11=true :=
  (join_windows (step := 48) (j := 11) w0888_0011_piece22 w0888_0011_piece23)

private theorem w0888_0012_piece24 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 24=true := by decide +kernel
private theorem w0888_0012_piece25 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 25=true := by decide +kernel
private theorem w0888_0012 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 12=true :=
  (join_windows (step := 48) (j := 12) w0888_0012_piece24 w0888_0012_piece25)

private theorem w0888_0013_piece26 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 26=true := by decide +kernel
private theorem w0888_0013_piece27 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 27=true := by decide +kernel
private theorem w0888_0013 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 13=true :=
  (join_windows (step := 48) (j := 13) w0888_0013_piece26 w0888_0013_piece27)

private theorem w0888_0014_piece28 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 28=true := by decide +kernel
private theorem w0888_0014_piece29 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 29=true := by decide +kernel
private theorem w0888_0014 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 14=true :=
  (join_windows (step := 48) (j := 14) w0888_0014_piece28 w0888_0014_piece29)

private theorem w0888_0015_piece30 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 30=true := by decide +kernel
private theorem w0888_0015_piece31 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 31=true := by decide +kernel
private theorem w0888_0015 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 15=true :=
  (join_windows (step := 48) (j := 15) w0888_0015_piece30 w0888_0015_piece31)

private theorem w0888_0016_piece32 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 32=true := by decide +kernel
private theorem w0888_0016_piece33 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 33=true := by decide +kernel
private theorem w0888_0016 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 16=true :=
  (join_windows (step := 48) (j := 16) w0888_0016_piece32 w0888_0016_piece33)

private theorem w0888_0017_piece34 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 34=true := by decide +kernel
private theorem w0888_0017_piece35 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 35=true := by decide +kernel
private theorem w0888_0017 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 17=true :=
  (join_windows (step := 48) (j := 17) w0888_0017_piece34 w0888_0017_piece35)

private theorem w0888_0018_piece36 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 36=true := by decide +kernel
private theorem w0888_0018_piece37 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 37=true := by decide +kernel
private theorem w0888_0018 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 18=true :=
  (join_windows (step := 48) (j := 18) w0888_0018_piece36 w0888_0018_piece37)

private theorem w0888_0019_piece38 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 38=true := by decide +kernel
private theorem w0888_0019_piece39 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 39=true := by decide +kernel
private theorem w0888_0019 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 19=true :=
  (join_windows (step := 48) (j := 19) w0888_0019_piece38 w0888_0019_piece39)

private theorem w0888_0020_piece40 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 40=true := by decide +kernel
private theorem w0888_0020_piece41 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 41=true := by decide +kernel
private theorem w0888_0020 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 20=true :=
  (join_windows (step := 48) (j := 20) w0888_0020_piece40 w0888_0020_piece41)

private theorem w0888_0021_piece42 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 42=true := by decide +kernel
private theorem w0888_0021_piece43 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 43=true := by decide +kernel
private theorem w0888_0021 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 21=true :=
  (join_windows (step := 48) (j := 21) w0888_0021_piece42 w0888_0021_piece43)

private theorem w0888_0022_piece44 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 44=true := by decide +kernel
private theorem w0888_0022_piece45 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 45=true := by decide +kernel
private theorem w0888_0022 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 22=true :=
  (join_windows (step := 48) (j := 22) w0888_0022_piece44 w0888_0022_piece45)

private theorem w0888_0023_piece46 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 46=true := by decide +kernel
private theorem w0888_0023_piece47 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 48 47=true := by decide +kernel
private theorem w0888_0023 : Machine.window 9 0 Numbers.base0888 PriceData.ledger0888 96 23=true :=
  (join_windows (step := 48) (j := 23) w0888_0023_piece46 w0888_0023_piece47)

theorem batch0888_0000 : Machine.batch 9 0 Numbers.base0888 PriceData.ledger0888 96 0 24=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0888_0000) w0888_0001) w0888_0002) w0888_0003) w0888_0004) w0888_0005) w0888_0006) w0888_0007) w0888_0008) w0888_0009) w0888_0010) w0888_0011) w0888_0012) w0888_0013) w0888_0014) w0888_0015) w0888_0016) w0888_0017) w0888_0018) w0888_0019) w0888_0020) w0888_0021) w0888_0022) w0888_0023)

end Levine.BookPair.IntegerChecks
