import Levine.BookPairNumbers.Part045
import Levine.BookPairPriceData.Part045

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

private theorem w1065_0000_piece0 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 0=true := by decide +kernel
private theorem w1065_0000_piece1 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 1=true := by decide +kernel
private theorem w1065_0000 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 0=true :=
  (join_windows (step := 48) (j := 0) w1065_0000_piece0 w1065_0000_piece1)

private theorem w1065_0001_piece2 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 2=true := by decide +kernel
private theorem w1065_0001_piece3 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 3=true := by decide +kernel
private theorem w1065_0001 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 1=true :=
  (join_windows (step := 48) (j := 1) w1065_0001_piece2 w1065_0001_piece3)

private theorem w1065_0002_piece4 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 4=true := by decide +kernel
private theorem w1065_0002_piece5 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 5=true := by decide +kernel
private theorem w1065_0002 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 2=true :=
  (join_windows (step := 48) (j := 2) w1065_0002_piece4 w1065_0002_piece5)

private theorem w1065_0003_piece6 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 6=true := by decide +kernel
private theorem w1065_0003_piece7 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 7=true := by decide +kernel
private theorem w1065_0003 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 3=true :=
  (join_windows (step := 48) (j := 3) w1065_0003_piece6 w1065_0003_piece7)

private theorem w1065_0004_piece8 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 8=true := by decide +kernel
private theorem w1065_0004_piece9 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 9=true := by decide +kernel
private theorem w1065_0004 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 4=true :=
  (join_windows (step := 48) (j := 4) w1065_0004_piece8 w1065_0004_piece9)

private theorem w1065_0005_piece10 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 10=true := by decide +kernel
private theorem w1065_0005_piece11 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 11=true := by decide +kernel
private theorem w1065_0005 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 5=true :=
  (join_windows (step := 48) (j := 5) w1065_0005_piece10 w1065_0005_piece11)

private theorem w1065_0006_piece12 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 12=true := by decide +kernel
private theorem w1065_0006_piece13 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 13=true := by decide +kernel
private theorem w1065_0006 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 6=true :=
  (join_windows (step := 48) (j := 6) w1065_0006_piece12 w1065_0006_piece13)

private theorem w1065_0007_piece14 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 14=true := by decide +kernel
private theorem w1065_0007_piece15 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 15=true := by decide +kernel
private theorem w1065_0007 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 7=true :=
  (join_windows (step := 48) (j := 7) w1065_0007_piece14 w1065_0007_piece15)

private theorem w1065_0008_piece16 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 16=true := by decide +kernel
private theorem w1065_0008_piece17 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 17=true := by decide +kernel
private theorem w1065_0008 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 8=true :=
  (join_windows (step := 48) (j := 8) w1065_0008_piece16 w1065_0008_piece17)

private theorem w1065_0009_piece18 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 18=true := by decide +kernel
private theorem w1065_0009_piece19 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 19=true := by decide +kernel
private theorem w1065_0009 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 9=true :=
  (join_windows (step := 48) (j := 9) w1065_0009_piece18 w1065_0009_piece19)

private theorem w1065_0010_piece20 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 20=true := by decide +kernel
private theorem w1065_0010_piece21 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 21=true := by decide +kernel
private theorem w1065_0010 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 10=true :=
  (join_windows (step := 48) (j := 10) w1065_0010_piece20 w1065_0010_piece21)

private theorem w1065_0011_piece22 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 22=true := by decide +kernel
private theorem w1065_0011_piece23 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 23=true := by decide +kernel
private theorem w1065_0011 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 11=true :=
  (join_windows (step := 48) (j := 11) w1065_0011_piece22 w1065_0011_piece23)

private theorem w1065_0012_piece24 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 24=true := by decide +kernel
private theorem w1065_0012_piece25 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 48 25=true := by decide +kernel
private theorem w1065_0012 : Machine.window 9 0 Numbers.base1065 PriceData.ledger1065 96 12=true :=
  (join_windows (step := 48) (j := 12) w1065_0012_piece24 w1065_0012_piece25)

theorem batch1065_0000 : Machine.batch 9 0 Numbers.base1065 PriceData.ledger1065 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1065_0000) w1065_0001) w1065_0002) w1065_0003) w1065_0004) w1065_0005) w1065_0006) w1065_0007) w1065_0008) w1065_0009) w1065_0010) w1065_0011) w1065_0012)

private theorem w1060_0000_piece0 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 0=true := by decide +kernel
private theorem w1060_0000_piece1 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 1=true := by decide +kernel
private theorem w1060_0000 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 0=true :=
  (join_windows (step := 48) (j := 0) w1060_0000_piece0 w1060_0000_piece1)

private theorem w1060_0001_piece2 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 2=true := by decide +kernel
private theorem w1060_0001_piece3 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 3=true := by decide +kernel
private theorem w1060_0001 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 1=true :=
  (join_windows (step := 48) (j := 1) w1060_0001_piece2 w1060_0001_piece3)

private theorem w1060_0002_piece4 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 4=true := by decide +kernel
private theorem w1060_0002_piece5 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 5=true := by decide +kernel
private theorem w1060_0002 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 2=true :=
  (join_windows (step := 48) (j := 2) w1060_0002_piece4 w1060_0002_piece5)

private theorem w1060_0003_piece6 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 6=true := by decide +kernel
private theorem w1060_0003_piece7 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 7=true := by decide +kernel
private theorem w1060_0003 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 3=true :=
  (join_windows (step := 48) (j := 3) w1060_0003_piece6 w1060_0003_piece7)

private theorem w1060_0004_piece8 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 8=true := by decide +kernel
private theorem w1060_0004_piece9 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 9=true := by decide +kernel
private theorem w1060_0004 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 4=true :=
  (join_windows (step := 48) (j := 4) w1060_0004_piece8 w1060_0004_piece9)

private theorem w1060_0005_piece10 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 10=true := by decide +kernel
private theorem w1060_0005_piece11 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 11=true := by decide +kernel
private theorem w1060_0005 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 5=true :=
  (join_windows (step := 48) (j := 5) w1060_0005_piece10 w1060_0005_piece11)

private theorem w1060_0006_piece12 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 12=true := by decide +kernel
private theorem w1060_0006_piece13 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 13=true := by decide +kernel
private theorem w1060_0006 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 6=true :=
  (join_windows (step := 48) (j := 6) w1060_0006_piece12 w1060_0006_piece13)

private theorem w1060_0007_piece14 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 14=true := by decide +kernel
private theorem w1060_0007_piece15 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 15=true := by decide +kernel
private theorem w1060_0007 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 7=true :=
  (join_windows (step := 48) (j := 7) w1060_0007_piece14 w1060_0007_piece15)

private theorem w1060_0008_piece16 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 16=true := by decide +kernel
private theorem w1060_0008_piece17 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 17=true := by decide +kernel
private theorem w1060_0008 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 8=true :=
  (join_windows (step := 48) (j := 8) w1060_0008_piece16 w1060_0008_piece17)

private theorem w1060_0009_piece18 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 18=true := by decide +kernel
private theorem w1060_0009_piece19 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 19=true := by decide +kernel
private theorem w1060_0009 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 9=true :=
  (join_windows (step := 48) (j := 9) w1060_0009_piece18 w1060_0009_piece19)

private theorem w1060_0010_piece20 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 20=true := by decide +kernel
private theorem w1060_0010_piece21 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 21=true := by decide +kernel
private theorem w1060_0010 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 10=true :=
  (join_windows (step := 48) (j := 10) w1060_0010_piece20 w1060_0010_piece21)

private theorem w1060_0011_piece22 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 22=true := by decide +kernel
private theorem w1060_0011_piece23 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 23=true := by decide +kernel
private theorem w1060_0011 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 11=true :=
  (join_windows (step := 48) (j := 11) w1060_0011_piece22 w1060_0011_piece23)

private theorem w1060_0012_piece24 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 24=true := by decide +kernel
private theorem w1060_0012_piece25 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 25=true := by decide +kernel
private theorem w1060_0012 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 12=true :=
  (join_windows (step := 48) (j := 12) w1060_0012_piece24 w1060_0012_piece25)

private theorem w1060_0013_piece26 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 26=true := by decide +kernel
private theorem w1060_0013_piece27 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 27=true := by decide +kernel
private theorem w1060_0013 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 13=true :=
  (join_windows (step := 48) (j := 13) w1060_0013_piece26 w1060_0013_piece27)

private theorem w1060_0014_piece28 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 28=true := by decide +kernel
private theorem w1060_0014_piece29 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 48 29=true := by decide +kernel
private theorem w1060_0014 : Machine.window 9 0 Numbers.base1060 PriceData.ledger1060 96 14=true :=
  (join_windows (step := 48) (j := 14) w1060_0014_piece28 w1060_0014_piece29)

theorem batch1060_0000 : Machine.batch 9 0 Numbers.base1060 PriceData.ledger1060 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1060_0000) w1060_0001) w1060_0002) w1060_0003) w1060_0004) w1060_0005) w1060_0006) w1060_0007) w1060_0008) w1060_0009) w1060_0010) w1060_0011) w1060_0012) w1060_0013) w1060_0014)

private theorem w1124_0000_piece0 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 0=true := by decide +kernel
private theorem w1124_0000_piece1 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 1=true := by decide +kernel
private theorem w1124_0000 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 0=true :=
  (join_windows (step := 48) (j := 0) w1124_0000_piece0 w1124_0000_piece1)

private theorem w1124_0001_piece2 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 2=true := by decide +kernel
private theorem w1124_0001_piece3 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 3=true := by decide +kernel
private theorem w1124_0001 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 1=true :=
  (join_windows (step := 48) (j := 1) w1124_0001_piece2 w1124_0001_piece3)

private theorem w1124_0002_piece4 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 4=true := by decide +kernel
private theorem w1124_0002_piece5 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 5=true := by decide +kernel
private theorem w1124_0002 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 2=true :=
  (join_windows (step := 48) (j := 2) w1124_0002_piece4 w1124_0002_piece5)

private theorem w1124_0003_piece6 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 6=true := by decide +kernel
private theorem w1124_0003_piece7 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 7=true := by decide +kernel
private theorem w1124_0003 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 3=true :=
  (join_windows (step := 48) (j := 3) w1124_0003_piece6 w1124_0003_piece7)

private theorem w1124_0004_piece8 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 8=true := by decide +kernel
private theorem w1124_0004_piece9 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 9=true := by decide +kernel
private theorem w1124_0004 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 4=true :=
  (join_windows (step := 48) (j := 4) w1124_0004_piece8 w1124_0004_piece9)

private theorem w1124_0005_piece10 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 10=true := by decide +kernel
private theorem w1124_0005_piece11 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 11=true := by decide +kernel
private theorem w1124_0005 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 5=true :=
  (join_windows (step := 48) (j := 5) w1124_0005_piece10 w1124_0005_piece11)

private theorem w1124_0006_piece12 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 12=true := by decide +kernel
private theorem w1124_0006_piece13 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 13=true := by decide +kernel
private theorem w1124_0006 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 6=true :=
  (join_windows (step := 48) (j := 6) w1124_0006_piece12 w1124_0006_piece13)

private theorem w1124_0007_piece14 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 14=true := by decide +kernel
private theorem w1124_0007_piece15 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 15=true := by decide +kernel
private theorem w1124_0007 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 7=true :=
  (join_windows (step := 48) (j := 7) w1124_0007_piece14 w1124_0007_piece15)

private theorem w1124_0008_piece16 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 16=true := by decide +kernel
private theorem w1124_0008_piece17 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 17=true := by decide +kernel
private theorem w1124_0008 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 8=true :=
  (join_windows (step := 48) (j := 8) w1124_0008_piece16 w1124_0008_piece17)

private theorem w1124_0009_piece18 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 18=true := by decide +kernel
private theorem w1124_0009_piece19 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 19=true := by decide +kernel
private theorem w1124_0009 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 9=true :=
  (join_windows (step := 48) (j := 9) w1124_0009_piece18 w1124_0009_piece19)

private theorem w1124_0010_piece20 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 20=true := by decide +kernel
private theorem w1124_0010_piece21 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 21=true := by decide +kernel
private theorem w1124_0010 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 10=true :=
  (join_windows (step := 48) (j := 10) w1124_0010_piece20 w1124_0010_piece21)

private theorem w1124_0011_piece22 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 22=true := by decide +kernel
private theorem w1124_0011_piece23 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 23=true := by decide +kernel
private theorem w1124_0011 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 11=true :=
  (join_windows (step := 48) (j := 11) w1124_0011_piece22 w1124_0011_piece23)

private theorem w1124_0012_piece24 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 24=true := by decide +kernel
private theorem w1124_0012_piece25 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 25=true := by decide +kernel
private theorem w1124_0012 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 12=true :=
  (join_windows (step := 48) (j := 12) w1124_0012_piece24 w1124_0012_piece25)

private theorem w1124_0013_piece26 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 26=true := by decide +kernel
private theorem w1124_0013_piece27 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 27=true := by decide +kernel
private theorem w1124_0013 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 13=true :=
  (join_windows (step := 48) (j := 13) w1124_0013_piece26 w1124_0013_piece27)

private theorem w1124_0014_piece28 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 28=true := by decide +kernel
private theorem w1124_0014_piece29 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 29=true := by decide +kernel
private theorem w1124_0014 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 14=true :=
  (join_windows (step := 48) (j := 14) w1124_0014_piece28 w1124_0014_piece29)

private theorem w1124_0015_piece30 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 30=true := by decide +kernel
private theorem w1124_0015_piece31 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 31=true := by decide +kernel
private theorem w1124_0015 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 15=true :=
  (join_windows (step := 48) (j := 15) w1124_0015_piece30 w1124_0015_piece31)

private theorem w1124_0016_piece32 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 32=true := by decide +kernel
private theorem w1124_0016_piece33 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 33=true := by decide +kernel
private theorem w1124_0016 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 16=true :=
  (join_windows (step := 48) (j := 16) w1124_0016_piece32 w1124_0016_piece33)

private theorem w1124_0017_piece34 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 34=true := by decide +kernel
private theorem w1124_0017_piece35 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 35=true := by decide +kernel
private theorem w1124_0017 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 17=true :=
  (join_windows (step := 48) (j := 17) w1124_0017_piece34 w1124_0017_piece35)

private theorem w1124_0018_piece36 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 36=true := by decide +kernel
private theorem w1124_0018_piece37 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 37=true := by decide +kernel
private theorem w1124_0018 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 18=true :=
  (join_windows (step := 48) (j := 18) w1124_0018_piece36 w1124_0018_piece37)

private theorem w1124_0019_piece38 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 38=true := by decide +kernel
private theorem w1124_0019_piece39 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 39=true := by decide +kernel
private theorem w1124_0019 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 19=true :=
  (join_windows (step := 48) (j := 19) w1124_0019_piece38 w1124_0019_piece39)

private theorem w1124_0020_piece40 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 40=true := by decide +kernel
private theorem w1124_0020_piece41 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 41=true := by decide +kernel
private theorem w1124_0020 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 20=true :=
  (join_windows (step := 48) (j := 20) w1124_0020_piece40 w1124_0020_piece41)

private theorem w1124_0021_piece42 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 42=true := by decide +kernel
private theorem w1124_0021_piece43 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 43=true := by decide +kernel
private theorem w1124_0021 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 21=true :=
  (join_windows (step := 48) (j := 21) w1124_0021_piece42 w1124_0021_piece43)

private theorem w1124_0022_piece44 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 44=true := by decide +kernel
private theorem w1124_0022_piece45 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 45=true := by decide +kernel
private theorem w1124_0022 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 22=true :=
  (join_windows (step := 48) (j := 22) w1124_0022_piece44 w1124_0022_piece45)

private theorem w1124_0023_piece46 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 46=true := by decide +kernel
private theorem w1124_0023_piece47 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 47=true := by decide +kernel
private theorem w1124_0023 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 23=true :=
  (join_windows (step := 48) (j := 23) w1124_0023_piece46 w1124_0023_piece47)

private theorem w1124_0024_piece48 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 48=true := by decide +kernel
private theorem w1124_0024_piece49 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 49=true := by decide +kernel
private theorem w1124_0024 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 24=true :=
  (join_windows (step := 48) (j := 24) w1124_0024_piece48 w1124_0024_piece49)

private theorem w1124_0025_piece50 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 50=true := by decide +kernel
private theorem w1124_0025_piece51 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 51=true := by decide +kernel
private theorem w1124_0025 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 25=true :=
  (join_windows (step := 48) (j := 25) w1124_0025_piece50 w1124_0025_piece51)

private theorem w1124_0026_piece52 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 52=true := by decide +kernel
private theorem w1124_0026_piece53 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 53=true := by decide +kernel
private theorem w1124_0026 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 26=true :=
  (join_windows (step := 48) (j := 26) w1124_0026_piece52 w1124_0026_piece53)

private theorem w1124_0027_piece54 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 54=true := by decide +kernel
private theorem w1124_0027_piece55 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 55=true := by decide +kernel
private theorem w1124_0027 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 27=true :=
  (join_windows (step := 48) (j := 27) w1124_0027_piece54 w1124_0027_piece55)

private theorem w1124_0028_piece56 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 56=true := by decide +kernel
private theorem w1124_0028_piece57 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 57=true := by decide +kernel
private theorem w1124_0028 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 28=true :=
  (join_windows (step := 48) (j := 28) w1124_0028_piece56 w1124_0028_piece57)

private theorem w1124_0029_piece58 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 58=true := by decide +kernel
private theorem w1124_0029_piece59 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 59=true := by decide +kernel
private theorem w1124_0029 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 29=true :=
  (join_windows (step := 48) (j := 29) w1124_0029_piece58 w1124_0029_piece59)

private theorem w1124_0030_piece60 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 60=true := by decide +kernel
private theorem w1124_0030_piece61 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 61=true := by decide +kernel
private theorem w1124_0030 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 30=true :=
  (join_windows (step := 48) (j := 30) w1124_0030_piece60 w1124_0030_piece61)

private theorem w1124_0031_piece62 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 62=true := by decide +kernel
private theorem w1124_0031_piece63 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 63=true := by decide +kernel
private theorem w1124_0031 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 31=true :=
  (join_windows (step := 48) (j := 31) w1124_0031_piece62 w1124_0031_piece63)

private theorem w1124_0032_piece64 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 64=true := by decide +kernel
private theorem w1124_0032_piece65 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 65=true := by decide +kernel
private theorem w1124_0032 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 32=true :=
  (join_windows (step := 48) (j := 32) w1124_0032_piece64 w1124_0032_piece65)

private theorem w1124_0033_piece66 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 66=true := by decide +kernel
private theorem w1124_0033_piece67 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 67=true := by decide +kernel
private theorem w1124_0033 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 33=true :=
  (join_windows (step := 48) (j := 33) w1124_0033_piece66 w1124_0033_piece67)

private theorem w1124_0034_piece68 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 68=true := by decide +kernel
private theorem w1124_0034_piece69 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 69=true := by decide +kernel
private theorem w1124_0034 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 34=true :=
  (join_windows (step := 48) (j := 34) w1124_0034_piece68 w1124_0034_piece69)

private theorem w1124_0035_piece70 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 70=true := by decide +kernel
private theorem w1124_0035_piece71 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 71=true := by decide +kernel
private theorem w1124_0035 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 35=true :=
  (join_windows (step := 48) (j := 35) w1124_0035_piece70 w1124_0035_piece71)

private theorem w1124_0036_piece72 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 72=true := by decide +kernel
private theorem w1124_0036_piece73 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 73=true := by decide +kernel
private theorem w1124_0036 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 36=true :=
  (join_windows (step := 48) (j := 36) w1124_0036_piece72 w1124_0036_piece73)

private theorem w1124_0037_piece74 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 74=true := by decide +kernel
private theorem w1124_0037_piece75 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 75=true := by decide +kernel
private theorem w1124_0037 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 37=true :=
  (join_windows (step := 48) (j := 37) w1124_0037_piece74 w1124_0037_piece75)

private theorem w1124_0038_piece76 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 76=true := by decide +kernel
private theorem w1124_0038_piece77 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 77=true := by decide +kernel
private theorem w1124_0038 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 38=true :=
  (join_windows (step := 48) (j := 38) w1124_0038_piece76 w1124_0038_piece77)

private theorem w1124_0039_piece78 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 78=true := by decide +kernel
private theorem w1124_0039_piece79 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 79=true := by decide +kernel
private theorem w1124_0039 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 39=true :=
  (join_windows (step := 48) (j := 39) w1124_0039_piece78 w1124_0039_piece79)

private theorem w1124_0040_piece80 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 80=true := by decide +kernel
private theorem w1124_0040_piece81 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 81=true := by decide +kernel
private theorem w1124_0040 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 40=true :=
  (join_windows (step := 48) (j := 40) w1124_0040_piece80 w1124_0040_piece81)

private theorem w1124_0041_piece82 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 82=true := by decide +kernel
private theorem w1124_0041_piece83 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 83=true := by decide +kernel
private theorem w1124_0041 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 41=true :=
  (join_windows (step := 48) (j := 41) w1124_0041_piece82 w1124_0041_piece83)

private theorem w1124_0042_piece84 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 84=true := by decide +kernel
private theorem w1124_0042_piece85 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 85=true := by decide +kernel
private theorem w1124_0042 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 42=true :=
  (join_windows (step := 48) (j := 42) w1124_0042_piece84 w1124_0042_piece85)

private theorem w1124_0043_piece86 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 86=true := by decide +kernel
private theorem w1124_0043_piece87 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 87=true := by decide +kernel
private theorem w1124_0043 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 43=true :=
  (join_windows (step := 48) (j := 43) w1124_0043_piece86 w1124_0043_piece87)

private theorem w1124_0044_piece88 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 88=true := by decide +kernel
private theorem w1124_0044_piece89 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 48 89=true := by decide +kernel
private theorem w1124_0044 : Machine.window 9 0 Numbers.base1124 PriceData.ledger1124 96 44=true :=
  (join_windows (step := 48) (j := 44) w1124_0044_piece88 w1124_0044_piece89)

theorem batch1124_0000 : Machine.batch 9 0 Numbers.base1124 PriceData.ledger1124 96 0 45=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1124_0000) w1124_0001) w1124_0002) w1124_0003) w1124_0004) w1124_0005) w1124_0006) w1124_0007) w1124_0008) w1124_0009) w1124_0010) w1124_0011) w1124_0012) w1124_0013) w1124_0014) w1124_0015) w1124_0016) w1124_0017) w1124_0018) w1124_0019) w1124_0020) w1124_0021) w1124_0022) w1124_0023) w1124_0024) w1124_0025) w1124_0026) w1124_0027) w1124_0028) w1124_0029) w1124_0030) w1124_0031) w1124_0032) w1124_0033) w1124_0034) w1124_0035) w1124_0036) w1124_0037) w1124_0038) w1124_0039) w1124_0040) w1124_0041) w1124_0042) w1124_0043) w1124_0044)

end Levine.BookPair.IntegerChecks
