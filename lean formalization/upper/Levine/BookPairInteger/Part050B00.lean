import Levine.BookPairNumbers.Part050
import Levine.BookPairPriceData.Part050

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

private theorem w1410_0000_piece0 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 0=true := by decide +kernel
private theorem w1410_0000_piece1 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 1=true := by decide +kernel
private theorem w1410_0000 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 0=true :=
  (join_windows (step := 48) (j := 0) w1410_0000_piece0 w1410_0000_piece1)

private theorem w1410_0001_piece2 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 2=true := by decide +kernel
private theorem w1410_0001_piece3 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 3=true := by decide +kernel
private theorem w1410_0001 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 1=true :=
  (join_windows (step := 48) (j := 1) w1410_0001_piece2 w1410_0001_piece3)

private theorem w1410_0002_piece4 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 4=true := by decide +kernel
private theorem w1410_0002_piece5 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 5=true := by decide +kernel
private theorem w1410_0002 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 2=true :=
  (join_windows (step := 48) (j := 2) w1410_0002_piece4 w1410_0002_piece5)

private theorem w1410_0003_piece6 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 6=true := by decide +kernel
private theorem w1410_0003_piece7 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 7=true := by decide +kernel
private theorem w1410_0003 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 3=true :=
  (join_windows (step := 48) (j := 3) w1410_0003_piece6 w1410_0003_piece7)

private theorem w1410_0004_piece8 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 8=true := by decide +kernel
private theorem w1410_0004_piece9 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 9=true := by decide +kernel
private theorem w1410_0004 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 4=true :=
  (join_windows (step := 48) (j := 4) w1410_0004_piece8 w1410_0004_piece9)

private theorem w1410_0005_piece10 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 10=true := by decide +kernel
private theorem w1410_0005_piece11 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 11=true := by decide +kernel
private theorem w1410_0005 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 5=true :=
  (join_windows (step := 48) (j := 5) w1410_0005_piece10 w1410_0005_piece11)

private theorem w1410_0006_piece12 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 12=true := by decide +kernel
private theorem w1410_0006_piece13 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 13=true := by decide +kernel
private theorem w1410_0006 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 6=true :=
  (join_windows (step := 48) (j := 6) w1410_0006_piece12 w1410_0006_piece13)

private theorem w1410_0007_piece14 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 14=true := by decide +kernel
private theorem w1410_0007_piece15 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 15=true := by decide +kernel
private theorem w1410_0007 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 7=true :=
  (join_windows (step := 48) (j := 7) w1410_0007_piece14 w1410_0007_piece15)

private theorem w1410_0008_piece16 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 16=true := by decide +kernel
private theorem w1410_0008_piece17 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 17=true := by decide +kernel
private theorem w1410_0008 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 8=true :=
  (join_windows (step := 48) (j := 8) w1410_0008_piece16 w1410_0008_piece17)

private theorem w1410_0009_piece18 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 18=true := by decide +kernel
private theorem w1410_0009_piece19 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 48 19=true := by decide +kernel
private theorem w1410_0009 : Machine.window 10 0 Numbers.base1410 PriceData.ledger1410 96 9=true :=
  (join_windows (step := 48) (j := 9) w1410_0009_piece18 w1410_0009_piece19)

theorem batch1410_0000 : Machine.batch 10 0 Numbers.base1410 PriceData.ledger1410 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1410_0000) w1410_0001) w1410_0002) w1410_0003) w1410_0004) w1410_0005) w1410_0006) w1410_0007) w1410_0008) w1410_0009)

private theorem w1408_0000_piece0 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 0=true := by decide +kernel
private theorem w1408_0000_piece1 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 1=true := by decide +kernel
private theorem w1408_0000 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 0=true :=
  (join_windows (step := 48) (j := 0) w1408_0000_piece0 w1408_0000_piece1)

private theorem w1408_0001_piece2 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 2=true := by decide +kernel
private theorem w1408_0001_piece3 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 3=true := by decide +kernel
private theorem w1408_0001 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 1=true :=
  (join_windows (step := 48) (j := 1) w1408_0001_piece2 w1408_0001_piece3)

private theorem w1408_0002_piece4 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 4=true := by decide +kernel
private theorem w1408_0002_piece5 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 5=true := by decide +kernel
private theorem w1408_0002 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 2=true :=
  (join_windows (step := 48) (j := 2) w1408_0002_piece4 w1408_0002_piece5)

private theorem w1408_0003_piece6 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 6=true := by decide +kernel
private theorem w1408_0003_piece7 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 7=true := by decide +kernel
private theorem w1408_0003 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 3=true :=
  (join_windows (step := 48) (j := 3) w1408_0003_piece6 w1408_0003_piece7)

private theorem w1408_0004_piece8 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 8=true := by decide +kernel
private theorem w1408_0004_piece9 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 9=true := by decide +kernel
private theorem w1408_0004 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 4=true :=
  (join_windows (step := 48) (j := 4) w1408_0004_piece8 w1408_0004_piece9)

private theorem w1408_0005_piece10 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 10=true := by decide +kernel
private theorem w1408_0005_piece11 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 11=true := by decide +kernel
private theorem w1408_0005 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 5=true :=
  (join_windows (step := 48) (j := 5) w1408_0005_piece10 w1408_0005_piece11)

private theorem w1408_0006_piece12 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 12=true := by decide +kernel
private theorem w1408_0006_piece13 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 13=true := by decide +kernel
private theorem w1408_0006 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 6=true :=
  (join_windows (step := 48) (j := 6) w1408_0006_piece12 w1408_0006_piece13)

private theorem w1408_0007_piece14 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 14=true := by decide +kernel
private theorem w1408_0007_piece15 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 15=true := by decide +kernel
private theorem w1408_0007 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 7=true :=
  (join_windows (step := 48) (j := 7) w1408_0007_piece14 w1408_0007_piece15)

private theorem w1408_0008_piece16 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 16=true := by decide +kernel
private theorem w1408_0008_piece17 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 17=true := by decide +kernel
private theorem w1408_0008 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 8=true :=
  (join_windows (step := 48) (j := 8) w1408_0008_piece16 w1408_0008_piece17)

private theorem w1408_0009_piece18 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 18=true := by decide +kernel
private theorem w1408_0009_piece19 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 48 19=true := by decide +kernel
private theorem w1408_0009 : Machine.window 10 0 Numbers.base1408 PriceData.ledger1408 96 9=true :=
  (join_windows (step := 48) (j := 9) w1408_0009_piece18 w1408_0009_piece19)

theorem batch1408_0000 : Machine.batch 10 0 Numbers.base1408 PriceData.ledger1408 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1408_0000) w1408_0001) w1408_0002) w1408_0003) w1408_0004) w1408_0005) w1408_0006) w1408_0007) w1408_0008) w1408_0009)

private theorem w1404_0000_piece0 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 0=true := by decide +kernel
private theorem w1404_0000_piece1 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 1=true := by decide +kernel
private theorem w1404_0000 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 0=true :=
  (join_windows (step := 48) (j := 0) w1404_0000_piece0 w1404_0000_piece1)

private theorem w1404_0001_piece2 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 2=true := by decide +kernel
private theorem w1404_0001_piece3 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 3=true := by decide +kernel
private theorem w1404_0001 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 1=true :=
  (join_windows (step := 48) (j := 1) w1404_0001_piece2 w1404_0001_piece3)

private theorem w1404_0002_piece4 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 4=true := by decide +kernel
private theorem w1404_0002_piece5 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 5=true := by decide +kernel
private theorem w1404_0002 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 2=true :=
  (join_windows (step := 48) (j := 2) w1404_0002_piece4 w1404_0002_piece5)

private theorem w1404_0003_piece6 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 6=true := by decide +kernel
private theorem w1404_0003_piece7 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 7=true := by decide +kernel
private theorem w1404_0003 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 3=true :=
  (join_windows (step := 48) (j := 3) w1404_0003_piece6 w1404_0003_piece7)

private theorem w1404_0004_piece8 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 8=true := by decide +kernel
private theorem w1404_0004_piece9 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 9=true := by decide +kernel
private theorem w1404_0004 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 4=true :=
  (join_windows (step := 48) (j := 4) w1404_0004_piece8 w1404_0004_piece9)

private theorem w1404_0005_piece10 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 10=true := by decide +kernel
private theorem w1404_0005_piece11 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 11=true := by decide +kernel
private theorem w1404_0005 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 5=true :=
  (join_windows (step := 48) (j := 5) w1404_0005_piece10 w1404_0005_piece11)

private theorem w1404_0006_piece12 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 12=true := by decide +kernel
private theorem w1404_0006_piece13 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 13=true := by decide +kernel
private theorem w1404_0006 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 6=true :=
  (join_windows (step := 48) (j := 6) w1404_0006_piece12 w1404_0006_piece13)

private theorem w1404_0007_piece14 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 14=true := by decide +kernel
private theorem w1404_0007_piece15 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 15=true := by decide +kernel
private theorem w1404_0007 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 7=true :=
  (join_windows (step := 48) (j := 7) w1404_0007_piece14 w1404_0007_piece15)

private theorem w1404_0008_piece16 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 16=true := by decide +kernel
private theorem w1404_0008_piece17 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 17=true := by decide +kernel
private theorem w1404_0008 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 8=true :=
  (join_windows (step := 48) (j := 8) w1404_0008_piece16 w1404_0008_piece17)

private theorem w1404_0009_piece18 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 18=true := by decide +kernel
private theorem w1404_0009_piece19 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 19=true := by decide +kernel
private theorem w1404_0009 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 9=true :=
  (join_windows (step := 48) (j := 9) w1404_0009_piece18 w1404_0009_piece19)

private theorem w1404_0010_piece20 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 20=true := by decide +kernel
private theorem w1404_0010_piece21 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 48 21=true := by decide +kernel
private theorem w1404_0010 : Machine.window 10 0 Numbers.base1404 PriceData.ledger1404 96 10=true :=
  (join_windows (step := 48) (j := 10) w1404_0010_piece20 w1404_0010_piece21)

theorem batch1404_0000 : Machine.batch 10 0 Numbers.base1404 PriceData.ledger1404 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1404_0000) w1404_0001) w1404_0002) w1404_0003) w1404_0004) w1404_0005) w1404_0006) w1404_0007) w1404_0008) w1404_0009) w1404_0010)

private theorem w1402_0000_piece0 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 0=true := by decide +kernel
private theorem w1402_0000_piece1 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 1=true := by decide +kernel
private theorem w1402_0000_piece2 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 2=true := by decide +kernel
private theorem w1402_0000_piece3 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 3=true := by decide +kernel
private theorem w1402_0000 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1402_0000_piece0 w1402_0000_piece1) (join_windows (step := 24) (j := 1) w1402_0000_piece2 w1402_0000_piece3))

private theorem w1402_0001_piece4 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 4=true := by decide +kernel
private theorem w1402_0001_piece5 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 5=true := by decide +kernel
private theorem w1402_0001_piece6 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 6=true := by decide +kernel
private theorem w1402_0001_piece7 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 7=true := by decide +kernel
private theorem w1402_0001 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1402_0001_piece4 w1402_0001_piece5) (join_windows (step := 24) (j := 3) w1402_0001_piece6 w1402_0001_piece7))

private theorem w1402_0002_piece8 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 8=true := by decide +kernel
private theorem w1402_0002_piece9 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 9=true := by decide +kernel
private theorem w1402_0002_piece10 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 10=true := by decide +kernel
private theorem w1402_0002_piece11 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 11=true := by decide +kernel
private theorem w1402_0002 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1402_0002_piece8 w1402_0002_piece9) (join_windows (step := 24) (j := 5) w1402_0002_piece10 w1402_0002_piece11))

private theorem w1402_0003_piece12 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 12=true := by decide +kernel
private theorem w1402_0003_piece13 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 13=true := by decide +kernel
private theorem w1402_0003_piece14 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 14=true := by decide +kernel
private theorem w1402_0003_piece15 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 15=true := by decide +kernel
private theorem w1402_0003 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1402_0003_piece12 w1402_0003_piece13) (join_windows (step := 24) (j := 7) w1402_0003_piece14 w1402_0003_piece15))

private theorem w1402_0004_piece16 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 16=true := by decide +kernel
private theorem w1402_0004_piece17 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 17=true := by decide +kernel
private theorem w1402_0004_piece18 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 18=true := by decide +kernel
private theorem w1402_0004_piece19 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 19=true := by decide +kernel
private theorem w1402_0004 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1402_0004_piece16 w1402_0004_piece17) (join_windows (step := 24) (j := 9) w1402_0004_piece18 w1402_0004_piece19))

private theorem w1402_0005_piece20 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 20=true := by decide +kernel
private theorem w1402_0005_piece21 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 21=true := by decide +kernel
private theorem w1402_0005_piece22 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 22=true := by decide +kernel
private theorem w1402_0005_piece23 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 23=true := by decide +kernel
private theorem w1402_0005 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1402_0005_piece20 w1402_0005_piece21) (join_windows (step := 24) (j := 11) w1402_0005_piece22 w1402_0005_piece23))

private theorem w1402_0006_piece24 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 24=true := by decide +kernel
private theorem w1402_0006_piece25 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 25=true := by decide +kernel
private theorem w1402_0006_piece26 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 26=true := by decide +kernel
private theorem w1402_0006_piece27 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 27=true := by decide +kernel
private theorem w1402_0006 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1402_0006_piece24 w1402_0006_piece25) (join_windows (step := 24) (j := 13) w1402_0006_piece26 w1402_0006_piece27))

private theorem w1402_0007_piece28 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 28=true := by decide +kernel
private theorem w1402_0007_piece29 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 29=true := by decide +kernel
private theorem w1402_0007_piece30 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 30=true := by decide +kernel
private theorem w1402_0007_piece31 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 31=true := by decide +kernel
private theorem w1402_0007 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1402_0007_piece28 w1402_0007_piece29) (join_windows (step := 24) (j := 15) w1402_0007_piece30 w1402_0007_piece31))

private theorem w1402_0008_piece32 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 32=true := by decide +kernel
private theorem w1402_0008_piece33 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 33=true := by decide +kernel
private theorem w1402_0008_piece34 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 34=true := by decide +kernel
private theorem w1402_0008_piece35 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 35=true := by decide +kernel
private theorem w1402_0008 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1402_0008_piece32 w1402_0008_piece33) (join_windows (step := 24) (j := 17) w1402_0008_piece34 w1402_0008_piece35))

private theorem w1402_0009_piece36 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 36=true := by decide +kernel
private theorem w1402_0009_piece37 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 37=true := by decide +kernel
private theorem w1402_0009_piece38 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 38=true := by decide +kernel
private theorem w1402_0009_piece39 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 39=true := by decide +kernel
private theorem w1402_0009 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1402_0009_piece36 w1402_0009_piece37) (join_windows (step := 24) (j := 19) w1402_0009_piece38 w1402_0009_piece39))

private theorem w1402_0010_piece40 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 40=true := by decide +kernel
private theorem w1402_0010_piece41 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 41=true := by decide +kernel
private theorem w1402_0010_piece42 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 42=true := by decide +kernel
private theorem w1402_0010_piece43 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 43=true := by decide +kernel
private theorem w1402_0010 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1402_0010_piece40 w1402_0010_piece41) (join_windows (step := 24) (j := 21) w1402_0010_piece42 w1402_0010_piece43))

private theorem w1402_0011_piece44 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 44=true := by decide +kernel
private theorem w1402_0011_piece45 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 45=true := by decide +kernel
private theorem w1402_0011_piece46 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 46=true := by decide +kernel
private theorem w1402_0011_piece47 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 24 47=true := by decide +kernel
private theorem w1402_0011 : Machine.window 11 0 Numbers.base1402 PriceData.ledger1402 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1402_0011_piece44 w1402_0011_piece45) (join_windows (step := 24) (j := 23) w1402_0011_piece46 w1402_0011_piece47))

theorem batch1402_0000 : Machine.batch 11 0 Numbers.base1402 PriceData.ledger1402 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1402_0000) w1402_0001) w1402_0002) w1402_0003) w1402_0004) w1402_0005) w1402_0006) w1402_0007) w1402_0008) w1402_0009) w1402_0010) w1402_0011)

private theorem w1413_0000_piece0 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 0=true := by decide +kernel
private theorem w1413_0000_piece1 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 1=true := by decide +kernel
private theorem w1413_0000_piece2 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 2=true := by decide +kernel
private theorem w1413_0000_piece3 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 3=true := by decide +kernel
private theorem w1413_0000 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1413_0000_piece0 w1413_0000_piece1) (join_windows (step := 24) (j := 1) w1413_0000_piece2 w1413_0000_piece3))

private theorem w1413_0001_piece4 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 4=true := by decide +kernel
private theorem w1413_0001_piece5 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 5=true := by decide +kernel
private theorem w1413_0001_piece6 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 6=true := by decide +kernel
private theorem w1413_0001_piece7 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 7=true := by decide +kernel
private theorem w1413_0001 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1413_0001_piece4 w1413_0001_piece5) (join_windows (step := 24) (j := 3) w1413_0001_piece6 w1413_0001_piece7))

private theorem w1413_0002_piece8 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 8=true := by decide +kernel
private theorem w1413_0002_piece9 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 9=true := by decide +kernel
private theorem w1413_0002_piece10 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 10=true := by decide +kernel
private theorem w1413_0002_piece11 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 11=true := by decide +kernel
private theorem w1413_0002 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1413_0002_piece8 w1413_0002_piece9) (join_windows (step := 24) (j := 5) w1413_0002_piece10 w1413_0002_piece11))

private theorem w1413_0003_piece12 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 12=true := by decide +kernel
private theorem w1413_0003_piece13 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 13=true := by decide +kernel
private theorem w1413_0003_piece14 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 14=true := by decide +kernel
private theorem w1413_0003_piece15 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 15=true := by decide +kernel
private theorem w1413_0003 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1413_0003_piece12 w1413_0003_piece13) (join_windows (step := 24) (j := 7) w1413_0003_piece14 w1413_0003_piece15))

private theorem w1413_0004_piece16 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 16=true := by decide +kernel
private theorem w1413_0004_piece17 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 17=true := by decide +kernel
private theorem w1413_0004_piece18 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 18=true := by decide +kernel
private theorem w1413_0004_piece19 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 19=true := by decide +kernel
private theorem w1413_0004 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1413_0004_piece16 w1413_0004_piece17) (join_windows (step := 24) (j := 9) w1413_0004_piece18 w1413_0004_piece19))

private theorem w1413_0005_piece20 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 20=true := by decide +kernel
private theorem w1413_0005_piece21 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 21=true := by decide +kernel
private theorem w1413_0005_piece22 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 22=true := by decide +kernel
private theorem w1413_0005_piece23 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 23=true := by decide +kernel
private theorem w1413_0005 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1413_0005_piece20 w1413_0005_piece21) (join_windows (step := 24) (j := 11) w1413_0005_piece22 w1413_0005_piece23))

private theorem w1413_0006_piece24 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 24=true := by decide +kernel
private theorem w1413_0006_piece25 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 25=true := by decide +kernel
private theorem w1413_0006_piece26 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 26=true := by decide +kernel
private theorem w1413_0006_piece27 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 27=true := by decide +kernel
private theorem w1413_0006 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1413_0006_piece24 w1413_0006_piece25) (join_windows (step := 24) (j := 13) w1413_0006_piece26 w1413_0006_piece27))

private theorem w1413_0007_piece28 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 28=true := by decide +kernel
private theorem w1413_0007_piece29 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 29=true := by decide +kernel
private theorem w1413_0007_piece30 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 30=true := by decide +kernel
private theorem w1413_0007_piece31 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 31=true := by decide +kernel
private theorem w1413_0007 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1413_0007_piece28 w1413_0007_piece29) (join_windows (step := 24) (j := 15) w1413_0007_piece30 w1413_0007_piece31))

private theorem w1413_0008_piece32 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 32=true := by decide +kernel
private theorem w1413_0008_piece33 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 33=true := by decide +kernel
private theorem w1413_0008_piece34 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 34=true := by decide +kernel
private theorem w1413_0008_piece35 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 35=true := by decide +kernel
private theorem w1413_0008 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1413_0008_piece32 w1413_0008_piece33) (join_windows (step := 24) (j := 17) w1413_0008_piece34 w1413_0008_piece35))

private theorem w1413_0009_piece36 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 36=true := by decide +kernel
private theorem w1413_0009_piece37 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 37=true := by decide +kernel
private theorem w1413_0009_piece38 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 38=true := by decide +kernel
private theorem w1413_0009_piece39 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 39=true := by decide +kernel
private theorem w1413_0009 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1413_0009_piece36 w1413_0009_piece37) (join_windows (step := 24) (j := 19) w1413_0009_piece38 w1413_0009_piece39))

private theorem w1413_0010_piece40 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 40=true := by decide +kernel
private theorem w1413_0010_piece41 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 41=true := by decide +kernel
private theorem w1413_0010_piece42 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 42=true := by decide +kernel
private theorem w1413_0010_piece43 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 43=true := by decide +kernel
private theorem w1413_0010 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1413_0010_piece40 w1413_0010_piece41) (join_windows (step := 24) (j := 21) w1413_0010_piece42 w1413_0010_piece43))

private theorem w1413_0011_piece44 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 44=true := by decide +kernel
private theorem w1413_0011_piece45 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 45=true := by decide +kernel
private theorem w1413_0011_piece46 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 46=true := by decide +kernel
private theorem w1413_0011_piece47 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 24 47=true := by decide +kernel
private theorem w1413_0011 : Machine.window 11 0 Numbers.base1413 PriceData.ledger1413 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1413_0011_piece44 w1413_0011_piece45) (join_windows (step := 24) (j := 23) w1413_0011_piece46 w1413_0011_piece47))

theorem batch1413_0000 : Machine.batch 11 0 Numbers.base1413 PriceData.ledger1413 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1413_0000) w1413_0001) w1413_0002) w1413_0003) w1413_0004) w1413_0005) w1413_0006) w1413_0007) w1413_0008) w1413_0009) w1413_0010) w1413_0011)

private theorem w1425_0000_piece0 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 0=true := by decide +kernel
private theorem w1425_0000_piece1 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 1=true := by decide +kernel
private theorem w1425_0000_piece2 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 2=true := by decide +kernel
private theorem w1425_0000_piece3 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 3=true := by decide +kernel
private theorem w1425_0000 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1425_0000_piece0 w1425_0000_piece1) (join_windows (step := 24) (j := 1) w1425_0000_piece2 w1425_0000_piece3))

private theorem w1425_0001_piece4 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 4=true := by decide +kernel
private theorem w1425_0001_piece5 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 5=true := by decide +kernel
private theorem w1425_0001_piece6 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 6=true := by decide +kernel
private theorem w1425_0001_piece7 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 7=true := by decide +kernel
private theorem w1425_0001 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1425_0001_piece4 w1425_0001_piece5) (join_windows (step := 24) (j := 3) w1425_0001_piece6 w1425_0001_piece7))

private theorem w1425_0002_piece8 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 8=true := by decide +kernel
private theorem w1425_0002_piece9 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 9=true := by decide +kernel
private theorem w1425_0002_piece10 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 10=true := by decide +kernel
private theorem w1425_0002_piece11 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 11=true := by decide +kernel
private theorem w1425_0002 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1425_0002_piece8 w1425_0002_piece9) (join_windows (step := 24) (j := 5) w1425_0002_piece10 w1425_0002_piece11))

private theorem w1425_0003_piece12 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 12=true := by decide +kernel
private theorem w1425_0003_piece13 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 13=true := by decide +kernel
private theorem w1425_0003_piece14 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 14=true := by decide +kernel
private theorem w1425_0003_piece15 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 15=true := by decide +kernel
private theorem w1425_0003 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1425_0003_piece12 w1425_0003_piece13) (join_windows (step := 24) (j := 7) w1425_0003_piece14 w1425_0003_piece15))

private theorem w1425_0004_piece16 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 16=true := by decide +kernel
private theorem w1425_0004_piece17 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 17=true := by decide +kernel
private theorem w1425_0004_piece18 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 18=true := by decide +kernel
private theorem w1425_0004_piece19 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 19=true := by decide +kernel
private theorem w1425_0004 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1425_0004_piece16 w1425_0004_piece17) (join_windows (step := 24) (j := 9) w1425_0004_piece18 w1425_0004_piece19))

private theorem w1425_0005_piece20 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 20=true := by decide +kernel
private theorem w1425_0005_piece21 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 21=true := by decide +kernel
private theorem w1425_0005_piece22 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 22=true := by decide +kernel
private theorem w1425_0005_piece23 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 23=true := by decide +kernel
private theorem w1425_0005 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1425_0005_piece20 w1425_0005_piece21) (join_windows (step := 24) (j := 11) w1425_0005_piece22 w1425_0005_piece23))

private theorem w1425_0006_piece24 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 24=true := by decide +kernel
private theorem w1425_0006_piece25 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 25=true := by decide +kernel
private theorem w1425_0006_piece26 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 26=true := by decide +kernel
private theorem w1425_0006_piece27 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 27=true := by decide +kernel
private theorem w1425_0006 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1425_0006_piece24 w1425_0006_piece25) (join_windows (step := 24) (j := 13) w1425_0006_piece26 w1425_0006_piece27))

private theorem w1425_0007_piece28 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 28=true := by decide +kernel
private theorem w1425_0007_piece29 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 29=true := by decide +kernel
private theorem w1425_0007_piece30 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 30=true := by decide +kernel
private theorem w1425_0007_piece31 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 31=true := by decide +kernel
private theorem w1425_0007 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1425_0007_piece28 w1425_0007_piece29) (join_windows (step := 24) (j := 15) w1425_0007_piece30 w1425_0007_piece31))

private theorem w1425_0008_piece32 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 32=true := by decide +kernel
private theorem w1425_0008_piece33 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 33=true := by decide +kernel
private theorem w1425_0008_piece34 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 34=true := by decide +kernel
private theorem w1425_0008_piece35 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 35=true := by decide +kernel
private theorem w1425_0008 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1425_0008_piece32 w1425_0008_piece33) (join_windows (step := 24) (j := 17) w1425_0008_piece34 w1425_0008_piece35))

private theorem w1425_0009_piece36 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 36=true := by decide +kernel
private theorem w1425_0009_piece37 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 37=true := by decide +kernel
private theorem w1425_0009_piece38 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 38=true := by decide +kernel
private theorem w1425_0009_piece39 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 39=true := by decide +kernel
private theorem w1425_0009 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1425_0009_piece36 w1425_0009_piece37) (join_windows (step := 24) (j := 19) w1425_0009_piece38 w1425_0009_piece39))

private theorem w1425_0010_piece40 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 40=true := by decide +kernel
private theorem w1425_0010_piece41 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 41=true := by decide +kernel
private theorem w1425_0010_piece42 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 42=true := by decide +kernel
private theorem w1425_0010_piece43 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 43=true := by decide +kernel
private theorem w1425_0010 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1425_0010_piece40 w1425_0010_piece41) (join_windows (step := 24) (j := 21) w1425_0010_piece42 w1425_0010_piece43))

private theorem w1425_0011_piece44 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 44=true := by decide +kernel
private theorem w1425_0011_piece45 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 45=true := by decide +kernel
private theorem w1425_0011_piece46 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 46=true := by decide +kernel
private theorem w1425_0011_piece47 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 24 47=true := by decide +kernel
private theorem w1425_0011 : Machine.window 11 0 Numbers.base1425 PriceData.ledger1425 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1425_0011_piece44 w1425_0011_piece45) (join_windows (step := 24) (j := 23) w1425_0011_piece46 w1425_0011_piece47))

theorem batch1425_0000 : Machine.batch 11 0 Numbers.base1425 PriceData.ledger1425 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1425_0000) w1425_0001) w1425_0002) w1425_0003) w1425_0004) w1425_0005) w1425_0006) w1425_0007) w1425_0008) w1425_0009) w1425_0010) w1425_0011)

end Levine.BookPair.IntegerChecks
