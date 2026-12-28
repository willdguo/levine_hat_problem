import Levine.BookPairNumbers.Part016
import Levine.BookPairPriceData.Part016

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

private theorem w0053_0000_piece0 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 0=true := by decide +kernel
private theorem w0053_0000_piece1 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 1=true := by decide +kernel
private theorem w0053_0000_piece2 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 2=true := by decide +kernel
private theorem w0053_0000_piece3 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 3=true := by decide +kernel
private theorem w0053_0000 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0053_0000_piece0 w0053_0000_piece1) (join_windows (step := 24) (j := 1) w0053_0000_piece2 w0053_0000_piece3))

private theorem w0053_0001_piece4 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 4=true := by decide +kernel
private theorem w0053_0001_piece5 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 5=true := by decide +kernel
private theorem w0053_0001_piece6 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 6=true := by decide +kernel
private theorem w0053_0001_piece7 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 7=true := by decide +kernel
private theorem w0053_0001 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0053_0001_piece4 w0053_0001_piece5) (join_windows (step := 24) (j := 3) w0053_0001_piece6 w0053_0001_piece7))

private theorem w0053_0002_piece8 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 8=true := by decide +kernel
private theorem w0053_0002_piece9 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 9=true := by decide +kernel
private theorem w0053_0002_piece10 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 10=true := by decide +kernel
private theorem w0053_0002_piece11 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 11=true := by decide +kernel
private theorem w0053_0002 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0053_0002_piece8 w0053_0002_piece9) (join_windows (step := 24) (j := 5) w0053_0002_piece10 w0053_0002_piece11))

private theorem w0053_0003_piece12 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 12=true := by decide +kernel
private theorem w0053_0003_piece13 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 13=true := by decide +kernel
private theorem w0053_0003_piece14 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 14=true := by decide +kernel
private theorem w0053_0003_piece15 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 15=true := by decide +kernel
private theorem w0053_0003 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0053_0003_piece12 w0053_0003_piece13) (join_windows (step := 24) (j := 7) w0053_0003_piece14 w0053_0003_piece15))

private theorem w0053_0004_piece16 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 16=true := by decide +kernel
private theorem w0053_0004_piece17 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 17=true := by decide +kernel
private theorem w0053_0004_piece18 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 18=true := by decide +kernel
private theorem w0053_0004_piece19 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 19=true := by decide +kernel
private theorem w0053_0004 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0053_0004_piece16 w0053_0004_piece17) (join_windows (step := 24) (j := 9) w0053_0004_piece18 w0053_0004_piece19))

private theorem w0053_0005_piece20 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 20=true := by decide +kernel
private theorem w0053_0005_piece21 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 21=true := by decide +kernel
private theorem w0053_0005_piece22 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 22=true := by decide +kernel
private theorem w0053_0005_piece23 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 23=true := by decide +kernel
private theorem w0053_0005 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0053_0005_piece20 w0053_0005_piece21) (join_windows (step := 24) (j := 11) w0053_0005_piece22 w0053_0005_piece23))

private theorem w0053_0006_piece24 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 24=true := by decide +kernel
private theorem w0053_0006_piece25 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 25=true := by decide +kernel
private theorem w0053_0006_piece26 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 26=true := by decide +kernel
private theorem w0053_0006_piece27 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 27=true := by decide +kernel
private theorem w0053_0006 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0053_0006_piece24 w0053_0006_piece25) (join_windows (step := 24) (j := 13) w0053_0006_piece26 w0053_0006_piece27))

private theorem w0053_0007_piece28 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 28=true := by decide +kernel
private theorem w0053_0007_piece29 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 29=true := by decide +kernel
private theorem w0053_0007_piece30 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 30=true := by decide +kernel
private theorem w0053_0007_piece31 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 31=true := by decide +kernel
private theorem w0053_0007 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0053_0007_piece28 w0053_0007_piece29) (join_windows (step := 24) (j := 15) w0053_0007_piece30 w0053_0007_piece31))

private theorem w0053_0008_piece32 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 32=true := by decide +kernel
private theorem w0053_0008_piece33 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 33=true := by decide +kernel
private theorem w0053_0008_piece34 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 34=true := by decide +kernel
private theorem w0053_0008_piece35 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 35=true := by decide +kernel
private theorem w0053_0008 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0053_0008_piece32 w0053_0008_piece33) (join_windows (step := 24) (j := 17) w0053_0008_piece34 w0053_0008_piece35))

private theorem w0053_0009_piece36 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 36=true := by decide +kernel
private theorem w0053_0009_piece37 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 37=true := by decide +kernel
private theorem w0053_0009_piece38 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 38=true := by decide +kernel
private theorem w0053_0009_piece39 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 39=true := by decide +kernel
private theorem w0053_0009 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0053_0009_piece36 w0053_0009_piece37) (join_windows (step := 24) (j := 19) w0053_0009_piece38 w0053_0009_piece39))

private theorem w0053_0010_piece40 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 40=true := by decide +kernel
private theorem w0053_0010_piece41 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 41=true := by decide +kernel
private theorem w0053_0010_piece42 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 42=true := by decide +kernel
private theorem w0053_0010_piece43 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 43=true := by decide +kernel
private theorem w0053_0010 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0053_0010_piece40 w0053_0010_piece41) (join_windows (step := 24) (j := 21) w0053_0010_piece42 w0053_0010_piece43))

private theorem w0053_0011_piece44 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 44=true := by decide +kernel
private theorem w0053_0011_piece45 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 45=true := by decide +kernel
private theorem w0053_0011_piece46 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 46=true := by decide +kernel
private theorem w0053_0011_piece47 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 24 47=true := by decide +kernel
private theorem w0053_0011 : Machine.window 11 0 Numbers.base0053 PriceData.ledger0053 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0053_0011_piece44 w0053_0011_piece45) (join_windows (step := 24) (j := 23) w0053_0011_piece46 w0053_0011_piece47))

theorem batch0053_0000 : Machine.batch 11 0 Numbers.base0053 PriceData.ledger0053 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0053_0000) w0053_0001) w0053_0002) w0053_0003) w0053_0004) w0053_0005) w0053_0006) w0053_0007) w0053_0008) w0053_0009) w0053_0010) w0053_0011)

private theorem w0055_0000_piece0 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 0=true := by decide +kernel
private theorem w0055_0000_piece1 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 1=true := by decide +kernel
private theorem w0055_0000_piece2 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 2=true := by decide +kernel
private theorem w0055_0000_piece3 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 3=true := by decide +kernel
private theorem w0055_0000 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0055_0000_piece0 w0055_0000_piece1) (join_windows (step := 24) (j := 1) w0055_0000_piece2 w0055_0000_piece3))

private theorem w0055_0001_piece4 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 4=true := by decide +kernel
private theorem w0055_0001_piece5 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 5=true := by decide +kernel
private theorem w0055_0001_piece6 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 6=true := by decide +kernel
private theorem w0055_0001_piece7 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 7=true := by decide +kernel
private theorem w0055_0001 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0055_0001_piece4 w0055_0001_piece5) (join_windows (step := 24) (j := 3) w0055_0001_piece6 w0055_0001_piece7))

private theorem w0055_0002_piece8 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 8=true := by decide +kernel
private theorem w0055_0002_piece9 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 9=true := by decide +kernel
private theorem w0055_0002_piece10 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 10=true := by decide +kernel
private theorem w0055_0002_piece11 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 11=true := by decide +kernel
private theorem w0055_0002 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0055_0002_piece8 w0055_0002_piece9) (join_windows (step := 24) (j := 5) w0055_0002_piece10 w0055_0002_piece11))

private theorem w0055_0003_piece12 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 12=true := by decide +kernel
private theorem w0055_0003_piece13 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 13=true := by decide +kernel
private theorem w0055_0003_piece14 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 14=true := by decide +kernel
private theorem w0055_0003_piece15 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 15=true := by decide +kernel
private theorem w0055_0003 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0055_0003_piece12 w0055_0003_piece13) (join_windows (step := 24) (j := 7) w0055_0003_piece14 w0055_0003_piece15))

private theorem w0055_0004_piece16 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 16=true := by decide +kernel
private theorem w0055_0004_piece17 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 17=true := by decide +kernel
private theorem w0055_0004_piece18 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 18=true := by decide +kernel
private theorem w0055_0004_piece19 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 19=true := by decide +kernel
private theorem w0055_0004 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0055_0004_piece16 w0055_0004_piece17) (join_windows (step := 24) (j := 9) w0055_0004_piece18 w0055_0004_piece19))

private theorem w0055_0005_piece20 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 20=true := by decide +kernel
private theorem w0055_0005_piece21 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 21=true := by decide +kernel
private theorem w0055_0005_piece22 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 22=true := by decide +kernel
private theorem w0055_0005_piece23 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 23=true := by decide +kernel
private theorem w0055_0005 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0055_0005_piece20 w0055_0005_piece21) (join_windows (step := 24) (j := 11) w0055_0005_piece22 w0055_0005_piece23))

private theorem w0055_0006_piece24 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 24=true := by decide +kernel
private theorem w0055_0006_piece25 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 25=true := by decide +kernel
private theorem w0055_0006_piece26 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 26=true := by decide +kernel
private theorem w0055_0006_piece27 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 27=true := by decide +kernel
private theorem w0055_0006 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0055_0006_piece24 w0055_0006_piece25) (join_windows (step := 24) (j := 13) w0055_0006_piece26 w0055_0006_piece27))

private theorem w0055_0007_piece28 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 28=true := by decide +kernel
private theorem w0055_0007_piece29 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 29=true := by decide +kernel
private theorem w0055_0007_piece30 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 30=true := by decide +kernel
private theorem w0055_0007_piece31 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 31=true := by decide +kernel
private theorem w0055_0007 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0055_0007_piece28 w0055_0007_piece29) (join_windows (step := 24) (j := 15) w0055_0007_piece30 w0055_0007_piece31))

private theorem w0055_0008_piece32 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 32=true := by decide +kernel
private theorem w0055_0008_piece33 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 33=true := by decide +kernel
private theorem w0055_0008_piece34 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 34=true := by decide +kernel
private theorem w0055_0008_piece35 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 35=true := by decide +kernel
private theorem w0055_0008 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0055_0008_piece32 w0055_0008_piece33) (join_windows (step := 24) (j := 17) w0055_0008_piece34 w0055_0008_piece35))

private theorem w0055_0009_piece36 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 36=true := by decide +kernel
private theorem w0055_0009_piece37 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 37=true := by decide +kernel
private theorem w0055_0009_piece38 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 38=true := by decide +kernel
private theorem w0055_0009_piece39 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 39=true := by decide +kernel
private theorem w0055_0009 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0055_0009_piece36 w0055_0009_piece37) (join_windows (step := 24) (j := 19) w0055_0009_piece38 w0055_0009_piece39))

private theorem w0055_0010_piece40 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 40=true := by decide +kernel
private theorem w0055_0010_piece41 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 41=true := by decide +kernel
private theorem w0055_0010_piece42 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 42=true := by decide +kernel
private theorem w0055_0010_piece43 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 43=true := by decide +kernel
private theorem w0055_0010 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0055_0010_piece40 w0055_0010_piece41) (join_windows (step := 24) (j := 21) w0055_0010_piece42 w0055_0010_piece43))

private theorem w0055_0011_piece44 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 44=true := by decide +kernel
private theorem w0055_0011_piece45 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 45=true := by decide +kernel
private theorem w0055_0011_piece46 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 46=true := by decide +kernel
private theorem w0055_0011_piece47 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 24 47=true := by decide +kernel
private theorem w0055_0011 : Machine.window 11 0 Numbers.base0055 PriceData.ledger0055 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0055_0011_piece44 w0055_0011_piece45) (join_windows (step := 24) (j := 23) w0055_0011_piece46 w0055_0011_piece47))

theorem batch0055_0000 : Machine.batch 11 0 Numbers.base0055 PriceData.ledger0055 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0055_0000) w0055_0001) w0055_0002) w0055_0003) w0055_0004) w0055_0005) w0055_0006) w0055_0007) w0055_0008) w0055_0009) w0055_0010) w0055_0011)

private theorem w0057_0000_piece0 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 0=true := by decide +kernel
private theorem w0057_0000_piece1 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 1=true := by decide +kernel
private theorem w0057_0000_piece2 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 2=true := by decide +kernel
private theorem w0057_0000_piece3 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 3=true := by decide +kernel
private theorem w0057_0000 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0057_0000_piece0 w0057_0000_piece1) (join_windows (step := 24) (j := 1) w0057_0000_piece2 w0057_0000_piece3))

private theorem w0057_0001_piece4 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 4=true := by decide +kernel
private theorem w0057_0001_piece5 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 5=true := by decide +kernel
private theorem w0057_0001_piece6 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 6=true := by decide +kernel
private theorem w0057_0001_piece7 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 7=true := by decide +kernel
private theorem w0057_0001 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0057_0001_piece4 w0057_0001_piece5) (join_windows (step := 24) (j := 3) w0057_0001_piece6 w0057_0001_piece7))

private theorem w0057_0002_piece8 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 8=true := by decide +kernel
private theorem w0057_0002_piece9 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 9=true := by decide +kernel
private theorem w0057_0002_piece10 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 10=true := by decide +kernel
private theorem w0057_0002_piece11 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 11=true := by decide +kernel
private theorem w0057_0002 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0057_0002_piece8 w0057_0002_piece9) (join_windows (step := 24) (j := 5) w0057_0002_piece10 w0057_0002_piece11))

private theorem w0057_0003_piece12 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 12=true := by decide +kernel
private theorem w0057_0003_piece13 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 13=true := by decide +kernel
private theorem w0057_0003_piece14 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 14=true := by decide +kernel
private theorem w0057_0003_piece15 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 15=true := by decide +kernel
private theorem w0057_0003 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0057_0003_piece12 w0057_0003_piece13) (join_windows (step := 24) (j := 7) w0057_0003_piece14 w0057_0003_piece15))

private theorem w0057_0004_piece16 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 16=true := by decide +kernel
private theorem w0057_0004_piece17 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 17=true := by decide +kernel
private theorem w0057_0004_piece18 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 18=true := by decide +kernel
private theorem w0057_0004_piece19 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 19=true := by decide +kernel
private theorem w0057_0004 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0057_0004_piece16 w0057_0004_piece17) (join_windows (step := 24) (j := 9) w0057_0004_piece18 w0057_0004_piece19))

private theorem w0057_0005_piece20 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 20=true := by decide +kernel
private theorem w0057_0005_piece21 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 21=true := by decide +kernel
private theorem w0057_0005_piece22 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 22=true := by decide +kernel
private theorem w0057_0005_piece23 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 23=true := by decide +kernel
private theorem w0057_0005 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0057_0005_piece20 w0057_0005_piece21) (join_windows (step := 24) (j := 11) w0057_0005_piece22 w0057_0005_piece23))

private theorem w0057_0006_piece24 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 24=true := by decide +kernel
private theorem w0057_0006_piece25 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 25=true := by decide +kernel
private theorem w0057_0006_piece26 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 26=true := by decide +kernel
private theorem w0057_0006_piece27 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 27=true := by decide +kernel
private theorem w0057_0006 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0057_0006_piece24 w0057_0006_piece25) (join_windows (step := 24) (j := 13) w0057_0006_piece26 w0057_0006_piece27))

private theorem w0057_0007_piece28 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 28=true := by decide +kernel
private theorem w0057_0007_piece29 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 29=true := by decide +kernel
private theorem w0057_0007_piece30 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 30=true := by decide +kernel
private theorem w0057_0007_piece31 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 31=true := by decide +kernel
private theorem w0057_0007 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0057_0007_piece28 w0057_0007_piece29) (join_windows (step := 24) (j := 15) w0057_0007_piece30 w0057_0007_piece31))

private theorem w0057_0008_piece32 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 32=true := by decide +kernel
private theorem w0057_0008_piece33 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 33=true := by decide +kernel
private theorem w0057_0008_piece34 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 34=true := by decide +kernel
private theorem w0057_0008_piece35 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 35=true := by decide +kernel
private theorem w0057_0008 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0057_0008_piece32 w0057_0008_piece33) (join_windows (step := 24) (j := 17) w0057_0008_piece34 w0057_0008_piece35))

private theorem w0057_0009_piece36 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 36=true := by decide +kernel
private theorem w0057_0009_piece37 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 37=true := by decide +kernel
private theorem w0057_0009_piece38 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 38=true := by decide +kernel
private theorem w0057_0009_piece39 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 39=true := by decide +kernel
private theorem w0057_0009 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0057_0009_piece36 w0057_0009_piece37) (join_windows (step := 24) (j := 19) w0057_0009_piece38 w0057_0009_piece39))

private theorem w0057_0010_piece40 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 40=true := by decide +kernel
private theorem w0057_0010_piece41 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 41=true := by decide +kernel
private theorem w0057_0010_piece42 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 42=true := by decide +kernel
private theorem w0057_0010_piece43 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 43=true := by decide +kernel
private theorem w0057_0010 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0057_0010_piece40 w0057_0010_piece41) (join_windows (step := 24) (j := 21) w0057_0010_piece42 w0057_0010_piece43))

private theorem w0057_0011_piece44 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 44=true := by decide +kernel
private theorem w0057_0011_piece45 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 45=true := by decide +kernel
private theorem w0057_0011_piece46 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 46=true := by decide +kernel
private theorem w0057_0011_piece47 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 24 47=true := by decide +kernel
private theorem w0057_0011 : Machine.window 11 0 Numbers.base0057 PriceData.ledger0057 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0057_0011_piece44 w0057_0011_piece45) (join_windows (step := 24) (j := 23) w0057_0011_piece46 w0057_0011_piece47))

theorem batch0057_0000 : Machine.batch 11 0 Numbers.base0057 PriceData.ledger0057 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0057_0000) w0057_0001) w0057_0002) w0057_0003) w0057_0004) w0057_0005) w0057_0006) w0057_0007) w0057_0008) w0057_0009) w0057_0010) w0057_0011)

private theorem w0052_0000_piece0 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 0=true := by decide +kernel
private theorem w0052_0000_piece1 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 1=true := by decide +kernel
private theorem w0052_0000_piece2 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 2=true := by decide +kernel
private theorem w0052_0000_piece3 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 3=true := by decide +kernel
private theorem w0052_0000 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0052_0000_piece0 w0052_0000_piece1) (join_windows (step := 24) (j := 1) w0052_0000_piece2 w0052_0000_piece3))

private theorem w0052_0001_piece4 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 4=true := by decide +kernel
private theorem w0052_0001_piece5 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 5=true := by decide +kernel
private theorem w0052_0001_piece6 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 6=true := by decide +kernel
private theorem w0052_0001_piece7 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 7=true := by decide +kernel
private theorem w0052_0001 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0052_0001_piece4 w0052_0001_piece5) (join_windows (step := 24) (j := 3) w0052_0001_piece6 w0052_0001_piece7))

private theorem w0052_0002_piece8 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 8=true := by decide +kernel
private theorem w0052_0002_piece9 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 9=true := by decide +kernel
private theorem w0052_0002_piece10 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 10=true := by decide +kernel
private theorem w0052_0002_piece11 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 11=true := by decide +kernel
private theorem w0052_0002 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0052_0002_piece8 w0052_0002_piece9) (join_windows (step := 24) (j := 5) w0052_0002_piece10 w0052_0002_piece11))

private theorem w0052_0003_piece12 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 12=true := by decide +kernel
private theorem w0052_0003_piece13 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 13=true := by decide +kernel
private theorem w0052_0003_piece14 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 14=true := by decide +kernel
private theorem w0052_0003_piece15 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 15=true := by decide +kernel
private theorem w0052_0003 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0052_0003_piece12 w0052_0003_piece13) (join_windows (step := 24) (j := 7) w0052_0003_piece14 w0052_0003_piece15))

private theorem w0052_0004_piece16 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 16=true := by decide +kernel
private theorem w0052_0004_piece17 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 17=true := by decide +kernel
private theorem w0052_0004_piece18 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 18=true := by decide +kernel
private theorem w0052_0004_piece19 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 19=true := by decide +kernel
private theorem w0052_0004 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0052_0004_piece16 w0052_0004_piece17) (join_windows (step := 24) (j := 9) w0052_0004_piece18 w0052_0004_piece19))

private theorem w0052_0005_piece20 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 20=true := by decide +kernel
private theorem w0052_0005_piece21 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 21=true := by decide +kernel
private theorem w0052_0005_piece22 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 22=true := by decide +kernel
private theorem w0052_0005_piece23 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 23=true := by decide +kernel
private theorem w0052_0005 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0052_0005_piece20 w0052_0005_piece21) (join_windows (step := 24) (j := 11) w0052_0005_piece22 w0052_0005_piece23))

private theorem w0052_0006_piece24 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 24=true := by decide +kernel
private theorem w0052_0006_piece25 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 25=true := by decide +kernel
private theorem w0052_0006_piece26 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 26=true := by decide +kernel
private theorem w0052_0006_piece27 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 27=true := by decide +kernel
private theorem w0052_0006 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0052_0006_piece24 w0052_0006_piece25) (join_windows (step := 24) (j := 13) w0052_0006_piece26 w0052_0006_piece27))

private theorem w0052_0007_piece28 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 28=true := by decide +kernel
private theorem w0052_0007_piece29 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 29=true := by decide +kernel
private theorem w0052_0007_piece30 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 30=true := by decide +kernel
private theorem w0052_0007_piece31 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 31=true := by decide +kernel
private theorem w0052_0007 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0052_0007_piece28 w0052_0007_piece29) (join_windows (step := 24) (j := 15) w0052_0007_piece30 w0052_0007_piece31))

private theorem w0052_0008_piece32 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 32=true := by decide +kernel
private theorem w0052_0008_piece33 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 33=true := by decide +kernel
private theorem w0052_0008_piece34 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 34=true := by decide +kernel
private theorem w0052_0008_piece35 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 35=true := by decide +kernel
private theorem w0052_0008 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0052_0008_piece32 w0052_0008_piece33) (join_windows (step := 24) (j := 17) w0052_0008_piece34 w0052_0008_piece35))

private theorem w0052_0009_piece36 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 36=true := by decide +kernel
private theorem w0052_0009_piece37 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 37=true := by decide +kernel
private theorem w0052_0009_piece38 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 38=true := by decide +kernel
private theorem w0052_0009_piece39 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 39=true := by decide +kernel
private theorem w0052_0009 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0052_0009_piece36 w0052_0009_piece37) (join_windows (step := 24) (j := 19) w0052_0009_piece38 w0052_0009_piece39))

private theorem w0052_0010_piece40 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 40=true := by decide +kernel
private theorem w0052_0010_piece41 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 41=true := by decide +kernel
private theorem w0052_0010_piece42 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 42=true := by decide +kernel
private theorem w0052_0010_piece43 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 43=true := by decide +kernel
private theorem w0052_0010 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0052_0010_piece40 w0052_0010_piece41) (join_windows (step := 24) (j := 21) w0052_0010_piece42 w0052_0010_piece43))

private theorem w0052_0011_piece44 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 44=true := by decide +kernel
private theorem w0052_0011_piece45 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 45=true := by decide +kernel
private theorem w0052_0011_piece46 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 46=true := by decide +kernel
private theorem w0052_0011_piece47 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 24 47=true := by decide +kernel
private theorem w0052_0011 : Machine.window 11 0 Numbers.base0052 PriceData.ledger0052 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0052_0011_piece44 w0052_0011_piece45) (join_windows (step := 24) (j := 23) w0052_0011_piece46 w0052_0011_piece47))

theorem batch0052_0000 : Machine.batch 11 0 Numbers.base0052 PriceData.ledger0052 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0052_0000) w0052_0001) w0052_0002) w0052_0003) w0052_0004) w0052_0005) w0052_0006) w0052_0007) w0052_0008) w0052_0009) w0052_0010) w0052_0011)

private theorem w0048_0000_piece0 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 0=true := by decide +kernel
private theorem w0048_0000_piece1 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 1=true := by decide +kernel
private theorem w0048_0000 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 0=true :=
  (join_windows (step := 48) (j := 0) w0048_0000_piece0 w0048_0000_piece1)

private theorem w0048_0001_piece2 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 2=true := by decide +kernel
private theorem w0048_0001_piece3 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 3=true := by decide +kernel
private theorem w0048_0001 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 1=true :=
  (join_windows (step := 48) (j := 1) w0048_0001_piece2 w0048_0001_piece3)

private theorem w0048_0002_piece4 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 4=true := by decide +kernel
private theorem w0048_0002_piece5 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 5=true := by decide +kernel
private theorem w0048_0002 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 2=true :=
  (join_windows (step := 48) (j := 2) w0048_0002_piece4 w0048_0002_piece5)

private theorem w0048_0003_piece6 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 6=true := by decide +kernel
private theorem w0048_0003_piece7 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 7=true := by decide +kernel
private theorem w0048_0003 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 3=true :=
  (join_windows (step := 48) (j := 3) w0048_0003_piece6 w0048_0003_piece7)

private theorem w0048_0004_piece8 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 8=true := by decide +kernel
private theorem w0048_0004_piece9 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 9=true := by decide +kernel
private theorem w0048_0004 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 4=true :=
  (join_windows (step := 48) (j := 4) w0048_0004_piece8 w0048_0004_piece9)

private theorem w0048_0005_piece10 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 10=true := by decide +kernel
private theorem w0048_0005_piece11 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 11=true := by decide +kernel
private theorem w0048_0005 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 5=true :=
  (join_windows (step := 48) (j := 5) w0048_0005_piece10 w0048_0005_piece11)

private theorem w0048_0006_piece12 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 12=true := by decide +kernel
private theorem w0048_0006_piece13 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 13=true := by decide +kernel
private theorem w0048_0006 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 6=true :=
  (join_windows (step := 48) (j := 6) w0048_0006_piece12 w0048_0006_piece13)

private theorem w0048_0007_piece14 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 14=true := by decide +kernel
private theorem w0048_0007_piece15 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 15=true := by decide +kernel
private theorem w0048_0007 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 7=true :=
  (join_windows (step := 48) (j := 7) w0048_0007_piece14 w0048_0007_piece15)

private theorem w0048_0008_piece16 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 16=true := by decide +kernel
private theorem w0048_0008_piece17 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 17=true := by decide +kernel
private theorem w0048_0008 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 8=true :=
  (join_windows (step := 48) (j := 8) w0048_0008_piece16 w0048_0008_piece17)

private theorem w0048_0009_piece18 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 18=true := by decide +kernel
private theorem w0048_0009_piece19 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 19=true := by decide +kernel
private theorem w0048_0009 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 9=true :=
  (join_windows (step := 48) (j := 9) w0048_0009_piece18 w0048_0009_piece19)

private theorem w0048_0010_piece20 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 20=true := by decide +kernel
private theorem w0048_0010_piece21 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 21=true := by decide +kernel
private theorem w0048_0010 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 10=true :=
  (join_windows (step := 48) (j := 10) w0048_0010_piece20 w0048_0010_piece21)

private theorem w0048_0011_piece22 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 22=true := by decide +kernel
private theorem w0048_0011_piece23 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 23=true := by decide +kernel
private theorem w0048_0011 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 11=true :=
  (join_windows (step := 48) (j := 11) w0048_0011_piece22 w0048_0011_piece23)

private theorem w0048_0012_piece24 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 24=true := by decide +kernel
private theorem w0048_0012_piece25 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 48 25=true := by decide +kernel
private theorem w0048_0012 : Machine.window 10 0 Numbers.base0048 PriceData.ledger0048 96 12=true :=
  (join_windows (step := 48) (j := 12) w0048_0012_piece24 w0048_0012_piece25)

theorem batch0048_0000 : Machine.batch 10 0 Numbers.base0048 PriceData.ledger0048 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0048_0000) w0048_0001) w0048_0002) w0048_0003) w0048_0004) w0048_0005) w0048_0006) w0048_0007) w0048_0008) w0048_0009) w0048_0010) w0048_0011) w0048_0012)

private theorem w0062_0000_piece0 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 0=true := by decide +kernel
private theorem w0062_0000_piece1 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 1=true := by decide +kernel
private theorem w0062_0000_piece2 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 2=true := by decide +kernel
private theorem w0062_0000_piece3 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 3=true := by decide +kernel
private theorem w0062_0000_piece4 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 4=true := by decide +kernel
private theorem w0062_0000_piece5 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 5=true := by decide +kernel
private theorem w0062_0000_piece6 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 6=true := by decide +kernel
private theorem w0062_0000_piece7 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 7=true := by decide +kernel
private theorem w0062_0000 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0062_0000_piece0 w0062_0000_piece1) (join_windows (step := 12) (j := 1) w0062_0000_piece2 w0062_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0062_0000_piece4 w0062_0000_piece5) (join_windows (step := 12) (j := 3) w0062_0000_piece6 w0062_0000_piece7)))

private theorem w0062_0001_piece8 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 8=true := by decide +kernel
private theorem w0062_0001_piece9 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 9=true := by decide +kernel
private theorem w0062_0001_piece10 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 10=true := by decide +kernel
private theorem w0062_0001_piece11 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 11=true := by decide +kernel
private theorem w0062_0001_piece12 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 12=true := by decide +kernel
private theorem w0062_0001_piece13 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 13=true := by decide +kernel
private theorem w0062_0001_piece14 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 14=true := by decide +kernel
private theorem w0062_0001_piece15 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 15=true := by decide +kernel
private theorem w0062_0001 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0062_0001_piece8 w0062_0001_piece9) (join_windows (step := 12) (j := 5) w0062_0001_piece10 w0062_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0062_0001_piece12 w0062_0001_piece13) (join_windows (step := 12) (j := 7) w0062_0001_piece14 w0062_0001_piece15)))

private theorem w0062_0002_piece16 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 16=true := by decide +kernel
private theorem w0062_0002_piece17 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 17=true := by decide +kernel
private theorem w0062_0002_piece18 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 18=true := by decide +kernel
private theorem w0062_0002_piece19 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 19=true := by decide +kernel
private theorem w0062_0002_piece20 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 20=true := by decide +kernel
private theorem w0062_0002_piece21 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 21=true := by decide +kernel
private theorem w0062_0002_piece22 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 22=true := by decide +kernel
private theorem w0062_0002_piece23 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 23=true := by decide +kernel
private theorem w0062_0002 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0062_0002_piece16 w0062_0002_piece17) (join_windows (step := 12) (j := 9) w0062_0002_piece18 w0062_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0062_0002_piece20 w0062_0002_piece21) (join_windows (step := 12) (j := 11) w0062_0002_piece22 w0062_0002_piece23)))

private theorem w0062_0003_piece24 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 24=true := by decide +kernel
private theorem w0062_0003_piece25 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 25=true := by decide +kernel
private theorem w0062_0003_piece26 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 26=true := by decide +kernel
private theorem w0062_0003_piece27 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 27=true := by decide +kernel
private theorem w0062_0003_piece28 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 28=true := by decide +kernel
private theorem w0062_0003_piece29 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 29=true := by decide +kernel
private theorem w0062_0003_piece30 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 30=true := by decide +kernel
private theorem w0062_0003_piece31 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 31=true := by decide +kernel
private theorem w0062_0003 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0062_0003_piece24 w0062_0003_piece25) (join_windows (step := 12) (j := 13) w0062_0003_piece26 w0062_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0062_0003_piece28 w0062_0003_piece29) (join_windows (step := 12) (j := 15) w0062_0003_piece30 w0062_0003_piece31)))

private theorem w0062_0004_piece32 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 32=true := by decide +kernel
private theorem w0062_0004_piece33 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 33=true := by decide +kernel
private theorem w0062_0004_piece34 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 34=true := by decide +kernel
private theorem w0062_0004_piece35 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 35=true := by decide +kernel
private theorem w0062_0004_piece36 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 36=true := by decide +kernel
private theorem w0062_0004_piece37 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 37=true := by decide +kernel
private theorem w0062_0004_piece38 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 38=true := by decide +kernel
private theorem w0062_0004_piece39 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 39=true := by decide +kernel
private theorem w0062_0004 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0062_0004_piece32 w0062_0004_piece33) (join_windows (step := 12) (j := 17) w0062_0004_piece34 w0062_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0062_0004_piece36 w0062_0004_piece37) (join_windows (step := 12) (j := 19) w0062_0004_piece38 w0062_0004_piece39)))

private theorem w0062_0005_piece40 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 40=true := by decide +kernel
private theorem w0062_0005_piece41 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 41=true := by decide +kernel
private theorem w0062_0005_piece42 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 42=true := by decide +kernel
private theorem w0062_0005_piece43 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 43=true := by decide +kernel
private theorem w0062_0005_piece44 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 44=true := by decide +kernel
private theorem w0062_0005_piece45 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 45=true := by decide +kernel
private theorem w0062_0005_piece46 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 46=true := by decide +kernel
private theorem w0062_0005_piece47 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 47=true := by decide +kernel
private theorem w0062_0005 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0062_0005_piece40 w0062_0005_piece41) (join_windows (step := 12) (j := 21) w0062_0005_piece42 w0062_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0062_0005_piece44 w0062_0005_piece45) (join_windows (step := 12) (j := 23) w0062_0005_piece46 w0062_0005_piece47)))

private theorem w0062_0006_piece48 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 48=true := by decide +kernel
private theorem w0062_0006_piece49 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 49=true := by decide +kernel
private theorem w0062_0006_piece50 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 50=true := by decide +kernel
private theorem w0062_0006_piece51 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 51=true := by decide +kernel
private theorem w0062_0006_piece52 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 52=true := by decide +kernel
private theorem w0062_0006_piece53 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 53=true := by decide +kernel
private theorem w0062_0006_piece54 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 54=true := by decide +kernel
private theorem w0062_0006_piece55 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 55=true := by decide +kernel
private theorem w0062_0006 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0062_0006_piece48 w0062_0006_piece49) (join_windows (step := 12) (j := 25) w0062_0006_piece50 w0062_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0062_0006_piece52 w0062_0006_piece53) (join_windows (step := 12) (j := 27) w0062_0006_piece54 w0062_0006_piece55)))

private theorem w0062_0007_piece56 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 56=true := by decide +kernel
private theorem w0062_0007_piece57 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 57=true := by decide +kernel
private theorem w0062_0007_piece58 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 58=true := by decide +kernel
private theorem w0062_0007_piece59 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 59=true := by decide +kernel
private theorem w0062_0007_piece60 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 60=true := by decide +kernel
private theorem w0062_0007_piece61 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 61=true := by decide +kernel
private theorem w0062_0007_piece62 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 62=true := by decide +kernel
private theorem w0062_0007_piece63 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 63=true := by decide +kernel
private theorem w0062_0007 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0062_0007_piece56 w0062_0007_piece57) (join_windows (step := 12) (j := 29) w0062_0007_piece58 w0062_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0062_0007_piece60 w0062_0007_piece61) (join_windows (step := 12) (j := 31) w0062_0007_piece62 w0062_0007_piece63)))

private theorem w0062_0008_piece64 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 64=true := by decide +kernel
private theorem w0062_0008_piece65 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 65=true := by decide +kernel
private theorem w0062_0008_piece66 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 66=true := by decide +kernel
private theorem w0062_0008_piece67 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 67=true := by decide +kernel
private theorem w0062_0008_piece68 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 68=true := by decide +kernel
private theorem w0062_0008_piece69 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 69=true := by decide +kernel
private theorem w0062_0008_piece70 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 70=true := by decide +kernel
private theorem w0062_0008_piece71 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 71=true := by decide +kernel
private theorem w0062_0008 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0062_0008_piece64 w0062_0008_piece65) (join_windows (step := 12) (j := 33) w0062_0008_piece66 w0062_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0062_0008_piece68 w0062_0008_piece69) (join_windows (step := 12) (j := 35) w0062_0008_piece70 w0062_0008_piece71)))

private theorem w0062_0009_piece72 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 72=true := by decide +kernel
private theorem w0062_0009_piece73 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 73=true := by decide +kernel
private theorem w0062_0009_piece74 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 74=true := by decide +kernel
private theorem w0062_0009_piece75 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 75=true := by decide +kernel
private theorem w0062_0009_piece76 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 76=true := by decide +kernel
private theorem w0062_0009_piece77 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 77=true := by decide +kernel
private theorem w0062_0009_piece78 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 78=true := by decide +kernel
private theorem w0062_0009_piece79 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 79=true := by decide +kernel
private theorem w0062_0009 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0062_0009_piece72 w0062_0009_piece73) (join_windows (step := 12) (j := 37) w0062_0009_piece74 w0062_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0062_0009_piece76 w0062_0009_piece77) (join_windows (step := 12) (j := 39) w0062_0009_piece78 w0062_0009_piece79)))

private theorem w0062_0010_piece80 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 80=true := by decide +kernel
private theorem w0062_0010_piece81 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 81=true := by decide +kernel
private theorem w0062_0010_piece82 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 82=true := by decide +kernel
private theorem w0062_0010_piece83 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 83=true := by decide +kernel
private theorem w0062_0010_piece84 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 84=true := by decide +kernel
private theorem w0062_0010_piece85 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 85=true := by decide +kernel
private theorem w0062_0010_piece86 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 86=true := by decide +kernel
private theorem w0062_0010_piece87 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 87=true := by decide +kernel
private theorem w0062_0010 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0062_0010_piece80 w0062_0010_piece81) (join_windows (step := 12) (j := 41) w0062_0010_piece82 w0062_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0062_0010_piece84 w0062_0010_piece85) (join_windows (step := 12) (j := 43) w0062_0010_piece86 w0062_0010_piece87)))

private theorem w0062_0011_piece88 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 88=true := by decide +kernel
private theorem w0062_0011_piece89 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 89=true := by decide +kernel
private theorem w0062_0011_piece90 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 90=true := by decide +kernel
private theorem w0062_0011_piece91 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 91=true := by decide +kernel
private theorem w0062_0011_piece92 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 92=true := by decide +kernel
private theorem w0062_0011_piece93 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 93=true := by decide +kernel
private theorem w0062_0011_piece94 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 94=true := by decide +kernel
private theorem w0062_0011_piece95 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 95=true := by decide +kernel
private theorem w0062_0011 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0062_0011_piece88 w0062_0011_piece89) (join_windows (step := 12) (j := 45) w0062_0011_piece90 w0062_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0062_0011_piece92 w0062_0011_piece93) (join_windows (step := 12) (j := 47) w0062_0011_piece94 w0062_0011_piece95)))

private theorem w0062_0012_piece96 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 96=true := by decide +kernel
private theorem w0062_0012_piece97 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 97=true := by decide +kernel
private theorem w0062_0012_piece98 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 98=true := by decide +kernel
private theorem w0062_0012_piece99 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 99=true := by decide +kernel
private theorem w0062_0012_piece100 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 100=true := by decide +kernel
private theorem w0062_0012_piece101 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 101=true := by decide +kernel
private theorem w0062_0012_piece102 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 102=true := by decide +kernel
private theorem w0062_0012_piece103 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 103=true := by decide +kernel
private theorem w0062_0012 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0062_0012_piece96 w0062_0012_piece97) (join_windows (step := 12) (j := 49) w0062_0012_piece98 w0062_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0062_0012_piece100 w0062_0012_piece101) (join_windows (step := 12) (j := 51) w0062_0012_piece102 w0062_0012_piece103)))

private theorem w0062_0013_piece104 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 104=true := by decide +kernel
private theorem w0062_0013_piece105 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 105=true := by decide +kernel
private theorem w0062_0013_piece106 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 106=true := by decide +kernel
private theorem w0062_0013_piece107 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 107=true := by decide +kernel
private theorem w0062_0013_piece108 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 108=true := by decide +kernel
private theorem w0062_0013_piece109 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 109=true := by decide +kernel
private theorem w0062_0013_piece110 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 110=true := by decide +kernel
private theorem w0062_0013_piece111 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 12 111=true := by decide +kernel
private theorem w0062_0013 : Machine.window 12 0 Numbers.base0062 PriceData.ledger0062 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0062_0013_piece104 w0062_0013_piece105) (join_windows (step := 12) (j := 53) w0062_0013_piece106 w0062_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0062_0013_piece108 w0062_0013_piece109) (join_windows (step := 12) (j := 55) w0062_0013_piece110 w0062_0013_piece111)))

theorem batch0062_0000 : Machine.batch 12 0 Numbers.base0062 PriceData.ledger0062 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0062_0000) w0062_0001) w0062_0002) w0062_0003) w0062_0004) w0062_0005) w0062_0006) w0062_0007) w0062_0008) w0062_0009) w0062_0010) w0062_0011) w0062_0012) w0062_0013)

end Levine.BookPair.IntegerChecks
