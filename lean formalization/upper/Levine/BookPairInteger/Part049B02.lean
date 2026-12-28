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

private theorem w1381_0000_piece0 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 0=true := by decide +kernel
private theorem w1381_0000_piece1 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 1=true := by decide +kernel
private theorem w1381_0000_piece2 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 2=true := by decide +kernel
private theorem w1381_0000_piece3 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 3=true := by decide +kernel
private theorem w1381_0000 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1381_0000_piece0 w1381_0000_piece1) (join_windows (step := 24) (j := 1) w1381_0000_piece2 w1381_0000_piece3))

private theorem w1381_0001_piece4 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 4=true := by decide +kernel
private theorem w1381_0001_piece5 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 5=true := by decide +kernel
private theorem w1381_0001_piece6 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 6=true := by decide +kernel
private theorem w1381_0001_piece7 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 7=true := by decide +kernel
private theorem w1381_0001 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1381_0001_piece4 w1381_0001_piece5) (join_windows (step := 24) (j := 3) w1381_0001_piece6 w1381_0001_piece7))

private theorem w1381_0002_piece8 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 8=true := by decide +kernel
private theorem w1381_0002_piece9 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 9=true := by decide +kernel
private theorem w1381_0002_piece10 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 10=true := by decide +kernel
private theorem w1381_0002_piece11 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 11=true := by decide +kernel
private theorem w1381_0002 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1381_0002_piece8 w1381_0002_piece9) (join_windows (step := 24) (j := 5) w1381_0002_piece10 w1381_0002_piece11))

private theorem w1381_0003_piece12 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 12=true := by decide +kernel
private theorem w1381_0003_piece13 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 13=true := by decide +kernel
private theorem w1381_0003_piece14 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 14=true := by decide +kernel
private theorem w1381_0003_piece15 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 15=true := by decide +kernel
private theorem w1381_0003 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1381_0003_piece12 w1381_0003_piece13) (join_windows (step := 24) (j := 7) w1381_0003_piece14 w1381_0003_piece15))

private theorem w1381_0004_piece16 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 16=true := by decide +kernel
private theorem w1381_0004_piece17 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 17=true := by decide +kernel
private theorem w1381_0004_piece18 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 18=true := by decide +kernel
private theorem w1381_0004_piece19 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 19=true := by decide +kernel
private theorem w1381_0004 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1381_0004_piece16 w1381_0004_piece17) (join_windows (step := 24) (j := 9) w1381_0004_piece18 w1381_0004_piece19))

private theorem w1381_0005_piece20 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 20=true := by decide +kernel
private theorem w1381_0005_piece21 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 21=true := by decide +kernel
private theorem w1381_0005_piece22 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 22=true := by decide +kernel
private theorem w1381_0005_piece23 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 23=true := by decide +kernel
private theorem w1381_0005 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1381_0005_piece20 w1381_0005_piece21) (join_windows (step := 24) (j := 11) w1381_0005_piece22 w1381_0005_piece23))

private theorem w1381_0006_piece24 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 24=true := by decide +kernel
private theorem w1381_0006_piece25 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 25=true := by decide +kernel
private theorem w1381_0006_piece26 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 26=true := by decide +kernel
private theorem w1381_0006_piece27 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 27=true := by decide +kernel
private theorem w1381_0006 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1381_0006_piece24 w1381_0006_piece25) (join_windows (step := 24) (j := 13) w1381_0006_piece26 w1381_0006_piece27))

private theorem w1381_0007_piece28 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 28=true := by decide +kernel
private theorem w1381_0007_piece29 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 29=true := by decide +kernel
private theorem w1381_0007_piece30 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 30=true := by decide +kernel
private theorem w1381_0007_piece31 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 31=true := by decide +kernel
private theorem w1381_0007 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1381_0007_piece28 w1381_0007_piece29) (join_windows (step := 24) (j := 15) w1381_0007_piece30 w1381_0007_piece31))

private theorem w1381_0008_piece32 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 32=true := by decide +kernel
private theorem w1381_0008_piece33 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 33=true := by decide +kernel
private theorem w1381_0008_piece34 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 34=true := by decide +kernel
private theorem w1381_0008_piece35 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 35=true := by decide +kernel
private theorem w1381_0008 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1381_0008_piece32 w1381_0008_piece33) (join_windows (step := 24) (j := 17) w1381_0008_piece34 w1381_0008_piece35))

private theorem w1381_0009_piece36 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 36=true := by decide +kernel
private theorem w1381_0009_piece37 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 37=true := by decide +kernel
private theorem w1381_0009_piece38 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 38=true := by decide +kernel
private theorem w1381_0009_piece39 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 39=true := by decide +kernel
private theorem w1381_0009 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1381_0009_piece36 w1381_0009_piece37) (join_windows (step := 24) (j := 19) w1381_0009_piece38 w1381_0009_piece39))

private theorem w1381_0010_piece40 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 40=true := by decide +kernel
private theorem w1381_0010_piece41 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 41=true := by decide +kernel
private theorem w1381_0010_piece42 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 42=true := by decide +kernel
private theorem w1381_0010_piece43 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 43=true := by decide +kernel
private theorem w1381_0010 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1381_0010_piece40 w1381_0010_piece41) (join_windows (step := 24) (j := 21) w1381_0010_piece42 w1381_0010_piece43))

private theorem w1381_0011_piece44 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 44=true := by decide +kernel
private theorem w1381_0011_piece45 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 45=true := by decide +kernel
private theorem w1381_0011_piece46 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 46=true := by decide +kernel
private theorem w1381_0011_piece47 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 47=true := by decide +kernel
private theorem w1381_0011 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1381_0011_piece44 w1381_0011_piece45) (join_windows (step := 24) (j := 23) w1381_0011_piece46 w1381_0011_piece47))

private theorem w1381_0012_piece48 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 48=true := by decide +kernel
private theorem w1381_0012_piece49 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 49=true := by decide +kernel
private theorem w1381_0012_piece50 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 50=true := by decide +kernel
private theorem w1381_0012_piece51 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 51=true := by decide +kernel
private theorem w1381_0012 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1381_0012_piece48 w1381_0012_piece49) (join_windows (step := 24) (j := 25) w1381_0012_piece50 w1381_0012_piece51))

private theorem w1381_0013_piece52 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 52=true := by decide +kernel
private theorem w1381_0013_piece53 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 53=true := by decide +kernel
private theorem w1381_0013_piece54 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 54=true := by decide +kernel
private theorem w1381_0013_piece55 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 24 55=true := by decide +kernel
private theorem w1381_0013 : Machine.window 11 0 Numbers.base1381 PriceData.ledger1381 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1381_0013_piece52 w1381_0013_piece53) (join_windows (step := 24) (j := 27) w1381_0013_piece54 w1381_0013_piece55))

theorem batch1381_0000 : Machine.batch 11 0 Numbers.base1381 PriceData.ledger1381 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1381_0000) w1381_0001) w1381_0002) w1381_0003) w1381_0004) w1381_0005) w1381_0006) w1381_0007) w1381_0008) w1381_0009) w1381_0010) w1381_0011) w1381_0012) w1381_0013)

private theorem w1377_0000_piece0 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 0=true := by decide +kernel
private theorem w1377_0000_piece1 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 1=true := by decide +kernel
private theorem w1377_0000_piece2 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 2=true := by decide +kernel
private theorem w1377_0000_piece3 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 3=true := by decide +kernel
private theorem w1377_0000 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1377_0000_piece0 w1377_0000_piece1) (join_windows (step := 24) (j := 1) w1377_0000_piece2 w1377_0000_piece3))

private theorem w1377_0001_piece4 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 4=true := by decide +kernel
private theorem w1377_0001_piece5 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 5=true := by decide +kernel
private theorem w1377_0001_piece6 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 6=true := by decide +kernel
private theorem w1377_0001_piece7 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 7=true := by decide +kernel
private theorem w1377_0001 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1377_0001_piece4 w1377_0001_piece5) (join_windows (step := 24) (j := 3) w1377_0001_piece6 w1377_0001_piece7))

private theorem w1377_0002_piece8 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 8=true := by decide +kernel
private theorem w1377_0002_piece9 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 9=true := by decide +kernel
private theorem w1377_0002_piece10 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 10=true := by decide +kernel
private theorem w1377_0002_piece11 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 11=true := by decide +kernel
private theorem w1377_0002 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1377_0002_piece8 w1377_0002_piece9) (join_windows (step := 24) (j := 5) w1377_0002_piece10 w1377_0002_piece11))

private theorem w1377_0003_piece12 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 12=true := by decide +kernel
private theorem w1377_0003_piece13 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 13=true := by decide +kernel
private theorem w1377_0003_piece14 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 14=true := by decide +kernel
private theorem w1377_0003_piece15 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 15=true := by decide +kernel
private theorem w1377_0003 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1377_0003_piece12 w1377_0003_piece13) (join_windows (step := 24) (j := 7) w1377_0003_piece14 w1377_0003_piece15))

private theorem w1377_0004_piece16 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 16=true := by decide +kernel
private theorem w1377_0004_piece17 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 17=true := by decide +kernel
private theorem w1377_0004_piece18 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 18=true := by decide +kernel
private theorem w1377_0004_piece19 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 19=true := by decide +kernel
private theorem w1377_0004 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1377_0004_piece16 w1377_0004_piece17) (join_windows (step := 24) (j := 9) w1377_0004_piece18 w1377_0004_piece19))

private theorem w1377_0005_piece20 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 20=true := by decide +kernel
private theorem w1377_0005_piece21 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 21=true := by decide +kernel
private theorem w1377_0005_piece22 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 22=true := by decide +kernel
private theorem w1377_0005_piece23 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 23=true := by decide +kernel
private theorem w1377_0005 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1377_0005_piece20 w1377_0005_piece21) (join_windows (step := 24) (j := 11) w1377_0005_piece22 w1377_0005_piece23))

private theorem w1377_0006_piece24 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 24=true := by decide +kernel
private theorem w1377_0006_piece25 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 25=true := by decide +kernel
private theorem w1377_0006_piece26 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 26=true := by decide +kernel
private theorem w1377_0006_piece27 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 27=true := by decide +kernel
private theorem w1377_0006 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1377_0006_piece24 w1377_0006_piece25) (join_windows (step := 24) (j := 13) w1377_0006_piece26 w1377_0006_piece27))

private theorem w1377_0007_piece28 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 28=true := by decide +kernel
private theorem w1377_0007_piece29 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 29=true := by decide +kernel
private theorem w1377_0007_piece30 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 30=true := by decide +kernel
private theorem w1377_0007_piece31 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 31=true := by decide +kernel
private theorem w1377_0007 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1377_0007_piece28 w1377_0007_piece29) (join_windows (step := 24) (j := 15) w1377_0007_piece30 w1377_0007_piece31))

private theorem w1377_0008_piece32 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 32=true := by decide +kernel
private theorem w1377_0008_piece33 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 33=true := by decide +kernel
private theorem w1377_0008_piece34 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 34=true := by decide +kernel
private theorem w1377_0008_piece35 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 35=true := by decide +kernel
private theorem w1377_0008 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1377_0008_piece32 w1377_0008_piece33) (join_windows (step := 24) (j := 17) w1377_0008_piece34 w1377_0008_piece35))

private theorem w1377_0009_piece36 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 36=true := by decide +kernel
private theorem w1377_0009_piece37 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 37=true := by decide +kernel
private theorem w1377_0009_piece38 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 38=true := by decide +kernel
private theorem w1377_0009_piece39 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 39=true := by decide +kernel
private theorem w1377_0009 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1377_0009_piece36 w1377_0009_piece37) (join_windows (step := 24) (j := 19) w1377_0009_piece38 w1377_0009_piece39))

private theorem w1377_0010_piece40 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 40=true := by decide +kernel
private theorem w1377_0010_piece41 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 41=true := by decide +kernel
private theorem w1377_0010_piece42 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 42=true := by decide +kernel
private theorem w1377_0010_piece43 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 43=true := by decide +kernel
private theorem w1377_0010 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1377_0010_piece40 w1377_0010_piece41) (join_windows (step := 24) (j := 21) w1377_0010_piece42 w1377_0010_piece43))

private theorem w1377_0011_piece44 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 44=true := by decide +kernel
private theorem w1377_0011_piece45 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 45=true := by decide +kernel
private theorem w1377_0011_piece46 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 46=true := by decide +kernel
private theorem w1377_0011_piece47 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 47=true := by decide +kernel
private theorem w1377_0011 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1377_0011_piece44 w1377_0011_piece45) (join_windows (step := 24) (j := 23) w1377_0011_piece46 w1377_0011_piece47))

private theorem w1377_0012_piece48 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 48=true := by decide +kernel
private theorem w1377_0012_piece49 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 49=true := by decide +kernel
private theorem w1377_0012_piece50 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 50=true := by decide +kernel
private theorem w1377_0012_piece51 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 51=true := by decide +kernel
private theorem w1377_0012 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1377_0012_piece48 w1377_0012_piece49) (join_windows (step := 24) (j := 25) w1377_0012_piece50 w1377_0012_piece51))

private theorem w1377_0013_piece52 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 52=true := by decide +kernel
private theorem w1377_0013_piece53 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 53=true := by decide +kernel
private theorem w1377_0013_piece54 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 54=true := by decide +kernel
private theorem w1377_0013_piece55 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 24 55=true := by decide +kernel
private theorem w1377_0013 : Machine.window 11 0 Numbers.base1377 PriceData.ledger1377 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1377_0013_piece52 w1377_0013_piece53) (join_windows (step := 24) (j := 27) w1377_0013_piece54 w1377_0013_piece55))

theorem batch1377_0000 : Machine.batch 11 0 Numbers.base1377 PriceData.ledger1377 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1377_0000) w1377_0001) w1377_0002) w1377_0003) w1377_0004) w1377_0005) w1377_0006) w1377_0007) w1377_0008) w1377_0009) w1377_0010) w1377_0011) w1377_0012) w1377_0013)

private theorem w1387_0000_piece0 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 0=true := by decide +kernel
private theorem w1387_0000_piece1 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 1=true := by decide +kernel
private theorem w1387_0000_piece2 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 2=true := by decide +kernel
private theorem w1387_0000_piece3 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 3=true := by decide +kernel
private theorem w1387_0000 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1387_0000_piece0 w1387_0000_piece1) (join_windows (step := 24) (j := 1) w1387_0000_piece2 w1387_0000_piece3))

private theorem w1387_0001_piece4 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 4=true := by decide +kernel
private theorem w1387_0001_piece5 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 5=true := by decide +kernel
private theorem w1387_0001_piece6 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 6=true := by decide +kernel
private theorem w1387_0001_piece7 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 7=true := by decide +kernel
private theorem w1387_0001 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1387_0001_piece4 w1387_0001_piece5) (join_windows (step := 24) (j := 3) w1387_0001_piece6 w1387_0001_piece7))

private theorem w1387_0002_piece8 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 8=true := by decide +kernel
private theorem w1387_0002_piece9 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 9=true := by decide +kernel
private theorem w1387_0002_piece10 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 10=true := by decide +kernel
private theorem w1387_0002_piece11 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 11=true := by decide +kernel
private theorem w1387_0002 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1387_0002_piece8 w1387_0002_piece9) (join_windows (step := 24) (j := 5) w1387_0002_piece10 w1387_0002_piece11))

private theorem w1387_0003_piece12 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 12=true := by decide +kernel
private theorem w1387_0003_piece13 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 13=true := by decide +kernel
private theorem w1387_0003_piece14 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 14=true := by decide +kernel
private theorem w1387_0003_piece15 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 15=true := by decide +kernel
private theorem w1387_0003 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1387_0003_piece12 w1387_0003_piece13) (join_windows (step := 24) (j := 7) w1387_0003_piece14 w1387_0003_piece15))

private theorem w1387_0004_piece16 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 16=true := by decide +kernel
private theorem w1387_0004_piece17 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 17=true := by decide +kernel
private theorem w1387_0004_piece18 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 18=true := by decide +kernel
private theorem w1387_0004_piece19 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 19=true := by decide +kernel
private theorem w1387_0004 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1387_0004_piece16 w1387_0004_piece17) (join_windows (step := 24) (j := 9) w1387_0004_piece18 w1387_0004_piece19))

private theorem w1387_0005_piece20 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 20=true := by decide +kernel
private theorem w1387_0005_piece21 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 21=true := by decide +kernel
private theorem w1387_0005_piece22 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 22=true := by decide +kernel
private theorem w1387_0005_piece23 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 23=true := by decide +kernel
private theorem w1387_0005 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1387_0005_piece20 w1387_0005_piece21) (join_windows (step := 24) (j := 11) w1387_0005_piece22 w1387_0005_piece23))

private theorem w1387_0006_piece24 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 24=true := by decide +kernel
private theorem w1387_0006_piece25 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 25=true := by decide +kernel
private theorem w1387_0006_piece26 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 26=true := by decide +kernel
private theorem w1387_0006_piece27 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 27=true := by decide +kernel
private theorem w1387_0006 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1387_0006_piece24 w1387_0006_piece25) (join_windows (step := 24) (j := 13) w1387_0006_piece26 w1387_0006_piece27))

private theorem w1387_0007_piece28 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 28=true := by decide +kernel
private theorem w1387_0007_piece29 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 29=true := by decide +kernel
private theorem w1387_0007_piece30 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 30=true := by decide +kernel
private theorem w1387_0007_piece31 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 31=true := by decide +kernel
private theorem w1387_0007 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1387_0007_piece28 w1387_0007_piece29) (join_windows (step := 24) (j := 15) w1387_0007_piece30 w1387_0007_piece31))

private theorem w1387_0008_piece32 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 32=true := by decide +kernel
private theorem w1387_0008_piece33 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 33=true := by decide +kernel
private theorem w1387_0008_piece34 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 34=true := by decide +kernel
private theorem w1387_0008_piece35 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 35=true := by decide +kernel
private theorem w1387_0008 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1387_0008_piece32 w1387_0008_piece33) (join_windows (step := 24) (j := 17) w1387_0008_piece34 w1387_0008_piece35))

private theorem w1387_0009_piece36 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 36=true := by decide +kernel
private theorem w1387_0009_piece37 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 37=true := by decide +kernel
private theorem w1387_0009_piece38 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 38=true := by decide +kernel
private theorem w1387_0009_piece39 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 39=true := by decide +kernel
private theorem w1387_0009 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1387_0009_piece36 w1387_0009_piece37) (join_windows (step := 24) (j := 19) w1387_0009_piece38 w1387_0009_piece39))

private theorem w1387_0010_piece40 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 40=true := by decide +kernel
private theorem w1387_0010_piece41 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 41=true := by decide +kernel
private theorem w1387_0010_piece42 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 42=true := by decide +kernel
private theorem w1387_0010_piece43 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 43=true := by decide +kernel
private theorem w1387_0010 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1387_0010_piece40 w1387_0010_piece41) (join_windows (step := 24) (j := 21) w1387_0010_piece42 w1387_0010_piece43))

private theorem w1387_0011_piece44 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 44=true := by decide +kernel
private theorem w1387_0011_piece45 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 45=true := by decide +kernel
private theorem w1387_0011_piece46 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 46=true := by decide +kernel
private theorem w1387_0011_piece47 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 47=true := by decide +kernel
private theorem w1387_0011 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1387_0011_piece44 w1387_0011_piece45) (join_windows (step := 24) (j := 23) w1387_0011_piece46 w1387_0011_piece47))

private theorem w1387_0012_piece48 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 48=true := by decide +kernel
private theorem w1387_0012_piece49 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 49=true := by decide +kernel
private theorem w1387_0012_piece50 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 50=true := by decide +kernel
private theorem w1387_0012_piece51 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 51=true := by decide +kernel
private theorem w1387_0012 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1387_0012_piece48 w1387_0012_piece49) (join_windows (step := 24) (j := 25) w1387_0012_piece50 w1387_0012_piece51))

private theorem w1387_0013_piece52 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 52=true := by decide +kernel
private theorem w1387_0013_piece53 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 53=true := by decide +kernel
private theorem w1387_0013_piece54 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 54=true := by decide +kernel
private theorem w1387_0013_piece55 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 55=true := by decide +kernel
private theorem w1387_0013 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1387_0013_piece52 w1387_0013_piece53) (join_windows (step := 24) (j := 27) w1387_0013_piece54 w1387_0013_piece55))

private theorem w1387_0014_piece56 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 56=true := by decide +kernel
private theorem w1387_0014_piece57 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 57=true := by decide +kernel
private theorem w1387_0014_piece58 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 58=true := by decide +kernel
private theorem w1387_0014_piece59 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 59=true := by decide +kernel
private theorem w1387_0014 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w1387_0014_piece56 w1387_0014_piece57) (join_windows (step := 24) (j := 29) w1387_0014_piece58 w1387_0014_piece59))

private theorem w1387_0015_piece60 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 60=true := by decide +kernel
private theorem w1387_0015_piece61 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 61=true := by decide +kernel
private theorem w1387_0015_piece62 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 62=true := by decide +kernel
private theorem w1387_0015_piece63 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 24 63=true := by decide +kernel
private theorem w1387_0015 : Machine.window 11 0 Numbers.base1387 PriceData.ledger1387 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w1387_0015_piece60 w1387_0015_piece61) (join_windows (step := 24) (j := 31) w1387_0015_piece62 w1387_0015_piece63))

theorem batch1387_0000 : Machine.batch 11 0 Numbers.base1387 PriceData.ledger1387 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1387_0000) w1387_0001) w1387_0002) w1387_0003) w1387_0004) w1387_0005) w1387_0006) w1387_0007) w1387_0008) w1387_0009) w1387_0010) w1387_0011) w1387_0012) w1387_0013) w1387_0014) w1387_0015)

private theorem w1388_0000_piece0 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 0=true := by decide +kernel
private theorem w1388_0000_piece1 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 1=true := by decide +kernel
private theorem w1388_0000_piece2 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 2=true := by decide +kernel
private theorem w1388_0000_piece3 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 3=true := by decide +kernel
private theorem w1388_0000 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1388_0000_piece0 w1388_0000_piece1) (join_windows (step := 24) (j := 1) w1388_0000_piece2 w1388_0000_piece3))

private theorem w1388_0001_piece4 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 4=true := by decide +kernel
private theorem w1388_0001_piece5 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 5=true := by decide +kernel
private theorem w1388_0001_piece6 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 6=true := by decide +kernel
private theorem w1388_0001_piece7 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 7=true := by decide +kernel
private theorem w1388_0001 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1388_0001_piece4 w1388_0001_piece5) (join_windows (step := 24) (j := 3) w1388_0001_piece6 w1388_0001_piece7))

private theorem w1388_0002_piece8 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 8=true := by decide +kernel
private theorem w1388_0002_piece9 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 9=true := by decide +kernel
private theorem w1388_0002_piece10 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 10=true := by decide +kernel
private theorem w1388_0002_piece11 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 11=true := by decide +kernel
private theorem w1388_0002 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1388_0002_piece8 w1388_0002_piece9) (join_windows (step := 24) (j := 5) w1388_0002_piece10 w1388_0002_piece11))

private theorem w1388_0003_piece12 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 12=true := by decide +kernel
private theorem w1388_0003_piece13 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 13=true := by decide +kernel
private theorem w1388_0003_piece14 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 14=true := by decide +kernel
private theorem w1388_0003_piece15 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 15=true := by decide +kernel
private theorem w1388_0003 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1388_0003_piece12 w1388_0003_piece13) (join_windows (step := 24) (j := 7) w1388_0003_piece14 w1388_0003_piece15))

private theorem w1388_0004_piece16 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 16=true := by decide +kernel
private theorem w1388_0004_piece17 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 17=true := by decide +kernel
private theorem w1388_0004_piece18 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 18=true := by decide +kernel
private theorem w1388_0004_piece19 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 19=true := by decide +kernel
private theorem w1388_0004 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1388_0004_piece16 w1388_0004_piece17) (join_windows (step := 24) (j := 9) w1388_0004_piece18 w1388_0004_piece19))

private theorem w1388_0005_piece20 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 20=true := by decide +kernel
private theorem w1388_0005_piece21 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 21=true := by decide +kernel
private theorem w1388_0005_piece22 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 22=true := by decide +kernel
private theorem w1388_0005_piece23 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 23=true := by decide +kernel
private theorem w1388_0005 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1388_0005_piece20 w1388_0005_piece21) (join_windows (step := 24) (j := 11) w1388_0005_piece22 w1388_0005_piece23))

private theorem w1388_0006_piece24 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 24=true := by decide +kernel
private theorem w1388_0006_piece25 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 25=true := by decide +kernel
private theorem w1388_0006_piece26 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 26=true := by decide +kernel
private theorem w1388_0006_piece27 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 27=true := by decide +kernel
private theorem w1388_0006 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1388_0006_piece24 w1388_0006_piece25) (join_windows (step := 24) (j := 13) w1388_0006_piece26 w1388_0006_piece27))

private theorem w1388_0007_piece28 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 28=true := by decide +kernel
private theorem w1388_0007_piece29 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 29=true := by decide +kernel
private theorem w1388_0007_piece30 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 30=true := by decide +kernel
private theorem w1388_0007_piece31 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 31=true := by decide +kernel
private theorem w1388_0007 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1388_0007_piece28 w1388_0007_piece29) (join_windows (step := 24) (j := 15) w1388_0007_piece30 w1388_0007_piece31))

private theorem w1388_0008_piece32 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 32=true := by decide +kernel
private theorem w1388_0008_piece33 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 33=true := by decide +kernel
private theorem w1388_0008_piece34 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 34=true := by decide +kernel
private theorem w1388_0008_piece35 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 35=true := by decide +kernel
private theorem w1388_0008 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1388_0008_piece32 w1388_0008_piece33) (join_windows (step := 24) (j := 17) w1388_0008_piece34 w1388_0008_piece35))

private theorem w1388_0009_piece36 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 36=true := by decide +kernel
private theorem w1388_0009_piece37 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 37=true := by decide +kernel
private theorem w1388_0009_piece38 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 38=true := by decide +kernel
private theorem w1388_0009_piece39 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 39=true := by decide +kernel
private theorem w1388_0009 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1388_0009_piece36 w1388_0009_piece37) (join_windows (step := 24) (j := 19) w1388_0009_piece38 w1388_0009_piece39))

private theorem w1388_0010_piece40 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 40=true := by decide +kernel
private theorem w1388_0010_piece41 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 41=true := by decide +kernel
private theorem w1388_0010_piece42 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 42=true := by decide +kernel
private theorem w1388_0010_piece43 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 43=true := by decide +kernel
private theorem w1388_0010 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1388_0010_piece40 w1388_0010_piece41) (join_windows (step := 24) (j := 21) w1388_0010_piece42 w1388_0010_piece43))

private theorem w1388_0011_piece44 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 44=true := by decide +kernel
private theorem w1388_0011_piece45 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 45=true := by decide +kernel
private theorem w1388_0011_piece46 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 46=true := by decide +kernel
private theorem w1388_0011_piece47 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 47=true := by decide +kernel
private theorem w1388_0011 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1388_0011_piece44 w1388_0011_piece45) (join_windows (step := 24) (j := 23) w1388_0011_piece46 w1388_0011_piece47))

private theorem w1388_0012_piece48 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 48=true := by decide +kernel
private theorem w1388_0012_piece49 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 49=true := by decide +kernel
private theorem w1388_0012_piece50 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 50=true := by decide +kernel
private theorem w1388_0012_piece51 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 51=true := by decide +kernel
private theorem w1388_0012 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1388_0012_piece48 w1388_0012_piece49) (join_windows (step := 24) (j := 25) w1388_0012_piece50 w1388_0012_piece51))

private theorem w1388_0013_piece52 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 52=true := by decide +kernel
private theorem w1388_0013_piece53 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 53=true := by decide +kernel
private theorem w1388_0013_piece54 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 54=true := by decide +kernel
private theorem w1388_0013_piece55 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 55=true := by decide +kernel
private theorem w1388_0013 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1388_0013_piece52 w1388_0013_piece53) (join_windows (step := 24) (j := 27) w1388_0013_piece54 w1388_0013_piece55))

private theorem w1388_0014_piece56 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 56=true := by decide +kernel
private theorem w1388_0014_piece57 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 57=true := by decide +kernel
private theorem w1388_0014_piece58 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 58=true := by decide +kernel
private theorem w1388_0014_piece59 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 59=true := by decide +kernel
private theorem w1388_0014 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w1388_0014_piece56 w1388_0014_piece57) (join_windows (step := 24) (j := 29) w1388_0014_piece58 w1388_0014_piece59))

private theorem w1388_0015_piece60 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 60=true := by decide +kernel
private theorem w1388_0015_piece61 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 61=true := by decide +kernel
private theorem w1388_0015_piece62 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 62=true := by decide +kernel
private theorem w1388_0015_piece63 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 63=true := by decide +kernel
private theorem w1388_0015 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w1388_0015_piece60 w1388_0015_piece61) (join_windows (step := 24) (j := 31) w1388_0015_piece62 w1388_0015_piece63))

private theorem w1388_0016_piece64 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 64=true := by decide +kernel
private theorem w1388_0016_piece65 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 65=true := by decide +kernel
private theorem w1388_0016_piece66 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 66=true := by decide +kernel
private theorem w1388_0016_piece67 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 24 67=true := by decide +kernel
private theorem w1388_0016 : Machine.window 11 0 Numbers.base1388 PriceData.ledger1388 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w1388_0016_piece64 w1388_0016_piece65) (join_windows (step := 24) (j := 33) w1388_0016_piece66 w1388_0016_piece67))

theorem batch1388_0000 : Machine.batch 11 0 Numbers.base1388 PriceData.ledger1388 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1388_0000) w1388_0001) w1388_0002) w1388_0003) w1388_0004) w1388_0005) w1388_0006) w1388_0007) w1388_0008) w1388_0009) w1388_0010) w1388_0011) w1388_0012) w1388_0013) w1388_0014) w1388_0015) w1388_0016)

end Levine.BookPair.IntegerChecks
