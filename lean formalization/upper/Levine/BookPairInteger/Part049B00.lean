import Levine.BookPairNumbers.Part049
import Levine.BookPairPriceData.Part049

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

private theorem w1392_0000_piece0 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 0=true := by decide +kernel
private theorem w1392_0000_piece1 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 1=true := by decide +kernel
private theorem w1392_0000 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 0=true :=
  (join_windows (step := 48) (j := 0) w1392_0000_piece0 w1392_0000_piece1)

private theorem w1392_0001_piece2 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 2=true := by decide +kernel
private theorem w1392_0001_piece3 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 3=true := by decide +kernel
private theorem w1392_0001 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 1=true :=
  (join_windows (step := 48) (j := 1) w1392_0001_piece2 w1392_0001_piece3)

private theorem w1392_0002_piece4 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 4=true := by decide +kernel
private theorem w1392_0002_piece5 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 5=true := by decide +kernel
private theorem w1392_0002 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 2=true :=
  (join_windows (step := 48) (j := 2) w1392_0002_piece4 w1392_0002_piece5)

private theorem w1392_0003_piece6 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 6=true := by decide +kernel
private theorem w1392_0003_piece7 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 7=true := by decide +kernel
private theorem w1392_0003 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 3=true :=
  (join_windows (step := 48) (j := 3) w1392_0003_piece6 w1392_0003_piece7)

private theorem w1392_0004_piece8 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 8=true := by decide +kernel
private theorem w1392_0004_piece9 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 9=true := by decide +kernel
private theorem w1392_0004 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 4=true :=
  (join_windows (step := 48) (j := 4) w1392_0004_piece8 w1392_0004_piece9)

private theorem w1392_0005_piece10 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 10=true := by decide +kernel
private theorem w1392_0005_piece11 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 11=true := by decide +kernel
private theorem w1392_0005 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 5=true :=
  (join_windows (step := 48) (j := 5) w1392_0005_piece10 w1392_0005_piece11)

private theorem w1392_0006_piece12 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 12=true := by decide +kernel
private theorem w1392_0006_piece13 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 13=true := by decide +kernel
private theorem w1392_0006 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 6=true :=
  (join_windows (step := 48) (j := 6) w1392_0006_piece12 w1392_0006_piece13)

private theorem w1392_0007_piece14 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 14=true := by decide +kernel
private theorem w1392_0007_piece15 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 15=true := by decide +kernel
private theorem w1392_0007 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 7=true :=
  (join_windows (step := 48) (j := 7) w1392_0007_piece14 w1392_0007_piece15)

private theorem w1392_0008_piece16 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 16=true := by decide +kernel
private theorem w1392_0008_piece17 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 17=true := by decide +kernel
private theorem w1392_0008 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 8=true :=
  (join_windows (step := 48) (j := 8) w1392_0008_piece16 w1392_0008_piece17)

private theorem w1392_0009_piece18 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 18=true := by decide +kernel
private theorem w1392_0009_piece19 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 48 19=true := by decide +kernel
private theorem w1392_0009 : Machine.window 10 0 Numbers.base1392 PriceData.ledger1392 96 9=true :=
  (join_windows (step := 48) (j := 9) w1392_0009_piece18 w1392_0009_piece19)

theorem batch1392_0000 : Machine.batch 10 0 Numbers.base1392 PriceData.ledger1392 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1392_0000) w1392_0001) w1392_0002) w1392_0003) w1392_0004) w1392_0005) w1392_0006) w1392_0007) w1392_0008) w1392_0009)

private theorem w1394_0000_piece0 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 0=true := by decide +kernel
private theorem w1394_0000_piece1 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 1=true := by decide +kernel
private theorem w1394_0000 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 0=true :=
  (join_windows (step := 48) (j := 0) w1394_0000_piece0 w1394_0000_piece1)

private theorem w1394_0001_piece2 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 2=true := by decide +kernel
private theorem w1394_0001_piece3 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 3=true := by decide +kernel
private theorem w1394_0001 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 1=true :=
  (join_windows (step := 48) (j := 1) w1394_0001_piece2 w1394_0001_piece3)

private theorem w1394_0002_piece4 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 4=true := by decide +kernel
private theorem w1394_0002_piece5 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 5=true := by decide +kernel
private theorem w1394_0002 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 2=true :=
  (join_windows (step := 48) (j := 2) w1394_0002_piece4 w1394_0002_piece5)

private theorem w1394_0003_piece6 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 6=true := by decide +kernel
private theorem w1394_0003_piece7 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 7=true := by decide +kernel
private theorem w1394_0003 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 3=true :=
  (join_windows (step := 48) (j := 3) w1394_0003_piece6 w1394_0003_piece7)

private theorem w1394_0004_piece8 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 8=true := by decide +kernel
private theorem w1394_0004_piece9 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 9=true := by decide +kernel
private theorem w1394_0004 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 4=true :=
  (join_windows (step := 48) (j := 4) w1394_0004_piece8 w1394_0004_piece9)

private theorem w1394_0005_piece10 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 10=true := by decide +kernel
private theorem w1394_0005_piece11 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 11=true := by decide +kernel
private theorem w1394_0005 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 5=true :=
  (join_windows (step := 48) (j := 5) w1394_0005_piece10 w1394_0005_piece11)

private theorem w1394_0006_piece12 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 12=true := by decide +kernel
private theorem w1394_0006_piece13 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 13=true := by decide +kernel
private theorem w1394_0006 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 6=true :=
  (join_windows (step := 48) (j := 6) w1394_0006_piece12 w1394_0006_piece13)

private theorem w1394_0007_piece14 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 14=true := by decide +kernel
private theorem w1394_0007_piece15 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 15=true := by decide +kernel
private theorem w1394_0007 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 7=true :=
  (join_windows (step := 48) (j := 7) w1394_0007_piece14 w1394_0007_piece15)

private theorem w1394_0008_piece16 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 16=true := by decide +kernel
private theorem w1394_0008_piece17 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 17=true := by decide +kernel
private theorem w1394_0008 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 8=true :=
  (join_windows (step := 48) (j := 8) w1394_0008_piece16 w1394_0008_piece17)

private theorem w1394_0009_piece18 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 18=true := by decide +kernel
private theorem w1394_0009_piece19 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 48 19=true := by decide +kernel
private theorem w1394_0009 : Machine.window 10 0 Numbers.base1394 PriceData.ledger1394 96 9=true :=
  (join_windows (step := 48) (j := 9) w1394_0009_piece18 w1394_0009_piece19)

theorem batch1394_0000 : Machine.batch 10 0 Numbers.base1394 PriceData.ledger1394 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1394_0000) w1394_0001) w1394_0002) w1394_0003) w1394_0004) w1394_0005) w1394_0006) w1394_0007) w1394_0008) w1394_0009)

private theorem w1383_0000_piece0 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 0=true := by decide +kernel
private theorem w1383_0000_piece1 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 1=true := by decide +kernel
private theorem w1383_0000 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 0=true :=
  (join_windows (step := 48) (j := 0) w1383_0000_piece0 w1383_0000_piece1)

private theorem w1383_0001_piece2 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 2=true := by decide +kernel
private theorem w1383_0001_piece3 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 3=true := by decide +kernel
private theorem w1383_0001 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 1=true :=
  (join_windows (step := 48) (j := 1) w1383_0001_piece2 w1383_0001_piece3)

private theorem w1383_0002_piece4 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 4=true := by decide +kernel
private theorem w1383_0002_piece5 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 5=true := by decide +kernel
private theorem w1383_0002 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 2=true :=
  (join_windows (step := 48) (j := 2) w1383_0002_piece4 w1383_0002_piece5)

private theorem w1383_0003_piece6 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 6=true := by decide +kernel
private theorem w1383_0003_piece7 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 7=true := by decide +kernel
private theorem w1383_0003 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 3=true :=
  (join_windows (step := 48) (j := 3) w1383_0003_piece6 w1383_0003_piece7)

private theorem w1383_0004_piece8 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 8=true := by decide +kernel
private theorem w1383_0004_piece9 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 9=true := by decide +kernel
private theorem w1383_0004 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 4=true :=
  (join_windows (step := 48) (j := 4) w1383_0004_piece8 w1383_0004_piece9)

private theorem w1383_0005_piece10 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 10=true := by decide +kernel
private theorem w1383_0005_piece11 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 11=true := by decide +kernel
private theorem w1383_0005 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 5=true :=
  (join_windows (step := 48) (j := 5) w1383_0005_piece10 w1383_0005_piece11)

private theorem w1383_0006_piece12 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 12=true := by decide +kernel
private theorem w1383_0006_piece13 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 13=true := by decide +kernel
private theorem w1383_0006 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 6=true :=
  (join_windows (step := 48) (j := 6) w1383_0006_piece12 w1383_0006_piece13)

private theorem w1383_0007_piece14 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 14=true := by decide +kernel
private theorem w1383_0007_piece15 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 15=true := by decide +kernel
private theorem w1383_0007 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 7=true :=
  (join_windows (step := 48) (j := 7) w1383_0007_piece14 w1383_0007_piece15)

private theorem w1383_0008_piece16 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 16=true := by decide +kernel
private theorem w1383_0008_piece17 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 17=true := by decide +kernel
private theorem w1383_0008 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 8=true :=
  (join_windows (step := 48) (j := 8) w1383_0008_piece16 w1383_0008_piece17)

private theorem w1383_0009_piece18 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 18=true := by decide +kernel
private theorem w1383_0009_piece19 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 19=true := by decide +kernel
private theorem w1383_0009 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 9=true :=
  (join_windows (step := 48) (j := 9) w1383_0009_piece18 w1383_0009_piece19)

private theorem w1383_0010_piece20 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 20=true := by decide +kernel
private theorem w1383_0010_piece21 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 48 21=true := by decide +kernel
private theorem w1383_0010 : Machine.window 10 0 Numbers.base1383 PriceData.ledger1383 96 10=true :=
  (join_windows (step := 48) (j := 10) w1383_0010_piece20 w1383_0010_piece21)

theorem batch1383_0000 : Machine.batch 10 0 Numbers.base1383 PriceData.ledger1383 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1383_0000) w1383_0001) w1383_0002) w1383_0003) w1383_0004) w1383_0005) w1383_0006) w1383_0007) w1383_0008) w1383_0009) w1383_0010)

private theorem w1386_0000_piece0 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 0=true := by decide +kernel
private theorem w1386_0000_piece1 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 1=true := by decide +kernel
private theorem w1386_0000_piece2 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 2=true := by decide +kernel
private theorem w1386_0000_piece3 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 3=true := by decide +kernel
private theorem w1386_0000 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1386_0000_piece0 w1386_0000_piece1) (join_windows (step := 24) (j := 1) w1386_0000_piece2 w1386_0000_piece3))

private theorem w1386_0001_piece4 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 4=true := by decide +kernel
private theorem w1386_0001_piece5 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 5=true := by decide +kernel
private theorem w1386_0001_piece6 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 6=true := by decide +kernel
private theorem w1386_0001_piece7 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 7=true := by decide +kernel
private theorem w1386_0001 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1386_0001_piece4 w1386_0001_piece5) (join_windows (step := 24) (j := 3) w1386_0001_piece6 w1386_0001_piece7))

private theorem w1386_0002_piece8 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 8=true := by decide +kernel
private theorem w1386_0002_piece9 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 9=true := by decide +kernel
private theorem w1386_0002_piece10 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 10=true := by decide +kernel
private theorem w1386_0002_piece11 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 11=true := by decide +kernel
private theorem w1386_0002 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1386_0002_piece8 w1386_0002_piece9) (join_windows (step := 24) (j := 5) w1386_0002_piece10 w1386_0002_piece11))

private theorem w1386_0003_piece12 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 12=true := by decide +kernel
private theorem w1386_0003_piece13 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 13=true := by decide +kernel
private theorem w1386_0003_piece14 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 14=true := by decide +kernel
private theorem w1386_0003_piece15 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 15=true := by decide +kernel
private theorem w1386_0003 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1386_0003_piece12 w1386_0003_piece13) (join_windows (step := 24) (j := 7) w1386_0003_piece14 w1386_0003_piece15))

private theorem w1386_0004_piece16 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 16=true := by decide +kernel
private theorem w1386_0004_piece17 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 17=true := by decide +kernel
private theorem w1386_0004_piece18 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 18=true := by decide +kernel
private theorem w1386_0004_piece19 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 19=true := by decide +kernel
private theorem w1386_0004 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1386_0004_piece16 w1386_0004_piece17) (join_windows (step := 24) (j := 9) w1386_0004_piece18 w1386_0004_piece19))

private theorem w1386_0005_piece20 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 20=true := by decide +kernel
private theorem w1386_0005_piece21 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 21=true := by decide +kernel
private theorem w1386_0005_piece22 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 22=true := by decide +kernel
private theorem w1386_0005_piece23 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 23=true := by decide +kernel
private theorem w1386_0005 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1386_0005_piece20 w1386_0005_piece21) (join_windows (step := 24) (j := 11) w1386_0005_piece22 w1386_0005_piece23))

private theorem w1386_0006_piece24 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 24=true := by decide +kernel
private theorem w1386_0006_piece25 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 25=true := by decide +kernel
private theorem w1386_0006_piece26 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 26=true := by decide +kernel
private theorem w1386_0006_piece27 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 27=true := by decide +kernel
private theorem w1386_0006 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1386_0006_piece24 w1386_0006_piece25) (join_windows (step := 24) (j := 13) w1386_0006_piece26 w1386_0006_piece27))

private theorem w1386_0007_piece28 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 28=true := by decide +kernel
private theorem w1386_0007_piece29 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 29=true := by decide +kernel
private theorem w1386_0007_piece30 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 30=true := by decide +kernel
private theorem w1386_0007_piece31 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 31=true := by decide +kernel
private theorem w1386_0007 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1386_0007_piece28 w1386_0007_piece29) (join_windows (step := 24) (j := 15) w1386_0007_piece30 w1386_0007_piece31))

private theorem w1386_0008_piece32 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 32=true := by decide +kernel
private theorem w1386_0008_piece33 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 33=true := by decide +kernel
private theorem w1386_0008_piece34 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 34=true := by decide +kernel
private theorem w1386_0008_piece35 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 35=true := by decide +kernel
private theorem w1386_0008 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1386_0008_piece32 w1386_0008_piece33) (join_windows (step := 24) (j := 17) w1386_0008_piece34 w1386_0008_piece35))

private theorem w1386_0009_piece36 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 36=true := by decide +kernel
private theorem w1386_0009_piece37 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 37=true := by decide +kernel
private theorem w1386_0009_piece38 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 38=true := by decide +kernel
private theorem w1386_0009_piece39 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 39=true := by decide +kernel
private theorem w1386_0009 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1386_0009_piece36 w1386_0009_piece37) (join_windows (step := 24) (j := 19) w1386_0009_piece38 w1386_0009_piece39))

private theorem w1386_0010_piece40 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 40=true := by decide +kernel
private theorem w1386_0010_piece41 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 41=true := by decide +kernel
private theorem w1386_0010_piece42 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 42=true := by decide +kernel
private theorem w1386_0010_piece43 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 43=true := by decide +kernel
private theorem w1386_0010 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1386_0010_piece40 w1386_0010_piece41) (join_windows (step := 24) (j := 21) w1386_0010_piece42 w1386_0010_piece43))

private theorem w1386_0011_piece44 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 44=true := by decide +kernel
private theorem w1386_0011_piece45 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 45=true := by decide +kernel
private theorem w1386_0011_piece46 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 46=true := by decide +kernel
private theorem w1386_0011_piece47 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 24 47=true := by decide +kernel
private theorem w1386_0011 : Machine.window 11 0 Numbers.base1386 PriceData.ledger1386 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1386_0011_piece44 w1386_0011_piece45) (join_windows (step := 24) (j := 23) w1386_0011_piece46 w1386_0011_piece47))

theorem batch1386_0000 : Machine.batch 11 0 Numbers.base1386 PriceData.ledger1386 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1386_0000) w1386_0001) w1386_0002) w1386_0003) w1386_0004) w1386_0005) w1386_0006) w1386_0007) w1386_0008) w1386_0009) w1386_0010) w1386_0011)

private theorem w1391_0000_piece0 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 0=true := by decide +kernel
private theorem w1391_0000_piece1 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 1=true := by decide +kernel
private theorem w1391_0000_piece2 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 2=true := by decide +kernel
private theorem w1391_0000_piece3 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 3=true := by decide +kernel
private theorem w1391_0000 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1391_0000_piece0 w1391_0000_piece1) (join_windows (step := 24) (j := 1) w1391_0000_piece2 w1391_0000_piece3))

private theorem w1391_0001_piece4 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 4=true := by decide +kernel
private theorem w1391_0001_piece5 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 5=true := by decide +kernel
private theorem w1391_0001_piece6 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 6=true := by decide +kernel
private theorem w1391_0001_piece7 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 7=true := by decide +kernel
private theorem w1391_0001 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1391_0001_piece4 w1391_0001_piece5) (join_windows (step := 24) (j := 3) w1391_0001_piece6 w1391_0001_piece7))

private theorem w1391_0002_piece8 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 8=true := by decide +kernel
private theorem w1391_0002_piece9 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 9=true := by decide +kernel
private theorem w1391_0002_piece10 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 10=true := by decide +kernel
private theorem w1391_0002_piece11 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 11=true := by decide +kernel
private theorem w1391_0002 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1391_0002_piece8 w1391_0002_piece9) (join_windows (step := 24) (j := 5) w1391_0002_piece10 w1391_0002_piece11))

private theorem w1391_0003_piece12 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 12=true := by decide +kernel
private theorem w1391_0003_piece13 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 13=true := by decide +kernel
private theorem w1391_0003_piece14 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 14=true := by decide +kernel
private theorem w1391_0003_piece15 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 15=true := by decide +kernel
private theorem w1391_0003 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1391_0003_piece12 w1391_0003_piece13) (join_windows (step := 24) (j := 7) w1391_0003_piece14 w1391_0003_piece15))

private theorem w1391_0004_piece16 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 16=true := by decide +kernel
private theorem w1391_0004_piece17 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 17=true := by decide +kernel
private theorem w1391_0004_piece18 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 18=true := by decide +kernel
private theorem w1391_0004_piece19 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 19=true := by decide +kernel
private theorem w1391_0004 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1391_0004_piece16 w1391_0004_piece17) (join_windows (step := 24) (j := 9) w1391_0004_piece18 w1391_0004_piece19))

private theorem w1391_0005_piece20 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 20=true := by decide +kernel
private theorem w1391_0005_piece21 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 21=true := by decide +kernel
private theorem w1391_0005_piece22 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 22=true := by decide +kernel
private theorem w1391_0005_piece23 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 23=true := by decide +kernel
private theorem w1391_0005 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1391_0005_piece20 w1391_0005_piece21) (join_windows (step := 24) (j := 11) w1391_0005_piece22 w1391_0005_piece23))

private theorem w1391_0006_piece24 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 24=true := by decide +kernel
private theorem w1391_0006_piece25 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 25=true := by decide +kernel
private theorem w1391_0006_piece26 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 26=true := by decide +kernel
private theorem w1391_0006_piece27 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 27=true := by decide +kernel
private theorem w1391_0006 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1391_0006_piece24 w1391_0006_piece25) (join_windows (step := 24) (j := 13) w1391_0006_piece26 w1391_0006_piece27))

private theorem w1391_0007_piece28 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 28=true := by decide +kernel
private theorem w1391_0007_piece29 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 29=true := by decide +kernel
private theorem w1391_0007_piece30 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 30=true := by decide +kernel
private theorem w1391_0007_piece31 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 31=true := by decide +kernel
private theorem w1391_0007 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1391_0007_piece28 w1391_0007_piece29) (join_windows (step := 24) (j := 15) w1391_0007_piece30 w1391_0007_piece31))

private theorem w1391_0008_piece32 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 32=true := by decide +kernel
private theorem w1391_0008_piece33 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 33=true := by decide +kernel
private theorem w1391_0008_piece34 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 34=true := by decide +kernel
private theorem w1391_0008_piece35 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 35=true := by decide +kernel
private theorem w1391_0008 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1391_0008_piece32 w1391_0008_piece33) (join_windows (step := 24) (j := 17) w1391_0008_piece34 w1391_0008_piece35))

private theorem w1391_0009_piece36 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 36=true := by decide +kernel
private theorem w1391_0009_piece37 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 37=true := by decide +kernel
private theorem w1391_0009_piece38 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 38=true := by decide +kernel
private theorem w1391_0009_piece39 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 39=true := by decide +kernel
private theorem w1391_0009 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1391_0009_piece36 w1391_0009_piece37) (join_windows (step := 24) (j := 19) w1391_0009_piece38 w1391_0009_piece39))

private theorem w1391_0010_piece40 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 40=true := by decide +kernel
private theorem w1391_0010_piece41 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 41=true := by decide +kernel
private theorem w1391_0010_piece42 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 42=true := by decide +kernel
private theorem w1391_0010_piece43 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 43=true := by decide +kernel
private theorem w1391_0010 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1391_0010_piece40 w1391_0010_piece41) (join_windows (step := 24) (j := 21) w1391_0010_piece42 w1391_0010_piece43))

private theorem w1391_0011_piece44 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 44=true := by decide +kernel
private theorem w1391_0011_piece45 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 45=true := by decide +kernel
private theorem w1391_0011_piece46 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 46=true := by decide +kernel
private theorem w1391_0011_piece47 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 24 47=true := by decide +kernel
private theorem w1391_0011 : Machine.window 11 0 Numbers.base1391 PriceData.ledger1391 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1391_0011_piece44 w1391_0011_piece45) (join_windows (step := 24) (j := 23) w1391_0011_piece46 w1391_0011_piece47))

theorem batch1391_0000 : Machine.batch 11 0 Numbers.base1391 PriceData.ledger1391 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1391_0000) w1391_0001) w1391_0002) w1391_0003) w1391_0004) w1391_0005) w1391_0006) w1391_0007) w1391_0008) w1391_0009) w1391_0010) w1391_0011)

private theorem w1395_0000_piece0 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 0=true := by decide +kernel
private theorem w1395_0000_piece1 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 1=true := by decide +kernel
private theorem w1395_0000_piece2 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 2=true := by decide +kernel
private theorem w1395_0000_piece3 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 3=true := by decide +kernel
private theorem w1395_0000 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1395_0000_piece0 w1395_0000_piece1) (join_windows (step := 24) (j := 1) w1395_0000_piece2 w1395_0000_piece3))

private theorem w1395_0001_piece4 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 4=true := by decide +kernel
private theorem w1395_0001_piece5 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 5=true := by decide +kernel
private theorem w1395_0001_piece6 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 6=true := by decide +kernel
private theorem w1395_0001_piece7 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 7=true := by decide +kernel
private theorem w1395_0001 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1395_0001_piece4 w1395_0001_piece5) (join_windows (step := 24) (j := 3) w1395_0001_piece6 w1395_0001_piece7))

private theorem w1395_0002_piece8 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 8=true := by decide +kernel
private theorem w1395_0002_piece9 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 9=true := by decide +kernel
private theorem w1395_0002_piece10 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 10=true := by decide +kernel
private theorem w1395_0002_piece11 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 11=true := by decide +kernel
private theorem w1395_0002 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1395_0002_piece8 w1395_0002_piece9) (join_windows (step := 24) (j := 5) w1395_0002_piece10 w1395_0002_piece11))

private theorem w1395_0003_piece12 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 12=true := by decide +kernel
private theorem w1395_0003_piece13 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 13=true := by decide +kernel
private theorem w1395_0003_piece14 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 14=true := by decide +kernel
private theorem w1395_0003_piece15 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 15=true := by decide +kernel
private theorem w1395_0003 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1395_0003_piece12 w1395_0003_piece13) (join_windows (step := 24) (j := 7) w1395_0003_piece14 w1395_0003_piece15))

private theorem w1395_0004_piece16 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 16=true := by decide +kernel
private theorem w1395_0004_piece17 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 17=true := by decide +kernel
private theorem w1395_0004_piece18 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 18=true := by decide +kernel
private theorem w1395_0004_piece19 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 19=true := by decide +kernel
private theorem w1395_0004 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1395_0004_piece16 w1395_0004_piece17) (join_windows (step := 24) (j := 9) w1395_0004_piece18 w1395_0004_piece19))

private theorem w1395_0005_piece20 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 20=true := by decide +kernel
private theorem w1395_0005_piece21 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 21=true := by decide +kernel
private theorem w1395_0005_piece22 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 22=true := by decide +kernel
private theorem w1395_0005_piece23 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 23=true := by decide +kernel
private theorem w1395_0005 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1395_0005_piece20 w1395_0005_piece21) (join_windows (step := 24) (j := 11) w1395_0005_piece22 w1395_0005_piece23))

private theorem w1395_0006_piece24 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 24=true := by decide +kernel
private theorem w1395_0006_piece25 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 25=true := by decide +kernel
private theorem w1395_0006_piece26 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 26=true := by decide +kernel
private theorem w1395_0006_piece27 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 27=true := by decide +kernel
private theorem w1395_0006 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1395_0006_piece24 w1395_0006_piece25) (join_windows (step := 24) (j := 13) w1395_0006_piece26 w1395_0006_piece27))

private theorem w1395_0007_piece28 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 28=true := by decide +kernel
private theorem w1395_0007_piece29 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 29=true := by decide +kernel
private theorem w1395_0007_piece30 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 30=true := by decide +kernel
private theorem w1395_0007_piece31 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 31=true := by decide +kernel
private theorem w1395_0007 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1395_0007_piece28 w1395_0007_piece29) (join_windows (step := 24) (j := 15) w1395_0007_piece30 w1395_0007_piece31))

private theorem w1395_0008_piece32 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 32=true := by decide +kernel
private theorem w1395_0008_piece33 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 33=true := by decide +kernel
private theorem w1395_0008_piece34 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 34=true := by decide +kernel
private theorem w1395_0008_piece35 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 35=true := by decide +kernel
private theorem w1395_0008 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1395_0008_piece32 w1395_0008_piece33) (join_windows (step := 24) (j := 17) w1395_0008_piece34 w1395_0008_piece35))

private theorem w1395_0009_piece36 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 36=true := by decide +kernel
private theorem w1395_0009_piece37 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 37=true := by decide +kernel
private theorem w1395_0009_piece38 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 38=true := by decide +kernel
private theorem w1395_0009_piece39 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 39=true := by decide +kernel
private theorem w1395_0009 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1395_0009_piece36 w1395_0009_piece37) (join_windows (step := 24) (j := 19) w1395_0009_piece38 w1395_0009_piece39))

private theorem w1395_0010_piece40 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 40=true := by decide +kernel
private theorem w1395_0010_piece41 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 41=true := by decide +kernel
private theorem w1395_0010_piece42 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 42=true := by decide +kernel
private theorem w1395_0010_piece43 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 43=true := by decide +kernel
private theorem w1395_0010 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1395_0010_piece40 w1395_0010_piece41) (join_windows (step := 24) (j := 21) w1395_0010_piece42 w1395_0010_piece43))

private theorem w1395_0011_piece44 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 44=true := by decide +kernel
private theorem w1395_0011_piece45 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 45=true := by decide +kernel
private theorem w1395_0011_piece46 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 46=true := by decide +kernel
private theorem w1395_0011_piece47 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 24 47=true := by decide +kernel
private theorem w1395_0011 : Machine.window 11 0 Numbers.base1395 PriceData.ledger1395 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1395_0011_piece44 w1395_0011_piece45) (join_windows (step := 24) (j := 23) w1395_0011_piece46 w1395_0011_piece47))

theorem batch1395_0000 : Machine.batch 11 0 Numbers.base1395 PriceData.ledger1395 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1395_0000) w1395_0001) w1395_0002) w1395_0003) w1395_0004) w1395_0005) w1395_0006) w1395_0007) w1395_0008) w1395_0009) w1395_0010) w1395_0011)

end Levine.BookPair.IntegerChecks
