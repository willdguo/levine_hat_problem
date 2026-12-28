import Levine.BookPairNumbers.Part070
import Levine.BookPairPriceData.Part070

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

private theorem w8156_0000_piece0 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 0=true := by decide +kernel
private theorem w8156_0000_piece1 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 1=true := by decide +kernel
private theorem w8156_0000_piece2 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 2=true := by decide +kernel
private theorem w8156_0000_piece3 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 3=true := by decide +kernel
private theorem w8156_0000 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8156_0000_piece0 w8156_0000_piece1) (join_windows (step := 24) (j := 1) w8156_0000_piece2 w8156_0000_piece3))

private theorem w8156_0001_piece4 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 4=true := by decide +kernel
private theorem w8156_0001_piece5 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 5=true := by decide +kernel
private theorem w8156_0001_piece6 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 6=true := by decide +kernel
private theorem w8156_0001_piece7 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 7=true := by decide +kernel
private theorem w8156_0001 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8156_0001_piece4 w8156_0001_piece5) (join_windows (step := 24) (j := 3) w8156_0001_piece6 w8156_0001_piece7))

private theorem w8156_0002_piece8 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 8=true := by decide +kernel
private theorem w8156_0002_piece9 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 9=true := by decide +kernel
private theorem w8156_0002_piece10 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 10=true := by decide +kernel
private theorem w8156_0002_piece11 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 11=true := by decide +kernel
private theorem w8156_0002 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8156_0002_piece8 w8156_0002_piece9) (join_windows (step := 24) (j := 5) w8156_0002_piece10 w8156_0002_piece11))

private theorem w8156_0003_piece12 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 12=true := by decide +kernel
private theorem w8156_0003_piece13 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 13=true := by decide +kernel
private theorem w8156_0003_piece14 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 14=true := by decide +kernel
private theorem w8156_0003_piece15 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 15=true := by decide +kernel
private theorem w8156_0003 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8156_0003_piece12 w8156_0003_piece13) (join_windows (step := 24) (j := 7) w8156_0003_piece14 w8156_0003_piece15))

private theorem w8156_0004_piece16 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 16=true := by decide +kernel
private theorem w8156_0004_piece17 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 17=true := by decide +kernel
private theorem w8156_0004_piece18 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 18=true := by decide +kernel
private theorem w8156_0004_piece19 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 19=true := by decide +kernel
private theorem w8156_0004 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8156_0004_piece16 w8156_0004_piece17) (join_windows (step := 24) (j := 9) w8156_0004_piece18 w8156_0004_piece19))

private theorem w8156_0005_piece20 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 20=true := by decide +kernel
private theorem w8156_0005_piece21 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 21=true := by decide +kernel
private theorem w8156_0005_piece22 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 22=true := by decide +kernel
private theorem w8156_0005_piece23 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 23=true := by decide +kernel
private theorem w8156_0005 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8156_0005_piece20 w8156_0005_piece21) (join_windows (step := 24) (j := 11) w8156_0005_piece22 w8156_0005_piece23))

private theorem w8156_0006_piece24 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 24=true := by decide +kernel
private theorem w8156_0006_piece25 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 25=true := by decide +kernel
private theorem w8156_0006_piece26 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 26=true := by decide +kernel
private theorem w8156_0006_piece27 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 27=true := by decide +kernel
private theorem w8156_0006 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8156_0006_piece24 w8156_0006_piece25) (join_windows (step := 24) (j := 13) w8156_0006_piece26 w8156_0006_piece27))

private theorem w8156_0007_piece28 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 28=true := by decide +kernel
private theorem w8156_0007_piece29 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 29=true := by decide +kernel
private theorem w8156_0007_piece30 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 30=true := by decide +kernel
private theorem w8156_0007_piece31 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 31=true := by decide +kernel
private theorem w8156_0007 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8156_0007_piece28 w8156_0007_piece29) (join_windows (step := 24) (j := 15) w8156_0007_piece30 w8156_0007_piece31))

private theorem w8156_0008_piece32 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 32=true := by decide +kernel
private theorem w8156_0008_piece33 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 33=true := by decide +kernel
private theorem w8156_0008_piece34 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 34=true := by decide +kernel
private theorem w8156_0008_piece35 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 35=true := by decide +kernel
private theorem w8156_0008 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8156_0008_piece32 w8156_0008_piece33) (join_windows (step := 24) (j := 17) w8156_0008_piece34 w8156_0008_piece35))

private theorem w8156_0009_piece36 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 36=true := by decide +kernel
private theorem w8156_0009_piece37 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 37=true := by decide +kernel
private theorem w8156_0009_piece38 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 38=true := by decide +kernel
private theorem w8156_0009_piece39 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 39=true := by decide +kernel
private theorem w8156_0009 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8156_0009_piece36 w8156_0009_piece37) (join_windows (step := 24) (j := 19) w8156_0009_piece38 w8156_0009_piece39))

private theorem w8156_0010_piece40 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 40=true := by decide +kernel
private theorem w8156_0010_piece41 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 41=true := by decide +kernel
private theorem w8156_0010_piece42 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 42=true := by decide +kernel
private theorem w8156_0010_piece43 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 43=true := by decide +kernel
private theorem w8156_0010 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8156_0010_piece40 w8156_0010_piece41) (join_windows (step := 24) (j := 21) w8156_0010_piece42 w8156_0010_piece43))

private theorem w8156_0011_piece44 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 44=true := by decide +kernel
private theorem w8156_0011_piece45 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 45=true := by decide +kernel
private theorem w8156_0011_piece46 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 46=true := by decide +kernel
private theorem w8156_0011_piece47 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 24 47=true := by decide +kernel
private theorem w8156_0011 : Machine.window 11 1 Numbers.base8156 PriceData.ledger8156 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8156_0011_piece44 w8156_0011_piece45) (join_windows (step := 24) (j := 23) w8156_0011_piece46 w8156_0011_piece47))

theorem batch8156_0000 : Machine.batch 11 1 Numbers.base8156 PriceData.ledger8156 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8156_0000) w8156_0001) w8156_0002) w8156_0003) w8156_0004) w8156_0005) w8156_0006) w8156_0007) w8156_0008) w8156_0009) w8156_0010) w8156_0011)

private theorem w8157_0000_piece0 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 0=true := by decide +kernel
private theorem w8157_0000_piece1 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 1=true := by decide +kernel
private theorem w8157_0000_piece2 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 2=true := by decide +kernel
private theorem w8157_0000_piece3 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 3=true := by decide +kernel
private theorem w8157_0000 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8157_0000_piece0 w8157_0000_piece1) (join_windows (step := 24) (j := 1) w8157_0000_piece2 w8157_0000_piece3))

private theorem w8157_0001_piece4 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 4=true := by decide +kernel
private theorem w8157_0001_piece5 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 5=true := by decide +kernel
private theorem w8157_0001_piece6 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 6=true := by decide +kernel
private theorem w8157_0001_piece7 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 7=true := by decide +kernel
private theorem w8157_0001 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8157_0001_piece4 w8157_0001_piece5) (join_windows (step := 24) (j := 3) w8157_0001_piece6 w8157_0001_piece7))

private theorem w8157_0002_piece8 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 8=true := by decide +kernel
private theorem w8157_0002_piece9 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 9=true := by decide +kernel
private theorem w8157_0002_piece10 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 10=true := by decide +kernel
private theorem w8157_0002_piece11 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 11=true := by decide +kernel
private theorem w8157_0002 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8157_0002_piece8 w8157_0002_piece9) (join_windows (step := 24) (j := 5) w8157_0002_piece10 w8157_0002_piece11))

private theorem w8157_0003_piece12 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 12=true := by decide +kernel
private theorem w8157_0003_piece13 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 13=true := by decide +kernel
private theorem w8157_0003_piece14 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 14=true := by decide +kernel
private theorem w8157_0003_piece15 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 15=true := by decide +kernel
private theorem w8157_0003 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8157_0003_piece12 w8157_0003_piece13) (join_windows (step := 24) (j := 7) w8157_0003_piece14 w8157_0003_piece15))

private theorem w8157_0004_piece16 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 16=true := by decide +kernel
private theorem w8157_0004_piece17 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 17=true := by decide +kernel
private theorem w8157_0004_piece18 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 18=true := by decide +kernel
private theorem w8157_0004_piece19 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 19=true := by decide +kernel
private theorem w8157_0004 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8157_0004_piece16 w8157_0004_piece17) (join_windows (step := 24) (j := 9) w8157_0004_piece18 w8157_0004_piece19))

private theorem w8157_0005_piece20 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 20=true := by decide +kernel
private theorem w8157_0005_piece21 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 21=true := by decide +kernel
private theorem w8157_0005_piece22 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 22=true := by decide +kernel
private theorem w8157_0005_piece23 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 23=true := by decide +kernel
private theorem w8157_0005 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8157_0005_piece20 w8157_0005_piece21) (join_windows (step := 24) (j := 11) w8157_0005_piece22 w8157_0005_piece23))

private theorem w8157_0006_piece24 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 24=true := by decide +kernel
private theorem w8157_0006_piece25 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 25=true := by decide +kernel
private theorem w8157_0006_piece26 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 26=true := by decide +kernel
private theorem w8157_0006_piece27 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 27=true := by decide +kernel
private theorem w8157_0006 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8157_0006_piece24 w8157_0006_piece25) (join_windows (step := 24) (j := 13) w8157_0006_piece26 w8157_0006_piece27))

private theorem w8157_0007_piece28 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 28=true := by decide +kernel
private theorem w8157_0007_piece29 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 29=true := by decide +kernel
private theorem w8157_0007_piece30 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 30=true := by decide +kernel
private theorem w8157_0007_piece31 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 31=true := by decide +kernel
private theorem w8157_0007 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8157_0007_piece28 w8157_0007_piece29) (join_windows (step := 24) (j := 15) w8157_0007_piece30 w8157_0007_piece31))

private theorem w8157_0008_piece32 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 32=true := by decide +kernel
private theorem w8157_0008_piece33 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 33=true := by decide +kernel
private theorem w8157_0008_piece34 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 34=true := by decide +kernel
private theorem w8157_0008_piece35 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 35=true := by decide +kernel
private theorem w8157_0008 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8157_0008_piece32 w8157_0008_piece33) (join_windows (step := 24) (j := 17) w8157_0008_piece34 w8157_0008_piece35))

private theorem w8157_0009_piece36 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 36=true := by decide +kernel
private theorem w8157_0009_piece37 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 37=true := by decide +kernel
private theorem w8157_0009_piece38 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 38=true := by decide +kernel
private theorem w8157_0009_piece39 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 39=true := by decide +kernel
private theorem w8157_0009 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8157_0009_piece36 w8157_0009_piece37) (join_windows (step := 24) (j := 19) w8157_0009_piece38 w8157_0009_piece39))

private theorem w8157_0010_piece40 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 40=true := by decide +kernel
private theorem w8157_0010_piece41 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 41=true := by decide +kernel
private theorem w8157_0010_piece42 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 42=true := by decide +kernel
private theorem w8157_0010_piece43 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 43=true := by decide +kernel
private theorem w8157_0010 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8157_0010_piece40 w8157_0010_piece41) (join_windows (step := 24) (j := 21) w8157_0010_piece42 w8157_0010_piece43))

private theorem w8157_0011_piece44 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 44=true := by decide +kernel
private theorem w8157_0011_piece45 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 45=true := by decide +kernel
private theorem w8157_0011_piece46 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 46=true := by decide +kernel
private theorem w8157_0011_piece47 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 24 47=true := by decide +kernel
private theorem w8157_0011 : Machine.window 11 1 Numbers.base8157 PriceData.ledger8157 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8157_0011_piece44 w8157_0011_piece45) (join_windows (step := 24) (j := 23) w8157_0011_piece46 w8157_0011_piece47))

theorem batch8157_0000 : Machine.batch 11 1 Numbers.base8157 PriceData.ledger8157 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8157_0000) w8157_0001) w8157_0002) w8157_0003) w8157_0004) w8157_0005) w8157_0006) w8157_0007) w8157_0008) w8157_0009) w8157_0010) w8157_0011)

private theorem w8167_0000_piece0 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 0=true := by decide +kernel
private theorem w8167_0000_piece1 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 1=true := by decide +kernel
private theorem w8167_0000_piece2 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 2=true := by decide +kernel
private theorem w8167_0000_piece3 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 3=true := by decide +kernel
private theorem w8167_0000 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8167_0000_piece0 w8167_0000_piece1) (join_windows (step := 24) (j := 1) w8167_0000_piece2 w8167_0000_piece3))

private theorem w8167_0001_piece4 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 4=true := by decide +kernel
private theorem w8167_0001_piece5 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 5=true := by decide +kernel
private theorem w8167_0001_piece6 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 6=true := by decide +kernel
private theorem w8167_0001_piece7 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 7=true := by decide +kernel
private theorem w8167_0001 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8167_0001_piece4 w8167_0001_piece5) (join_windows (step := 24) (j := 3) w8167_0001_piece6 w8167_0001_piece7))

private theorem w8167_0002_piece8 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 8=true := by decide +kernel
private theorem w8167_0002_piece9 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 9=true := by decide +kernel
private theorem w8167_0002_piece10 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 10=true := by decide +kernel
private theorem w8167_0002_piece11 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 11=true := by decide +kernel
private theorem w8167_0002 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8167_0002_piece8 w8167_0002_piece9) (join_windows (step := 24) (j := 5) w8167_0002_piece10 w8167_0002_piece11))

private theorem w8167_0003_piece12 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 12=true := by decide +kernel
private theorem w8167_0003_piece13 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 13=true := by decide +kernel
private theorem w8167_0003_piece14 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 14=true := by decide +kernel
private theorem w8167_0003_piece15 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 15=true := by decide +kernel
private theorem w8167_0003 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8167_0003_piece12 w8167_0003_piece13) (join_windows (step := 24) (j := 7) w8167_0003_piece14 w8167_0003_piece15))

private theorem w8167_0004_piece16 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 16=true := by decide +kernel
private theorem w8167_0004_piece17 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 17=true := by decide +kernel
private theorem w8167_0004_piece18 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 18=true := by decide +kernel
private theorem w8167_0004_piece19 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 19=true := by decide +kernel
private theorem w8167_0004 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8167_0004_piece16 w8167_0004_piece17) (join_windows (step := 24) (j := 9) w8167_0004_piece18 w8167_0004_piece19))

private theorem w8167_0005_piece20 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 20=true := by decide +kernel
private theorem w8167_0005_piece21 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 21=true := by decide +kernel
private theorem w8167_0005_piece22 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 22=true := by decide +kernel
private theorem w8167_0005_piece23 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 23=true := by decide +kernel
private theorem w8167_0005 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8167_0005_piece20 w8167_0005_piece21) (join_windows (step := 24) (j := 11) w8167_0005_piece22 w8167_0005_piece23))

private theorem w8167_0006_piece24 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 24=true := by decide +kernel
private theorem w8167_0006_piece25 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 25=true := by decide +kernel
private theorem w8167_0006_piece26 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 26=true := by decide +kernel
private theorem w8167_0006_piece27 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 27=true := by decide +kernel
private theorem w8167_0006 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8167_0006_piece24 w8167_0006_piece25) (join_windows (step := 24) (j := 13) w8167_0006_piece26 w8167_0006_piece27))

private theorem w8167_0007_piece28 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 28=true := by decide +kernel
private theorem w8167_0007_piece29 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 29=true := by decide +kernel
private theorem w8167_0007_piece30 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 30=true := by decide +kernel
private theorem w8167_0007_piece31 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 31=true := by decide +kernel
private theorem w8167_0007 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8167_0007_piece28 w8167_0007_piece29) (join_windows (step := 24) (j := 15) w8167_0007_piece30 w8167_0007_piece31))

private theorem w8167_0008_piece32 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 32=true := by decide +kernel
private theorem w8167_0008_piece33 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 33=true := by decide +kernel
private theorem w8167_0008_piece34 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 34=true := by decide +kernel
private theorem w8167_0008_piece35 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 35=true := by decide +kernel
private theorem w8167_0008 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8167_0008_piece32 w8167_0008_piece33) (join_windows (step := 24) (j := 17) w8167_0008_piece34 w8167_0008_piece35))

private theorem w8167_0009_piece36 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 36=true := by decide +kernel
private theorem w8167_0009_piece37 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 37=true := by decide +kernel
private theorem w8167_0009_piece38 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 38=true := by decide +kernel
private theorem w8167_0009_piece39 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 39=true := by decide +kernel
private theorem w8167_0009 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8167_0009_piece36 w8167_0009_piece37) (join_windows (step := 24) (j := 19) w8167_0009_piece38 w8167_0009_piece39))

private theorem w8167_0010_piece40 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 40=true := by decide +kernel
private theorem w8167_0010_piece41 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 41=true := by decide +kernel
private theorem w8167_0010_piece42 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 42=true := by decide +kernel
private theorem w8167_0010_piece43 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 43=true := by decide +kernel
private theorem w8167_0010 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8167_0010_piece40 w8167_0010_piece41) (join_windows (step := 24) (j := 21) w8167_0010_piece42 w8167_0010_piece43))

private theorem w8167_0011_piece44 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 44=true := by decide +kernel
private theorem w8167_0011_piece45 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 45=true := by decide +kernel
private theorem w8167_0011_piece46 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 46=true := by decide +kernel
private theorem w8167_0011_piece47 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 24 47=true := by decide +kernel
private theorem w8167_0011 : Machine.window 11 1 Numbers.base8167 PriceData.ledger8167 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8167_0011_piece44 w8167_0011_piece45) (join_windows (step := 24) (j := 23) w8167_0011_piece46 w8167_0011_piece47))

theorem batch8167_0000 : Machine.batch 11 1 Numbers.base8167 PriceData.ledger8167 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8167_0000) w8167_0001) w8167_0002) w8167_0003) w8167_0004) w8167_0005) w8167_0006) w8167_0007) w8167_0008) w8167_0009) w8167_0010) w8167_0011)

private theorem w8170_0000_piece0 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 0=true := by decide +kernel
private theorem w8170_0000_piece1 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 1=true := by decide +kernel
private theorem w8170_0000_piece2 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 2=true := by decide +kernel
private theorem w8170_0000_piece3 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 3=true := by decide +kernel
private theorem w8170_0000 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8170_0000_piece0 w8170_0000_piece1) (join_windows (step := 24) (j := 1) w8170_0000_piece2 w8170_0000_piece3))

private theorem w8170_0001_piece4 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 4=true := by decide +kernel
private theorem w8170_0001_piece5 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 5=true := by decide +kernel
private theorem w8170_0001_piece6 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 6=true := by decide +kernel
private theorem w8170_0001_piece7 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 7=true := by decide +kernel
private theorem w8170_0001 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8170_0001_piece4 w8170_0001_piece5) (join_windows (step := 24) (j := 3) w8170_0001_piece6 w8170_0001_piece7))

private theorem w8170_0002_piece8 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 8=true := by decide +kernel
private theorem w8170_0002_piece9 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 9=true := by decide +kernel
private theorem w8170_0002_piece10 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 10=true := by decide +kernel
private theorem w8170_0002_piece11 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 11=true := by decide +kernel
private theorem w8170_0002 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8170_0002_piece8 w8170_0002_piece9) (join_windows (step := 24) (j := 5) w8170_0002_piece10 w8170_0002_piece11))

private theorem w8170_0003_piece12 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 12=true := by decide +kernel
private theorem w8170_0003_piece13 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 13=true := by decide +kernel
private theorem w8170_0003_piece14 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 14=true := by decide +kernel
private theorem w8170_0003_piece15 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 15=true := by decide +kernel
private theorem w8170_0003 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8170_0003_piece12 w8170_0003_piece13) (join_windows (step := 24) (j := 7) w8170_0003_piece14 w8170_0003_piece15))

private theorem w8170_0004_piece16 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 16=true := by decide +kernel
private theorem w8170_0004_piece17 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 17=true := by decide +kernel
private theorem w8170_0004_piece18 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 18=true := by decide +kernel
private theorem w8170_0004_piece19 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 19=true := by decide +kernel
private theorem w8170_0004 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8170_0004_piece16 w8170_0004_piece17) (join_windows (step := 24) (j := 9) w8170_0004_piece18 w8170_0004_piece19))

private theorem w8170_0005_piece20 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 20=true := by decide +kernel
private theorem w8170_0005_piece21 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 21=true := by decide +kernel
private theorem w8170_0005_piece22 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 22=true := by decide +kernel
private theorem w8170_0005_piece23 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 23=true := by decide +kernel
private theorem w8170_0005 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8170_0005_piece20 w8170_0005_piece21) (join_windows (step := 24) (j := 11) w8170_0005_piece22 w8170_0005_piece23))

private theorem w8170_0006_piece24 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 24=true := by decide +kernel
private theorem w8170_0006_piece25 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 25=true := by decide +kernel
private theorem w8170_0006_piece26 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 26=true := by decide +kernel
private theorem w8170_0006_piece27 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 27=true := by decide +kernel
private theorem w8170_0006 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8170_0006_piece24 w8170_0006_piece25) (join_windows (step := 24) (j := 13) w8170_0006_piece26 w8170_0006_piece27))

private theorem w8170_0007_piece28 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 28=true := by decide +kernel
private theorem w8170_0007_piece29 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 29=true := by decide +kernel
private theorem w8170_0007_piece30 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 30=true := by decide +kernel
private theorem w8170_0007_piece31 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 31=true := by decide +kernel
private theorem w8170_0007 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8170_0007_piece28 w8170_0007_piece29) (join_windows (step := 24) (j := 15) w8170_0007_piece30 w8170_0007_piece31))

private theorem w8170_0008_piece32 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 32=true := by decide +kernel
private theorem w8170_0008_piece33 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 33=true := by decide +kernel
private theorem w8170_0008_piece34 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 34=true := by decide +kernel
private theorem w8170_0008_piece35 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 35=true := by decide +kernel
private theorem w8170_0008 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8170_0008_piece32 w8170_0008_piece33) (join_windows (step := 24) (j := 17) w8170_0008_piece34 w8170_0008_piece35))

private theorem w8170_0009_piece36 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 36=true := by decide +kernel
private theorem w8170_0009_piece37 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 37=true := by decide +kernel
private theorem w8170_0009_piece38 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 38=true := by decide +kernel
private theorem w8170_0009_piece39 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 39=true := by decide +kernel
private theorem w8170_0009 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8170_0009_piece36 w8170_0009_piece37) (join_windows (step := 24) (j := 19) w8170_0009_piece38 w8170_0009_piece39))

private theorem w8170_0010_piece40 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 40=true := by decide +kernel
private theorem w8170_0010_piece41 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 41=true := by decide +kernel
private theorem w8170_0010_piece42 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 42=true := by decide +kernel
private theorem w8170_0010_piece43 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 43=true := by decide +kernel
private theorem w8170_0010 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8170_0010_piece40 w8170_0010_piece41) (join_windows (step := 24) (j := 21) w8170_0010_piece42 w8170_0010_piece43))

private theorem w8170_0011_piece44 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 44=true := by decide +kernel
private theorem w8170_0011_piece45 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 45=true := by decide +kernel
private theorem w8170_0011_piece46 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 46=true := by decide +kernel
private theorem w8170_0011_piece47 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 24 47=true := by decide +kernel
private theorem w8170_0011 : Machine.window 11 1 Numbers.base8170 PriceData.ledger8170 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8170_0011_piece44 w8170_0011_piece45) (join_windows (step := 24) (j := 23) w8170_0011_piece46 w8170_0011_piece47))

theorem batch8170_0000 : Machine.batch 11 1 Numbers.base8170 PriceData.ledger8170 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8170_0000) w8170_0001) w8170_0002) w8170_0003) w8170_0004) w8170_0005) w8170_0006) w8170_0007) w8170_0008) w8170_0009) w8170_0010) w8170_0011)

private theorem w8171_0000_piece0 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 0=true := by decide +kernel
private theorem w8171_0000_piece1 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 1=true := by decide +kernel
private theorem w8171_0000 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 0=true :=
  (join_windows (step := 48) (j := 0) w8171_0000_piece0 w8171_0000_piece1)

private theorem w8171_0001_piece2 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 2=true := by decide +kernel
private theorem w8171_0001_piece3 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 3=true := by decide +kernel
private theorem w8171_0001 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 1=true :=
  (join_windows (step := 48) (j := 1) w8171_0001_piece2 w8171_0001_piece3)

private theorem w8171_0002_piece4 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 4=true := by decide +kernel
private theorem w8171_0002_piece5 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 5=true := by decide +kernel
private theorem w8171_0002 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 2=true :=
  (join_windows (step := 48) (j := 2) w8171_0002_piece4 w8171_0002_piece5)

private theorem w8171_0003_piece6 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 6=true := by decide +kernel
private theorem w8171_0003_piece7 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 7=true := by decide +kernel
private theorem w8171_0003 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 3=true :=
  (join_windows (step := 48) (j := 3) w8171_0003_piece6 w8171_0003_piece7)

private theorem w8171_0004_piece8 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 8=true := by decide +kernel
private theorem w8171_0004_piece9 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 9=true := by decide +kernel
private theorem w8171_0004 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 4=true :=
  (join_windows (step := 48) (j := 4) w8171_0004_piece8 w8171_0004_piece9)

private theorem w8171_0005_piece10 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 10=true := by decide +kernel
private theorem w8171_0005_piece11 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 11=true := by decide +kernel
private theorem w8171_0005 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 5=true :=
  (join_windows (step := 48) (j := 5) w8171_0005_piece10 w8171_0005_piece11)

private theorem w8171_0006_piece12 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 12=true := by decide +kernel
private theorem w8171_0006_piece13 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 13=true := by decide +kernel
private theorem w8171_0006 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 6=true :=
  (join_windows (step := 48) (j := 6) w8171_0006_piece12 w8171_0006_piece13)

private theorem w8171_0007_piece14 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 14=true := by decide +kernel
private theorem w8171_0007_piece15 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 15=true := by decide +kernel
private theorem w8171_0007 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 7=true :=
  (join_windows (step := 48) (j := 7) w8171_0007_piece14 w8171_0007_piece15)

private theorem w8171_0008_piece16 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 16=true := by decide +kernel
private theorem w8171_0008_piece17 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 17=true := by decide +kernel
private theorem w8171_0008 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 8=true :=
  (join_windows (step := 48) (j := 8) w8171_0008_piece16 w8171_0008_piece17)

private theorem w8171_0009_piece18 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 18=true := by decide +kernel
private theorem w8171_0009_piece19 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 19=true := by decide +kernel
private theorem w8171_0009 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 9=true :=
  (join_windows (step := 48) (j := 9) w8171_0009_piece18 w8171_0009_piece19)

private theorem w8171_0010_piece20 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 20=true := by decide +kernel
private theorem w8171_0010_piece21 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 21=true := by decide +kernel
private theorem w8171_0010 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 10=true :=
  (join_windows (step := 48) (j := 10) w8171_0010_piece20 w8171_0010_piece21)

private theorem w8171_0011_piece22 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 22=true := by decide +kernel
private theorem w8171_0011_piece23 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 48 23=true := by decide +kernel
private theorem w8171_0011 : Machine.window 9 1 Numbers.base8171 PriceData.ledger8171 96 11=true :=
  (join_windows (step := 48) (j := 11) w8171_0011_piece22 w8171_0011_piece23)

theorem batch8171_0000 : Machine.batch 9 1 Numbers.base8171 PriceData.ledger8171 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8171_0000) w8171_0001) w8171_0002) w8171_0003) w8171_0004) w8171_0005) w8171_0006) w8171_0007) w8171_0008) w8171_0009) w8171_0010) w8171_0011)

private theorem w8162_0000_piece0 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 0=true := by decide +kernel
private theorem w8162_0000_piece1 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 1=true := by decide +kernel
private theorem w8162_0000 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 0=true :=
  (join_windows (step := 48) (j := 0) w8162_0000_piece0 w8162_0000_piece1)

private theorem w8162_0001_piece2 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 2=true := by decide +kernel
private theorem w8162_0001_piece3 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 3=true := by decide +kernel
private theorem w8162_0001 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 1=true :=
  (join_windows (step := 48) (j := 1) w8162_0001_piece2 w8162_0001_piece3)

private theorem w8162_0002_piece4 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 4=true := by decide +kernel
private theorem w8162_0002_piece5 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 5=true := by decide +kernel
private theorem w8162_0002 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 2=true :=
  (join_windows (step := 48) (j := 2) w8162_0002_piece4 w8162_0002_piece5)

private theorem w8162_0003_piece6 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 6=true := by decide +kernel
private theorem w8162_0003_piece7 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 7=true := by decide +kernel
private theorem w8162_0003 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 3=true :=
  (join_windows (step := 48) (j := 3) w8162_0003_piece6 w8162_0003_piece7)

private theorem w8162_0004_piece8 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 8=true := by decide +kernel
private theorem w8162_0004_piece9 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 9=true := by decide +kernel
private theorem w8162_0004 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 4=true :=
  (join_windows (step := 48) (j := 4) w8162_0004_piece8 w8162_0004_piece9)

private theorem w8162_0005_piece10 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 10=true := by decide +kernel
private theorem w8162_0005_piece11 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 11=true := by decide +kernel
private theorem w8162_0005 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 5=true :=
  (join_windows (step := 48) (j := 5) w8162_0005_piece10 w8162_0005_piece11)

private theorem w8162_0006_piece12 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 12=true := by decide +kernel
private theorem w8162_0006_piece13 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 13=true := by decide +kernel
private theorem w8162_0006 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 6=true :=
  (join_windows (step := 48) (j := 6) w8162_0006_piece12 w8162_0006_piece13)

private theorem w8162_0007_piece14 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 14=true := by decide +kernel
private theorem w8162_0007_piece15 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 15=true := by decide +kernel
private theorem w8162_0007 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 7=true :=
  (join_windows (step := 48) (j := 7) w8162_0007_piece14 w8162_0007_piece15)

private theorem w8162_0008_piece16 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 16=true := by decide +kernel
private theorem w8162_0008_piece17 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 17=true := by decide +kernel
private theorem w8162_0008 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 8=true :=
  (join_windows (step := 48) (j := 8) w8162_0008_piece16 w8162_0008_piece17)

private theorem w8162_0009_piece18 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 18=true := by decide +kernel
private theorem w8162_0009_piece19 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 19=true := by decide +kernel
private theorem w8162_0009 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 9=true :=
  (join_windows (step := 48) (j := 9) w8162_0009_piece18 w8162_0009_piece19)

private theorem w8162_0010_piece20 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 20=true := by decide +kernel
private theorem w8162_0010_piece21 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 21=true := by decide +kernel
private theorem w8162_0010 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 10=true :=
  (join_windows (step := 48) (j := 10) w8162_0010_piece20 w8162_0010_piece21)

private theorem w8162_0011_piece22 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 22=true := by decide +kernel
private theorem w8162_0011_piece23 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 23=true := by decide +kernel
private theorem w8162_0011 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 11=true :=
  (join_windows (step := 48) (j := 11) w8162_0011_piece22 w8162_0011_piece23)

private theorem w8162_0012_piece24 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 24=true := by decide +kernel
private theorem w8162_0012_piece25 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 48 25=true := by decide +kernel
private theorem w8162_0012 : Machine.window 10 1 Numbers.base8162 PriceData.ledger8162 96 12=true :=
  (join_windows (step := 48) (j := 12) w8162_0012_piece24 w8162_0012_piece25)

theorem batch8162_0000 : Machine.batch 10 1 Numbers.base8162 PriceData.ledger8162 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8162_0000) w8162_0001) w8162_0002) w8162_0003) w8162_0004) w8162_0005) w8162_0006) w8162_0007) w8162_0008) w8162_0009) w8162_0010) w8162_0011) w8162_0012)

end Levine.BookPair.IntegerChecks
