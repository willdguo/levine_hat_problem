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

private theorem w1546_0000_piece0 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 0=true := by decide +kernel
private theorem w1546_0000_piece1 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 1=true := by decide +kernel
private theorem w1546_0000_piece2 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 2=true := by decide +kernel
private theorem w1546_0000_piece3 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 3=true := by decide +kernel
private theorem w1546_0000 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1546_0000_piece0 w1546_0000_piece1) (join_windows (step := 24) (j := 1) w1546_0000_piece2 w1546_0000_piece3))

private theorem w1546_0001_piece4 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 4=true := by decide +kernel
private theorem w1546_0001_piece5 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 5=true := by decide +kernel
private theorem w1546_0001_piece6 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 6=true := by decide +kernel
private theorem w1546_0001_piece7 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 7=true := by decide +kernel
private theorem w1546_0001 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1546_0001_piece4 w1546_0001_piece5) (join_windows (step := 24) (j := 3) w1546_0001_piece6 w1546_0001_piece7))

private theorem w1546_0002_piece8 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 8=true := by decide +kernel
private theorem w1546_0002_piece9 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 9=true := by decide +kernel
private theorem w1546_0002_piece10 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 10=true := by decide +kernel
private theorem w1546_0002_piece11 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 11=true := by decide +kernel
private theorem w1546_0002 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1546_0002_piece8 w1546_0002_piece9) (join_windows (step := 24) (j := 5) w1546_0002_piece10 w1546_0002_piece11))

private theorem w1546_0003_piece12 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 12=true := by decide +kernel
private theorem w1546_0003_piece13 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 13=true := by decide +kernel
private theorem w1546_0003_piece14 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 14=true := by decide +kernel
private theorem w1546_0003_piece15 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 15=true := by decide +kernel
private theorem w1546_0003 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1546_0003_piece12 w1546_0003_piece13) (join_windows (step := 24) (j := 7) w1546_0003_piece14 w1546_0003_piece15))

private theorem w1546_0004_piece16 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 16=true := by decide +kernel
private theorem w1546_0004_piece17 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 17=true := by decide +kernel
private theorem w1546_0004_piece18 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 18=true := by decide +kernel
private theorem w1546_0004_piece19 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 19=true := by decide +kernel
private theorem w1546_0004 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1546_0004_piece16 w1546_0004_piece17) (join_windows (step := 24) (j := 9) w1546_0004_piece18 w1546_0004_piece19))

private theorem w1546_0005_piece20 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 20=true := by decide +kernel
private theorem w1546_0005_piece21 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 21=true := by decide +kernel
private theorem w1546_0005_piece22 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 22=true := by decide +kernel
private theorem w1546_0005_piece23 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 23=true := by decide +kernel
private theorem w1546_0005 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1546_0005_piece20 w1546_0005_piece21) (join_windows (step := 24) (j := 11) w1546_0005_piece22 w1546_0005_piece23))

private theorem w1546_0006_piece24 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 24=true := by decide +kernel
private theorem w1546_0006_piece25 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 25=true := by decide +kernel
private theorem w1546_0006_piece26 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 26=true := by decide +kernel
private theorem w1546_0006_piece27 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 27=true := by decide +kernel
private theorem w1546_0006 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1546_0006_piece24 w1546_0006_piece25) (join_windows (step := 24) (j := 13) w1546_0006_piece26 w1546_0006_piece27))

private theorem w1546_0007_piece28 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 28=true := by decide +kernel
private theorem w1546_0007_piece29 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 29=true := by decide +kernel
private theorem w1546_0007_piece30 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 30=true := by decide +kernel
private theorem w1546_0007_piece31 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 31=true := by decide +kernel
private theorem w1546_0007 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1546_0007_piece28 w1546_0007_piece29) (join_windows (step := 24) (j := 15) w1546_0007_piece30 w1546_0007_piece31))

private theorem w1546_0008_piece32 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 32=true := by decide +kernel
private theorem w1546_0008_piece33 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 33=true := by decide +kernel
private theorem w1546_0008_piece34 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 34=true := by decide +kernel
private theorem w1546_0008_piece35 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 35=true := by decide +kernel
private theorem w1546_0008 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1546_0008_piece32 w1546_0008_piece33) (join_windows (step := 24) (j := 17) w1546_0008_piece34 w1546_0008_piece35))

private theorem w1546_0009_piece36 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 36=true := by decide +kernel
private theorem w1546_0009_piece37 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 37=true := by decide +kernel
private theorem w1546_0009_piece38 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 38=true := by decide +kernel
private theorem w1546_0009_piece39 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 39=true := by decide +kernel
private theorem w1546_0009 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1546_0009_piece36 w1546_0009_piece37) (join_windows (step := 24) (j := 19) w1546_0009_piece38 w1546_0009_piece39))

private theorem w1546_0010_piece40 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 40=true := by decide +kernel
private theorem w1546_0010_piece41 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 41=true := by decide +kernel
private theorem w1546_0010_piece42 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 42=true := by decide +kernel
private theorem w1546_0010_piece43 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 43=true := by decide +kernel
private theorem w1546_0010 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1546_0010_piece40 w1546_0010_piece41) (join_windows (step := 24) (j := 21) w1546_0010_piece42 w1546_0010_piece43))

private theorem w1546_0011_piece44 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 44=true := by decide +kernel
private theorem w1546_0011_piece45 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 45=true := by decide +kernel
private theorem w1546_0011_piece46 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 46=true := by decide +kernel
private theorem w1546_0011_piece47 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 24 47=true := by decide +kernel
private theorem w1546_0011 : Machine.window 11 0 Numbers.base1546 PriceData.ledger1546 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1546_0011_piece44 w1546_0011_piece45) (join_windows (step := 24) (j := 23) w1546_0011_piece46 w1546_0011_piece47))

theorem batch1546_0000 : Machine.batch 11 0 Numbers.base1546 PriceData.ledger1546 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1546_0000) w1546_0001) w1546_0002) w1546_0003) w1546_0004) w1546_0005) w1546_0006) w1546_0007) w1546_0008) w1546_0009) w1546_0010) w1546_0011)

private theorem w1612_0000_piece0 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 0=true := by decide +kernel
private theorem w1612_0000_piece1 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 1=true := by decide +kernel
private theorem w1612_0000_piece2 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 2=true := by decide +kernel
private theorem w1612_0000_piece3 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 3=true := by decide +kernel
private theorem w1612_0000_piece4 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 4=true := by decide +kernel
private theorem w1612_0000_piece5 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 5=true := by decide +kernel
private theorem w1612_0000_piece6 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 6=true := by decide +kernel
private theorem w1612_0000_piece7 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 7=true := by decide +kernel
private theorem w1612_0000 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1612_0000_piece0 w1612_0000_piece1) (join_windows (step := 12) (j := 1) w1612_0000_piece2 w1612_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1612_0000_piece4 w1612_0000_piece5) (join_windows (step := 12) (j := 3) w1612_0000_piece6 w1612_0000_piece7)))

private theorem w1612_0001_piece8 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 8=true := by decide +kernel
private theorem w1612_0001_piece9 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 9=true := by decide +kernel
private theorem w1612_0001_piece10 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 10=true := by decide +kernel
private theorem w1612_0001_piece11 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 11=true := by decide +kernel
private theorem w1612_0001_piece12 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 12=true := by decide +kernel
private theorem w1612_0001_piece13 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 13=true := by decide +kernel
private theorem w1612_0001_piece14 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 14=true := by decide +kernel
private theorem w1612_0001_piece15 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 15=true := by decide +kernel
private theorem w1612_0001 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1612_0001_piece8 w1612_0001_piece9) (join_windows (step := 12) (j := 5) w1612_0001_piece10 w1612_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1612_0001_piece12 w1612_0001_piece13) (join_windows (step := 12) (j := 7) w1612_0001_piece14 w1612_0001_piece15)))

private theorem w1612_0002_piece16 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 16=true := by decide +kernel
private theorem w1612_0002_piece17 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 17=true := by decide +kernel
private theorem w1612_0002_piece18 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 18=true := by decide +kernel
private theorem w1612_0002_piece19 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 19=true := by decide +kernel
private theorem w1612_0002_piece20 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 20=true := by decide +kernel
private theorem w1612_0002_piece21 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 21=true := by decide +kernel
private theorem w1612_0002_piece22 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 22=true := by decide +kernel
private theorem w1612_0002_piece23 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 23=true := by decide +kernel
private theorem w1612_0002 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1612_0002_piece16 w1612_0002_piece17) (join_windows (step := 12) (j := 9) w1612_0002_piece18 w1612_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1612_0002_piece20 w1612_0002_piece21) (join_windows (step := 12) (j := 11) w1612_0002_piece22 w1612_0002_piece23)))

private theorem w1612_0003_piece24 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 24=true := by decide +kernel
private theorem w1612_0003_piece25 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 25=true := by decide +kernel
private theorem w1612_0003_piece26 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 26=true := by decide +kernel
private theorem w1612_0003_piece27 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 27=true := by decide +kernel
private theorem w1612_0003_piece28 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 28=true := by decide +kernel
private theorem w1612_0003_piece29 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 29=true := by decide +kernel
private theorem w1612_0003_piece30 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 30=true := by decide +kernel
private theorem w1612_0003_piece31 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 31=true := by decide +kernel
private theorem w1612_0003 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1612_0003_piece24 w1612_0003_piece25) (join_windows (step := 12) (j := 13) w1612_0003_piece26 w1612_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1612_0003_piece28 w1612_0003_piece29) (join_windows (step := 12) (j := 15) w1612_0003_piece30 w1612_0003_piece31)))

private theorem w1612_0004_piece32 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 32=true := by decide +kernel
private theorem w1612_0004_piece33 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 33=true := by decide +kernel
private theorem w1612_0004_piece34 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 34=true := by decide +kernel
private theorem w1612_0004_piece35 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 35=true := by decide +kernel
private theorem w1612_0004_piece36 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 36=true := by decide +kernel
private theorem w1612_0004_piece37 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 37=true := by decide +kernel
private theorem w1612_0004_piece38 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 38=true := by decide +kernel
private theorem w1612_0004_piece39 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 39=true := by decide +kernel
private theorem w1612_0004 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1612_0004_piece32 w1612_0004_piece33) (join_windows (step := 12) (j := 17) w1612_0004_piece34 w1612_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1612_0004_piece36 w1612_0004_piece37) (join_windows (step := 12) (j := 19) w1612_0004_piece38 w1612_0004_piece39)))

private theorem w1612_0005_piece40 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 40=true := by decide +kernel
private theorem w1612_0005_piece41 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 41=true := by decide +kernel
private theorem w1612_0005_piece42 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 42=true := by decide +kernel
private theorem w1612_0005_piece43 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 43=true := by decide +kernel
private theorem w1612_0005_piece44 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 44=true := by decide +kernel
private theorem w1612_0005_piece45 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 45=true := by decide +kernel
private theorem w1612_0005_piece46 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 46=true := by decide +kernel
private theorem w1612_0005_piece47 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 47=true := by decide +kernel
private theorem w1612_0005 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1612_0005_piece40 w1612_0005_piece41) (join_windows (step := 12) (j := 21) w1612_0005_piece42 w1612_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1612_0005_piece44 w1612_0005_piece45) (join_windows (step := 12) (j := 23) w1612_0005_piece46 w1612_0005_piece47)))

private theorem w1612_0006_piece48 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 48=true := by decide +kernel
private theorem w1612_0006_piece49 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 49=true := by decide +kernel
private theorem w1612_0006_piece50 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 50=true := by decide +kernel
private theorem w1612_0006_piece51 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 51=true := by decide +kernel
private theorem w1612_0006_piece52 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 52=true := by decide +kernel
private theorem w1612_0006_piece53 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 53=true := by decide +kernel
private theorem w1612_0006_piece54 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 54=true := by decide +kernel
private theorem w1612_0006_piece55 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 55=true := by decide +kernel
private theorem w1612_0006 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1612_0006_piece48 w1612_0006_piece49) (join_windows (step := 12) (j := 25) w1612_0006_piece50 w1612_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1612_0006_piece52 w1612_0006_piece53) (join_windows (step := 12) (j := 27) w1612_0006_piece54 w1612_0006_piece55)))

private theorem w1612_0007_piece56 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 56=true := by decide +kernel
private theorem w1612_0007_piece57 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 57=true := by decide +kernel
private theorem w1612_0007_piece58 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 58=true := by decide +kernel
private theorem w1612_0007_piece59 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 59=true := by decide +kernel
private theorem w1612_0007_piece60 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 60=true := by decide +kernel
private theorem w1612_0007_piece61 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 61=true := by decide +kernel
private theorem w1612_0007_piece62 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 62=true := by decide +kernel
private theorem w1612_0007_piece63 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 63=true := by decide +kernel
private theorem w1612_0007 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1612_0007_piece56 w1612_0007_piece57) (join_windows (step := 12) (j := 29) w1612_0007_piece58 w1612_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1612_0007_piece60 w1612_0007_piece61) (join_windows (step := 12) (j := 31) w1612_0007_piece62 w1612_0007_piece63)))

private theorem w1612_0008_piece64 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 64=true := by decide +kernel
private theorem w1612_0008_piece65 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 65=true := by decide +kernel
private theorem w1612_0008_piece66 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 66=true := by decide +kernel
private theorem w1612_0008_piece67 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 67=true := by decide +kernel
private theorem w1612_0008_piece68 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 68=true := by decide +kernel
private theorem w1612_0008_piece69 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 69=true := by decide +kernel
private theorem w1612_0008_piece70 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 70=true := by decide +kernel
private theorem w1612_0008_piece71 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 71=true := by decide +kernel
private theorem w1612_0008 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1612_0008_piece64 w1612_0008_piece65) (join_windows (step := 12) (j := 33) w1612_0008_piece66 w1612_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1612_0008_piece68 w1612_0008_piece69) (join_windows (step := 12) (j := 35) w1612_0008_piece70 w1612_0008_piece71)))

private theorem w1612_0009_piece72 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 72=true := by decide +kernel
private theorem w1612_0009_piece73 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 73=true := by decide +kernel
private theorem w1612_0009_piece74 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 74=true := by decide +kernel
private theorem w1612_0009_piece75 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 75=true := by decide +kernel
private theorem w1612_0009_piece76 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 76=true := by decide +kernel
private theorem w1612_0009_piece77 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 77=true := by decide +kernel
private theorem w1612_0009_piece78 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 78=true := by decide +kernel
private theorem w1612_0009_piece79 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 79=true := by decide +kernel
private theorem w1612_0009 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1612_0009_piece72 w1612_0009_piece73) (join_windows (step := 12) (j := 37) w1612_0009_piece74 w1612_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1612_0009_piece76 w1612_0009_piece77) (join_windows (step := 12) (j := 39) w1612_0009_piece78 w1612_0009_piece79)))

private theorem w1612_0010_piece80 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 80=true := by decide +kernel
private theorem w1612_0010_piece81 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 81=true := by decide +kernel
private theorem w1612_0010_piece82 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 82=true := by decide +kernel
private theorem w1612_0010_piece83 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 83=true := by decide +kernel
private theorem w1612_0010_piece84 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 84=true := by decide +kernel
private theorem w1612_0010_piece85 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 85=true := by decide +kernel
private theorem w1612_0010_piece86 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 86=true := by decide +kernel
private theorem w1612_0010_piece87 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 87=true := by decide +kernel
private theorem w1612_0010 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1612_0010_piece80 w1612_0010_piece81) (join_windows (step := 12) (j := 41) w1612_0010_piece82 w1612_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1612_0010_piece84 w1612_0010_piece85) (join_windows (step := 12) (j := 43) w1612_0010_piece86 w1612_0010_piece87)))

private theorem w1612_0011_piece88 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 88=true := by decide +kernel
private theorem w1612_0011_piece89 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 89=true := by decide +kernel
private theorem w1612_0011_piece90 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 90=true := by decide +kernel
private theorem w1612_0011_piece91 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 91=true := by decide +kernel
private theorem w1612_0011_piece92 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 92=true := by decide +kernel
private theorem w1612_0011_piece93 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 93=true := by decide +kernel
private theorem w1612_0011_piece94 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 94=true := by decide +kernel
private theorem w1612_0011_piece95 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 95=true := by decide +kernel
private theorem w1612_0011 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1612_0011_piece88 w1612_0011_piece89) (join_windows (step := 12) (j := 45) w1612_0011_piece90 w1612_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1612_0011_piece92 w1612_0011_piece93) (join_windows (step := 12) (j := 47) w1612_0011_piece94 w1612_0011_piece95)))

private theorem w1612_0012_piece96 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 96=true := by decide +kernel
private theorem w1612_0012_piece97 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 97=true := by decide +kernel
private theorem w1612_0012_piece98 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 98=true := by decide +kernel
private theorem w1612_0012_piece99 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 99=true := by decide +kernel
private theorem w1612_0012_piece100 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 100=true := by decide +kernel
private theorem w1612_0012_piece101 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 101=true := by decide +kernel
private theorem w1612_0012_piece102 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 102=true := by decide +kernel
private theorem w1612_0012_piece103 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 103=true := by decide +kernel
private theorem w1612_0012 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1612_0012_piece96 w1612_0012_piece97) (join_windows (step := 12) (j := 49) w1612_0012_piece98 w1612_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1612_0012_piece100 w1612_0012_piece101) (join_windows (step := 12) (j := 51) w1612_0012_piece102 w1612_0012_piece103)))

private theorem w1612_0013_piece104 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 104=true := by decide +kernel
private theorem w1612_0013_piece105 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 105=true := by decide +kernel
private theorem w1612_0013_piece106 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 106=true := by decide +kernel
private theorem w1612_0013_piece107 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 107=true := by decide +kernel
private theorem w1612_0013_piece108 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 108=true := by decide +kernel
private theorem w1612_0013_piece109 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 109=true := by decide +kernel
private theorem w1612_0013_piece110 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 110=true := by decide +kernel
private theorem w1612_0013_piece111 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 12 111=true := by decide +kernel
private theorem w1612_0013 : Machine.window 12 0 Numbers.base1612 PriceData.ledger1612 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1612_0013_piece104 w1612_0013_piece105) (join_windows (step := 12) (j := 53) w1612_0013_piece106 w1612_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1612_0013_piece108 w1612_0013_piece109) (join_windows (step := 12) (j := 55) w1612_0013_piece110 w1612_0013_piece111)))

theorem batch1612_0000 : Machine.batch 12 0 Numbers.base1612 PriceData.ledger1612 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1612_0000) w1612_0001) w1612_0002) w1612_0003) w1612_0004) w1612_0005) w1612_0006) w1612_0007) w1612_0008) w1612_0009) w1612_0010) w1612_0011) w1612_0012) w1612_0013)

private theorem w1613_0000_piece0 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 0=true := by decide +kernel
private theorem w1613_0000_piece1 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 1=true := by decide +kernel
private theorem w1613_0000_piece2 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 2=true := by decide +kernel
private theorem w1613_0000_piece3 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 3=true := by decide +kernel
private theorem w1613_0000_piece4 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 4=true := by decide +kernel
private theorem w1613_0000_piece5 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 5=true := by decide +kernel
private theorem w1613_0000_piece6 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 6=true := by decide +kernel
private theorem w1613_0000_piece7 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 7=true := by decide +kernel
private theorem w1613_0000 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1613_0000_piece0 w1613_0000_piece1) (join_windows (step := 12) (j := 1) w1613_0000_piece2 w1613_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1613_0000_piece4 w1613_0000_piece5) (join_windows (step := 12) (j := 3) w1613_0000_piece6 w1613_0000_piece7)))

private theorem w1613_0001_piece8 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 8=true := by decide +kernel
private theorem w1613_0001_piece9 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 9=true := by decide +kernel
private theorem w1613_0001_piece10 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 10=true := by decide +kernel
private theorem w1613_0001_piece11 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 11=true := by decide +kernel
private theorem w1613_0001_piece12 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 12=true := by decide +kernel
private theorem w1613_0001_piece13 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 13=true := by decide +kernel
private theorem w1613_0001_piece14 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 14=true := by decide +kernel
private theorem w1613_0001_piece15 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 15=true := by decide +kernel
private theorem w1613_0001 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1613_0001_piece8 w1613_0001_piece9) (join_windows (step := 12) (j := 5) w1613_0001_piece10 w1613_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1613_0001_piece12 w1613_0001_piece13) (join_windows (step := 12) (j := 7) w1613_0001_piece14 w1613_0001_piece15)))

private theorem w1613_0002_piece16 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 16=true := by decide +kernel
private theorem w1613_0002_piece17 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 17=true := by decide +kernel
private theorem w1613_0002_piece18 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 18=true := by decide +kernel
private theorem w1613_0002_piece19 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 19=true := by decide +kernel
private theorem w1613_0002_piece20 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 20=true := by decide +kernel
private theorem w1613_0002_piece21 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 21=true := by decide +kernel
private theorem w1613_0002_piece22 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 22=true := by decide +kernel
private theorem w1613_0002_piece23 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 23=true := by decide +kernel
private theorem w1613_0002 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1613_0002_piece16 w1613_0002_piece17) (join_windows (step := 12) (j := 9) w1613_0002_piece18 w1613_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1613_0002_piece20 w1613_0002_piece21) (join_windows (step := 12) (j := 11) w1613_0002_piece22 w1613_0002_piece23)))

private theorem w1613_0003_piece24 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 24=true := by decide +kernel
private theorem w1613_0003_piece25 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 25=true := by decide +kernel
private theorem w1613_0003_piece26 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 26=true := by decide +kernel
private theorem w1613_0003_piece27 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 27=true := by decide +kernel
private theorem w1613_0003_piece28 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 28=true := by decide +kernel
private theorem w1613_0003_piece29 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 29=true := by decide +kernel
private theorem w1613_0003_piece30 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 30=true := by decide +kernel
private theorem w1613_0003_piece31 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 31=true := by decide +kernel
private theorem w1613_0003 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1613_0003_piece24 w1613_0003_piece25) (join_windows (step := 12) (j := 13) w1613_0003_piece26 w1613_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1613_0003_piece28 w1613_0003_piece29) (join_windows (step := 12) (j := 15) w1613_0003_piece30 w1613_0003_piece31)))

private theorem w1613_0004_piece32 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 32=true := by decide +kernel
private theorem w1613_0004_piece33 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 33=true := by decide +kernel
private theorem w1613_0004_piece34 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 34=true := by decide +kernel
private theorem w1613_0004_piece35 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 35=true := by decide +kernel
private theorem w1613_0004_piece36 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 36=true := by decide +kernel
private theorem w1613_0004_piece37 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 37=true := by decide +kernel
private theorem w1613_0004_piece38 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 38=true := by decide +kernel
private theorem w1613_0004_piece39 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 39=true := by decide +kernel
private theorem w1613_0004 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1613_0004_piece32 w1613_0004_piece33) (join_windows (step := 12) (j := 17) w1613_0004_piece34 w1613_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1613_0004_piece36 w1613_0004_piece37) (join_windows (step := 12) (j := 19) w1613_0004_piece38 w1613_0004_piece39)))

private theorem w1613_0005_piece40 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 40=true := by decide +kernel
private theorem w1613_0005_piece41 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 41=true := by decide +kernel
private theorem w1613_0005_piece42 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 42=true := by decide +kernel
private theorem w1613_0005_piece43 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 43=true := by decide +kernel
private theorem w1613_0005_piece44 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 44=true := by decide +kernel
private theorem w1613_0005_piece45 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 45=true := by decide +kernel
private theorem w1613_0005_piece46 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 46=true := by decide +kernel
private theorem w1613_0005_piece47 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 47=true := by decide +kernel
private theorem w1613_0005 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1613_0005_piece40 w1613_0005_piece41) (join_windows (step := 12) (j := 21) w1613_0005_piece42 w1613_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1613_0005_piece44 w1613_0005_piece45) (join_windows (step := 12) (j := 23) w1613_0005_piece46 w1613_0005_piece47)))

private theorem w1613_0006_piece48 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 48=true := by decide +kernel
private theorem w1613_0006_piece49 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 49=true := by decide +kernel
private theorem w1613_0006_piece50 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 50=true := by decide +kernel
private theorem w1613_0006_piece51 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 51=true := by decide +kernel
private theorem w1613_0006_piece52 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 52=true := by decide +kernel
private theorem w1613_0006_piece53 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 53=true := by decide +kernel
private theorem w1613_0006_piece54 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 54=true := by decide +kernel
private theorem w1613_0006_piece55 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 55=true := by decide +kernel
private theorem w1613_0006 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1613_0006_piece48 w1613_0006_piece49) (join_windows (step := 12) (j := 25) w1613_0006_piece50 w1613_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1613_0006_piece52 w1613_0006_piece53) (join_windows (step := 12) (j := 27) w1613_0006_piece54 w1613_0006_piece55)))

private theorem w1613_0007_piece56 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 56=true := by decide +kernel
private theorem w1613_0007_piece57 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 57=true := by decide +kernel
private theorem w1613_0007_piece58 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 58=true := by decide +kernel
private theorem w1613_0007_piece59 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 59=true := by decide +kernel
private theorem w1613_0007_piece60 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 60=true := by decide +kernel
private theorem w1613_0007_piece61 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 61=true := by decide +kernel
private theorem w1613_0007_piece62 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 62=true := by decide +kernel
private theorem w1613_0007_piece63 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 63=true := by decide +kernel
private theorem w1613_0007 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1613_0007_piece56 w1613_0007_piece57) (join_windows (step := 12) (j := 29) w1613_0007_piece58 w1613_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1613_0007_piece60 w1613_0007_piece61) (join_windows (step := 12) (j := 31) w1613_0007_piece62 w1613_0007_piece63)))

private theorem w1613_0008_piece64 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 64=true := by decide +kernel
private theorem w1613_0008_piece65 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 65=true := by decide +kernel
private theorem w1613_0008_piece66 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 66=true := by decide +kernel
private theorem w1613_0008_piece67 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 67=true := by decide +kernel
private theorem w1613_0008_piece68 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 68=true := by decide +kernel
private theorem w1613_0008_piece69 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 69=true := by decide +kernel
private theorem w1613_0008_piece70 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 70=true := by decide +kernel
private theorem w1613_0008_piece71 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 71=true := by decide +kernel
private theorem w1613_0008 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1613_0008_piece64 w1613_0008_piece65) (join_windows (step := 12) (j := 33) w1613_0008_piece66 w1613_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1613_0008_piece68 w1613_0008_piece69) (join_windows (step := 12) (j := 35) w1613_0008_piece70 w1613_0008_piece71)))

private theorem w1613_0009_piece72 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 72=true := by decide +kernel
private theorem w1613_0009_piece73 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 73=true := by decide +kernel
private theorem w1613_0009_piece74 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 74=true := by decide +kernel
private theorem w1613_0009_piece75 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 75=true := by decide +kernel
private theorem w1613_0009_piece76 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 76=true := by decide +kernel
private theorem w1613_0009_piece77 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 77=true := by decide +kernel
private theorem w1613_0009_piece78 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 78=true := by decide +kernel
private theorem w1613_0009_piece79 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 79=true := by decide +kernel
private theorem w1613_0009 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1613_0009_piece72 w1613_0009_piece73) (join_windows (step := 12) (j := 37) w1613_0009_piece74 w1613_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1613_0009_piece76 w1613_0009_piece77) (join_windows (step := 12) (j := 39) w1613_0009_piece78 w1613_0009_piece79)))

private theorem w1613_0010_piece80 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 80=true := by decide +kernel
private theorem w1613_0010_piece81 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 81=true := by decide +kernel
private theorem w1613_0010_piece82 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 82=true := by decide +kernel
private theorem w1613_0010_piece83 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 83=true := by decide +kernel
private theorem w1613_0010_piece84 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 84=true := by decide +kernel
private theorem w1613_0010_piece85 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 85=true := by decide +kernel
private theorem w1613_0010_piece86 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 86=true := by decide +kernel
private theorem w1613_0010_piece87 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 87=true := by decide +kernel
private theorem w1613_0010 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1613_0010_piece80 w1613_0010_piece81) (join_windows (step := 12) (j := 41) w1613_0010_piece82 w1613_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1613_0010_piece84 w1613_0010_piece85) (join_windows (step := 12) (j := 43) w1613_0010_piece86 w1613_0010_piece87)))

private theorem w1613_0011_piece88 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 88=true := by decide +kernel
private theorem w1613_0011_piece89 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 89=true := by decide +kernel
private theorem w1613_0011_piece90 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 90=true := by decide +kernel
private theorem w1613_0011_piece91 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 91=true := by decide +kernel
private theorem w1613_0011_piece92 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 92=true := by decide +kernel
private theorem w1613_0011_piece93 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 93=true := by decide +kernel
private theorem w1613_0011_piece94 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 94=true := by decide +kernel
private theorem w1613_0011_piece95 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 95=true := by decide +kernel
private theorem w1613_0011 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1613_0011_piece88 w1613_0011_piece89) (join_windows (step := 12) (j := 45) w1613_0011_piece90 w1613_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1613_0011_piece92 w1613_0011_piece93) (join_windows (step := 12) (j := 47) w1613_0011_piece94 w1613_0011_piece95)))

private theorem w1613_0012_piece96 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 96=true := by decide +kernel
private theorem w1613_0012_piece97 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 97=true := by decide +kernel
private theorem w1613_0012_piece98 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 98=true := by decide +kernel
private theorem w1613_0012_piece99 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 99=true := by decide +kernel
private theorem w1613_0012_piece100 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 100=true := by decide +kernel
private theorem w1613_0012_piece101 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 101=true := by decide +kernel
private theorem w1613_0012_piece102 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 102=true := by decide +kernel
private theorem w1613_0012_piece103 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 103=true := by decide +kernel
private theorem w1613_0012 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1613_0012_piece96 w1613_0012_piece97) (join_windows (step := 12) (j := 49) w1613_0012_piece98 w1613_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1613_0012_piece100 w1613_0012_piece101) (join_windows (step := 12) (j := 51) w1613_0012_piece102 w1613_0012_piece103)))

private theorem w1613_0013_piece104 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 104=true := by decide +kernel
private theorem w1613_0013_piece105 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 105=true := by decide +kernel
private theorem w1613_0013_piece106 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 106=true := by decide +kernel
private theorem w1613_0013_piece107 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 107=true := by decide +kernel
private theorem w1613_0013_piece108 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 108=true := by decide +kernel
private theorem w1613_0013_piece109 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 109=true := by decide +kernel
private theorem w1613_0013_piece110 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 110=true := by decide +kernel
private theorem w1613_0013_piece111 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 12 111=true := by decide +kernel
private theorem w1613_0013 : Machine.window 12 0 Numbers.base1613 PriceData.ledger1613 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1613_0013_piece104 w1613_0013_piece105) (join_windows (step := 12) (j := 53) w1613_0013_piece106 w1613_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1613_0013_piece108 w1613_0013_piece109) (join_windows (step := 12) (j := 55) w1613_0013_piece110 w1613_0013_piece111)))

theorem batch1613_0000 : Machine.batch 12 0 Numbers.base1613 PriceData.ledger1613 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1613_0000) w1613_0001) w1613_0002) w1613_0003) w1613_0004) w1613_0005) w1613_0006) w1613_0007) w1613_0008) w1613_0009) w1613_0010) w1613_0011) w1613_0012) w1613_0013)

private theorem w1627_0000_piece0 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 0=true := by decide +kernel
private theorem w1627_0000_piece1 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 1=true := by decide +kernel
private theorem w1627_0000_piece2 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 2=true := by decide +kernel
private theorem w1627_0000_piece3 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 3=true := by decide +kernel
private theorem w1627_0000_piece4 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 4=true := by decide +kernel
private theorem w1627_0000_piece5 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 5=true := by decide +kernel
private theorem w1627_0000_piece6 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 6=true := by decide +kernel
private theorem w1627_0000_piece7 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 7=true := by decide +kernel
private theorem w1627_0000 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1627_0000_piece0 w1627_0000_piece1) (join_windows (step := 12) (j := 1) w1627_0000_piece2 w1627_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1627_0000_piece4 w1627_0000_piece5) (join_windows (step := 12) (j := 3) w1627_0000_piece6 w1627_0000_piece7)))

private theorem w1627_0001_piece8 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 8=true := by decide +kernel
private theorem w1627_0001_piece9 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 9=true := by decide +kernel
private theorem w1627_0001_piece10 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 10=true := by decide +kernel
private theorem w1627_0001_piece11 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 11=true := by decide +kernel
private theorem w1627_0001_piece12 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 12=true := by decide +kernel
private theorem w1627_0001_piece13 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 13=true := by decide +kernel
private theorem w1627_0001_piece14 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 14=true := by decide +kernel
private theorem w1627_0001_piece15 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 15=true := by decide +kernel
private theorem w1627_0001 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1627_0001_piece8 w1627_0001_piece9) (join_windows (step := 12) (j := 5) w1627_0001_piece10 w1627_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1627_0001_piece12 w1627_0001_piece13) (join_windows (step := 12) (j := 7) w1627_0001_piece14 w1627_0001_piece15)))

private theorem w1627_0002_piece16 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 16=true := by decide +kernel
private theorem w1627_0002_piece17 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 17=true := by decide +kernel
private theorem w1627_0002_piece18 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 18=true := by decide +kernel
private theorem w1627_0002_piece19 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 19=true := by decide +kernel
private theorem w1627_0002_piece20 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 20=true := by decide +kernel
private theorem w1627_0002_piece21 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 21=true := by decide +kernel
private theorem w1627_0002_piece22 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 22=true := by decide +kernel
private theorem w1627_0002_piece23 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 23=true := by decide +kernel
private theorem w1627_0002 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1627_0002_piece16 w1627_0002_piece17) (join_windows (step := 12) (j := 9) w1627_0002_piece18 w1627_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1627_0002_piece20 w1627_0002_piece21) (join_windows (step := 12) (j := 11) w1627_0002_piece22 w1627_0002_piece23)))

private theorem w1627_0003_piece24 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 24=true := by decide +kernel
private theorem w1627_0003_piece25 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 25=true := by decide +kernel
private theorem w1627_0003_piece26 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 26=true := by decide +kernel
private theorem w1627_0003_piece27 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 27=true := by decide +kernel
private theorem w1627_0003_piece28 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 28=true := by decide +kernel
private theorem w1627_0003_piece29 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 29=true := by decide +kernel
private theorem w1627_0003_piece30 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 30=true := by decide +kernel
private theorem w1627_0003_piece31 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 31=true := by decide +kernel
private theorem w1627_0003 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1627_0003_piece24 w1627_0003_piece25) (join_windows (step := 12) (j := 13) w1627_0003_piece26 w1627_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1627_0003_piece28 w1627_0003_piece29) (join_windows (step := 12) (j := 15) w1627_0003_piece30 w1627_0003_piece31)))

private theorem w1627_0004_piece32 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 32=true := by decide +kernel
private theorem w1627_0004_piece33 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 33=true := by decide +kernel
private theorem w1627_0004_piece34 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 34=true := by decide +kernel
private theorem w1627_0004_piece35 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 35=true := by decide +kernel
private theorem w1627_0004_piece36 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 36=true := by decide +kernel
private theorem w1627_0004_piece37 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 37=true := by decide +kernel
private theorem w1627_0004_piece38 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 38=true := by decide +kernel
private theorem w1627_0004_piece39 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 39=true := by decide +kernel
private theorem w1627_0004 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1627_0004_piece32 w1627_0004_piece33) (join_windows (step := 12) (j := 17) w1627_0004_piece34 w1627_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1627_0004_piece36 w1627_0004_piece37) (join_windows (step := 12) (j := 19) w1627_0004_piece38 w1627_0004_piece39)))

private theorem w1627_0005_piece40 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 40=true := by decide +kernel
private theorem w1627_0005_piece41 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 41=true := by decide +kernel
private theorem w1627_0005_piece42 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 42=true := by decide +kernel
private theorem w1627_0005_piece43 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 43=true := by decide +kernel
private theorem w1627_0005_piece44 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 44=true := by decide +kernel
private theorem w1627_0005_piece45 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 45=true := by decide +kernel
private theorem w1627_0005_piece46 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 46=true := by decide +kernel
private theorem w1627_0005_piece47 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 47=true := by decide +kernel
private theorem w1627_0005 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1627_0005_piece40 w1627_0005_piece41) (join_windows (step := 12) (j := 21) w1627_0005_piece42 w1627_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1627_0005_piece44 w1627_0005_piece45) (join_windows (step := 12) (j := 23) w1627_0005_piece46 w1627_0005_piece47)))

private theorem w1627_0006_piece48 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 48=true := by decide +kernel
private theorem w1627_0006_piece49 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 49=true := by decide +kernel
private theorem w1627_0006_piece50 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 50=true := by decide +kernel
private theorem w1627_0006_piece51 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 51=true := by decide +kernel
private theorem w1627_0006_piece52 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 52=true := by decide +kernel
private theorem w1627_0006_piece53 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 53=true := by decide +kernel
private theorem w1627_0006_piece54 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 54=true := by decide +kernel
private theorem w1627_0006_piece55 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 55=true := by decide +kernel
private theorem w1627_0006 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1627_0006_piece48 w1627_0006_piece49) (join_windows (step := 12) (j := 25) w1627_0006_piece50 w1627_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1627_0006_piece52 w1627_0006_piece53) (join_windows (step := 12) (j := 27) w1627_0006_piece54 w1627_0006_piece55)))

private theorem w1627_0007_piece56 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 56=true := by decide +kernel
private theorem w1627_0007_piece57 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 57=true := by decide +kernel
private theorem w1627_0007_piece58 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 58=true := by decide +kernel
private theorem w1627_0007_piece59 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 59=true := by decide +kernel
private theorem w1627_0007_piece60 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 60=true := by decide +kernel
private theorem w1627_0007_piece61 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 61=true := by decide +kernel
private theorem w1627_0007_piece62 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 62=true := by decide +kernel
private theorem w1627_0007_piece63 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 63=true := by decide +kernel
private theorem w1627_0007 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1627_0007_piece56 w1627_0007_piece57) (join_windows (step := 12) (j := 29) w1627_0007_piece58 w1627_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1627_0007_piece60 w1627_0007_piece61) (join_windows (step := 12) (j := 31) w1627_0007_piece62 w1627_0007_piece63)))

private theorem w1627_0008_piece64 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 64=true := by decide +kernel
private theorem w1627_0008_piece65 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 65=true := by decide +kernel
private theorem w1627_0008_piece66 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 66=true := by decide +kernel
private theorem w1627_0008_piece67 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 67=true := by decide +kernel
private theorem w1627_0008_piece68 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 68=true := by decide +kernel
private theorem w1627_0008_piece69 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 69=true := by decide +kernel
private theorem w1627_0008_piece70 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 70=true := by decide +kernel
private theorem w1627_0008_piece71 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 71=true := by decide +kernel
private theorem w1627_0008 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1627_0008_piece64 w1627_0008_piece65) (join_windows (step := 12) (j := 33) w1627_0008_piece66 w1627_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1627_0008_piece68 w1627_0008_piece69) (join_windows (step := 12) (j := 35) w1627_0008_piece70 w1627_0008_piece71)))

private theorem w1627_0009_piece72 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 72=true := by decide +kernel
private theorem w1627_0009_piece73 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 73=true := by decide +kernel
private theorem w1627_0009_piece74 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 74=true := by decide +kernel
private theorem w1627_0009_piece75 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 75=true := by decide +kernel
private theorem w1627_0009_piece76 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 76=true := by decide +kernel
private theorem w1627_0009_piece77 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 77=true := by decide +kernel
private theorem w1627_0009_piece78 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 78=true := by decide +kernel
private theorem w1627_0009_piece79 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 79=true := by decide +kernel
private theorem w1627_0009 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1627_0009_piece72 w1627_0009_piece73) (join_windows (step := 12) (j := 37) w1627_0009_piece74 w1627_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1627_0009_piece76 w1627_0009_piece77) (join_windows (step := 12) (j := 39) w1627_0009_piece78 w1627_0009_piece79)))

private theorem w1627_0010_piece80 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 80=true := by decide +kernel
private theorem w1627_0010_piece81 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 81=true := by decide +kernel
private theorem w1627_0010_piece82 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 82=true := by decide +kernel
private theorem w1627_0010_piece83 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 83=true := by decide +kernel
private theorem w1627_0010_piece84 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 84=true := by decide +kernel
private theorem w1627_0010_piece85 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 85=true := by decide +kernel
private theorem w1627_0010_piece86 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 86=true := by decide +kernel
private theorem w1627_0010_piece87 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 87=true := by decide +kernel
private theorem w1627_0010 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1627_0010_piece80 w1627_0010_piece81) (join_windows (step := 12) (j := 41) w1627_0010_piece82 w1627_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1627_0010_piece84 w1627_0010_piece85) (join_windows (step := 12) (j := 43) w1627_0010_piece86 w1627_0010_piece87)))

private theorem w1627_0011_piece88 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 88=true := by decide +kernel
private theorem w1627_0011_piece89 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 89=true := by decide +kernel
private theorem w1627_0011_piece90 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 90=true := by decide +kernel
private theorem w1627_0011_piece91 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 91=true := by decide +kernel
private theorem w1627_0011_piece92 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 92=true := by decide +kernel
private theorem w1627_0011_piece93 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 93=true := by decide +kernel
private theorem w1627_0011_piece94 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 94=true := by decide +kernel
private theorem w1627_0011_piece95 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 95=true := by decide +kernel
private theorem w1627_0011 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1627_0011_piece88 w1627_0011_piece89) (join_windows (step := 12) (j := 45) w1627_0011_piece90 w1627_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1627_0011_piece92 w1627_0011_piece93) (join_windows (step := 12) (j := 47) w1627_0011_piece94 w1627_0011_piece95)))

private theorem w1627_0012_piece96 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 96=true := by decide +kernel
private theorem w1627_0012_piece97 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 97=true := by decide +kernel
private theorem w1627_0012_piece98 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 98=true := by decide +kernel
private theorem w1627_0012_piece99 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 99=true := by decide +kernel
private theorem w1627_0012_piece100 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 100=true := by decide +kernel
private theorem w1627_0012_piece101 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 101=true := by decide +kernel
private theorem w1627_0012_piece102 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 102=true := by decide +kernel
private theorem w1627_0012_piece103 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 103=true := by decide +kernel
private theorem w1627_0012 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1627_0012_piece96 w1627_0012_piece97) (join_windows (step := 12) (j := 49) w1627_0012_piece98 w1627_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1627_0012_piece100 w1627_0012_piece101) (join_windows (step := 12) (j := 51) w1627_0012_piece102 w1627_0012_piece103)))

private theorem w1627_0013_piece104 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 104=true := by decide +kernel
private theorem w1627_0013_piece105 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 105=true := by decide +kernel
private theorem w1627_0013_piece106 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 106=true := by decide +kernel
private theorem w1627_0013_piece107 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 107=true := by decide +kernel
private theorem w1627_0013_piece108 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 108=true := by decide +kernel
private theorem w1627_0013_piece109 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 109=true := by decide +kernel
private theorem w1627_0013_piece110 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 110=true := by decide +kernel
private theorem w1627_0013_piece111 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 12 111=true := by decide +kernel
private theorem w1627_0013 : Machine.window 12 0 Numbers.base1627 PriceData.ledger1627 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1627_0013_piece104 w1627_0013_piece105) (join_windows (step := 12) (j := 53) w1627_0013_piece106 w1627_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1627_0013_piece108 w1627_0013_piece109) (join_windows (step := 12) (j := 55) w1627_0013_piece110 w1627_0013_piece111)))

theorem batch1627_0000 : Machine.batch 12 0 Numbers.base1627 PriceData.ledger1627 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1627_0000) w1627_0001) w1627_0002) w1627_0003) w1627_0004) w1627_0005) w1627_0006) w1627_0007) w1627_0008) w1627_0009) w1627_0010) w1627_0011) w1627_0012) w1627_0013)

end Levine.BookPair.IntegerChecks
