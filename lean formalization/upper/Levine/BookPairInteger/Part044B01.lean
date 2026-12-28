import Levine.BookPairNumbers.Part044
import Levine.BookPairPriceData.Part044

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

private theorem w1028_0000_piece0 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 0=true := by decide +kernel
private theorem w1028_0000_piece1 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 1=true := by decide +kernel
private theorem w1028_0000_piece2 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 2=true := by decide +kernel
private theorem w1028_0000_piece3 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 3=true := by decide +kernel
private theorem w1028_0000 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1028_0000_piece0 w1028_0000_piece1) (join_windows (step := 24) (j := 1) w1028_0000_piece2 w1028_0000_piece3))

private theorem w1028_0001_piece4 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 4=true := by decide +kernel
private theorem w1028_0001_piece5 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 5=true := by decide +kernel
private theorem w1028_0001_piece6 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 6=true := by decide +kernel
private theorem w1028_0001_piece7 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 7=true := by decide +kernel
private theorem w1028_0001 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1028_0001_piece4 w1028_0001_piece5) (join_windows (step := 24) (j := 3) w1028_0001_piece6 w1028_0001_piece7))

private theorem w1028_0002_piece8 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 8=true := by decide +kernel
private theorem w1028_0002_piece9 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 9=true := by decide +kernel
private theorem w1028_0002_piece10 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 10=true := by decide +kernel
private theorem w1028_0002_piece11 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 11=true := by decide +kernel
private theorem w1028_0002 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1028_0002_piece8 w1028_0002_piece9) (join_windows (step := 24) (j := 5) w1028_0002_piece10 w1028_0002_piece11))

private theorem w1028_0003_piece12 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 12=true := by decide +kernel
private theorem w1028_0003_piece13 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 13=true := by decide +kernel
private theorem w1028_0003_piece14 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 14=true := by decide +kernel
private theorem w1028_0003_piece15 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 15=true := by decide +kernel
private theorem w1028_0003 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1028_0003_piece12 w1028_0003_piece13) (join_windows (step := 24) (j := 7) w1028_0003_piece14 w1028_0003_piece15))

private theorem w1028_0004_piece16 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 16=true := by decide +kernel
private theorem w1028_0004_piece17 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 17=true := by decide +kernel
private theorem w1028_0004_piece18 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 18=true := by decide +kernel
private theorem w1028_0004_piece19 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 19=true := by decide +kernel
private theorem w1028_0004 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1028_0004_piece16 w1028_0004_piece17) (join_windows (step := 24) (j := 9) w1028_0004_piece18 w1028_0004_piece19))

private theorem w1028_0005_piece20 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 20=true := by decide +kernel
private theorem w1028_0005_piece21 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 21=true := by decide +kernel
private theorem w1028_0005_piece22 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 22=true := by decide +kernel
private theorem w1028_0005_piece23 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 23=true := by decide +kernel
private theorem w1028_0005 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1028_0005_piece20 w1028_0005_piece21) (join_windows (step := 24) (j := 11) w1028_0005_piece22 w1028_0005_piece23))

private theorem w1028_0006_piece24 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 24=true := by decide +kernel
private theorem w1028_0006_piece25 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 25=true := by decide +kernel
private theorem w1028_0006_piece26 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 26=true := by decide +kernel
private theorem w1028_0006_piece27 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 27=true := by decide +kernel
private theorem w1028_0006 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1028_0006_piece24 w1028_0006_piece25) (join_windows (step := 24) (j := 13) w1028_0006_piece26 w1028_0006_piece27))

private theorem w1028_0007_piece28 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 28=true := by decide +kernel
private theorem w1028_0007_piece29 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 29=true := by decide +kernel
private theorem w1028_0007_piece30 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 30=true := by decide +kernel
private theorem w1028_0007_piece31 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 31=true := by decide +kernel
private theorem w1028_0007 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1028_0007_piece28 w1028_0007_piece29) (join_windows (step := 24) (j := 15) w1028_0007_piece30 w1028_0007_piece31))

private theorem w1028_0008_piece32 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 32=true := by decide +kernel
private theorem w1028_0008_piece33 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 33=true := by decide +kernel
private theorem w1028_0008_piece34 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 34=true := by decide +kernel
private theorem w1028_0008_piece35 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 35=true := by decide +kernel
private theorem w1028_0008 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1028_0008_piece32 w1028_0008_piece33) (join_windows (step := 24) (j := 17) w1028_0008_piece34 w1028_0008_piece35))

private theorem w1028_0009_piece36 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 36=true := by decide +kernel
private theorem w1028_0009_piece37 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 37=true := by decide +kernel
private theorem w1028_0009_piece38 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 38=true := by decide +kernel
private theorem w1028_0009_piece39 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 39=true := by decide +kernel
private theorem w1028_0009 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1028_0009_piece36 w1028_0009_piece37) (join_windows (step := 24) (j := 19) w1028_0009_piece38 w1028_0009_piece39))

private theorem w1028_0010_piece40 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 40=true := by decide +kernel
private theorem w1028_0010_piece41 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 41=true := by decide +kernel
private theorem w1028_0010_piece42 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 42=true := by decide +kernel
private theorem w1028_0010_piece43 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 43=true := by decide +kernel
private theorem w1028_0010 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1028_0010_piece40 w1028_0010_piece41) (join_windows (step := 24) (j := 21) w1028_0010_piece42 w1028_0010_piece43))

private theorem w1028_0011_piece44 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 44=true := by decide +kernel
private theorem w1028_0011_piece45 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 45=true := by decide +kernel
private theorem w1028_0011_piece46 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 46=true := by decide +kernel
private theorem w1028_0011_piece47 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 24 47=true := by decide +kernel
private theorem w1028_0011 : Machine.window 11 0 Numbers.base1028 PriceData.ledger1028 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1028_0011_piece44 w1028_0011_piece45) (join_windows (step := 24) (j := 23) w1028_0011_piece46 w1028_0011_piece47))

theorem batch1028_0000 : Machine.batch 11 0 Numbers.base1028 PriceData.ledger1028 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1028_0000) w1028_0001) w1028_0002) w1028_0003) w1028_0004) w1028_0005) w1028_0006) w1028_0007) w1028_0008) w1028_0009) w1028_0010) w1028_0011)

private theorem w1022_0000_piece0 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 0=true := by decide +kernel
private theorem w1022_0000_piece1 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 1=true := by decide +kernel
private theorem w1022_0000_piece2 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 2=true := by decide +kernel
private theorem w1022_0000_piece3 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 3=true := by decide +kernel
private theorem w1022_0000 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1022_0000_piece0 w1022_0000_piece1) (join_windows (step := 24) (j := 1) w1022_0000_piece2 w1022_0000_piece3))

private theorem w1022_0001_piece4 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 4=true := by decide +kernel
private theorem w1022_0001_piece5 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 5=true := by decide +kernel
private theorem w1022_0001_piece6 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 6=true := by decide +kernel
private theorem w1022_0001_piece7 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 7=true := by decide +kernel
private theorem w1022_0001 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1022_0001_piece4 w1022_0001_piece5) (join_windows (step := 24) (j := 3) w1022_0001_piece6 w1022_0001_piece7))

private theorem w1022_0002_piece8 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 8=true := by decide +kernel
private theorem w1022_0002_piece9 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 9=true := by decide +kernel
private theorem w1022_0002_piece10 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 10=true := by decide +kernel
private theorem w1022_0002_piece11 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 11=true := by decide +kernel
private theorem w1022_0002 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1022_0002_piece8 w1022_0002_piece9) (join_windows (step := 24) (j := 5) w1022_0002_piece10 w1022_0002_piece11))

private theorem w1022_0003_piece12 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 12=true := by decide +kernel
private theorem w1022_0003_piece13 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 13=true := by decide +kernel
private theorem w1022_0003_piece14 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 14=true := by decide +kernel
private theorem w1022_0003_piece15 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 15=true := by decide +kernel
private theorem w1022_0003 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1022_0003_piece12 w1022_0003_piece13) (join_windows (step := 24) (j := 7) w1022_0003_piece14 w1022_0003_piece15))

private theorem w1022_0004_piece16 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 16=true := by decide +kernel
private theorem w1022_0004_piece17 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 17=true := by decide +kernel
private theorem w1022_0004_piece18 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 18=true := by decide +kernel
private theorem w1022_0004_piece19 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 19=true := by decide +kernel
private theorem w1022_0004 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1022_0004_piece16 w1022_0004_piece17) (join_windows (step := 24) (j := 9) w1022_0004_piece18 w1022_0004_piece19))

private theorem w1022_0005_piece20 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 20=true := by decide +kernel
private theorem w1022_0005_piece21 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 21=true := by decide +kernel
private theorem w1022_0005_piece22 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 22=true := by decide +kernel
private theorem w1022_0005_piece23 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 23=true := by decide +kernel
private theorem w1022_0005 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1022_0005_piece20 w1022_0005_piece21) (join_windows (step := 24) (j := 11) w1022_0005_piece22 w1022_0005_piece23))

private theorem w1022_0006_piece24 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 24=true := by decide +kernel
private theorem w1022_0006_piece25 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 25=true := by decide +kernel
private theorem w1022_0006_piece26 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 26=true := by decide +kernel
private theorem w1022_0006_piece27 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 27=true := by decide +kernel
private theorem w1022_0006 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1022_0006_piece24 w1022_0006_piece25) (join_windows (step := 24) (j := 13) w1022_0006_piece26 w1022_0006_piece27))

private theorem w1022_0007_piece28 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 28=true := by decide +kernel
private theorem w1022_0007_piece29 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 29=true := by decide +kernel
private theorem w1022_0007_piece30 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 30=true := by decide +kernel
private theorem w1022_0007_piece31 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 31=true := by decide +kernel
private theorem w1022_0007 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1022_0007_piece28 w1022_0007_piece29) (join_windows (step := 24) (j := 15) w1022_0007_piece30 w1022_0007_piece31))

private theorem w1022_0008_piece32 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 32=true := by decide +kernel
private theorem w1022_0008_piece33 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 33=true := by decide +kernel
private theorem w1022_0008_piece34 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 34=true := by decide +kernel
private theorem w1022_0008_piece35 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 35=true := by decide +kernel
private theorem w1022_0008 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1022_0008_piece32 w1022_0008_piece33) (join_windows (step := 24) (j := 17) w1022_0008_piece34 w1022_0008_piece35))

private theorem w1022_0009_piece36 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 36=true := by decide +kernel
private theorem w1022_0009_piece37 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 37=true := by decide +kernel
private theorem w1022_0009_piece38 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 38=true := by decide +kernel
private theorem w1022_0009_piece39 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 39=true := by decide +kernel
private theorem w1022_0009 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1022_0009_piece36 w1022_0009_piece37) (join_windows (step := 24) (j := 19) w1022_0009_piece38 w1022_0009_piece39))

private theorem w1022_0010_piece40 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 40=true := by decide +kernel
private theorem w1022_0010_piece41 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 41=true := by decide +kernel
private theorem w1022_0010_piece42 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 42=true := by decide +kernel
private theorem w1022_0010_piece43 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 43=true := by decide +kernel
private theorem w1022_0010 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1022_0010_piece40 w1022_0010_piece41) (join_windows (step := 24) (j := 21) w1022_0010_piece42 w1022_0010_piece43))

private theorem w1022_0011_piece44 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 44=true := by decide +kernel
private theorem w1022_0011_piece45 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 45=true := by decide +kernel
private theorem w1022_0011_piece46 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 46=true := by decide +kernel
private theorem w1022_0011_piece47 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 24 47=true := by decide +kernel
private theorem w1022_0011 : Machine.window 11 0 Numbers.base1022 PriceData.ledger1022 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1022_0011_piece44 w1022_0011_piece45) (join_windows (step := 24) (j := 23) w1022_0011_piece46 w1022_0011_piece47))

theorem batch1022_0000 : Machine.batch 11 0 Numbers.base1022 PriceData.ledger1022 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1022_0000) w1022_0001) w1022_0002) w1022_0003) w1022_0004) w1022_0005) w1022_0006) w1022_0007) w1022_0008) w1022_0009) w1022_0010) w1022_0011)

private theorem w1024_0000_piece0 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 0=true := by decide +kernel
private theorem w1024_0000_piece1 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 1=true := by decide +kernel
private theorem w1024_0000_piece2 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 2=true := by decide +kernel
private theorem w1024_0000_piece3 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 3=true := by decide +kernel
private theorem w1024_0000 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1024_0000_piece0 w1024_0000_piece1) (join_windows (step := 24) (j := 1) w1024_0000_piece2 w1024_0000_piece3))

private theorem w1024_0001_piece4 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 4=true := by decide +kernel
private theorem w1024_0001_piece5 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 5=true := by decide +kernel
private theorem w1024_0001_piece6 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 6=true := by decide +kernel
private theorem w1024_0001_piece7 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 7=true := by decide +kernel
private theorem w1024_0001 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1024_0001_piece4 w1024_0001_piece5) (join_windows (step := 24) (j := 3) w1024_0001_piece6 w1024_0001_piece7))

private theorem w1024_0002_piece8 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 8=true := by decide +kernel
private theorem w1024_0002_piece9 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 9=true := by decide +kernel
private theorem w1024_0002_piece10 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 10=true := by decide +kernel
private theorem w1024_0002_piece11 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 11=true := by decide +kernel
private theorem w1024_0002 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1024_0002_piece8 w1024_0002_piece9) (join_windows (step := 24) (j := 5) w1024_0002_piece10 w1024_0002_piece11))

private theorem w1024_0003_piece12 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 12=true := by decide +kernel
private theorem w1024_0003_piece13 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 13=true := by decide +kernel
private theorem w1024_0003_piece14 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 14=true := by decide +kernel
private theorem w1024_0003_piece15 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 15=true := by decide +kernel
private theorem w1024_0003 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1024_0003_piece12 w1024_0003_piece13) (join_windows (step := 24) (j := 7) w1024_0003_piece14 w1024_0003_piece15))

private theorem w1024_0004_piece16 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 16=true := by decide +kernel
private theorem w1024_0004_piece17 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 17=true := by decide +kernel
private theorem w1024_0004_piece18 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 18=true := by decide +kernel
private theorem w1024_0004_piece19 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 19=true := by decide +kernel
private theorem w1024_0004 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1024_0004_piece16 w1024_0004_piece17) (join_windows (step := 24) (j := 9) w1024_0004_piece18 w1024_0004_piece19))

private theorem w1024_0005_piece20 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 20=true := by decide +kernel
private theorem w1024_0005_piece21 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 21=true := by decide +kernel
private theorem w1024_0005_piece22 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 22=true := by decide +kernel
private theorem w1024_0005_piece23 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 23=true := by decide +kernel
private theorem w1024_0005 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1024_0005_piece20 w1024_0005_piece21) (join_windows (step := 24) (j := 11) w1024_0005_piece22 w1024_0005_piece23))

private theorem w1024_0006_piece24 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 24=true := by decide +kernel
private theorem w1024_0006_piece25 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 25=true := by decide +kernel
private theorem w1024_0006_piece26 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 26=true := by decide +kernel
private theorem w1024_0006_piece27 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 27=true := by decide +kernel
private theorem w1024_0006 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1024_0006_piece24 w1024_0006_piece25) (join_windows (step := 24) (j := 13) w1024_0006_piece26 w1024_0006_piece27))

private theorem w1024_0007_piece28 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 28=true := by decide +kernel
private theorem w1024_0007_piece29 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 29=true := by decide +kernel
private theorem w1024_0007_piece30 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 30=true := by decide +kernel
private theorem w1024_0007_piece31 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 31=true := by decide +kernel
private theorem w1024_0007 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1024_0007_piece28 w1024_0007_piece29) (join_windows (step := 24) (j := 15) w1024_0007_piece30 w1024_0007_piece31))

private theorem w1024_0008_piece32 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 32=true := by decide +kernel
private theorem w1024_0008_piece33 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 33=true := by decide +kernel
private theorem w1024_0008_piece34 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 34=true := by decide +kernel
private theorem w1024_0008_piece35 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 35=true := by decide +kernel
private theorem w1024_0008 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1024_0008_piece32 w1024_0008_piece33) (join_windows (step := 24) (j := 17) w1024_0008_piece34 w1024_0008_piece35))

private theorem w1024_0009_piece36 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 36=true := by decide +kernel
private theorem w1024_0009_piece37 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 37=true := by decide +kernel
private theorem w1024_0009_piece38 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 38=true := by decide +kernel
private theorem w1024_0009_piece39 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 39=true := by decide +kernel
private theorem w1024_0009 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1024_0009_piece36 w1024_0009_piece37) (join_windows (step := 24) (j := 19) w1024_0009_piece38 w1024_0009_piece39))

private theorem w1024_0010_piece40 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 40=true := by decide +kernel
private theorem w1024_0010_piece41 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 41=true := by decide +kernel
private theorem w1024_0010_piece42 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 42=true := by decide +kernel
private theorem w1024_0010_piece43 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 43=true := by decide +kernel
private theorem w1024_0010 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1024_0010_piece40 w1024_0010_piece41) (join_windows (step := 24) (j := 21) w1024_0010_piece42 w1024_0010_piece43))

private theorem w1024_0011_piece44 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 44=true := by decide +kernel
private theorem w1024_0011_piece45 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 45=true := by decide +kernel
private theorem w1024_0011_piece46 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 46=true := by decide +kernel
private theorem w1024_0011_piece47 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 24 47=true := by decide +kernel
private theorem w1024_0011 : Machine.window 11 0 Numbers.base1024 PriceData.ledger1024 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1024_0011_piece44 w1024_0011_piece45) (join_windows (step := 24) (j := 23) w1024_0011_piece46 w1024_0011_piece47))

theorem batch1024_0000 : Machine.batch 11 0 Numbers.base1024 PriceData.ledger1024 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1024_0000) w1024_0001) w1024_0002) w1024_0003) w1024_0004) w1024_0005) w1024_0006) w1024_0007) w1024_0008) w1024_0009) w1024_0010) w1024_0011)

private theorem w1025_0000_piece0 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 0=true := by decide +kernel
private theorem w1025_0000_piece1 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 1=true := by decide +kernel
private theorem w1025_0000_piece2 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 2=true := by decide +kernel
private theorem w1025_0000_piece3 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 3=true := by decide +kernel
private theorem w1025_0000 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1025_0000_piece0 w1025_0000_piece1) (join_windows (step := 24) (j := 1) w1025_0000_piece2 w1025_0000_piece3))

private theorem w1025_0001_piece4 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 4=true := by decide +kernel
private theorem w1025_0001_piece5 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 5=true := by decide +kernel
private theorem w1025_0001_piece6 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 6=true := by decide +kernel
private theorem w1025_0001_piece7 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 7=true := by decide +kernel
private theorem w1025_0001 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1025_0001_piece4 w1025_0001_piece5) (join_windows (step := 24) (j := 3) w1025_0001_piece6 w1025_0001_piece7))

private theorem w1025_0002_piece8 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 8=true := by decide +kernel
private theorem w1025_0002_piece9 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 9=true := by decide +kernel
private theorem w1025_0002_piece10 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 10=true := by decide +kernel
private theorem w1025_0002_piece11 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 11=true := by decide +kernel
private theorem w1025_0002 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1025_0002_piece8 w1025_0002_piece9) (join_windows (step := 24) (j := 5) w1025_0002_piece10 w1025_0002_piece11))

private theorem w1025_0003_piece12 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 12=true := by decide +kernel
private theorem w1025_0003_piece13 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 13=true := by decide +kernel
private theorem w1025_0003_piece14 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 14=true := by decide +kernel
private theorem w1025_0003_piece15 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 15=true := by decide +kernel
private theorem w1025_0003 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1025_0003_piece12 w1025_0003_piece13) (join_windows (step := 24) (j := 7) w1025_0003_piece14 w1025_0003_piece15))

private theorem w1025_0004_piece16 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 16=true := by decide +kernel
private theorem w1025_0004_piece17 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 17=true := by decide +kernel
private theorem w1025_0004_piece18 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 18=true := by decide +kernel
private theorem w1025_0004_piece19 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 19=true := by decide +kernel
private theorem w1025_0004 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1025_0004_piece16 w1025_0004_piece17) (join_windows (step := 24) (j := 9) w1025_0004_piece18 w1025_0004_piece19))

private theorem w1025_0005_piece20 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 20=true := by decide +kernel
private theorem w1025_0005_piece21 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 21=true := by decide +kernel
private theorem w1025_0005_piece22 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 22=true := by decide +kernel
private theorem w1025_0005_piece23 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 23=true := by decide +kernel
private theorem w1025_0005 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1025_0005_piece20 w1025_0005_piece21) (join_windows (step := 24) (j := 11) w1025_0005_piece22 w1025_0005_piece23))

private theorem w1025_0006_piece24 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 24=true := by decide +kernel
private theorem w1025_0006_piece25 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 25=true := by decide +kernel
private theorem w1025_0006_piece26 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 26=true := by decide +kernel
private theorem w1025_0006_piece27 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 27=true := by decide +kernel
private theorem w1025_0006 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1025_0006_piece24 w1025_0006_piece25) (join_windows (step := 24) (j := 13) w1025_0006_piece26 w1025_0006_piece27))

private theorem w1025_0007_piece28 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 28=true := by decide +kernel
private theorem w1025_0007_piece29 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 29=true := by decide +kernel
private theorem w1025_0007_piece30 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 30=true := by decide +kernel
private theorem w1025_0007_piece31 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 31=true := by decide +kernel
private theorem w1025_0007 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1025_0007_piece28 w1025_0007_piece29) (join_windows (step := 24) (j := 15) w1025_0007_piece30 w1025_0007_piece31))

private theorem w1025_0008_piece32 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 32=true := by decide +kernel
private theorem w1025_0008_piece33 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 33=true := by decide +kernel
private theorem w1025_0008_piece34 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 34=true := by decide +kernel
private theorem w1025_0008_piece35 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 35=true := by decide +kernel
private theorem w1025_0008 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1025_0008_piece32 w1025_0008_piece33) (join_windows (step := 24) (j := 17) w1025_0008_piece34 w1025_0008_piece35))

private theorem w1025_0009_piece36 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 36=true := by decide +kernel
private theorem w1025_0009_piece37 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 37=true := by decide +kernel
private theorem w1025_0009_piece38 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 38=true := by decide +kernel
private theorem w1025_0009_piece39 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 39=true := by decide +kernel
private theorem w1025_0009 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1025_0009_piece36 w1025_0009_piece37) (join_windows (step := 24) (j := 19) w1025_0009_piece38 w1025_0009_piece39))

private theorem w1025_0010_piece40 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 40=true := by decide +kernel
private theorem w1025_0010_piece41 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 41=true := by decide +kernel
private theorem w1025_0010_piece42 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 42=true := by decide +kernel
private theorem w1025_0010_piece43 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 43=true := by decide +kernel
private theorem w1025_0010 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1025_0010_piece40 w1025_0010_piece41) (join_windows (step := 24) (j := 21) w1025_0010_piece42 w1025_0010_piece43))

private theorem w1025_0011_piece44 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 44=true := by decide +kernel
private theorem w1025_0011_piece45 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 45=true := by decide +kernel
private theorem w1025_0011_piece46 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 46=true := by decide +kernel
private theorem w1025_0011_piece47 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 24 47=true := by decide +kernel
private theorem w1025_0011 : Machine.window 11 0 Numbers.base1025 PriceData.ledger1025 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1025_0011_piece44 w1025_0011_piece45) (join_windows (step := 24) (j := 23) w1025_0011_piece46 w1025_0011_piece47))

theorem batch1025_0000 : Machine.batch 11 0 Numbers.base1025 PriceData.ledger1025 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1025_0000) w1025_0001) w1025_0002) w1025_0003) w1025_0004) w1025_0005) w1025_0006) w1025_0007) w1025_0008) w1025_0009) w1025_0010) w1025_0011)

private theorem w1027_0000_piece0 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 0=true := by decide +kernel
private theorem w1027_0000_piece1 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 1=true := by decide +kernel
private theorem w1027_0000 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 0=true :=
  (join_windows (step := 48) (j := 0) w1027_0000_piece0 w1027_0000_piece1)

private theorem w1027_0001_piece2 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 2=true := by decide +kernel
private theorem w1027_0001_piece3 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 3=true := by decide +kernel
private theorem w1027_0001 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 1=true :=
  (join_windows (step := 48) (j := 1) w1027_0001_piece2 w1027_0001_piece3)

private theorem w1027_0002_piece4 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 4=true := by decide +kernel
private theorem w1027_0002_piece5 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 5=true := by decide +kernel
private theorem w1027_0002 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 2=true :=
  (join_windows (step := 48) (j := 2) w1027_0002_piece4 w1027_0002_piece5)

private theorem w1027_0003_piece6 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 6=true := by decide +kernel
private theorem w1027_0003_piece7 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 7=true := by decide +kernel
private theorem w1027_0003 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 3=true :=
  (join_windows (step := 48) (j := 3) w1027_0003_piece6 w1027_0003_piece7)

private theorem w1027_0004_piece8 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 8=true := by decide +kernel
private theorem w1027_0004_piece9 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 9=true := by decide +kernel
private theorem w1027_0004 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 4=true :=
  (join_windows (step := 48) (j := 4) w1027_0004_piece8 w1027_0004_piece9)

private theorem w1027_0005_piece10 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 10=true := by decide +kernel
private theorem w1027_0005_piece11 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 11=true := by decide +kernel
private theorem w1027_0005 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 5=true :=
  (join_windows (step := 48) (j := 5) w1027_0005_piece10 w1027_0005_piece11)

private theorem w1027_0006_piece12 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 12=true := by decide +kernel
private theorem w1027_0006_piece13 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 13=true := by decide +kernel
private theorem w1027_0006 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 6=true :=
  (join_windows (step := 48) (j := 6) w1027_0006_piece12 w1027_0006_piece13)

private theorem w1027_0007_piece14 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 14=true := by decide +kernel
private theorem w1027_0007_piece15 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 15=true := by decide +kernel
private theorem w1027_0007 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 7=true :=
  (join_windows (step := 48) (j := 7) w1027_0007_piece14 w1027_0007_piece15)

private theorem w1027_0008_piece16 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 16=true := by decide +kernel
private theorem w1027_0008_piece17 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 17=true := by decide +kernel
private theorem w1027_0008 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 8=true :=
  (join_windows (step := 48) (j := 8) w1027_0008_piece16 w1027_0008_piece17)

private theorem w1027_0009_piece18 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 18=true := by decide +kernel
private theorem w1027_0009_piece19 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 19=true := by decide +kernel
private theorem w1027_0009 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 9=true :=
  (join_windows (step := 48) (j := 9) w1027_0009_piece18 w1027_0009_piece19)

private theorem w1027_0010_piece20 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 20=true := by decide +kernel
private theorem w1027_0010_piece21 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 21=true := by decide +kernel
private theorem w1027_0010 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 10=true :=
  (join_windows (step := 48) (j := 10) w1027_0010_piece20 w1027_0010_piece21)

private theorem w1027_0011_piece22 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 22=true := by decide +kernel
private theorem w1027_0011_piece23 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 23=true := by decide +kernel
private theorem w1027_0011 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 11=true :=
  (join_windows (step := 48) (j := 11) w1027_0011_piece22 w1027_0011_piece23)

private theorem w1027_0012_piece24 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 24=true := by decide +kernel
private theorem w1027_0012_piece25 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 25=true := by decide +kernel
private theorem w1027_0012 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 12=true :=
  (join_windows (step := 48) (j := 12) w1027_0012_piece24 w1027_0012_piece25)

private theorem w1027_0013_piece26 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 26=true := by decide +kernel
private theorem w1027_0013_piece27 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 27=true := by decide +kernel
private theorem w1027_0013 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 13=true :=
  (join_windows (step := 48) (j := 13) w1027_0013_piece26 w1027_0013_piece27)

private theorem w1027_0014_piece28 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 28=true := by decide +kernel
private theorem w1027_0014_piece29 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 29=true := by decide +kernel
private theorem w1027_0014 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 14=true :=
  (join_windows (step := 48) (j := 14) w1027_0014_piece28 w1027_0014_piece29)

private theorem w1027_0015_piece30 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 30=true := by decide +kernel
private theorem w1027_0015_piece31 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 31=true := by decide +kernel
private theorem w1027_0015 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 15=true :=
  (join_windows (step := 48) (j := 15) w1027_0015_piece30 w1027_0015_piece31)

private theorem w1027_0016_piece32 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 32=true := by decide +kernel
private theorem w1027_0016_piece33 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 33=true := by decide +kernel
private theorem w1027_0016 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 16=true :=
  (join_windows (step := 48) (j := 16) w1027_0016_piece32 w1027_0016_piece33)

private theorem w1027_0017_piece34 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 34=true := by decide +kernel
private theorem w1027_0017_piece35 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 35=true := by decide +kernel
private theorem w1027_0017 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 17=true :=
  (join_windows (step := 48) (j := 17) w1027_0017_piece34 w1027_0017_piece35)

private theorem w1027_0018_piece36 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 36=true := by decide +kernel
private theorem w1027_0018_piece37 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 37=true := by decide +kernel
private theorem w1027_0018 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 18=true :=
  (join_windows (step := 48) (j := 18) w1027_0018_piece36 w1027_0018_piece37)

private theorem w1027_0019_piece38 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 38=true := by decide +kernel
private theorem w1027_0019_piece39 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 39=true := by decide +kernel
private theorem w1027_0019 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 19=true :=
  (join_windows (step := 48) (j := 19) w1027_0019_piece38 w1027_0019_piece39)

private theorem w1027_0020_piece40 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 40=true := by decide +kernel
private theorem w1027_0020_piece41 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 41=true := by decide +kernel
private theorem w1027_0020 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 20=true :=
  (join_windows (step := 48) (j := 20) w1027_0020_piece40 w1027_0020_piece41)

private theorem w1027_0021_piece42 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 42=true := by decide +kernel
private theorem w1027_0021_piece43 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 43=true := by decide +kernel
private theorem w1027_0021 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 21=true :=
  (join_windows (step := 48) (j := 21) w1027_0021_piece42 w1027_0021_piece43)

private theorem w1027_0022_piece44 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 44=true := by decide +kernel
private theorem w1027_0022_piece45 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 45=true := by decide +kernel
private theorem w1027_0022 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 22=true :=
  (join_windows (step := 48) (j := 22) w1027_0022_piece44 w1027_0022_piece45)

private theorem w1027_0023_piece46 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 46=true := by decide +kernel
private theorem w1027_0023_piece47 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 48 47=true := by decide +kernel
private theorem w1027_0023 : Machine.window 10 0 Numbers.base1027 PriceData.ledger1027 96 23=true :=
  (join_windows (step := 48) (j := 23) w1027_0023_piece46 w1027_0023_piece47)

theorem batch1027_0000 : Machine.batch 10 0 Numbers.base1027 PriceData.ledger1027 96 0 24=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1027_0000) w1027_0001) w1027_0002) w1027_0003) w1027_0004) w1027_0005) w1027_0006) w1027_0007) w1027_0008) w1027_0009) w1027_0010) w1027_0011) w1027_0012) w1027_0013) w1027_0014) w1027_0015) w1027_0016) w1027_0017) w1027_0018) w1027_0019) w1027_0020) w1027_0021) w1027_0022) w1027_0023)

end Levine.BookPair.IntegerChecks
