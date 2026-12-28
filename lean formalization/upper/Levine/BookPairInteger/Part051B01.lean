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

private theorem w1465_0000_piece0 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 0=true := by decide +kernel
private theorem w1465_0000_piece1 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 1=true := by decide +kernel
private theorem w1465_0000_piece2 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 2=true := by decide +kernel
private theorem w1465_0000_piece3 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 3=true := by decide +kernel
private theorem w1465_0000 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1465_0000_piece0 w1465_0000_piece1) (join_windows (step := 24) (j := 1) w1465_0000_piece2 w1465_0000_piece3))

private theorem w1465_0001_piece4 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 4=true := by decide +kernel
private theorem w1465_0001_piece5 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 5=true := by decide +kernel
private theorem w1465_0001_piece6 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 6=true := by decide +kernel
private theorem w1465_0001_piece7 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 7=true := by decide +kernel
private theorem w1465_0001 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1465_0001_piece4 w1465_0001_piece5) (join_windows (step := 24) (j := 3) w1465_0001_piece6 w1465_0001_piece7))

private theorem w1465_0002_piece8 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 8=true := by decide +kernel
private theorem w1465_0002_piece9 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 9=true := by decide +kernel
private theorem w1465_0002_piece10 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 10=true := by decide +kernel
private theorem w1465_0002_piece11 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 11=true := by decide +kernel
private theorem w1465_0002 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1465_0002_piece8 w1465_0002_piece9) (join_windows (step := 24) (j := 5) w1465_0002_piece10 w1465_0002_piece11))

private theorem w1465_0003_piece12 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 12=true := by decide +kernel
private theorem w1465_0003_piece13 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 13=true := by decide +kernel
private theorem w1465_0003_piece14 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 14=true := by decide +kernel
private theorem w1465_0003_piece15 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 15=true := by decide +kernel
private theorem w1465_0003 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1465_0003_piece12 w1465_0003_piece13) (join_windows (step := 24) (j := 7) w1465_0003_piece14 w1465_0003_piece15))

private theorem w1465_0004_piece16 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 16=true := by decide +kernel
private theorem w1465_0004_piece17 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 17=true := by decide +kernel
private theorem w1465_0004_piece18 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 18=true := by decide +kernel
private theorem w1465_0004_piece19 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 19=true := by decide +kernel
private theorem w1465_0004 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1465_0004_piece16 w1465_0004_piece17) (join_windows (step := 24) (j := 9) w1465_0004_piece18 w1465_0004_piece19))

private theorem w1465_0005_piece20 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 20=true := by decide +kernel
private theorem w1465_0005_piece21 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 21=true := by decide +kernel
private theorem w1465_0005_piece22 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 22=true := by decide +kernel
private theorem w1465_0005_piece23 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 23=true := by decide +kernel
private theorem w1465_0005 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1465_0005_piece20 w1465_0005_piece21) (join_windows (step := 24) (j := 11) w1465_0005_piece22 w1465_0005_piece23))

private theorem w1465_0006_piece24 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 24=true := by decide +kernel
private theorem w1465_0006_piece25 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 25=true := by decide +kernel
private theorem w1465_0006_piece26 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 26=true := by decide +kernel
private theorem w1465_0006_piece27 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 27=true := by decide +kernel
private theorem w1465_0006 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1465_0006_piece24 w1465_0006_piece25) (join_windows (step := 24) (j := 13) w1465_0006_piece26 w1465_0006_piece27))

private theorem w1465_0007_piece28 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 28=true := by decide +kernel
private theorem w1465_0007_piece29 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 29=true := by decide +kernel
private theorem w1465_0007_piece30 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 30=true := by decide +kernel
private theorem w1465_0007_piece31 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 31=true := by decide +kernel
private theorem w1465_0007 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1465_0007_piece28 w1465_0007_piece29) (join_windows (step := 24) (j := 15) w1465_0007_piece30 w1465_0007_piece31))

private theorem w1465_0008_piece32 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 32=true := by decide +kernel
private theorem w1465_0008_piece33 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 33=true := by decide +kernel
private theorem w1465_0008_piece34 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 34=true := by decide +kernel
private theorem w1465_0008_piece35 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 35=true := by decide +kernel
private theorem w1465_0008 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1465_0008_piece32 w1465_0008_piece33) (join_windows (step := 24) (j := 17) w1465_0008_piece34 w1465_0008_piece35))

private theorem w1465_0009_piece36 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 36=true := by decide +kernel
private theorem w1465_0009_piece37 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 37=true := by decide +kernel
private theorem w1465_0009_piece38 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 38=true := by decide +kernel
private theorem w1465_0009_piece39 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 39=true := by decide +kernel
private theorem w1465_0009 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1465_0009_piece36 w1465_0009_piece37) (join_windows (step := 24) (j := 19) w1465_0009_piece38 w1465_0009_piece39))

private theorem w1465_0010_piece40 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 40=true := by decide +kernel
private theorem w1465_0010_piece41 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 41=true := by decide +kernel
private theorem w1465_0010_piece42 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 42=true := by decide +kernel
private theorem w1465_0010_piece43 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 43=true := by decide +kernel
private theorem w1465_0010 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1465_0010_piece40 w1465_0010_piece41) (join_windows (step := 24) (j := 21) w1465_0010_piece42 w1465_0010_piece43))

private theorem w1465_0011_piece44 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 44=true := by decide +kernel
private theorem w1465_0011_piece45 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 45=true := by decide +kernel
private theorem w1465_0011_piece46 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 46=true := by decide +kernel
private theorem w1465_0011_piece47 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 24 47=true := by decide +kernel
private theorem w1465_0011 : Machine.window 11 0 Numbers.base1465 PriceData.ledger1465 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1465_0011_piece44 w1465_0011_piece45) (join_windows (step := 24) (j := 23) w1465_0011_piece46 w1465_0011_piece47))

theorem batch1465_0000 : Machine.batch 11 0 Numbers.base1465 PriceData.ledger1465 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1465_0000) w1465_0001) w1465_0002) w1465_0003) w1465_0004) w1465_0005) w1465_0006) w1465_0007) w1465_0008) w1465_0009) w1465_0010) w1465_0011)

private theorem w1459_0000_piece0 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 0=true := by decide +kernel
private theorem w1459_0000_piece1 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 1=true := by decide +kernel
private theorem w1459_0000_piece2 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 2=true := by decide +kernel
private theorem w1459_0000_piece3 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 3=true := by decide +kernel
private theorem w1459_0000 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1459_0000_piece0 w1459_0000_piece1) (join_windows (step := 24) (j := 1) w1459_0000_piece2 w1459_0000_piece3))

private theorem w1459_0001_piece4 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 4=true := by decide +kernel
private theorem w1459_0001_piece5 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 5=true := by decide +kernel
private theorem w1459_0001_piece6 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 6=true := by decide +kernel
private theorem w1459_0001_piece7 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 7=true := by decide +kernel
private theorem w1459_0001 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1459_0001_piece4 w1459_0001_piece5) (join_windows (step := 24) (j := 3) w1459_0001_piece6 w1459_0001_piece7))

private theorem w1459_0002_piece8 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 8=true := by decide +kernel
private theorem w1459_0002_piece9 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 9=true := by decide +kernel
private theorem w1459_0002_piece10 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 10=true := by decide +kernel
private theorem w1459_0002_piece11 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 11=true := by decide +kernel
private theorem w1459_0002 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1459_0002_piece8 w1459_0002_piece9) (join_windows (step := 24) (j := 5) w1459_0002_piece10 w1459_0002_piece11))

private theorem w1459_0003_piece12 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 12=true := by decide +kernel
private theorem w1459_0003_piece13 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 13=true := by decide +kernel
private theorem w1459_0003_piece14 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 14=true := by decide +kernel
private theorem w1459_0003_piece15 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 15=true := by decide +kernel
private theorem w1459_0003 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1459_0003_piece12 w1459_0003_piece13) (join_windows (step := 24) (j := 7) w1459_0003_piece14 w1459_0003_piece15))

private theorem w1459_0004_piece16 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 16=true := by decide +kernel
private theorem w1459_0004_piece17 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 17=true := by decide +kernel
private theorem w1459_0004_piece18 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 18=true := by decide +kernel
private theorem w1459_0004_piece19 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 19=true := by decide +kernel
private theorem w1459_0004 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1459_0004_piece16 w1459_0004_piece17) (join_windows (step := 24) (j := 9) w1459_0004_piece18 w1459_0004_piece19))

private theorem w1459_0005_piece20 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 20=true := by decide +kernel
private theorem w1459_0005_piece21 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 21=true := by decide +kernel
private theorem w1459_0005_piece22 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 22=true := by decide +kernel
private theorem w1459_0005_piece23 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 23=true := by decide +kernel
private theorem w1459_0005 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1459_0005_piece20 w1459_0005_piece21) (join_windows (step := 24) (j := 11) w1459_0005_piece22 w1459_0005_piece23))

private theorem w1459_0006_piece24 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 24=true := by decide +kernel
private theorem w1459_0006_piece25 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 25=true := by decide +kernel
private theorem w1459_0006_piece26 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 26=true := by decide +kernel
private theorem w1459_0006_piece27 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 27=true := by decide +kernel
private theorem w1459_0006 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1459_0006_piece24 w1459_0006_piece25) (join_windows (step := 24) (j := 13) w1459_0006_piece26 w1459_0006_piece27))

private theorem w1459_0007_piece28 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 28=true := by decide +kernel
private theorem w1459_0007_piece29 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 29=true := by decide +kernel
private theorem w1459_0007_piece30 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 30=true := by decide +kernel
private theorem w1459_0007_piece31 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 31=true := by decide +kernel
private theorem w1459_0007 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1459_0007_piece28 w1459_0007_piece29) (join_windows (step := 24) (j := 15) w1459_0007_piece30 w1459_0007_piece31))

private theorem w1459_0008_piece32 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 32=true := by decide +kernel
private theorem w1459_0008_piece33 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 33=true := by decide +kernel
private theorem w1459_0008_piece34 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 34=true := by decide +kernel
private theorem w1459_0008_piece35 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 35=true := by decide +kernel
private theorem w1459_0008 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1459_0008_piece32 w1459_0008_piece33) (join_windows (step := 24) (j := 17) w1459_0008_piece34 w1459_0008_piece35))

private theorem w1459_0009_piece36 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 36=true := by decide +kernel
private theorem w1459_0009_piece37 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 37=true := by decide +kernel
private theorem w1459_0009_piece38 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 38=true := by decide +kernel
private theorem w1459_0009_piece39 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 39=true := by decide +kernel
private theorem w1459_0009 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1459_0009_piece36 w1459_0009_piece37) (join_windows (step := 24) (j := 19) w1459_0009_piece38 w1459_0009_piece39))

private theorem w1459_0010_piece40 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 40=true := by decide +kernel
private theorem w1459_0010_piece41 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 41=true := by decide +kernel
private theorem w1459_0010_piece42 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 42=true := by decide +kernel
private theorem w1459_0010_piece43 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 43=true := by decide +kernel
private theorem w1459_0010 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1459_0010_piece40 w1459_0010_piece41) (join_windows (step := 24) (j := 21) w1459_0010_piece42 w1459_0010_piece43))

private theorem w1459_0011_piece44 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 44=true := by decide +kernel
private theorem w1459_0011_piece45 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 45=true := by decide +kernel
private theorem w1459_0011_piece46 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 46=true := by decide +kernel
private theorem w1459_0011_piece47 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 24 47=true := by decide +kernel
private theorem w1459_0011 : Machine.window 11 0 Numbers.base1459 PriceData.ledger1459 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1459_0011_piece44 w1459_0011_piece45) (join_windows (step := 24) (j := 23) w1459_0011_piece46 w1459_0011_piece47))

theorem batch1459_0000 : Machine.batch 11 0 Numbers.base1459 PriceData.ledger1459 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1459_0000) w1459_0001) w1459_0002) w1459_0003) w1459_0004) w1459_0005) w1459_0006) w1459_0007) w1459_0008) w1459_0009) w1459_0010) w1459_0011)

private theorem w1435_0000_piece0 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 0=true := by decide +kernel
private theorem w1435_0000_piece1 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 1=true := by decide +kernel
private theorem w1435_0000_piece2 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 2=true := by decide +kernel
private theorem w1435_0000_piece3 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 3=true := by decide +kernel
private theorem w1435_0000_piece4 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 4=true := by decide +kernel
private theorem w1435_0000_piece5 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 5=true := by decide +kernel
private theorem w1435_0000_piece6 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 6=true := by decide +kernel
private theorem w1435_0000_piece7 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 7=true := by decide +kernel
private theorem w1435_0000 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1435_0000_piece0 w1435_0000_piece1) (join_windows (step := 12) (j := 1) w1435_0000_piece2 w1435_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1435_0000_piece4 w1435_0000_piece5) (join_windows (step := 12) (j := 3) w1435_0000_piece6 w1435_0000_piece7)))

private theorem w1435_0001_piece8 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 8=true := by decide +kernel
private theorem w1435_0001_piece9 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 9=true := by decide +kernel
private theorem w1435_0001_piece10 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 10=true := by decide +kernel
private theorem w1435_0001_piece11 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 11=true := by decide +kernel
private theorem w1435_0001_piece12 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 12=true := by decide +kernel
private theorem w1435_0001_piece13 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 13=true := by decide +kernel
private theorem w1435_0001_piece14 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 14=true := by decide +kernel
private theorem w1435_0001_piece15 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 15=true := by decide +kernel
private theorem w1435_0001 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1435_0001_piece8 w1435_0001_piece9) (join_windows (step := 12) (j := 5) w1435_0001_piece10 w1435_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1435_0001_piece12 w1435_0001_piece13) (join_windows (step := 12) (j := 7) w1435_0001_piece14 w1435_0001_piece15)))

private theorem w1435_0002_piece16 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 16=true := by decide +kernel
private theorem w1435_0002_piece17 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 17=true := by decide +kernel
private theorem w1435_0002_piece18 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 18=true := by decide +kernel
private theorem w1435_0002_piece19 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 19=true := by decide +kernel
private theorem w1435_0002_piece20 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 20=true := by decide +kernel
private theorem w1435_0002_piece21 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 21=true := by decide +kernel
private theorem w1435_0002_piece22 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 22=true := by decide +kernel
private theorem w1435_0002_piece23 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 23=true := by decide +kernel
private theorem w1435_0002 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1435_0002_piece16 w1435_0002_piece17) (join_windows (step := 12) (j := 9) w1435_0002_piece18 w1435_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1435_0002_piece20 w1435_0002_piece21) (join_windows (step := 12) (j := 11) w1435_0002_piece22 w1435_0002_piece23)))

private theorem w1435_0003_piece24 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 24=true := by decide +kernel
private theorem w1435_0003_piece25 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 25=true := by decide +kernel
private theorem w1435_0003_piece26 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 26=true := by decide +kernel
private theorem w1435_0003_piece27 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 27=true := by decide +kernel
private theorem w1435_0003_piece28 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 28=true := by decide +kernel
private theorem w1435_0003_piece29 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 29=true := by decide +kernel
private theorem w1435_0003_piece30 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 30=true := by decide +kernel
private theorem w1435_0003_piece31 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 31=true := by decide +kernel
private theorem w1435_0003 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1435_0003_piece24 w1435_0003_piece25) (join_windows (step := 12) (j := 13) w1435_0003_piece26 w1435_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1435_0003_piece28 w1435_0003_piece29) (join_windows (step := 12) (j := 15) w1435_0003_piece30 w1435_0003_piece31)))

private theorem w1435_0004_piece32 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 32=true := by decide +kernel
private theorem w1435_0004_piece33 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 33=true := by decide +kernel
private theorem w1435_0004_piece34 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 34=true := by decide +kernel
private theorem w1435_0004_piece35 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 35=true := by decide +kernel
private theorem w1435_0004_piece36 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 36=true := by decide +kernel
private theorem w1435_0004_piece37 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 37=true := by decide +kernel
private theorem w1435_0004_piece38 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 38=true := by decide +kernel
private theorem w1435_0004_piece39 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 39=true := by decide +kernel
private theorem w1435_0004 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1435_0004_piece32 w1435_0004_piece33) (join_windows (step := 12) (j := 17) w1435_0004_piece34 w1435_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1435_0004_piece36 w1435_0004_piece37) (join_windows (step := 12) (j := 19) w1435_0004_piece38 w1435_0004_piece39)))

private theorem w1435_0005_piece40 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 40=true := by decide +kernel
private theorem w1435_0005_piece41 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 41=true := by decide +kernel
private theorem w1435_0005_piece42 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 42=true := by decide +kernel
private theorem w1435_0005_piece43 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 43=true := by decide +kernel
private theorem w1435_0005_piece44 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 44=true := by decide +kernel
private theorem w1435_0005_piece45 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 45=true := by decide +kernel
private theorem w1435_0005_piece46 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 46=true := by decide +kernel
private theorem w1435_0005_piece47 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 47=true := by decide +kernel
private theorem w1435_0005 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1435_0005_piece40 w1435_0005_piece41) (join_windows (step := 12) (j := 21) w1435_0005_piece42 w1435_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1435_0005_piece44 w1435_0005_piece45) (join_windows (step := 12) (j := 23) w1435_0005_piece46 w1435_0005_piece47)))

private theorem w1435_0006_piece48 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 48=true := by decide +kernel
private theorem w1435_0006_piece49 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 49=true := by decide +kernel
private theorem w1435_0006_piece50 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 50=true := by decide +kernel
private theorem w1435_0006_piece51 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 51=true := by decide +kernel
private theorem w1435_0006_piece52 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 52=true := by decide +kernel
private theorem w1435_0006_piece53 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 53=true := by decide +kernel
private theorem w1435_0006_piece54 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 54=true := by decide +kernel
private theorem w1435_0006_piece55 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 55=true := by decide +kernel
private theorem w1435_0006 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1435_0006_piece48 w1435_0006_piece49) (join_windows (step := 12) (j := 25) w1435_0006_piece50 w1435_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1435_0006_piece52 w1435_0006_piece53) (join_windows (step := 12) (j := 27) w1435_0006_piece54 w1435_0006_piece55)))

private theorem w1435_0007_piece56 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 56=true := by decide +kernel
private theorem w1435_0007_piece57 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 57=true := by decide +kernel
private theorem w1435_0007_piece58 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 58=true := by decide +kernel
private theorem w1435_0007_piece59 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 59=true := by decide +kernel
private theorem w1435_0007_piece60 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 60=true := by decide +kernel
private theorem w1435_0007_piece61 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 61=true := by decide +kernel
private theorem w1435_0007_piece62 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 62=true := by decide +kernel
private theorem w1435_0007_piece63 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 63=true := by decide +kernel
private theorem w1435_0007 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1435_0007_piece56 w1435_0007_piece57) (join_windows (step := 12) (j := 29) w1435_0007_piece58 w1435_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1435_0007_piece60 w1435_0007_piece61) (join_windows (step := 12) (j := 31) w1435_0007_piece62 w1435_0007_piece63)))

private theorem w1435_0008_piece64 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 64=true := by decide +kernel
private theorem w1435_0008_piece65 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 65=true := by decide +kernel
private theorem w1435_0008_piece66 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 66=true := by decide +kernel
private theorem w1435_0008_piece67 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 67=true := by decide +kernel
private theorem w1435_0008_piece68 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 68=true := by decide +kernel
private theorem w1435_0008_piece69 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 69=true := by decide +kernel
private theorem w1435_0008_piece70 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 70=true := by decide +kernel
private theorem w1435_0008_piece71 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 71=true := by decide +kernel
private theorem w1435_0008 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1435_0008_piece64 w1435_0008_piece65) (join_windows (step := 12) (j := 33) w1435_0008_piece66 w1435_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1435_0008_piece68 w1435_0008_piece69) (join_windows (step := 12) (j := 35) w1435_0008_piece70 w1435_0008_piece71)))

private theorem w1435_0009_piece72 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 72=true := by decide +kernel
private theorem w1435_0009_piece73 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 73=true := by decide +kernel
private theorem w1435_0009_piece74 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 74=true := by decide +kernel
private theorem w1435_0009_piece75 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 75=true := by decide +kernel
private theorem w1435_0009_piece76 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 76=true := by decide +kernel
private theorem w1435_0009_piece77 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 77=true := by decide +kernel
private theorem w1435_0009_piece78 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 78=true := by decide +kernel
private theorem w1435_0009_piece79 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 79=true := by decide +kernel
private theorem w1435_0009 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1435_0009_piece72 w1435_0009_piece73) (join_windows (step := 12) (j := 37) w1435_0009_piece74 w1435_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1435_0009_piece76 w1435_0009_piece77) (join_windows (step := 12) (j := 39) w1435_0009_piece78 w1435_0009_piece79)))

private theorem w1435_0010_piece80 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 80=true := by decide +kernel
private theorem w1435_0010_piece81 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 81=true := by decide +kernel
private theorem w1435_0010_piece82 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 82=true := by decide +kernel
private theorem w1435_0010_piece83 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 83=true := by decide +kernel
private theorem w1435_0010_piece84 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 84=true := by decide +kernel
private theorem w1435_0010_piece85 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 85=true := by decide +kernel
private theorem w1435_0010_piece86 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 86=true := by decide +kernel
private theorem w1435_0010_piece87 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 87=true := by decide +kernel
private theorem w1435_0010 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1435_0010_piece80 w1435_0010_piece81) (join_windows (step := 12) (j := 41) w1435_0010_piece82 w1435_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1435_0010_piece84 w1435_0010_piece85) (join_windows (step := 12) (j := 43) w1435_0010_piece86 w1435_0010_piece87)))

private theorem w1435_0011_piece88 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 88=true := by decide +kernel
private theorem w1435_0011_piece89 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 89=true := by decide +kernel
private theorem w1435_0011_piece90 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 90=true := by decide +kernel
private theorem w1435_0011_piece91 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 91=true := by decide +kernel
private theorem w1435_0011_piece92 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 92=true := by decide +kernel
private theorem w1435_0011_piece93 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 93=true := by decide +kernel
private theorem w1435_0011_piece94 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 94=true := by decide +kernel
private theorem w1435_0011_piece95 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 95=true := by decide +kernel
private theorem w1435_0011 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1435_0011_piece88 w1435_0011_piece89) (join_windows (step := 12) (j := 45) w1435_0011_piece90 w1435_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1435_0011_piece92 w1435_0011_piece93) (join_windows (step := 12) (j := 47) w1435_0011_piece94 w1435_0011_piece95)))

private theorem w1435_0012_piece96 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 96=true := by decide +kernel
private theorem w1435_0012_piece97 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 97=true := by decide +kernel
private theorem w1435_0012_piece98 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 98=true := by decide +kernel
private theorem w1435_0012_piece99 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 99=true := by decide +kernel
private theorem w1435_0012_piece100 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 100=true := by decide +kernel
private theorem w1435_0012_piece101 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 101=true := by decide +kernel
private theorem w1435_0012_piece102 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 102=true := by decide +kernel
private theorem w1435_0012_piece103 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 103=true := by decide +kernel
private theorem w1435_0012 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1435_0012_piece96 w1435_0012_piece97) (join_windows (step := 12) (j := 49) w1435_0012_piece98 w1435_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1435_0012_piece100 w1435_0012_piece101) (join_windows (step := 12) (j := 51) w1435_0012_piece102 w1435_0012_piece103)))

private theorem w1435_0013_piece104 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 104=true := by decide +kernel
private theorem w1435_0013_piece105 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 105=true := by decide +kernel
private theorem w1435_0013_piece106 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 106=true := by decide +kernel
private theorem w1435_0013_piece107 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 107=true := by decide +kernel
private theorem w1435_0013_piece108 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 108=true := by decide +kernel
private theorem w1435_0013_piece109 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 109=true := by decide +kernel
private theorem w1435_0013_piece110 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 110=true := by decide +kernel
private theorem w1435_0013_piece111 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 12 111=true := by decide +kernel
private theorem w1435_0013 : Machine.window 12 0 Numbers.base1435 PriceData.ledger1435 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1435_0013_piece104 w1435_0013_piece105) (join_windows (step := 12) (j := 53) w1435_0013_piece106 w1435_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1435_0013_piece108 w1435_0013_piece109) (join_windows (step := 12) (j := 55) w1435_0013_piece110 w1435_0013_piece111)))

theorem batch1435_0000 : Machine.batch 12 0 Numbers.base1435 PriceData.ledger1435 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1435_0000) w1435_0001) w1435_0002) w1435_0003) w1435_0004) w1435_0005) w1435_0006) w1435_0007) w1435_0008) w1435_0009) w1435_0010) w1435_0011) w1435_0012) w1435_0013)

private theorem w1437_0000_piece0 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 0=true := by decide +kernel
private theorem w1437_0000_piece1 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 1=true := by decide +kernel
private theorem w1437_0000_piece2 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 2=true := by decide +kernel
private theorem w1437_0000_piece3 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 3=true := by decide +kernel
private theorem w1437_0000_piece4 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 4=true := by decide +kernel
private theorem w1437_0000_piece5 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 5=true := by decide +kernel
private theorem w1437_0000_piece6 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 6=true := by decide +kernel
private theorem w1437_0000_piece7 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 7=true := by decide +kernel
private theorem w1437_0000 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1437_0000_piece0 w1437_0000_piece1) (join_windows (step := 12) (j := 1) w1437_0000_piece2 w1437_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1437_0000_piece4 w1437_0000_piece5) (join_windows (step := 12) (j := 3) w1437_0000_piece6 w1437_0000_piece7)))

private theorem w1437_0001_piece8 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 8=true := by decide +kernel
private theorem w1437_0001_piece9 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 9=true := by decide +kernel
private theorem w1437_0001_piece10 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 10=true := by decide +kernel
private theorem w1437_0001_piece11 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 11=true := by decide +kernel
private theorem w1437_0001_piece12 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 12=true := by decide +kernel
private theorem w1437_0001_piece13 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 13=true := by decide +kernel
private theorem w1437_0001_piece14 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 14=true := by decide +kernel
private theorem w1437_0001_piece15 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 15=true := by decide +kernel
private theorem w1437_0001 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1437_0001_piece8 w1437_0001_piece9) (join_windows (step := 12) (j := 5) w1437_0001_piece10 w1437_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1437_0001_piece12 w1437_0001_piece13) (join_windows (step := 12) (j := 7) w1437_0001_piece14 w1437_0001_piece15)))

private theorem w1437_0002_piece16 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 16=true := by decide +kernel
private theorem w1437_0002_piece17 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 17=true := by decide +kernel
private theorem w1437_0002_piece18 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 18=true := by decide +kernel
private theorem w1437_0002_piece19 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 19=true := by decide +kernel
private theorem w1437_0002_piece20 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 20=true := by decide +kernel
private theorem w1437_0002_piece21 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 21=true := by decide +kernel
private theorem w1437_0002_piece22 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 22=true := by decide +kernel
private theorem w1437_0002_piece23 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 23=true := by decide +kernel
private theorem w1437_0002 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1437_0002_piece16 w1437_0002_piece17) (join_windows (step := 12) (j := 9) w1437_0002_piece18 w1437_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1437_0002_piece20 w1437_0002_piece21) (join_windows (step := 12) (j := 11) w1437_0002_piece22 w1437_0002_piece23)))

private theorem w1437_0003_piece24 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 24=true := by decide +kernel
private theorem w1437_0003_piece25 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 25=true := by decide +kernel
private theorem w1437_0003_piece26 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 26=true := by decide +kernel
private theorem w1437_0003_piece27 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 27=true := by decide +kernel
private theorem w1437_0003_piece28 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 28=true := by decide +kernel
private theorem w1437_0003_piece29 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 29=true := by decide +kernel
private theorem w1437_0003_piece30 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 30=true := by decide +kernel
private theorem w1437_0003_piece31 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 31=true := by decide +kernel
private theorem w1437_0003 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1437_0003_piece24 w1437_0003_piece25) (join_windows (step := 12) (j := 13) w1437_0003_piece26 w1437_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1437_0003_piece28 w1437_0003_piece29) (join_windows (step := 12) (j := 15) w1437_0003_piece30 w1437_0003_piece31)))

private theorem w1437_0004_piece32 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 32=true := by decide +kernel
private theorem w1437_0004_piece33 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 33=true := by decide +kernel
private theorem w1437_0004_piece34 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 34=true := by decide +kernel
private theorem w1437_0004_piece35 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 35=true := by decide +kernel
private theorem w1437_0004_piece36 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 36=true := by decide +kernel
private theorem w1437_0004_piece37 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 37=true := by decide +kernel
private theorem w1437_0004_piece38 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 38=true := by decide +kernel
private theorem w1437_0004_piece39 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 39=true := by decide +kernel
private theorem w1437_0004 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1437_0004_piece32 w1437_0004_piece33) (join_windows (step := 12) (j := 17) w1437_0004_piece34 w1437_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1437_0004_piece36 w1437_0004_piece37) (join_windows (step := 12) (j := 19) w1437_0004_piece38 w1437_0004_piece39)))

private theorem w1437_0005_piece40 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 40=true := by decide +kernel
private theorem w1437_0005_piece41 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 41=true := by decide +kernel
private theorem w1437_0005_piece42 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 42=true := by decide +kernel
private theorem w1437_0005_piece43 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 43=true := by decide +kernel
private theorem w1437_0005_piece44 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 44=true := by decide +kernel
private theorem w1437_0005_piece45 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 45=true := by decide +kernel
private theorem w1437_0005_piece46 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 46=true := by decide +kernel
private theorem w1437_0005_piece47 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 47=true := by decide +kernel
private theorem w1437_0005 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1437_0005_piece40 w1437_0005_piece41) (join_windows (step := 12) (j := 21) w1437_0005_piece42 w1437_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1437_0005_piece44 w1437_0005_piece45) (join_windows (step := 12) (j := 23) w1437_0005_piece46 w1437_0005_piece47)))

private theorem w1437_0006_piece48 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 48=true := by decide +kernel
private theorem w1437_0006_piece49 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 49=true := by decide +kernel
private theorem w1437_0006_piece50 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 50=true := by decide +kernel
private theorem w1437_0006_piece51 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 51=true := by decide +kernel
private theorem w1437_0006_piece52 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 52=true := by decide +kernel
private theorem w1437_0006_piece53 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 53=true := by decide +kernel
private theorem w1437_0006_piece54 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 54=true := by decide +kernel
private theorem w1437_0006_piece55 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 55=true := by decide +kernel
private theorem w1437_0006 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1437_0006_piece48 w1437_0006_piece49) (join_windows (step := 12) (j := 25) w1437_0006_piece50 w1437_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1437_0006_piece52 w1437_0006_piece53) (join_windows (step := 12) (j := 27) w1437_0006_piece54 w1437_0006_piece55)))

private theorem w1437_0007_piece56 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 56=true := by decide +kernel
private theorem w1437_0007_piece57 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 57=true := by decide +kernel
private theorem w1437_0007_piece58 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 58=true := by decide +kernel
private theorem w1437_0007_piece59 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 59=true := by decide +kernel
private theorem w1437_0007_piece60 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 60=true := by decide +kernel
private theorem w1437_0007_piece61 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 61=true := by decide +kernel
private theorem w1437_0007_piece62 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 62=true := by decide +kernel
private theorem w1437_0007_piece63 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 63=true := by decide +kernel
private theorem w1437_0007 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1437_0007_piece56 w1437_0007_piece57) (join_windows (step := 12) (j := 29) w1437_0007_piece58 w1437_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1437_0007_piece60 w1437_0007_piece61) (join_windows (step := 12) (j := 31) w1437_0007_piece62 w1437_0007_piece63)))

private theorem w1437_0008_piece64 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 64=true := by decide +kernel
private theorem w1437_0008_piece65 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 65=true := by decide +kernel
private theorem w1437_0008_piece66 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 66=true := by decide +kernel
private theorem w1437_0008_piece67 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 67=true := by decide +kernel
private theorem w1437_0008_piece68 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 68=true := by decide +kernel
private theorem w1437_0008_piece69 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 69=true := by decide +kernel
private theorem w1437_0008_piece70 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 70=true := by decide +kernel
private theorem w1437_0008_piece71 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 71=true := by decide +kernel
private theorem w1437_0008 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1437_0008_piece64 w1437_0008_piece65) (join_windows (step := 12) (j := 33) w1437_0008_piece66 w1437_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1437_0008_piece68 w1437_0008_piece69) (join_windows (step := 12) (j := 35) w1437_0008_piece70 w1437_0008_piece71)))

private theorem w1437_0009_piece72 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 72=true := by decide +kernel
private theorem w1437_0009_piece73 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 73=true := by decide +kernel
private theorem w1437_0009_piece74 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 74=true := by decide +kernel
private theorem w1437_0009_piece75 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 75=true := by decide +kernel
private theorem w1437_0009_piece76 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 76=true := by decide +kernel
private theorem w1437_0009_piece77 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 77=true := by decide +kernel
private theorem w1437_0009_piece78 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 78=true := by decide +kernel
private theorem w1437_0009_piece79 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 79=true := by decide +kernel
private theorem w1437_0009 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1437_0009_piece72 w1437_0009_piece73) (join_windows (step := 12) (j := 37) w1437_0009_piece74 w1437_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1437_0009_piece76 w1437_0009_piece77) (join_windows (step := 12) (j := 39) w1437_0009_piece78 w1437_0009_piece79)))

private theorem w1437_0010_piece80 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 80=true := by decide +kernel
private theorem w1437_0010_piece81 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 81=true := by decide +kernel
private theorem w1437_0010_piece82 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 82=true := by decide +kernel
private theorem w1437_0010_piece83 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 83=true := by decide +kernel
private theorem w1437_0010_piece84 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 84=true := by decide +kernel
private theorem w1437_0010_piece85 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 85=true := by decide +kernel
private theorem w1437_0010_piece86 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 86=true := by decide +kernel
private theorem w1437_0010_piece87 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 87=true := by decide +kernel
private theorem w1437_0010 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1437_0010_piece80 w1437_0010_piece81) (join_windows (step := 12) (j := 41) w1437_0010_piece82 w1437_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1437_0010_piece84 w1437_0010_piece85) (join_windows (step := 12) (j := 43) w1437_0010_piece86 w1437_0010_piece87)))

private theorem w1437_0011_piece88 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 88=true := by decide +kernel
private theorem w1437_0011_piece89 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 89=true := by decide +kernel
private theorem w1437_0011_piece90 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 90=true := by decide +kernel
private theorem w1437_0011_piece91 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 91=true := by decide +kernel
private theorem w1437_0011_piece92 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 92=true := by decide +kernel
private theorem w1437_0011_piece93 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 93=true := by decide +kernel
private theorem w1437_0011_piece94 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 94=true := by decide +kernel
private theorem w1437_0011_piece95 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 95=true := by decide +kernel
private theorem w1437_0011 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1437_0011_piece88 w1437_0011_piece89) (join_windows (step := 12) (j := 45) w1437_0011_piece90 w1437_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1437_0011_piece92 w1437_0011_piece93) (join_windows (step := 12) (j := 47) w1437_0011_piece94 w1437_0011_piece95)))

private theorem w1437_0012_piece96 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 96=true := by decide +kernel
private theorem w1437_0012_piece97 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 97=true := by decide +kernel
private theorem w1437_0012_piece98 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 98=true := by decide +kernel
private theorem w1437_0012_piece99 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 99=true := by decide +kernel
private theorem w1437_0012_piece100 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 100=true := by decide +kernel
private theorem w1437_0012_piece101 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 101=true := by decide +kernel
private theorem w1437_0012_piece102 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 102=true := by decide +kernel
private theorem w1437_0012_piece103 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 103=true := by decide +kernel
private theorem w1437_0012 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1437_0012_piece96 w1437_0012_piece97) (join_windows (step := 12) (j := 49) w1437_0012_piece98 w1437_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1437_0012_piece100 w1437_0012_piece101) (join_windows (step := 12) (j := 51) w1437_0012_piece102 w1437_0012_piece103)))

private theorem w1437_0013_piece104 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 104=true := by decide +kernel
private theorem w1437_0013_piece105 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 105=true := by decide +kernel
private theorem w1437_0013_piece106 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 106=true := by decide +kernel
private theorem w1437_0013_piece107 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 107=true := by decide +kernel
private theorem w1437_0013_piece108 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 108=true := by decide +kernel
private theorem w1437_0013_piece109 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 109=true := by decide +kernel
private theorem w1437_0013_piece110 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 110=true := by decide +kernel
private theorem w1437_0013_piece111 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 12 111=true := by decide +kernel
private theorem w1437_0013 : Machine.window 12 0 Numbers.base1437 PriceData.ledger1437 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1437_0013_piece104 w1437_0013_piece105) (join_windows (step := 12) (j := 53) w1437_0013_piece106 w1437_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1437_0013_piece108 w1437_0013_piece109) (join_windows (step := 12) (j := 55) w1437_0013_piece110 w1437_0013_piece111)))

theorem batch1437_0000 : Machine.batch 12 0 Numbers.base1437 PriceData.ledger1437 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1437_0000) w1437_0001) w1437_0002) w1437_0003) w1437_0004) w1437_0005) w1437_0006) w1437_0007) w1437_0008) w1437_0009) w1437_0010) w1437_0011) w1437_0012) w1437_0013)

private theorem w1441_0000_piece0 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 0=true := by decide +kernel
private theorem w1441_0000_piece1 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 1=true := by decide +kernel
private theorem w1441_0000_piece2 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 2=true := by decide +kernel
private theorem w1441_0000_piece3 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 3=true := by decide +kernel
private theorem w1441_0000_piece4 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 4=true := by decide +kernel
private theorem w1441_0000_piece5 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 5=true := by decide +kernel
private theorem w1441_0000_piece6 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 6=true := by decide +kernel
private theorem w1441_0000_piece7 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 7=true := by decide +kernel
private theorem w1441_0000 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1441_0000_piece0 w1441_0000_piece1) (join_windows (step := 12) (j := 1) w1441_0000_piece2 w1441_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1441_0000_piece4 w1441_0000_piece5) (join_windows (step := 12) (j := 3) w1441_0000_piece6 w1441_0000_piece7)))

private theorem w1441_0001_piece8 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 8=true := by decide +kernel
private theorem w1441_0001_piece9 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 9=true := by decide +kernel
private theorem w1441_0001_piece10 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 10=true := by decide +kernel
private theorem w1441_0001_piece11 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 11=true := by decide +kernel
private theorem w1441_0001_piece12 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 12=true := by decide +kernel
private theorem w1441_0001_piece13 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 13=true := by decide +kernel
private theorem w1441_0001_piece14 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 14=true := by decide +kernel
private theorem w1441_0001_piece15 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 15=true := by decide +kernel
private theorem w1441_0001 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1441_0001_piece8 w1441_0001_piece9) (join_windows (step := 12) (j := 5) w1441_0001_piece10 w1441_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1441_0001_piece12 w1441_0001_piece13) (join_windows (step := 12) (j := 7) w1441_0001_piece14 w1441_0001_piece15)))

private theorem w1441_0002_piece16 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 16=true := by decide +kernel
private theorem w1441_0002_piece17 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 17=true := by decide +kernel
private theorem w1441_0002_piece18 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 18=true := by decide +kernel
private theorem w1441_0002_piece19 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 19=true := by decide +kernel
private theorem w1441_0002_piece20 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 20=true := by decide +kernel
private theorem w1441_0002_piece21 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 21=true := by decide +kernel
private theorem w1441_0002_piece22 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 22=true := by decide +kernel
private theorem w1441_0002_piece23 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 23=true := by decide +kernel
private theorem w1441_0002 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1441_0002_piece16 w1441_0002_piece17) (join_windows (step := 12) (j := 9) w1441_0002_piece18 w1441_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1441_0002_piece20 w1441_0002_piece21) (join_windows (step := 12) (j := 11) w1441_0002_piece22 w1441_0002_piece23)))

private theorem w1441_0003_piece24 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 24=true := by decide +kernel
private theorem w1441_0003_piece25 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 25=true := by decide +kernel
private theorem w1441_0003_piece26 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 26=true := by decide +kernel
private theorem w1441_0003_piece27 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 27=true := by decide +kernel
private theorem w1441_0003_piece28 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 28=true := by decide +kernel
private theorem w1441_0003_piece29 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 29=true := by decide +kernel
private theorem w1441_0003_piece30 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 30=true := by decide +kernel
private theorem w1441_0003_piece31 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 31=true := by decide +kernel
private theorem w1441_0003 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1441_0003_piece24 w1441_0003_piece25) (join_windows (step := 12) (j := 13) w1441_0003_piece26 w1441_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1441_0003_piece28 w1441_0003_piece29) (join_windows (step := 12) (j := 15) w1441_0003_piece30 w1441_0003_piece31)))

private theorem w1441_0004_piece32 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 32=true := by decide +kernel
private theorem w1441_0004_piece33 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 33=true := by decide +kernel
private theorem w1441_0004_piece34 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 34=true := by decide +kernel
private theorem w1441_0004_piece35 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 35=true := by decide +kernel
private theorem w1441_0004_piece36 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 36=true := by decide +kernel
private theorem w1441_0004_piece37 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 37=true := by decide +kernel
private theorem w1441_0004_piece38 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 38=true := by decide +kernel
private theorem w1441_0004_piece39 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 39=true := by decide +kernel
private theorem w1441_0004 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1441_0004_piece32 w1441_0004_piece33) (join_windows (step := 12) (j := 17) w1441_0004_piece34 w1441_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1441_0004_piece36 w1441_0004_piece37) (join_windows (step := 12) (j := 19) w1441_0004_piece38 w1441_0004_piece39)))

private theorem w1441_0005_piece40 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 40=true := by decide +kernel
private theorem w1441_0005_piece41 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 41=true := by decide +kernel
private theorem w1441_0005_piece42 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 42=true := by decide +kernel
private theorem w1441_0005_piece43 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 43=true := by decide +kernel
private theorem w1441_0005_piece44 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 44=true := by decide +kernel
private theorem w1441_0005_piece45 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 45=true := by decide +kernel
private theorem w1441_0005_piece46 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 46=true := by decide +kernel
private theorem w1441_0005_piece47 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 47=true := by decide +kernel
private theorem w1441_0005 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1441_0005_piece40 w1441_0005_piece41) (join_windows (step := 12) (j := 21) w1441_0005_piece42 w1441_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1441_0005_piece44 w1441_0005_piece45) (join_windows (step := 12) (j := 23) w1441_0005_piece46 w1441_0005_piece47)))

private theorem w1441_0006_piece48 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 48=true := by decide +kernel
private theorem w1441_0006_piece49 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 49=true := by decide +kernel
private theorem w1441_0006_piece50 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 50=true := by decide +kernel
private theorem w1441_0006_piece51 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 51=true := by decide +kernel
private theorem w1441_0006_piece52 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 52=true := by decide +kernel
private theorem w1441_0006_piece53 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 53=true := by decide +kernel
private theorem w1441_0006_piece54 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 54=true := by decide +kernel
private theorem w1441_0006_piece55 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 55=true := by decide +kernel
private theorem w1441_0006 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1441_0006_piece48 w1441_0006_piece49) (join_windows (step := 12) (j := 25) w1441_0006_piece50 w1441_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1441_0006_piece52 w1441_0006_piece53) (join_windows (step := 12) (j := 27) w1441_0006_piece54 w1441_0006_piece55)))

private theorem w1441_0007_piece56 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 56=true := by decide +kernel
private theorem w1441_0007_piece57 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 57=true := by decide +kernel
private theorem w1441_0007_piece58 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 58=true := by decide +kernel
private theorem w1441_0007_piece59 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 59=true := by decide +kernel
private theorem w1441_0007_piece60 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 60=true := by decide +kernel
private theorem w1441_0007_piece61 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 61=true := by decide +kernel
private theorem w1441_0007_piece62 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 62=true := by decide +kernel
private theorem w1441_0007_piece63 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 63=true := by decide +kernel
private theorem w1441_0007 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1441_0007_piece56 w1441_0007_piece57) (join_windows (step := 12) (j := 29) w1441_0007_piece58 w1441_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1441_0007_piece60 w1441_0007_piece61) (join_windows (step := 12) (j := 31) w1441_0007_piece62 w1441_0007_piece63)))

private theorem w1441_0008_piece64 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 64=true := by decide +kernel
private theorem w1441_0008_piece65 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 65=true := by decide +kernel
private theorem w1441_0008_piece66 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 66=true := by decide +kernel
private theorem w1441_0008_piece67 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 67=true := by decide +kernel
private theorem w1441_0008_piece68 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 68=true := by decide +kernel
private theorem w1441_0008_piece69 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 69=true := by decide +kernel
private theorem w1441_0008_piece70 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 70=true := by decide +kernel
private theorem w1441_0008_piece71 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 71=true := by decide +kernel
private theorem w1441_0008 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1441_0008_piece64 w1441_0008_piece65) (join_windows (step := 12) (j := 33) w1441_0008_piece66 w1441_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1441_0008_piece68 w1441_0008_piece69) (join_windows (step := 12) (j := 35) w1441_0008_piece70 w1441_0008_piece71)))

private theorem w1441_0009_piece72 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 72=true := by decide +kernel
private theorem w1441_0009_piece73 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 73=true := by decide +kernel
private theorem w1441_0009_piece74 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 74=true := by decide +kernel
private theorem w1441_0009_piece75 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 75=true := by decide +kernel
private theorem w1441_0009_piece76 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 76=true := by decide +kernel
private theorem w1441_0009_piece77 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 77=true := by decide +kernel
private theorem w1441_0009_piece78 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 78=true := by decide +kernel
private theorem w1441_0009_piece79 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 79=true := by decide +kernel
private theorem w1441_0009 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1441_0009_piece72 w1441_0009_piece73) (join_windows (step := 12) (j := 37) w1441_0009_piece74 w1441_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1441_0009_piece76 w1441_0009_piece77) (join_windows (step := 12) (j := 39) w1441_0009_piece78 w1441_0009_piece79)))

private theorem w1441_0010_piece80 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 80=true := by decide +kernel
private theorem w1441_0010_piece81 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 81=true := by decide +kernel
private theorem w1441_0010_piece82 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 82=true := by decide +kernel
private theorem w1441_0010_piece83 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 83=true := by decide +kernel
private theorem w1441_0010_piece84 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 84=true := by decide +kernel
private theorem w1441_0010_piece85 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 85=true := by decide +kernel
private theorem w1441_0010_piece86 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 86=true := by decide +kernel
private theorem w1441_0010_piece87 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 87=true := by decide +kernel
private theorem w1441_0010 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1441_0010_piece80 w1441_0010_piece81) (join_windows (step := 12) (j := 41) w1441_0010_piece82 w1441_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1441_0010_piece84 w1441_0010_piece85) (join_windows (step := 12) (j := 43) w1441_0010_piece86 w1441_0010_piece87)))

private theorem w1441_0011_piece88 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 88=true := by decide +kernel
private theorem w1441_0011_piece89 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 89=true := by decide +kernel
private theorem w1441_0011_piece90 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 90=true := by decide +kernel
private theorem w1441_0011_piece91 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 91=true := by decide +kernel
private theorem w1441_0011_piece92 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 92=true := by decide +kernel
private theorem w1441_0011_piece93 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 93=true := by decide +kernel
private theorem w1441_0011_piece94 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 94=true := by decide +kernel
private theorem w1441_0011_piece95 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 95=true := by decide +kernel
private theorem w1441_0011 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1441_0011_piece88 w1441_0011_piece89) (join_windows (step := 12) (j := 45) w1441_0011_piece90 w1441_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1441_0011_piece92 w1441_0011_piece93) (join_windows (step := 12) (j := 47) w1441_0011_piece94 w1441_0011_piece95)))

private theorem w1441_0012_piece96 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 96=true := by decide +kernel
private theorem w1441_0012_piece97 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 97=true := by decide +kernel
private theorem w1441_0012_piece98 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 98=true := by decide +kernel
private theorem w1441_0012_piece99 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 99=true := by decide +kernel
private theorem w1441_0012_piece100 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 100=true := by decide +kernel
private theorem w1441_0012_piece101 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 101=true := by decide +kernel
private theorem w1441_0012_piece102 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 102=true := by decide +kernel
private theorem w1441_0012_piece103 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 103=true := by decide +kernel
private theorem w1441_0012 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1441_0012_piece96 w1441_0012_piece97) (join_windows (step := 12) (j := 49) w1441_0012_piece98 w1441_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1441_0012_piece100 w1441_0012_piece101) (join_windows (step := 12) (j := 51) w1441_0012_piece102 w1441_0012_piece103)))

private theorem w1441_0013_piece104 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 104=true := by decide +kernel
private theorem w1441_0013_piece105 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 105=true := by decide +kernel
private theorem w1441_0013_piece106 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 106=true := by decide +kernel
private theorem w1441_0013_piece107 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 107=true := by decide +kernel
private theorem w1441_0013_piece108 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 108=true := by decide +kernel
private theorem w1441_0013_piece109 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 109=true := by decide +kernel
private theorem w1441_0013_piece110 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 110=true := by decide +kernel
private theorem w1441_0013_piece111 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 12 111=true := by decide +kernel
private theorem w1441_0013 : Machine.window 12 0 Numbers.base1441 PriceData.ledger1441 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1441_0013_piece104 w1441_0013_piece105) (join_windows (step := 12) (j := 53) w1441_0013_piece106 w1441_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1441_0013_piece108 w1441_0013_piece109) (join_windows (step := 12) (j := 55) w1441_0013_piece110 w1441_0013_piece111)))

theorem batch1441_0000 : Machine.batch 12 0 Numbers.base1441 PriceData.ledger1441 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1441_0000) w1441_0001) w1441_0002) w1441_0003) w1441_0004) w1441_0005) w1441_0006) w1441_0007) w1441_0008) w1441_0009) w1441_0010) w1441_0011) w1441_0012) w1441_0013)

end Levine.BookPair.IntegerChecks
