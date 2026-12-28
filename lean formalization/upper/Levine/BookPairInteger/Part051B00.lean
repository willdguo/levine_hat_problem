import Levine.BookPairNumbers.Part051
import Levine.BookPairPriceData.Part051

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

private theorem w1444_0000_piece0 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 0=true := by decide +kernel
private theorem w1444_0000_piece1 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 1=true := by decide +kernel
private theorem w1444_0000 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 0=true :=
  (join_windows (step := 48) (j := 0) w1444_0000_piece0 w1444_0000_piece1)

private theorem w1444_0001_piece2 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 2=true := by decide +kernel
private theorem w1444_0001_piece3 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 3=true := by decide +kernel
private theorem w1444_0001 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 1=true :=
  (join_windows (step := 48) (j := 1) w1444_0001_piece2 w1444_0001_piece3)

private theorem w1444_0002_piece4 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 4=true := by decide +kernel
private theorem w1444_0002_piece5 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 5=true := by decide +kernel
private theorem w1444_0002 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 2=true :=
  (join_windows (step := 48) (j := 2) w1444_0002_piece4 w1444_0002_piece5)

private theorem w1444_0003_piece6 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 6=true := by decide +kernel
private theorem w1444_0003_piece7 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 7=true := by decide +kernel
private theorem w1444_0003 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 3=true :=
  (join_windows (step := 48) (j := 3) w1444_0003_piece6 w1444_0003_piece7)

private theorem w1444_0004_piece8 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 8=true := by decide +kernel
private theorem w1444_0004_piece9 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 9=true := by decide +kernel
private theorem w1444_0004 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 4=true :=
  (join_windows (step := 48) (j := 4) w1444_0004_piece8 w1444_0004_piece9)

private theorem w1444_0005_piece10 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 10=true := by decide +kernel
private theorem w1444_0005_piece11 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 11=true := by decide +kernel
private theorem w1444_0005 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 5=true :=
  (join_windows (step := 48) (j := 5) w1444_0005_piece10 w1444_0005_piece11)

private theorem w1444_0006_piece12 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 12=true := by decide +kernel
private theorem w1444_0006_piece13 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 13=true := by decide +kernel
private theorem w1444_0006 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 6=true :=
  (join_windows (step := 48) (j := 6) w1444_0006_piece12 w1444_0006_piece13)

private theorem w1444_0007_piece14 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 14=true := by decide +kernel
private theorem w1444_0007_piece15 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 15=true := by decide +kernel
private theorem w1444_0007 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 7=true :=
  (join_windows (step := 48) (j := 7) w1444_0007_piece14 w1444_0007_piece15)

private theorem w1444_0008_piece16 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 16=true := by decide +kernel
private theorem w1444_0008_piece17 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 17=true := by decide +kernel
private theorem w1444_0008 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 8=true :=
  (join_windows (step := 48) (j := 8) w1444_0008_piece16 w1444_0008_piece17)

private theorem w1444_0009_piece18 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 18=true := by decide +kernel
private theorem w1444_0009_piece19 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 48 19=true := by decide +kernel
private theorem w1444_0009 : Machine.window 10 0 Numbers.base1444 PriceData.ledger1444 96 9=true :=
  (join_windows (step := 48) (j := 9) w1444_0009_piece18 w1444_0009_piece19)

theorem batch1444_0000 : Machine.batch 10 0 Numbers.base1444 PriceData.ledger1444 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1444_0000) w1444_0001) w1444_0002) w1444_0003) w1444_0004) w1444_0005) w1444_0006) w1444_0007) w1444_0008) w1444_0009)

private theorem w1433_0000_piece0 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 0=true := by decide +kernel
private theorem w1433_0000_piece1 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 1=true := by decide +kernel
private theorem w1433_0000_piece2 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 2=true := by decide +kernel
private theorem w1433_0000_piece3 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 3=true := by decide +kernel
private theorem w1433_0000 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1433_0000_piece0 w1433_0000_piece1) (join_windows (step := 24) (j := 1) w1433_0000_piece2 w1433_0000_piece3))

private theorem w1433_0001_piece4 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 4=true := by decide +kernel
private theorem w1433_0001_piece5 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 5=true := by decide +kernel
private theorem w1433_0001_piece6 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 6=true := by decide +kernel
private theorem w1433_0001_piece7 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 7=true := by decide +kernel
private theorem w1433_0001 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1433_0001_piece4 w1433_0001_piece5) (join_windows (step := 24) (j := 3) w1433_0001_piece6 w1433_0001_piece7))

private theorem w1433_0002_piece8 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 8=true := by decide +kernel
private theorem w1433_0002_piece9 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 9=true := by decide +kernel
private theorem w1433_0002_piece10 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 10=true := by decide +kernel
private theorem w1433_0002_piece11 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 11=true := by decide +kernel
private theorem w1433_0002 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1433_0002_piece8 w1433_0002_piece9) (join_windows (step := 24) (j := 5) w1433_0002_piece10 w1433_0002_piece11))

private theorem w1433_0003_piece12 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 12=true := by decide +kernel
private theorem w1433_0003_piece13 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 13=true := by decide +kernel
private theorem w1433_0003_piece14 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 14=true := by decide +kernel
private theorem w1433_0003_piece15 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 15=true := by decide +kernel
private theorem w1433_0003 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1433_0003_piece12 w1433_0003_piece13) (join_windows (step := 24) (j := 7) w1433_0003_piece14 w1433_0003_piece15))

private theorem w1433_0004_piece16 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 16=true := by decide +kernel
private theorem w1433_0004_piece17 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 17=true := by decide +kernel
private theorem w1433_0004_piece18 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 18=true := by decide +kernel
private theorem w1433_0004_piece19 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 19=true := by decide +kernel
private theorem w1433_0004 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1433_0004_piece16 w1433_0004_piece17) (join_windows (step := 24) (j := 9) w1433_0004_piece18 w1433_0004_piece19))

private theorem w1433_0005_piece20 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 20=true := by decide +kernel
private theorem w1433_0005_piece21 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 21=true := by decide +kernel
private theorem w1433_0005_piece22 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 22=true := by decide +kernel
private theorem w1433_0005_piece23 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 23=true := by decide +kernel
private theorem w1433_0005 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1433_0005_piece20 w1433_0005_piece21) (join_windows (step := 24) (j := 11) w1433_0005_piece22 w1433_0005_piece23))

private theorem w1433_0006_piece24 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 24=true := by decide +kernel
private theorem w1433_0006_piece25 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 25=true := by decide +kernel
private theorem w1433_0006_piece26 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 26=true := by decide +kernel
private theorem w1433_0006_piece27 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 27=true := by decide +kernel
private theorem w1433_0006 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1433_0006_piece24 w1433_0006_piece25) (join_windows (step := 24) (j := 13) w1433_0006_piece26 w1433_0006_piece27))

private theorem w1433_0007_piece28 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 28=true := by decide +kernel
private theorem w1433_0007_piece29 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 29=true := by decide +kernel
private theorem w1433_0007_piece30 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 30=true := by decide +kernel
private theorem w1433_0007_piece31 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 31=true := by decide +kernel
private theorem w1433_0007 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1433_0007_piece28 w1433_0007_piece29) (join_windows (step := 24) (j := 15) w1433_0007_piece30 w1433_0007_piece31))

private theorem w1433_0008_piece32 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 32=true := by decide +kernel
private theorem w1433_0008_piece33 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 33=true := by decide +kernel
private theorem w1433_0008_piece34 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 34=true := by decide +kernel
private theorem w1433_0008_piece35 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 35=true := by decide +kernel
private theorem w1433_0008 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1433_0008_piece32 w1433_0008_piece33) (join_windows (step := 24) (j := 17) w1433_0008_piece34 w1433_0008_piece35))

private theorem w1433_0009_piece36 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 36=true := by decide +kernel
private theorem w1433_0009_piece37 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 37=true := by decide +kernel
private theorem w1433_0009_piece38 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 38=true := by decide +kernel
private theorem w1433_0009_piece39 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 39=true := by decide +kernel
private theorem w1433_0009 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1433_0009_piece36 w1433_0009_piece37) (join_windows (step := 24) (j := 19) w1433_0009_piece38 w1433_0009_piece39))

private theorem w1433_0010_piece40 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 40=true := by decide +kernel
private theorem w1433_0010_piece41 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 41=true := by decide +kernel
private theorem w1433_0010_piece42 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 42=true := by decide +kernel
private theorem w1433_0010_piece43 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 43=true := by decide +kernel
private theorem w1433_0010 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1433_0010_piece40 w1433_0010_piece41) (join_windows (step := 24) (j := 21) w1433_0010_piece42 w1433_0010_piece43))

private theorem w1433_0011_piece44 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 44=true := by decide +kernel
private theorem w1433_0011_piece45 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 45=true := by decide +kernel
private theorem w1433_0011_piece46 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 46=true := by decide +kernel
private theorem w1433_0011_piece47 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 24 47=true := by decide +kernel
private theorem w1433_0011 : Machine.window 11 0 Numbers.base1433 PriceData.ledger1433 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1433_0011_piece44 w1433_0011_piece45) (join_windows (step := 24) (j := 23) w1433_0011_piece46 w1433_0011_piece47))

theorem batch1433_0000 : Machine.batch 11 0 Numbers.base1433 PriceData.ledger1433 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1433_0000) w1433_0001) w1433_0002) w1433_0003) w1433_0004) w1433_0005) w1433_0006) w1433_0007) w1433_0008) w1433_0009) w1433_0010) w1433_0011)

private theorem w1448_0000_piece0 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 0=true := by decide +kernel
private theorem w1448_0000_piece1 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 1=true := by decide +kernel
private theorem w1448_0000_piece2 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 2=true := by decide +kernel
private theorem w1448_0000_piece3 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 3=true := by decide +kernel
private theorem w1448_0000 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1448_0000_piece0 w1448_0000_piece1) (join_windows (step := 24) (j := 1) w1448_0000_piece2 w1448_0000_piece3))

private theorem w1448_0001_piece4 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 4=true := by decide +kernel
private theorem w1448_0001_piece5 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 5=true := by decide +kernel
private theorem w1448_0001_piece6 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 6=true := by decide +kernel
private theorem w1448_0001_piece7 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 7=true := by decide +kernel
private theorem w1448_0001 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1448_0001_piece4 w1448_0001_piece5) (join_windows (step := 24) (j := 3) w1448_0001_piece6 w1448_0001_piece7))

private theorem w1448_0002_piece8 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 8=true := by decide +kernel
private theorem w1448_0002_piece9 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 9=true := by decide +kernel
private theorem w1448_0002_piece10 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 10=true := by decide +kernel
private theorem w1448_0002_piece11 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 11=true := by decide +kernel
private theorem w1448_0002 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1448_0002_piece8 w1448_0002_piece9) (join_windows (step := 24) (j := 5) w1448_0002_piece10 w1448_0002_piece11))

private theorem w1448_0003_piece12 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 12=true := by decide +kernel
private theorem w1448_0003_piece13 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 13=true := by decide +kernel
private theorem w1448_0003_piece14 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 14=true := by decide +kernel
private theorem w1448_0003_piece15 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 15=true := by decide +kernel
private theorem w1448_0003 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1448_0003_piece12 w1448_0003_piece13) (join_windows (step := 24) (j := 7) w1448_0003_piece14 w1448_0003_piece15))

private theorem w1448_0004_piece16 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 16=true := by decide +kernel
private theorem w1448_0004_piece17 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 17=true := by decide +kernel
private theorem w1448_0004_piece18 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 18=true := by decide +kernel
private theorem w1448_0004_piece19 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 19=true := by decide +kernel
private theorem w1448_0004 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1448_0004_piece16 w1448_0004_piece17) (join_windows (step := 24) (j := 9) w1448_0004_piece18 w1448_0004_piece19))

private theorem w1448_0005_piece20 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 20=true := by decide +kernel
private theorem w1448_0005_piece21 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 21=true := by decide +kernel
private theorem w1448_0005_piece22 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 22=true := by decide +kernel
private theorem w1448_0005_piece23 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 23=true := by decide +kernel
private theorem w1448_0005 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1448_0005_piece20 w1448_0005_piece21) (join_windows (step := 24) (j := 11) w1448_0005_piece22 w1448_0005_piece23))

private theorem w1448_0006_piece24 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 24=true := by decide +kernel
private theorem w1448_0006_piece25 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 25=true := by decide +kernel
private theorem w1448_0006_piece26 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 26=true := by decide +kernel
private theorem w1448_0006_piece27 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 27=true := by decide +kernel
private theorem w1448_0006 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1448_0006_piece24 w1448_0006_piece25) (join_windows (step := 24) (j := 13) w1448_0006_piece26 w1448_0006_piece27))

private theorem w1448_0007_piece28 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 28=true := by decide +kernel
private theorem w1448_0007_piece29 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 29=true := by decide +kernel
private theorem w1448_0007_piece30 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 30=true := by decide +kernel
private theorem w1448_0007_piece31 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 31=true := by decide +kernel
private theorem w1448_0007 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1448_0007_piece28 w1448_0007_piece29) (join_windows (step := 24) (j := 15) w1448_0007_piece30 w1448_0007_piece31))

private theorem w1448_0008_piece32 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 32=true := by decide +kernel
private theorem w1448_0008_piece33 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 33=true := by decide +kernel
private theorem w1448_0008_piece34 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 34=true := by decide +kernel
private theorem w1448_0008_piece35 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 35=true := by decide +kernel
private theorem w1448_0008 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1448_0008_piece32 w1448_0008_piece33) (join_windows (step := 24) (j := 17) w1448_0008_piece34 w1448_0008_piece35))

private theorem w1448_0009_piece36 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 36=true := by decide +kernel
private theorem w1448_0009_piece37 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 37=true := by decide +kernel
private theorem w1448_0009_piece38 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 38=true := by decide +kernel
private theorem w1448_0009_piece39 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 39=true := by decide +kernel
private theorem w1448_0009 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1448_0009_piece36 w1448_0009_piece37) (join_windows (step := 24) (j := 19) w1448_0009_piece38 w1448_0009_piece39))

private theorem w1448_0010_piece40 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 40=true := by decide +kernel
private theorem w1448_0010_piece41 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 41=true := by decide +kernel
private theorem w1448_0010_piece42 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 42=true := by decide +kernel
private theorem w1448_0010_piece43 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 43=true := by decide +kernel
private theorem w1448_0010 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1448_0010_piece40 w1448_0010_piece41) (join_windows (step := 24) (j := 21) w1448_0010_piece42 w1448_0010_piece43))

private theorem w1448_0011_piece44 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 44=true := by decide +kernel
private theorem w1448_0011_piece45 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 45=true := by decide +kernel
private theorem w1448_0011_piece46 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 46=true := by decide +kernel
private theorem w1448_0011_piece47 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 24 47=true := by decide +kernel
private theorem w1448_0011 : Machine.window 11 0 Numbers.base1448 PriceData.ledger1448 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1448_0011_piece44 w1448_0011_piece45) (join_windows (step := 24) (j := 23) w1448_0011_piece46 w1448_0011_piece47))

theorem batch1448_0000 : Machine.batch 11 0 Numbers.base1448 PriceData.ledger1448 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1448_0000) w1448_0001) w1448_0002) w1448_0003) w1448_0004) w1448_0005) w1448_0006) w1448_0007) w1448_0008) w1448_0009) w1448_0010) w1448_0011)

private theorem w1449_0000_piece0 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 0=true := by decide +kernel
private theorem w1449_0000_piece1 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 1=true := by decide +kernel
private theorem w1449_0000_piece2 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 2=true := by decide +kernel
private theorem w1449_0000_piece3 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 3=true := by decide +kernel
private theorem w1449_0000 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1449_0000_piece0 w1449_0000_piece1) (join_windows (step := 24) (j := 1) w1449_0000_piece2 w1449_0000_piece3))

private theorem w1449_0001_piece4 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 4=true := by decide +kernel
private theorem w1449_0001_piece5 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 5=true := by decide +kernel
private theorem w1449_0001_piece6 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 6=true := by decide +kernel
private theorem w1449_0001_piece7 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 7=true := by decide +kernel
private theorem w1449_0001 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1449_0001_piece4 w1449_0001_piece5) (join_windows (step := 24) (j := 3) w1449_0001_piece6 w1449_0001_piece7))

private theorem w1449_0002_piece8 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 8=true := by decide +kernel
private theorem w1449_0002_piece9 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 9=true := by decide +kernel
private theorem w1449_0002_piece10 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 10=true := by decide +kernel
private theorem w1449_0002_piece11 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 11=true := by decide +kernel
private theorem w1449_0002 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1449_0002_piece8 w1449_0002_piece9) (join_windows (step := 24) (j := 5) w1449_0002_piece10 w1449_0002_piece11))

private theorem w1449_0003_piece12 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 12=true := by decide +kernel
private theorem w1449_0003_piece13 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 13=true := by decide +kernel
private theorem w1449_0003_piece14 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 14=true := by decide +kernel
private theorem w1449_0003_piece15 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 15=true := by decide +kernel
private theorem w1449_0003 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1449_0003_piece12 w1449_0003_piece13) (join_windows (step := 24) (j := 7) w1449_0003_piece14 w1449_0003_piece15))

private theorem w1449_0004_piece16 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 16=true := by decide +kernel
private theorem w1449_0004_piece17 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 17=true := by decide +kernel
private theorem w1449_0004_piece18 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 18=true := by decide +kernel
private theorem w1449_0004_piece19 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 19=true := by decide +kernel
private theorem w1449_0004 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1449_0004_piece16 w1449_0004_piece17) (join_windows (step := 24) (j := 9) w1449_0004_piece18 w1449_0004_piece19))

private theorem w1449_0005_piece20 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 20=true := by decide +kernel
private theorem w1449_0005_piece21 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 21=true := by decide +kernel
private theorem w1449_0005_piece22 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 22=true := by decide +kernel
private theorem w1449_0005_piece23 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 23=true := by decide +kernel
private theorem w1449_0005 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1449_0005_piece20 w1449_0005_piece21) (join_windows (step := 24) (j := 11) w1449_0005_piece22 w1449_0005_piece23))

private theorem w1449_0006_piece24 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 24=true := by decide +kernel
private theorem w1449_0006_piece25 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 25=true := by decide +kernel
private theorem w1449_0006_piece26 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 26=true := by decide +kernel
private theorem w1449_0006_piece27 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 27=true := by decide +kernel
private theorem w1449_0006 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1449_0006_piece24 w1449_0006_piece25) (join_windows (step := 24) (j := 13) w1449_0006_piece26 w1449_0006_piece27))

private theorem w1449_0007_piece28 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 28=true := by decide +kernel
private theorem w1449_0007_piece29 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 29=true := by decide +kernel
private theorem w1449_0007_piece30 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 30=true := by decide +kernel
private theorem w1449_0007_piece31 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 31=true := by decide +kernel
private theorem w1449_0007 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1449_0007_piece28 w1449_0007_piece29) (join_windows (step := 24) (j := 15) w1449_0007_piece30 w1449_0007_piece31))

private theorem w1449_0008_piece32 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 32=true := by decide +kernel
private theorem w1449_0008_piece33 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 33=true := by decide +kernel
private theorem w1449_0008_piece34 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 34=true := by decide +kernel
private theorem w1449_0008_piece35 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 35=true := by decide +kernel
private theorem w1449_0008 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1449_0008_piece32 w1449_0008_piece33) (join_windows (step := 24) (j := 17) w1449_0008_piece34 w1449_0008_piece35))

private theorem w1449_0009_piece36 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 36=true := by decide +kernel
private theorem w1449_0009_piece37 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 37=true := by decide +kernel
private theorem w1449_0009_piece38 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 38=true := by decide +kernel
private theorem w1449_0009_piece39 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 39=true := by decide +kernel
private theorem w1449_0009 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1449_0009_piece36 w1449_0009_piece37) (join_windows (step := 24) (j := 19) w1449_0009_piece38 w1449_0009_piece39))

private theorem w1449_0010_piece40 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 40=true := by decide +kernel
private theorem w1449_0010_piece41 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 41=true := by decide +kernel
private theorem w1449_0010_piece42 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 42=true := by decide +kernel
private theorem w1449_0010_piece43 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 43=true := by decide +kernel
private theorem w1449_0010 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1449_0010_piece40 w1449_0010_piece41) (join_windows (step := 24) (j := 21) w1449_0010_piece42 w1449_0010_piece43))

private theorem w1449_0011_piece44 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 44=true := by decide +kernel
private theorem w1449_0011_piece45 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 45=true := by decide +kernel
private theorem w1449_0011_piece46 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 46=true := by decide +kernel
private theorem w1449_0011_piece47 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 24 47=true := by decide +kernel
private theorem w1449_0011 : Machine.window 11 0 Numbers.base1449 PriceData.ledger1449 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1449_0011_piece44 w1449_0011_piece45) (join_windows (step := 24) (j := 23) w1449_0011_piece46 w1449_0011_piece47))

theorem batch1449_0000 : Machine.batch 11 0 Numbers.base1449 PriceData.ledger1449 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1449_0000) w1449_0001) w1449_0002) w1449_0003) w1449_0004) w1449_0005) w1449_0006) w1449_0007) w1449_0008) w1449_0009) w1449_0010) w1449_0011)

private theorem w1454_0000_piece0 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 0=true := by decide +kernel
private theorem w1454_0000_piece1 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 1=true := by decide +kernel
private theorem w1454_0000_piece2 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 2=true := by decide +kernel
private theorem w1454_0000_piece3 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 3=true := by decide +kernel
private theorem w1454_0000 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1454_0000_piece0 w1454_0000_piece1) (join_windows (step := 24) (j := 1) w1454_0000_piece2 w1454_0000_piece3))

private theorem w1454_0001_piece4 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 4=true := by decide +kernel
private theorem w1454_0001_piece5 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 5=true := by decide +kernel
private theorem w1454_0001_piece6 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 6=true := by decide +kernel
private theorem w1454_0001_piece7 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 7=true := by decide +kernel
private theorem w1454_0001 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1454_0001_piece4 w1454_0001_piece5) (join_windows (step := 24) (j := 3) w1454_0001_piece6 w1454_0001_piece7))

private theorem w1454_0002_piece8 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 8=true := by decide +kernel
private theorem w1454_0002_piece9 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 9=true := by decide +kernel
private theorem w1454_0002_piece10 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 10=true := by decide +kernel
private theorem w1454_0002_piece11 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 11=true := by decide +kernel
private theorem w1454_0002 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1454_0002_piece8 w1454_0002_piece9) (join_windows (step := 24) (j := 5) w1454_0002_piece10 w1454_0002_piece11))

private theorem w1454_0003_piece12 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 12=true := by decide +kernel
private theorem w1454_0003_piece13 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 13=true := by decide +kernel
private theorem w1454_0003_piece14 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 14=true := by decide +kernel
private theorem w1454_0003_piece15 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 15=true := by decide +kernel
private theorem w1454_0003 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1454_0003_piece12 w1454_0003_piece13) (join_windows (step := 24) (j := 7) w1454_0003_piece14 w1454_0003_piece15))

private theorem w1454_0004_piece16 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 16=true := by decide +kernel
private theorem w1454_0004_piece17 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 17=true := by decide +kernel
private theorem w1454_0004_piece18 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 18=true := by decide +kernel
private theorem w1454_0004_piece19 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 19=true := by decide +kernel
private theorem w1454_0004 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1454_0004_piece16 w1454_0004_piece17) (join_windows (step := 24) (j := 9) w1454_0004_piece18 w1454_0004_piece19))

private theorem w1454_0005_piece20 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 20=true := by decide +kernel
private theorem w1454_0005_piece21 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 21=true := by decide +kernel
private theorem w1454_0005_piece22 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 22=true := by decide +kernel
private theorem w1454_0005_piece23 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 23=true := by decide +kernel
private theorem w1454_0005 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1454_0005_piece20 w1454_0005_piece21) (join_windows (step := 24) (j := 11) w1454_0005_piece22 w1454_0005_piece23))

private theorem w1454_0006_piece24 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 24=true := by decide +kernel
private theorem w1454_0006_piece25 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 25=true := by decide +kernel
private theorem w1454_0006_piece26 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 26=true := by decide +kernel
private theorem w1454_0006_piece27 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 27=true := by decide +kernel
private theorem w1454_0006 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1454_0006_piece24 w1454_0006_piece25) (join_windows (step := 24) (j := 13) w1454_0006_piece26 w1454_0006_piece27))

private theorem w1454_0007_piece28 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 28=true := by decide +kernel
private theorem w1454_0007_piece29 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 29=true := by decide +kernel
private theorem w1454_0007_piece30 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 30=true := by decide +kernel
private theorem w1454_0007_piece31 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 31=true := by decide +kernel
private theorem w1454_0007 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1454_0007_piece28 w1454_0007_piece29) (join_windows (step := 24) (j := 15) w1454_0007_piece30 w1454_0007_piece31))

private theorem w1454_0008_piece32 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 32=true := by decide +kernel
private theorem w1454_0008_piece33 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 33=true := by decide +kernel
private theorem w1454_0008_piece34 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 34=true := by decide +kernel
private theorem w1454_0008_piece35 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 35=true := by decide +kernel
private theorem w1454_0008 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1454_0008_piece32 w1454_0008_piece33) (join_windows (step := 24) (j := 17) w1454_0008_piece34 w1454_0008_piece35))

private theorem w1454_0009_piece36 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 36=true := by decide +kernel
private theorem w1454_0009_piece37 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 37=true := by decide +kernel
private theorem w1454_0009_piece38 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 38=true := by decide +kernel
private theorem w1454_0009_piece39 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 39=true := by decide +kernel
private theorem w1454_0009 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1454_0009_piece36 w1454_0009_piece37) (join_windows (step := 24) (j := 19) w1454_0009_piece38 w1454_0009_piece39))

private theorem w1454_0010_piece40 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 40=true := by decide +kernel
private theorem w1454_0010_piece41 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 41=true := by decide +kernel
private theorem w1454_0010_piece42 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 42=true := by decide +kernel
private theorem w1454_0010_piece43 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 43=true := by decide +kernel
private theorem w1454_0010 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1454_0010_piece40 w1454_0010_piece41) (join_windows (step := 24) (j := 21) w1454_0010_piece42 w1454_0010_piece43))

private theorem w1454_0011_piece44 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 44=true := by decide +kernel
private theorem w1454_0011_piece45 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 45=true := by decide +kernel
private theorem w1454_0011_piece46 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 46=true := by decide +kernel
private theorem w1454_0011_piece47 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 24 47=true := by decide +kernel
private theorem w1454_0011 : Machine.window 11 0 Numbers.base1454 PriceData.ledger1454 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1454_0011_piece44 w1454_0011_piece45) (join_windows (step := 24) (j := 23) w1454_0011_piece46 w1454_0011_piece47))

theorem batch1454_0000 : Machine.batch 11 0 Numbers.base1454 PriceData.ledger1454 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1454_0000) w1454_0001) w1454_0002) w1454_0003) w1454_0004) w1454_0005) w1454_0006) w1454_0007) w1454_0008) w1454_0009) w1454_0010) w1454_0011)

private theorem w1462_0000_piece0 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 0=true := by decide +kernel
private theorem w1462_0000_piece1 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 1=true := by decide +kernel
private theorem w1462_0000_piece2 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 2=true := by decide +kernel
private theorem w1462_0000_piece3 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 3=true := by decide +kernel
private theorem w1462_0000 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1462_0000_piece0 w1462_0000_piece1) (join_windows (step := 24) (j := 1) w1462_0000_piece2 w1462_0000_piece3))

private theorem w1462_0001_piece4 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 4=true := by decide +kernel
private theorem w1462_0001_piece5 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 5=true := by decide +kernel
private theorem w1462_0001_piece6 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 6=true := by decide +kernel
private theorem w1462_0001_piece7 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 7=true := by decide +kernel
private theorem w1462_0001 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1462_0001_piece4 w1462_0001_piece5) (join_windows (step := 24) (j := 3) w1462_0001_piece6 w1462_0001_piece7))

private theorem w1462_0002_piece8 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 8=true := by decide +kernel
private theorem w1462_0002_piece9 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 9=true := by decide +kernel
private theorem w1462_0002_piece10 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 10=true := by decide +kernel
private theorem w1462_0002_piece11 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 11=true := by decide +kernel
private theorem w1462_0002 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1462_0002_piece8 w1462_0002_piece9) (join_windows (step := 24) (j := 5) w1462_0002_piece10 w1462_0002_piece11))

private theorem w1462_0003_piece12 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 12=true := by decide +kernel
private theorem w1462_0003_piece13 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 13=true := by decide +kernel
private theorem w1462_0003_piece14 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 14=true := by decide +kernel
private theorem w1462_0003_piece15 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 15=true := by decide +kernel
private theorem w1462_0003 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1462_0003_piece12 w1462_0003_piece13) (join_windows (step := 24) (j := 7) w1462_0003_piece14 w1462_0003_piece15))

private theorem w1462_0004_piece16 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 16=true := by decide +kernel
private theorem w1462_0004_piece17 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 17=true := by decide +kernel
private theorem w1462_0004_piece18 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 18=true := by decide +kernel
private theorem w1462_0004_piece19 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 19=true := by decide +kernel
private theorem w1462_0004 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1462_0004_piece16 w1462_0004_piece17) (join_windows (step := 24) (j := 9) w1462_0004_piece18 w1462_0004_piece19))

private theorem w1462_0005_piece20 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 20=true := by decide +kernel
private theorem w1462_0005_piece21 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 21=true := by decide +kernel
private theorem w1462_0005_piece22 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 22=true := by decide +kernel
private theorem w1462_0005_piece23 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 23=true := by decide +kernel
private theorem w1462_0005 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1462_0005_piece20 w1462_0005_piece21) (join_windows (step := 24) (j := 11) w1462_0005_piece22 w1462_0005_piece23))

private theorem w1462_0006_piece24 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 24=true := by decide +kernel
private theorem w1462_0006_piece25 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 25=true := by decide +kernel
private theorem w1462_0006_piece26 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 26=true := by decide +kernel
private theorem w1462_0006_piece27 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 27=true := by decide +kernel
private theorem w1462_0006 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1462_0006_piece24 w1462_0006_piece25) (join_windows (step := 24) (j := 13) w1462_0006_piece26 w1462_0006_piece27))

private theorem w1462_0007_piece28 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 28=true := by decide +kernel
private theorem w1462_0007_piece29 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 29=true := by decide +kernel
private theorem w1462_0007_piece30 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 30=true := by decide +kernel
private theorem w1462_0007_piece31 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 31=true := by decide +kernel
private theorem w1462_0007 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1462_0007_piece28 w1462_0007_piece29) (join_windows (step := 24) (j := 15) w1462_0007_piece30 w1462_0007_piece31))

private theorem w1462_0008_piece32 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 32=true := by decide +kernel
private theorem w1462_0008_piece33 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 33=true := by decide +kernel
private theorem w1462_0008_piece34 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 34=true := by decide +kernel
private theorem w1462_0008_piece35 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 35=true := by decide +kernel
private theorem w1462_0008 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1462_0008_piece32 w1462_0008_piece33) (join_windows (step := 24) (j := 17) w1462_0008_piece34 w1462_0008_piece35))

private theorem w1462_0009_piece36 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 36=true := by decide +kernel
private theorem w1462_0009_piece37 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 37=true := by decide +kernel
private theorem w1462_0009_piece38 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 38=true := by decide +kernel
private theorem w1462_0009_piece39 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 39=true := by decide +kernel
private theorem w1462_0009 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1462_0009_piece36 w1462_0009_piece37) (join_windows (step := 24) (j := 19) w1462_0009_piece38 w1462_0009_piece39))

private theorem w1462_0010_piece40 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 40=true := by decide +kernel
private theorem w1462_0010_piece41 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 41=true := by decide +kernel
private theorem w1462_0010_piece42 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 42=true := by decide +kernel
private theorem w1462_0010_piece43 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 43=true := by decide +kernel
private theorem w1462_0010 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1462_0010_piece40 w1462_0010_piece41) (join_windows (step := 24) (j := 21) w1462_0010_piece42 w1462_0010_piece43))

private theorem w1462_0011_piece44 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 44=true := by decide +kernel
private theorem w1462_0011_piece45 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 45=true := by decide +kernel
private theorem w1462_0011_piece46 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 46=true := by decide +kernel
private theorem w1462_0011_piece47 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 24 47=true := by decide +kernel
private theorem w1462_0011 : Machine.window 11 0 Numbers.base1462 PriceData.ledger1462 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1462_0011_piece44 w1462_0011_piece45) (join_windows (step := 24) (j := 23) w1462_0011_piece46 w1462_0011_piece47))

theorem batch1462_0000 : Machine.batch 11 0 Numbers.base1462 PriceData.ledger1462 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1462_0000) w1462_0001) w1462_0002) w1462_0003) w1462_0004) w1462_0005) w1462_0006) w1462_0007) w1462_0008) w1462_0009) w1462_0010) w1462_0011)

end Levine.BookPair.IntegerChecks
