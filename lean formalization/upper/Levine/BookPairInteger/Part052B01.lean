import Levine.BookPairNumbers.Part052
import Levine.BookPairPriceData.Part052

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

private theorem w1563_0000_piece0 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 0=true := by decide +kernel
private theorem w1563_0000_piece1 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 1=true := by decide +kernel
private theorem w1563_0000_piece2 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 2=true := by decide +kernel
private theorem w1563_0000_piece3 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 3=true := by decide +kernel
private theorem w1563_0000 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1563_0000_piece0 w1563_0000_piece1) (join_windows (step := 24) (j := 1) w1563_0000_piece2 w1563_0000_piece3))

private theorem w1563_0001_piece4 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 4=true := by decide +kernel
private theorem w1563_0001_piece5 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 5=true := by decide +kernel
private theorem w1563_0001_piece6 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 6=true := by decide +kernel
private theorem w1563_0001_piece7 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 7=true := by decide +kernel
private theorem w1563_0001 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1563_0001_piece4 w1563_0001_piece5) (join_windows (step := 24) (j := 3) w1563_0001_piece6 w1563_0001_piece7))

private theorem w1563_0002_piece8 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 8=true := by decide +kernel
private theorem w1563_0002_piece9 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 9=true := by decide +kernel
private theorem w1563_0002_piece10 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 10=true := by decide +kernel
private theorem w1563_0002_piece11 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 11=true := by decide +kernel
private theorem w1563_0002 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1563_0002_piece8 w1563_0002_piece9) (join_windows (step := 24) (j := 5) w1563_0002_piece10 w1563_0002_piece11))

private theorem w1563_0003_piece12 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 12=true := by decide +kernel
private theorem w1563_0003_piece13 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 13=true := by decide +kernel
private theorem w1563_0003_piece14 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 14=true := by decide +kernel
private theorem w1563_0003_piece15 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 15=true := by decide +kernel
private theorem w1563_0003 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1563_0003_piece12 w1563_0003_piece13) (join_windows (step := 24) (j := 7) w1563_0003_piece14 w1563_0003_piece15))

private theorem w1563_0004_piece16 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 16=true := by decide +kernel
private theorem w1563_0004_piece17 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 17=true := by decide +kernel
private theorem w1563_0004_piece18 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 18=true := by decide +kernel
private theorem w1563_0004_piece19 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 19=true := by decide +kernel
private theorem w1563_0004 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1563_0004_piece16 w1563_0004_piece17) (join_windows (step := 24) (j := 9) w1563_0004_piece18 w1563_0004_piece19))

private theorem w1563_0005_piece20 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 20=true := by decide +kernel
private theorem w1563_0005_piece21 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 21=true := by decide +kernel
private theorem w1563_0005_piece22 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 22=true := by decide +kernel
private theorem w1563_0005_piece23 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 23=true := by decide +kernel
private theorem w1563_0005 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1563_0005_piece20 w1563_0005_piece21) (join_windows (step := 24) (j := 11) w1563_0005_piece22 w1563_0005_piece23))

private theorem w1563_0006_piece24 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 24=true := by decide +kernel
private theorem w1563_0006_piece25 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 25=true := by decide +kernel
private theorem w1563_0006_piece26 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 26=true := by decide +kernel
private theorem w1563_0006_piece27 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 27=true := by decide +kernel
private theorem w1563_0006 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1563_0006_piece24 w1563_0006_piece25) (join_windows (step := 24) (j := 13) w1563_0006_piece26 w1563_0006_piece27))

private theorem w1563_0007_piece28 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 28=true := by decide +kernel
private theorem w1563_0007_piece29 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 29=true := by decide +kernel
private theorem w1563_0007_piece30 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 30=true := by decide +kernel
private theorem w1563_0007_piece31 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 31=true := by decide +kernel
private theorem w1563_0007 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1563_0007_piece28 w1563_0007_piece29) (join_windows (step := 24) (j := 15) w1563_0007_piece30 w1563_0007_piece31))

private theorem w1563_0008_piece32 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 32=true := by decide +kernel
private theorem w1563_0008_piece33 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 33=true := by decide +kernel
private theorem w1563_0008_piece34 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 34=true := by decide +kernel
private theorem w1563_0008_piece35 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 35=true := by decide +kernel
private theorem w1563_0008 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1563_0008_piece32 w1563_0008_piece33) (join_windows (step := 24) (j := 17) w1563_0008_piece34 w1563_0008_piece35))

private theorem w1563_0009_piece36 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 36=true := by decide +kernel
private theorem w1563_0009_piece37 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 37=true := by decide +kernel
private theorem w1563_0009_piece38 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 38=true := by decide +kernel
private theorem w1563_0009_piece39 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 39=true := by decide +kernel
private theorem w1563_0009 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1563_0009_piece36 w1563_0009_piece37) (join_windows (step := 24) (j := 19) w1563_0009_piece38 w1563_0009_piece39))

private theorem w1563_0010_piece40 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 40=true := by decide +kernel
private theorem w1563_0010_piece41 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 41=true := by decide +kernel
private theorem w1563_0010_piece42 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 42=true := by decide +kernel
private theorem w1563_0010_piece43 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 43=true := by decide +kernel
private theorem w1563_0010 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1563_0010_piece40 w1563_0010_piece41) (join_windows (step := 24) (j := 21) w1563_0010_piece42 w1563_0010_piece43))

private theorem w1563_0011_piece44 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 44=true := by decide +kernel
private theorem w1563_0011_piece45 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 45=true := by decide +kernel
private theorem w1563_0011_piece46 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 46=true := by decide +kernel
private theorem w1563_0011_piece47 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 24 47=true := by decide +kernel
private theorem w1563_0011 : Machine.window 11 0 Numbers.base1563 PriceData.ledger1563 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1563_0011_piece44 w1563_0011_piece45) (join_windows (step := 24) (j := 23) w1563_0011_piece46 w1563_0011_piece47))

theorem batch1563_0000 : Machine.batch 11 0 Numbers.base1563 PriceData.ledger1563 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1563_0000) w1563_0001) w1563_0002) w1563_0003) w1563_0004) w1563_0005) w1563_0006) w1563_0007) w1563_0008) w1563_0009) w1563_0010) w1563_0011)

private theorem w1567_0000_piece0 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 0=true := by decide +kernel
private theorem w1567_0000_piece1 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 1=true := by decide +kernel
private theorem w1567_0000_piece2 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 2=true := by decide +kernel
private theorem w1567_0000_piece3 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 3=true := by decide +kernel
private theorem w1567_0000 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1567_0000_piece0 w1567_0000_piece1) (join_windows (step := 24) (j := 1) w1567_0000_piece2 w1567_0000_piece3))

private theorem w1567_0001_piece4 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 4=true := by decide +kernel
private theorem w1567_0001_piece5 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 5=true := by decide +kernel
private theorem w1567_0001_piece6 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 6=true := by decide +kernel
private theorem w1567_0001_piece7 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 7=true := by decide +kernel
private theorem w1567_0001 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1567_0001_piece4 w1567_0001_piece5) (join_windows (step := 24) (j := 3) w1567_0001_piece6 w1567_0001_piece7))

private theorem w1567_0002_piece8 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 8=true := by decide +kernel
private theorem w1567_0002_piece9 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 9=true := by decide +kernel
private theorem w1567_0002_piece10 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 10=true := by decide +kernel
private theorem w1567_0002_piece11 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 11=true := by decide +kernel
private theorem w1567_0002 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1567_0002_piece8 w1567_0002_piece9) (join_windows (step := 24) (j := 5) w1567_0002_piece10 w1567_0002_piece11))

private theorem w1567_0003_piece12 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 12=true := by decide +kernel
private theorem w1567_0003_piece13 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 13=true := by decide +kernel
private theorem w1567_0003_piece14 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 14=true := by decide +kernel
private theorem w1567_0003_piece15 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 15=true := by decide +kernel
private theorem w1567_0003 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1567_0003_piece12 w1567_0003_piece13) (join_windows (step := 24) (j := 7) w1567_0003_piece14 w1567_0003_piece15))

private theorem w1567_0004_piece16 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 16=true := by decide +kernel
private theorem w1567_0004_piece17 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 17=true := by decide +kernel
private theorem w1567_0004_piece18 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 18=true := by decide +kernel
private theorem w1567_0004_piece19 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 19=true := by decide +kernel
private theorem w1567_0004 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1567_0004_piece16 w1567_0004_piece17) (join_windows (step := 24) (j := 9) w1567_0004_piece18 w1567_0004_piece19))

private theorem w1567_0005_piece20 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 20=true := by decide +kernel
private theorem w1567_0005_piece21 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 21=true := by decide +kernel
private theorem w1567_0005_piece22 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 22=true := by decide +kernel
private theorem w1567_0005_piece23 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 23=true := by decide +kernel
private theorem w1567_0005 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1567_0005_piece20 w1567_0005_piece21) (join_windows (step := 24) (j := 11) w1567_0005_piece22 w1567_0005_piece23))

private theorem w1567_0006_piece24 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 24=true := by decide +kernel
private theorem w1567_0006_piece25 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 25=true := by decide +kernel
private theorem w1567_0006_piece26 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 26=true := by decide +kernel
private theorem w1567_0006_piece27 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 27=true := by decide +kernel
private theorem w1567_0006 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1567_0006_piece24 w1567_0006_piece25) (join_windows (step := 24) (j := 13) w1567_0006_piece26 w1567_0006_piece27))

private theorem w1567_0007_piece28 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 28=true := by decide +kernel
private theorem w1567_0007_piece29 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 29=true := by decide +kernel
private theorem w1567_0007_piece30 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 30=true := by decide +kernel
private theorem w1567_0007_piece31 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 31=true := by decide +kernel
private theorem w1567_0007 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1567_0007_piece28 w1567_0007_piece29) (join_windows (step := 24) (j := 15) w1567_0007_piece30 w1567_0007_piece31))

private theorem w1567_0008_piece32 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 32=true := by decide +kernel
private theorem w1567_0008_piece33 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 33=true := by decide +kernel
private theorem w1567_0008_piece34 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 34=true := by decide +kernel
private theorem w1567_0008_piece35 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 35=true := by decide +kernel
private theorem w1567_0008 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1567_0008_piece32 w1567_0008_piece33) (join_windows (step := 24) (j := 17) w1567_0008_piece34 w1567_0008_piece35))

private theorem w1567_0009_piece36 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 36=true := by decide +kernel
private theorem w1567_0009_piece37 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 37=true := by decide +kernel
private theorem w1567_0009_piece38 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 38=true := by decide +kernel
private theorem w1567_0009_piece39 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 39=true := by decide +kernel
private theorem w1567_0009 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1567_0009_piece36 w1567_0009_piece37) (join_windows (step := 24) (j := 19) w1567_0009_piece38 w1567_0009_piece39))

private theorem w1567_0010_piece40 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 40=true := by decide +kernel
private theorem w1567_0010_piece41 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 41=true := by decide +kernel
private theorem w1567_0010_piece42 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 42=true := by decide +kernel
private theorem w1567_0010_piece43 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 43=true := by decide +kernel
private theorem w1567_0010 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1567_0010_piece40 w1567_0010_piece41) (join_windows (step := 24) (j := 21) w1567_0010_piece42 w1567_0010_piece43))

private theorem w1567_0011_piece44 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 44=true := by decide +kernel
private theorem w1567_0011_piece45 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 45=true := by decide +kernel
private theorem w1567_0011_piece46 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 46=true := by decide +kernel
private theorem w1567_0011_piece47 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 24 47=true := by decide +kernel
private theorem w1567_0011 : Machine.window 11 0 Numbers.base1567 PriceData.ledger1567 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1567_0011_piece44 w1567_0011_piece45) (join_windows (step := 24) (j := 23) w1567_0011_piece46 w1567_0011_piece47))

theorem batch1567_0000 : Machine.batch 11 0 Numbers.base1567 PriceData.ledger1567 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1567_0000) w1567_0001) w1567_0002) w1567_0003) w1567_0004) w1567_0005) w1567_0006) w1567_0007) w1567_0008) w1567_0009) w1567_0010) w1567_0011)

private theorem w1585_0000_piece0 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 0=true := by decide +kernel
private theorem w1585_0000_piece1 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 1=true := by decide +kernel
private theorem w1585_0000_piece2 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 2=true := by decide +kernel
private theorem w1585_0000_piece3 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 3=true := by decide +kernel
private theorem w1585_0000 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1585_0000_piece0 w1585_0000_piece1) (join_windows (step := 24) (j := 1) w1585_0000_piece2 w1585_0000_piece3))

private theorem w1585_0001_piece4 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 4=true := by decide +kernel
private theorem w1585_0001_piece5 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 5=true := by decide +kernel
private theorem w1585_0001_piece6 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 6=true := by decide +kernel
private theorem w1585_0001_piece7 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 7=true := by decide +kernel
private theorem w1585_0001 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1585_0001_piece4 w1585_0001_piece5) (join_windows (step := 24) (j := 3) w1585_0001_piece6 w1585_0001_piece7))

private theorem w1585_0002_piece8 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 8=true := by decide +kernel
private theorem w1585_0002_piece9 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 9=true := by decide +kernel
private theorem w1585_0002_piece10 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 10=true := by decide +kernel
private theorem w1585_0002_piece11 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 11=true := by decide +kernel
private theorem w1585_0002 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1585_0002_piece8 w1585_0002_piece9) (join_windows (step := 24) (j := 5) w1585_0002_piece10 w1585_0002_piece11))

private theorem w1585_0003_piece12 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 12=true := by decide +kernel
private theorem w1585_0003_piece13 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 13=true := by decide +kernel
private theorem w1585_0003_piece14 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 14=true := by decide +kernel
private theorem w1585_0003_piece15 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 15=true := by decide +kernel
private theorem w1585_0003 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1585_0003_piece12 w1585_0003_piece13) (join_windows (step := 24) (j := 7) w1585_0003_piece14 w1585_0003_piece15))

private theorem w1585_0004_piece16 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 16=true := by decide +kernel
private theorem w1585_0004_piece17 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 17=true := by decide +kernel
private theorem w1585_0004_piece18 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 18=true := by decide +kernel
private theorem w1585_0004_piece19 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 19=true := by decide +kernel
private theorem w1585_0004 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1585_0004_piece16 w1585_0004_piece17) (join_windows (step := 24) (j := 9) w1585_0004_piece18 w1585_0004_piece19))

private theorem w1585_0005_piece20 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 20=true := by decide +kernel
private theorem w1585_0005_piece21 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 21=true := by decide +kernel
private theorem w1585_0005_piece22 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 22=true := by decide +kernel
private theorem w1585_0005_piece23 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 23=true := by decide +kernel
private theorem w1585_0005 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1585_0005_piece20 w1585_0005_piece21) (join_windows (step := 24) (j := 11) w1585_0005_piece22 w1585_0005_piece23))

private theorem w1585_0006_piece24 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 24=true := by decide +kernel
private theorem w1585_0006_piece25 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 25=true := by decide +kernel
private theorem w1585_0006_piece26 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 26=true := by decide +kernel
private theorem w1585_0006_piece27 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 27=true := by decide +kernel
private theorem w1585_0006 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1585_0006_piece24 w1585_0006_piece25) (join_windows (step := 24) (j := 13) w1585_0006_piece26 w1585_0006_piece27))

private theorem w1585_0007_piece28 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 28=true := by decide +kernel
private theorem w1585_0007_piece29 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 29=true := by decide +kernel
private theorem w1585_0007_piece30 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 30=true := by decide +kernel
private theorem w1585_0007_piece31 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 31=true := by decide +kernel
private theorem w1585_0007 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1585_0007_piece28 w1585_0007_piece29) (join_windows (step := 24) (j := 15) w1585_0007_piece30 w1585_0007_piece31))

private theorem w1585_0008_piece32 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 32=true := by decide +kernel
private theorem w1585_0008_piece33 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 33=true := by decide +kernel
private theorem w1585_0008_piece34 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 34=true := by decide +kernel
private theorem w1585_0008_piece35 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 35=true := by decide +kernel
private theorem w1585_0008 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1585_0008_piece32 w1585_0008_piece33) (join_windows (step := 24) (j := 17) w1585_0008_piece34 w1585_0008_piece35))

private theorem w1585_0009_piece36 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 36=true := by decide +kernel
private theorem w1585_0009_piece37 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 37=true := by decide +kernel
private theorem w1585_0009_piece38 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 38=true := by decide +kernel
private theorem w1585_0009_piece39 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 39=true := by decide +kernel
private theorem w1585_0009 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1585_0009_piece36 w1585_0009_piece37) (join_windows (step := 24) (j := 19) w1585_0009_piece38 w1585_0009_piece39))

private theorem w1585_0010_piece40 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 40=true := by decide +kernel
private theorem w1585_0010_piece41 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 41=true := by decide +kernel
private theorem w1585_0010_piece42 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 42=true := by decide +kernel
private theorem w1585_0010_piece43 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 43=true := by decide +kernel
private theorem w1585_0010 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1585_0010_piece40 w1585_0010_piece41) (join_windows (step := 24) (j := 21) w1585_0010_piece42 w1585_0010_piece43))

private theorem w1585_0011_piece44 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 44=true := by decide +kernel
private theorem w1585_0011_piece45 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 45=true := by decide +kernel
private theorem w1585_0011_piece46 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 46=true := by decide +kernel
private theorem w1585_0011_piece47 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 24 47=true := by decide +kernel
private theorem w1585_0011 : Machine.window 11 0 Numbers.base1585 PriceData.ledger1585 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1585_0011_piece44 w1585_0011_piece45) (join_windows (step := 24) (j := 23) w1585_0011_piece46 w1585_0011_piece47))

theorem batch1585_0000 : Machine.batch 11 0 Numbers.base1585 PriceData.ledger1585 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1585_0000) w1585_0001) w1585_0002) w1585_0003) w1585_0004) w1585_0005) w1585_0006) w1585_0007) w1585_0008) w1585_0009) w1585_0010) w1585_0011)

private theorem w1592_0000_piece0 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 0=true := by decide +kernel
private theorem w1592_0000_piece1 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 1=true := by decide +kernel
private theorem w1592_0000_piece2 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 2=true := by decide +kernel
private theorem w1592_0000_piece3 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 3=true := by decide +kernel
private theorem w1592_0000 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1592_0000_piece0 w1592_0000_piece1) (join_windows (step := 24) (j := 1) w1592_0000_piece2 w1592_0000_piece3))

private theorem w1592_0001_piece4 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 4=true := by decide +kernel
private theorem w1592_0001_piece5 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 5=true := by decide +kernel
private theorem w1592_0001_piece6 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 6=true := by decide +kernel
private theorem w1592_0001_piece7 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 7=true := by decide +kernel
private theorem w1592_0001 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1592_0001_piece4 w1592_0001_piece5) (join_windows (step := 24) (j := 3) w1592_0001_piece6 w1592_0001_piece7))

private theorem w1592_0002_piece8 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 8=true := by decide +kernel
private theorem w1592_0002_piece9 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 9=true := by decide +kernel
private theorem w1592_0002_piece10 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 10=true := by decide +kernel
private theorem w1592_0002_piece11 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 11=true := by decide +kernel
private theorem w1592_0002 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1592_0002_piece8 w1592_0002_piece9) (join_windows (step := 24) (j := 5) w1592_0002_piece10 w1592_0002_piece11))

private theorem w1592_0003_piece12 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 12=true := by decide +kernel
private theorem w1592_0003_piece13 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 13=true := by decide +kernel
private theorem w1592_0003_piece14 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 14=true := by decide +kernel
private theorem w1592_0003_piece15 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 15=true := by decide +kernel
private theorem w1592_0003 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1592_0003_piece12 w1592_0003_piece13) (join_windows (step := 24) (j := 7) w1592_0003_piece14 w1592_0003_piece15))

private theorem w1592_0004_piece16 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 16=true := by decide +kernel
private theorem w1592_0004_piece17 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 17=true := by decide +kernel
private theorem w1592_0004_piece18 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 18=true := by decide +kernel
private theorem w1592_0004_piece19 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 19=true := by decide +kernel
private theorem w1592_0004 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1592_0004_piece16 w1592_0004_piece17) (join_windows (step := 24) (j := 9) w1592_0004_piece18 w1592_0004_piece19))

private theorem w1592_0005_piece20 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 20=true := by decide +kernel
private theorem w1592_0005_piece21 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 21=true := by decide +kernel
private theorem w1592_0005_piece22 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 22=true := by decide +kernel
private theorem w1592_0005_piece23 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 23=true := by decide +kernel
private theorem w1592_0005 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1592_0005_piece20 w1592_0005_piece21) (join_windows (step := 24) (j := 11) w1592_0005_piece22 w1592_0005_piece23))

private theorem w1592_0006_piece24 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 24=true := by decide +kernel
private theorem w1592_0006_piece25 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 25=true := by decide +kernel
private theorem w1592_0006_piece26 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 26=true := by decide +kernel
private theorem w1592_0006_piece27 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 27=true := by decide +kernel
private theorem w1592_0006 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1592_0006_piece24 w1592_0006_piece25) (join_windows (step := 24) (j := 13) w1592_0006_piece26 w1592_0006_piece27))

private theorem w1592_0007_piece28 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 28=true := by decide +kernel
private theorem w1592_0007_piece29 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 29=true := by decide +kernel
private theorem w1592_0007_piece30 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 30=true := by decide +kernel
private theorem w1592_0007_piece31 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 31=true := by decide +kernel
private theorem w1592_0007 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1592_0007_piece28 w1592_0007_piece29) (join_windows (step := 24) (j := 15) w1592_0007_piece30 w1592_0007_piece31))

private theorem w1592_0008_piece32 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 32=true := by decide +kernel
private theorem w1592_0008_piece33 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 33=true := by decide +kernel
private theorem w1592_0008_piece34 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 34=true := by decide +kernel
private theorem w1592_0008_piece35 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 35=true := by decide +kernel
private theorem w1592_0008 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1592_0008_piece32 w1592_0008_piece33) (join_windows (step := 24) (j := 17) w1592_0008_piece34 w1592_0008_piece35))

private theorem w1592_0009_piece36 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 36=true := by decide +kernel
private theorem w1592_0009_piece37 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 37=true := by decide +kernel
private theorem w1592_0009_piece38 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 38=true := by decide +kernel
private theorem w1592_0009_piece39 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 39=true := by decide +kernel
private theorem w1592_0009 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1592_0009_piece36 w1592_0009_piece37) (join_windows (step := 24) (j := 19) w1592_0009_piece38 w1592_0009_piece39))

private theorem w1592_0010_piece40 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 40=true := by decide +kernel
private theorem w1592_0010_piece41 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 41=true := by decide +kernel
private theorem w1592_0010_piece42 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 42=true := by decide +kernel
private theorem w1592_0010_piece43 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 43=true := by decide +kernel
private theorem w1592_0010 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1592_0010_piece40 w1592_0010_piece41) (join_windows (step := 24) (j := 21) w1592_0010_piece42 w1592_0010_piece43))

private theorem w1592_0011_piece44 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 44=true := by decide +kernel
private theorem w1592_0011_piece45 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 45=true := by decide +kernel
private theorem w1592_0011_piece46 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 46=true := by decide +kernel
private theorem w1592_0011_piece47 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 24 47=true := by decide +kernel
private theorem w1592_0011 : Machine.window 11 0 Numbers.base1592 PriceData.ledger1592 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1592_0011_piece44 w1592_0011_piece45) (join_windows (step := 24) (j := 23) w1592_0011_piece46 w1592_0011_piece47))

theorem batch1592_0000 : Machine.batch 11 0 Numbers.base1592 PriceData.ledger1592 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1592_0000) w1592_0001) w1592_0002) w1592_0003) w1592_0004) w1592_0005) w1592_0006) w1592_0007) w1592_0008) w1592_0009) w1592_0010) w1592_0011)

private theorem w1601_0000_piece0 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 0=true := by decide +kernel
private theorem w1601_0000_piece1 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 1=true := by decide +kernel
private theorem w1601_0000_piece2 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 2=true := by decide +kernel
private theorem w1601_0000_piece3 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 3=true := by decide +kernel
private theorem w1601_0000 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1601_0000_piece0 w1601_0000_piece1) (join_windows (step := 24) (j := 1) w1601_0000_piece2 w1601_0000_piece3))

private theorem w1601_0001_piece4 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 4=true := by decide +kernel
private theorem w1601_0001_piece5 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 5=true := by decide +kernel
private theorem w1601_0001_piece6 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 6=true := by decide +kernel
private theorem w1601_0001_piece7 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 7=true := by decide +kernel
private theorem w1601_0001 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1601_0001_piece4 w1601_0001_piece5) (join_windows (step := 24) (j := 3) w1601_0001_piece6 w1601_0001_piece7))

private theorem w1601_0002_piece8 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 8=true := by decide +kernel
private theorem w1601_0002_piece9 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 9=true := by decide +kernel
private theorem w1601_0002_piece10 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 10=true := by decide +kernel
private theorem w1601_0002_piece11 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 11=true := by decide +kernel
private theorem w1601_0002 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1601_0002_piece8 w1601_0002_piece9) (join_windows (step := 24) (j := 5) w1601_0002_piece10 w1601_0002_piece11))

private theorem w1601_0003_piece12 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 12=true := by decide +kernel
private theorem w1601_0003_piece13 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 13=true := by decide +kernel
private theorem w1601_0003_piece14 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 14=true := by decide +kernel
private theorem w1601_0003_piece15 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 15=true := by decide +kernel
private theorem w1601_0003 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1601_0003_piece12 w1601_0003_piece13) (join_windows (step := 24) (j := 7) w1601_0003_piece14 w1601_0003_piece15))

private theorem w1601_0004_piece16 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 16=true := by decide +kernel
private theorem w1601_0004_piece17 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 17=true := by decide +kernel
private theorem w1601_0004_piece18 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 18=true := by decide +kernel
private theorem w1601_0004_piece19 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 19=true := by decide +kernel
private theorem w1601_0004 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1601_0004_piece16 w1601_0004_piece17) (join_windows (step := 24) (j := 9) w1601_0004_piece18 w1601_0004_piece19))

private theorem w1601_0005_piece20 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 20=true := by decide +kernel
private theorem w1601_0005_piece21 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 21=true := by decide +kernel
private theorem w1601_0005_piece22 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 22=true := by decide +kernel
private theorem w1601_0005_piece23 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 23=true := by decide +kernel
private theorem w1601_0005 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1601_0005_piece20 w1601_0005_piece21) (join_windows (step := 24) (j := 11) w1601_0005_piece22 w1601_0005_piece23))

private theorem w1601_0006_piece24 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 24=true := by decide +kernel
private theorem w1601_0006_piece25 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 25=true := by decide +kernel
private theorem w1601_0006_piece26 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 26=true := by decide +kernel
private theorem w1601_0006_piece27 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 27=true := by decide +kernel
private theorem w1601_0006 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1601_0006_piece24 w1601_0006_piece25) (join_windows (step := 24) (j := 13) w1601_0006_piece26 w1601_0006_piece27))

private theorem w1601_0007_piece28 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 28=true := by decide +kernel
private theorem w1601_0007_piece29 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 29=true := by decide +kernel
private theorem w1601_0007_piece30 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 30=true := by decide +kernel
private theorem w1601_0007_piece31 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 31=true := by decide +kernel
private theorem w1601_0007 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1601_0007_piece28 w1601_0007_piece29) (join_windows (step := 24) (j := 15) w1601_0007_piece30 w1601_0007_piece31))

private theorem w1601_0008_piece32 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 32=true := by decide +kernel
private theorem w1601_0008_piece33 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 33=true := by decide +kernel
private theorem w1601_0008_piece34 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 34=true := by decide +kernel
private theorem w1601_0008_piece35 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 35=true := by decide +kernel
private theorem w1601_0008 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1601_0008_piece32 w1601_0008_piece33) (join_windows (step := 24) (j := 17) w1601_0008_piece34 w1601_0008_piece35))

private theorem w1601_0009_piece36 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 36=true := by decide +kernel
private theorem w1601_0009_piece37 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 37=true := by decide +kernel
private theorem w1601_0009_piece38 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 38=true := by decide +kernel
private theorem w1601_0009_piece39 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 39=true := by decide +kernel
private theorem w1601_0009 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1601_0009_piece36 w1601_0009_piece37) (join_windows (step := 24) (j := 19) w1601_0009_piece38 w1601_0009_piece39))

private theorem w1601_0010_piece40 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 40=true := by decide +kernel
private theorem w1601_0010_piece41 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 41=true := by decide +kernel
private theorem w1601_0010_piece42 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 42=true := by decide +kernel
private theorem w1601_0010_piece43 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 43=true := by decide +kernel
private theorem w1601_0010 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1601_0010_piece40 w1601_0010_piece41) (join_windows (step := 24) (j := 21) w1601_0010_piece42 w1601_0010_piece43))

private theorem w1601_0011_piece44 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 44=true := by decide +kernel
private theorem w1601_0011_piece45 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 45=true := by decide +kernel
private theorem w1601_0011_piece46 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 46=true := by decide +kernel
private theorem w1601_0011_piece47 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 24 47=true := by decide +kernel
private theorem w1601_0011 : Machine.window 11 0 Numbers.base1601 PriceData.ledger1601 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1601_0011_piece44 w1601_0011_piece45) (join_windows (step := 24) (j := 23) w1601_0011_piece46 w1601_0011_piece47))

theorem batch1601_0000 : Machine.batch 11 0 Numbers.base1601 PriceData.ledger1601 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1601_0000) w1601_0001) w1601_0002) w1601_0003) w1601_0004) w1601_0005) w1601_0006) w1601_0007) w1601_0008) w1601_0009) w1601_0010) w1601_0011)

private theorem w1519_0000_piece0 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 0=true := by decide +kernel
private theorem w1519_0000_piece1 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 1=true := by decide +kernel
private theorem w1519_0000_piece2 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 2=true := by decide +kernel
private theorem w1519_0000_piece3 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 3=true := by decide +kernel
private theorem w1519_0000 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1519_0000_piece0 w1519_0000_piece1) (join_windows (step := 24) (j := 1) w1519_0000_piece2 w1519_0000_piece3))

private theorem w1519_0001_piece4 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 4=true := by decide +kernel
private theorem w1519_0001_piece5 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 5=true := by decide +kernel
private theorem w1519_0001_piece6 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 6=true := by decide +kernel
private theorem w1519_0001_piece7 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 7=true := by decide +kernel
private theorem w1519_0001 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1519_0001_piece4 w1519_0001_piece5) (join_windows (step := 24) (j := 3) w1519_0001_piece6 w1519_0001_piece7))

private theorem w1519_0002_piece8 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 8=true := by decide +kernel
private theorem w1519_0002_piece9 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 9=true := by decide +kernel
private theorem w1519_0002_piece10 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 10=true := by decide +kernel
private theorem w1519_0002_piece11 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 11=true := by decide +kernel
private theorem w1519_0002 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1519_0002_piece8 w1519_0002_piece9) (join_windows (step := 24) (j := 5) w1519_0002_piece10 w1519_0002_piece11))

private theorem w1519_0003_piece12 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 12=true := by decide +kernel
private theorem w1519_0003_piece13 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 13=true := by decide +kernel
private theorem w1519_0003_piece14 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 14=true := by decide +kernel
private theorem w1519_0003_piece15 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 15=true := by decide +kernel
private theorem w1519_0003 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1519_0003_piece12 w1519_0003_piece13) (join_windows (step := 24) (j := 7) w1519_0003_piece14 w1519_0003_piece15))

private theorem w1519_0004_piece16 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 16=true := by decide +kernel
private theorem w1519_0004_piece17 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 17=true := by decide +kernel
private theorem w1519_0004_piece18 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 18=true := by decide +kernel
private theorem w1519_0004_piece19 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 19=true := by decide +kernel
private theorem w1519_0004 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1519_0004_piece16 w1519_0004_piece17) (join_windows (step := 24) (j := 9) w1519_0004_piece18 w1519_0004_piece19))

private theorem w1519_0005_piece20 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 20=true := by decide +kernel
private theorem w1519_0005_piece21 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 21=true := by decide +kernel
private theorem w1519_0005_piece22 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 22=true := by decide +kernel
private theorem w1519_0005_piece23 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 23=true := by decide +kernel
private theorem w1519_0005 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1519_0005_piece20 w1519_0005_piece21) (join_windows (step := 24) (j := 11) w1519_0005_piece22 w1519_0005_piece23))

private theorem w1519_0006_piece24 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 24=true := by decide +kernel
private theorem w1519_0006_piece25 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 25=true := by decide +kernel
private theorem w1519_0006_piece26 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 26=true := by decide +kernel
private theorem w1519_0006_piece27 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 27=true := by decide +kernel
private theorem w1519_0006 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1519_0006_piece24 w1519_0006_piece25) (join_windows (step := 24) (j := 13) w1519_0006_piece26 w1519_0006_piece27))

private theorem w1519_0007_piece28 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 28=true := by decide +kernel
private theorem w1519_0007_piece29 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 29=true := by decide +kernel
private theorem w1519_0007_piece30 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 30=true := by decide +kernel
private theorem w1519_0007_piece31 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 31=true := by decide +kernel
private theorem w1519_0007 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1519_0007_piece28 w1519_0007_piece29) (join_windows (step := 24) (j := 15) w1519_0007_piece30 w1519_0007_piece31))

private theorem w1519_0008_piece32 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 32=true := by decide +kernel
private theorem w1519_0008_piece33 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 33=true := by decide +kernel
private theorem w1519_0008_piece34 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 34=true := by decide +kernel
private theorem w1519_0008_piece35 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 35=true := by decide +kernel
private theorem w1519_0008 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1519_0008_piece32 w1519_0008_piece33) (join_windows (step := 24) (j := 17) w1519_0008_piece34 w1519_0008_piece35))

private theorem w1519_0009_piece36 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 36=true := by decide +kernel
private theorem w1519_0009_piece37 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 37=true := by decide +kernel
private theorem w1519_0009_piece38 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 38=true := by decide +kernel
private theorem w1519_0009_piece39 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 39=true := by decide +kernel
private theorem w1519_0009 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1519_0009_piece36 w1519_0009_piece37) (join_windows (step := 24) (j := 19) w1519_0009_piece38 w1519_0009_piece39))

private theorem w1519_0010_piece40 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 40=true := by decide +kernel
private theorem w1519_0010_piece41 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 41=true := by decide +kernel
private theorem w1519_0010_piece42 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 42=true := by decide +kernel
private theorem w1519_0010_piece43 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 43=true := by decide +kernel
private theorem w1519_0010 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1519_0010_piece40 w1519_0010_piece41) (join_windows (step := 24) (j := 21) w1519_0010_piece42 w1519_0010_piece43))

private theorem w1519_0011_piece44 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 44=true := by decide +kernel
private theorem w1519_0011_piece45 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 45=true := by decide +kernel
private theorem w1519_0011_piece46 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 46=true := by decide +kernel
private theorem w1519_0011_piece47 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 24 47=true := by decide +kernel
private theorem w1519_0011 : Machine.window 11 0 Numbers.base1519 PriceData.ledger1519 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1519_0011_piece44 w1519_0011_piece45) (join_windows (step := 24) (j := 23) w1519_0011_piece46 w1519_0011_piece47))

theorem batch1519_0000 : Machine.batch 11 0 Numbers.base1519 PriceData.ledger1519 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1519_0000) w1519_0001) w1519_0002) w1519_0003) w1519_0004) w1519_0005) w1519_0006) w1519_0007) w1519_0008) w1519_0009) w1519_0010) w1519_0011)

end Levine.BookPair.IntegerChecks
