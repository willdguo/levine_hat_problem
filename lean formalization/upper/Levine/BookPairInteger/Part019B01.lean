import Levine.BookPairNumbers.Part019
import Levine.BookPairPriceData.Part019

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

private theorem w0092_0000_piece0 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 0=true := by decide +kernel
private theorem w0092_0000_piece1 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 1=true := by decide +kernel
private theorem w0092_0000_piece2 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 2=true := by decide +kernel
private theorem w0092_0000_piece3 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 3=true := by decide +kernel
private theorem w0092_0000 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0092_0000_piece0 w0092_0000_piece1) (join_windows (step := 24) (j := 1) w0092_0000_piece2 w0092_0000_piece3))

private theorem w0092_0001_piece4 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 4=true := by decide +kernel
private theorem w0092_0001_piece5 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 5=true := by decide +kernel
private theorem w0092_0001_piece6 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 6=true := by decide +kernel
private theorem w0092_0001_piece7 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 7=true := by decide +kernel
private theorem w0092_0001 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0092_0001_piece4 w0092_0001_piece5) (join_windows (step := 24) (j := 3) w0092_0001_piece6 w0092_0001_piece7))

private theorem w0092_0002_piece8 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 8=true := by decide +kernel
private theorem w0092_0002_piece9 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 9=true := by decide +kernel
private theorem w0092_0002_piece10 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 10=true := by decide +kernel
private theorem w0092_0002_piece11 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 11=true := by decide +kernel
private theorem w0092_0002 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0092_0002_piece8 w0092_0002_piece9) (join_windows (step := 24) (j := 5) w0092_0002_piece10 w0092_0002_piece11))

private theorem w0092_0003_piece12 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 12=true := by decide +kernel
private theorem w0092_0003_piece13 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 13=true := by decide +kernel
private theorem w0092_0003_piece14 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 14=true := by decide +kernel
private theorem w0092_0003_piece15 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 15=true := by decide +kernel
private theorem w0092_0003 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0092_0003_piece12 w0092_0003_piece13) (join_windows (step := 24) (j := 7) w0092_0003_piece14 w0092_0003_piece15))

private theorem w0092_0004_piece16 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 16=true := by decide +kernel
private theorem w0092_0004_piece17 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 17=true := by decide +kernel
private theorem w0092_0004_piece18 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 18=true := by decide +kernel
private theorem w0092_0004_piece19 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 19=true := by decide +kernel
private theorem w0092_0004 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0092_0004_piece16 w0092_0004_piece17) (join_windows (step := 24) (j := 9) w0092_0004_piece18 w0092_0004_piece19))

private theorem w0092_0005_piece20 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 20=true := by decide +kernel
private theorem w0092_0005_piece21 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 21=true := by decide +kernel
private theorem w0092_0005_piece22 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 22=true := by decide +kernel
private theorem w0092_0005_piece23 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 23=true := by decide +kernel
private theorem w0092_0005 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0092_0005_piece20 w0092_0005_piece21) (join_windows (step := 24) (j := 11) w0092_0005_piece22 w0092_0005_piece23))

private theorem w0092_0006_piece24 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 24=true := by decide +kernel
private theorem w0092_0006_piece25 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 25=true := by decide +kernel
private theorem w0092_0006_piece26 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 26=true := by decide +kernel
private theorem w0092_0006_piece27 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 27=true := by decide +kernel
private theorem w0092_0006 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0092_0006_piece24 w0092_0006_piece25) (join_windows (step := 24) (j := 13) w0092_0006_piece26 w0092_0006_piece27))

private theorem w0092_0007_piece28 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 28=true := by decide +kernel
private theorem w0092_0007_piece29 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 29=true := by decide +kernel
private theorem w0092_0007_piece30 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 30=true := by decide +kernel
private theorem w0092_0007_piece31 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 31=true := by decide +kernel
private theorem w0092_0007 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0092_0007_piece28 w0092_0007_piece29) (join_windows (step := 24) (j := 15) w0092_0007_piece30 w0092_0007_piece31))

private theorem w0092_0008_piece32 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 32=true := by decide +kernel
private theorem w0092_0008_piece33 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 33=true := by decide +kernel
private theorem w0092_0008_piece34 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 34=true := by decide +kernel
private theorem w0092_0008_piece35 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 35=true := by decide +kernel
private theorem w0092_0008 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0092_0008_piece32 w0092_0008_piece33) (join_windows (step := 24) (j := 17) w0092_0008_piece34 w0092_0008_piece35))

private theorem w0092_0009_piece36 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 36=true := by decide +kernel
private theorem w0092_0009_piece37 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 37=true := by decide +kernel
private theorem w0092_0009_piece38 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 38=true := by decide +kernel
private theorem w0092_0009_piece39 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 39=true := by decide +kernel
private theorem w0092_0009 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0092_0009_piece36 w0092_0009_piece37) (join_windows (step := 24) (j := 19) w0092_0009_piece38 w0092_0009_piece39))

private theorem w0092_0010_piece40 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 40=true := by decide +kernel
private theorem w0092_0010_piece41 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 41=true := by decide +kernel
private theorem w0092_0010_piece42 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 42=true := by decide +kernel
private theorem w0092_0010_piece43 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 43=true := by decide +kernel
private theorem w0092_0010 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0092_0010_piece40 w0092_0010_piece41) (join_windows (step := 24) (j := 21) w0092_0010_piece42 w0092_0010_piece43))

private theorem w0092_0011_piece44 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 44=true := by decide +kernel
private theorem w0092_0011_piece45 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 45=true := by decide +kernel
private theorem w0092_0011_piece46 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 46=true := by decide +kernel
private theorem w0092_0011_piece47 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 47=true := by decide +kernel
private theorem w0092_0011 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0092_0011_piece44 w0092_0011_piece45) (join_windows (step := 24) (j := 23) w0092_0011_piece46 w0092_0011_piece47))

private theorem w0092_0012_piece48 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 48=true := by decide +kernel
private theorem w0092_0012_piece49 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 49=true := by decide +kernel
private theorem w0092_0012_piece50 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 50=true := by decide +kernel
private theorem w0092_0012_piece51 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 51=true := by decide +kernel
private theorem w0092_0012 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0092_0012_piece48 w0092_0012_piece49) (join_windows (step := 24) (j := 25) w0092_0012_piece50 w0092_0012_piece51))

private theorem w0092_0013_piece52 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 52=true := by decide +kernel
private theorem w0092_0013_piece53 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 53=true := by decide +kernel
private theorem w0092_0013_piece54 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 54=true := by decide +kernel
private theorem w0092_0013_piece55 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 24 55=true := by decide +kernel
private theorem w0092_0013 : Machine.window 11 0 Numbers.base0092 PriceData.ledger0092 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0092_0013_piece52 w0092_0013_piece53) (join_windows (step := 24) (j := 27) w0092_0013_piece54 w0092_0013_piece55))

theorem batch0092_0000 : Machine.batch 11 0 Numbers.base0092 PriceData.ledger0092 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0092_0000) w0092_0001) w0092_0002) w0092_0003) w0092_0004) w0092_0005) w0092_0006) w0092_0007) w0092_0008) w0092_0009) w0092_0010) w0092_0011) w0092_0012) w0092_0013)

private theorem w0094_0000_piece0 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 0=true := by decide +kernel
private theorem w0094_0000_piece1 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 1=true := by decide +kernel
private theorem w0094_0000_piece2 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 2=true := by decide +kernel
private theorem w0094_0000_piece3 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 3=true := by decide +kernel
private theorem w0094_0000 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0094_0000_piece0 w0094_0000_piece1) (join_windows (step := 24) (j := 1) w0094_0000_piece2 w0094_0000_piece3))

private theorem w0094_0001_piece4 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 4=true := by decide +kernel
private theorem w0094_0001_piece5 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 5=true := by decide +kernel
private theorem w0094_0001_piece6 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 6=true := by decide +kernel
private theorem w0094_0001_piece7 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 7=true := by decide +kernel
private theorem w0094_0001 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0094_0001_piece4 w0094_0001_piece5) (join_windows (step := 24) (j := 3) w0094_0001_piece6 w0094_0001_piece7))

private theorem w0094_0002_piece8 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 8=true := by decide +kernel
private theorem w0094_0002_piece9 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 9=true := by decide +kernel
private theorem w0094_0002_piece10 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 10=true := by decide +kernel
private theorem w0094_0002_piece11 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 11=true := by decide +kernel
private theorem w0094_0002 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0094_0002_piece8 w0094_0002_piece9) (join_windows (step := 24) (j := 5) w0094_0002_piece10 w0094_0002_piece11))

private theorem w0094_0003_piece12 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 12=true := by decide +kernel
private theorem w0094_0003_piece13 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 13=true := by decide +kernel
private theorem w0094_0003_piece14 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 14=true := by decide +kernel
private theorem w0094_0003_piece15 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 15=true := by decide +kernel
private theorem w0094_0003 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0094_0003_piece12 w0094_0003_piece13) (join_windows (step := 24) (j := 7) w0094_0003_piece14 w0094_0003_piece15))

private theorem w0094_0004_piece16 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 16=true := by decide +kernel
private theorem w0094_0004_piece17 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 17=true := by decide +kernel
private theorem w0094_0004_piece18 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 18=true := by decide +kernel
private theorem w0094_0004_piece19 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 19=true := by decide +kernel
private theorem w0094_0004 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0094_0004_piece16 w0094_0004_piece17) (join_windows (step := 24) (j := 9) w0094_0004_piece18 w0094_0004_piece19))

private theorem w0094_0005_piece20 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 20=true := by decide +kernel
private theorem w0094_0005_piece21 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 21=true := by decide +kernel
private theorem w0094_0005_piece22 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 22=true := by decide +kernel
private theorem w0094_0005_piece23 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 23=true := by decide +kernel
private theorem w0094_0005 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0094_0005_piece20 w0094_0005_piece21) (join_windows (step := 24) (j := 11) w0094_0005_piece22 w0094_0005_piece23))

private theorem w0094_0006_piece24 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 24=true := by decide +kernel
private theorem w0094_0006_piece25 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 25=true := by decide +kernel
private theorem w0094_0006_piece26 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 26=true := by decide +kernel
private theorem w0094_0006_piece27 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 27=true := by decide +kernel
private theorem w0094_0006 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0094_0006_piece24 w0094_0006_piece25) (join_windows (step := 24) (j := 13) w0094_0006_piece26 w0094_0006_piece27))

private theorem w0094_0007_piece28 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 28=true := by decide +kernel
private theorem w0094_0007_piece29 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 29=true := by decide +kernel
private theorem w0094_0007_piece30 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 30=true := by decide +kernel
private theorem w0094_0007_piece31 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 31=true := by decide +kernel
private theorem w0094_0007 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0094_0007_piece28 w0094_0007_piece29) (join_windows (step := 24) (j := 15) w0094_0007_piece30 w0094_0007_piece31))

private theorem w0094_0008_piece32 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 32=true := by decide +kernel
private theorem w0094_0008_piece33 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 33=true := by decide +kernel
private theorem w0094_0008_piece34 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 34=true := by decide +kernel
private theorem w0094_0008_piece35 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 35=true := by decide +kernel
private theorem w0094_0008 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0094_0008_piece32 w0094_0008_piece33) (join_windows (step := 24) (j := 17) w0094_0008_piece34 w0094_0008_piece35))

private theorem w0094_0009_piece36 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 36=true := by decide +kernel
private theorem w0094_0009_piece37 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 37=true := by decide +kernel
private theorem w0094_0009_piece38 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 38=true := by decide +kernel
private theorem w0094_0009_piece39 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 39=true := by decide +kernel
private theorem w0094_0009 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0094_0009_piece36 w0094_0009_piece37) (join_windows (step := 24) (j := 19) w0094_0009_piece38 w0094_0009_piece39))

private theorem w0094_0010_piece40 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 40=true := by decide +kernel
private theorem w0094_0010_piece41 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 41=true := by decide +kernel
private theorem w0094_0010_piece42 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 42=true := by decide +kernel
private theorem w0094_0010_piece43 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 43=true := by decide +kernel
private theorem w0094_0010 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0094_0010_piece40 w0094_0010_piece41) (join_windows (step := 24) (j := 21) w0094_0010_piece42 w0094_0010_piece43))

private theorem w0094_0011_piece44 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 44=true := by decide +kernel
private theorem w0094_0011_piece45 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 45=true := by decide +kernel
private theorem w0094_0011_piece46 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 46=true := by decide +kernel
private theorem w0094_0011_piece47 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 47=true := by decide +kernel
private theorem w0094_0011 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0094_0011_piece44 w0094_0011_piece45) (join_windows (step := 24) (j := 23) w0094_0011_piece46 w0094_0011_piece47))

private theorem w0094_0012_piece48 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 48=true := by decide +kernel
private theorem w0094_0012_piece49 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 49=true := by decide +kernel
private theorem w0094_0012_piece50 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 50=true := by decide +kernel
private theorem w0094_0012_piece51 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 51=true := by decide +kernel
private theorem w0094_0012 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0094_0012_piece48 w0094_0012_piece49) (join_windows (step := 24) (j := 25) w0094_0012_piece50 w0094_0012_piece51))

private theorem w0094_0013_piece52 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 52=true := by decide +kernel
private theorem w0094_0013_piece53 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 53=true := by decide +kernel
private theorem w0094_0013_piece54 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 54=true := by decide +kernel
private theorem w0094_0013_piece55 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 55=true := by decide +kernel
private theorem w0094_0013 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0094_0013_piece52 w0094_0013_piece53) (join_windows (step := 24) (j := 27) w0094_0013_piece54 w0094_0013_piece55))

private theorem w0094_0014_piece56 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 56=true := by decide +kernel
private theorem w0094_0014_piece57 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 57=true := by decide +kernel
private theorem w0094_0014_piece58 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 58=true := by decide +kernel
private theorem w0094_0014_piece59 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 24 59=true := by decide +kernel
private theorem w0094_0014 : Machine.window 11 0 Numbers.base0094 PriceData.ledger0094 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0094_0014_piece56 w0094_0014_piece57) (join_windows (step := 24) (j := 29) w0094_0014_piece58 w0094_0014_piece59))

theorem batch0094_0000 : Machine.batch 11 0 Numbers.base0094 PriceData.ledger0094 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0094_0000) w0094_0001) w0094_0002) w0094_0003) w0094_0004) w0094_0005) w0094_0006) w0094_0007) w0094_0008) w0094_0009) w0094_0010) w0094_0011) w0094_0012) w0094_0013) w0094_0014)

private theorem w0091_0000_piece0 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 0=true := by decide +kernel
private theorem w0091_0000_piece1 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 1=true := by decide +kernel
private theorem w0091_0000 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 0=true :=
  (join_windows (step := 48) (j := 0) w0091_0000_piece0 w0091_0000_piece1)

private theorem w0091_0001_piece2 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 2=true := by decide +kernel
private theorem w0091_0001_piece3 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 3=true := by decide +kernel
private theorem w0091_0001 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 1=true :=
  (join_windows (step := 48) (j := 1) w0091_0001_piece2 w0091_0001_piece3)

private theorem w0091_0002_piece4 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 4=true := by decide +kernel
private theorem w0091_0002_piece5 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 5=true := by decide +kernel
private theorem w0091_0002 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 2=true :=
  (join_windows (step := 48) (j := 2) w0091_0002_piece4 w0091_0002_piece5)

private theorem w0091_0003_piece6 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 6=true := by decide +kernel
private theorem w0091_0003_piece7 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 7=true := by decide +kernel
private theorem w0091_0003 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 3=true :=
  (join_windows (step := 48) (j := 3) w0091_0003_piece6 w0091_0003_piece7)

private theorem w0091_0004_piece8 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 8=true := by decide +kernel
private theorem w0091_0004_piece9 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 9=true := by decide +kernel
private theorem w0091_0004 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 4=true :=
  (join_windows (step := 48) (j := 4) w0091_0004_piece8 w0091_0004_piece9)

private theorem w0091_0005_piece10 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 10=true := by decide +kernel
private theorem w0091_0005_piece11 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 11=true := by decide +kernel
private theorem w0091_0005 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 5=true :=
  (join_windows (step := 48) (j := 5) w0091_0005_piece10 w0091_0005_piece11)

private theorem w0091_0006_piece12 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 12=true := by decide +kernel
private theorem w0091_0006_piece13 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 13=true := by decide +kernel
private theorem w0091_0006 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 6=true :=
  (join_windows (step := 48) (j := 6) w0091_0006_piece12 w0091_0006_piece13)

private theorem w0091_0007_piece14 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 14=true := by decide +kernel
private theorem w0091_0007_piece15 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 15=true := by decide +kernel
private theorem w0091_0007 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 7=true :=
  (join_windows (step := 48) (j := 7) w0091_0007_piece14 w0091_0007_piece15)

private theorem w0091_0008_piece16 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 16=true := by decide +kernel
private theorem w0091_0008_piece17 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 17=true := by decide +kernel
private theorem w0091_0008 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 8=true :=
  (join_windows (step := 48) (j := 8) w0091_0008_piece16 w0091_0008_piece17)

private theorem w0091_0009_piece18 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 18=true := by decide +kernel
private theorem w0091_0009_piece19 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 19=true := by decide +kernel
private theorem w0091_0009 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 9=true :=
  (join_windows (step := 48) (j := 9) w0091_0009_piece18 w0091_0009_piece19)

private theorem w0091_0010_piece20 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 20=true := by decide +kernel
private theorem w0091_0010_piece21 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 21=true := by decide +kernel
private theorem w0091_0010 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 10=true :=
  (join_windows (step := 48) (j := 10) w0091_0010_piece20 w0091_0010_piece21)

private theorem w0091_0011_piece22 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 22=true := by decide +kernel
private theorem w0091_0011_piece23 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 23=true := by decide +kernel
private theorem w0091_0011 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 11=true :=
  (join_windows (step := 48) (j := 11) w0091_0011_piece22 w0091_0011_piece23)

private theorem w0091_0012_piece24 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 24=true := by decide +kernel
private theorem w0091_0012_piece25 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 25=true := by decide +kernel
private theorem w0091_0012 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 12=true :=
  (join_windows (step := 48) (j := 12) w0091_0012_piece24 w0091_0012_piece25)

private theorem w0091_0013_piece26 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 26=true := by decide +kernel
private theorem w0091_0013_piece27 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 27=true := by decide +kernel
private theorem w0091_0013 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 13=true :=
  (join_windows (step := 48) (j := 13) w0091_0013_piece26 w0091_0013_piece27)

private theorem w0091_0014_piece28 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 28=true := by decide +kernel
private theorem w0091_0014_piece29 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 29=true := by decide +kernel
private theorem w0091_0014 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 14=true :=
  (join_windows (step := 48) (j := 14) w0091_0014_piece28 w0091_0014_piece29)

private theorem w0091_0015_piece30 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 30=true := by decide +kernel
private theorem w0091_0015_piece31 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 31=true := by decide +kernel
private theorem w0091_0015 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 15=true :=
  (join_windows (step := 48) (j := 15) w0091_0015_piece30 w0091_0015_piece31)

private theorem w0091_0016_piece32 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 32=true := by decide +kernel
private theorem w0091_0016_piece33 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 33=true := by decide +kernel
private theorem w0091_0016 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 16=true :=
  (join_windows (step := 48) (j := 16) w0091_0016_piece32 w0091_0016_piece33)

private theorem w0091_0017_piece34 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 34=true := by decide +kernel
private theorem w0091_0017_piece35 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 35=true := by decide +kernel
private theorem w0091_0017 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 17=true :=
  (join_windows (step := 48) (j := 17) w0091_0017_piece34 w0091_0017_piece35)

private theorem w0091_0018_piece36 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 36=true := by decide +kernel
private theorem w0091_0018_piece37 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 37=true := by decide +kernel
private theorem w0091_0018 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 18=true :=
  (join_windows (step := 48) (j := 18) w0091_0018_piece36 w0091_0018_piece37)

private theorem w0091_0019_piece38 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 38=true := by decide +kernel
private theorem w0091_0019_piece39 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 39=true := by decide +kernel
private theorem w0091_0019 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 19=true :=
  (join_windows (step := 48) (j := 19) w0091_0019_piece38 w0091_0019_piece39)

private theorem w0091_0020_piece40 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 40=true := by decide +kernel
private theorem w0091_0020_piece41 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 41=true := by decide +kernel
private theorem w0091_0020 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 20=true :=
  (join_windows (step := 48) (j := 20) w0091_0020_piece40 w0091_0020_piece41)

private theorem w0091_0021_piece42 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 42=true := by decide +kernel
private theorem w0091_0021_piece43 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 43=true := by decide +kernel
private theorem w0091_0021 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 21=true :=
  (join_windows (step := 48) (j := 21) w0091_0021_piece42 w0091_0021_piece43)

private theorem w0091_0022_piece44 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 44=true := by decide +kernel
private theorem w0091_0022_piece45 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 45=true := by decide +kernel
private theorem w0091_0022 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 22=true :=
  (join_windows (step := 48) (j := 22) w0091_0022_piece44 w0091_0022_piece45)

private theorem w0091_0023_piece46 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 46=true := by decide +kernel
private theorem w0091_0023_piece47 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 47=true := by decide +kernel
private theorem w0091_0023 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 23=true :=
  (join_windows (step := 48) (j := 23) w0091_0023_piece46 w0091_0023_piece47)

private theorem w0091_0024_piece48 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 48=true := by decide +kernel
private theorem w0091_0024_piece49 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 49=true := by decide +kernel
private theorem w0091_0024 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 24=true :=
  (join_windows (step := 48) (j := 24) w0091_0024_piece48 w0091_0024_piece49)

private theorem w0091_0025_piece50 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 50=true := by decide +kernel
private theorem w0091_0025_piece51 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 51=true := by decide +kernel
private theorem w0091_0025 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 25=true :=
  (join_windows (step := 48) (j := 25) w0091_0025_piece50 w0091_0025_piece51)

private theorem w0091_0026_piece52 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 52=true := by decide +kernel
private theorem w0091_0026_piece53 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 53=true := by decide +kernel
private theorem w0091_0026 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 26=true :=
  (join_windows (step := 48) (j := 26) w0091_0026_piece52 w0091_0026_piece53)

private theorem w0091_0027_piece54 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 54=true := by decide +kernel
private theorem w0091_0027_piece55 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 55=true := by decide +kernel
private theorem w0091_0027 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 27=true :=
  (join_windows (step := 48) (j := 27) w0091_0027_piece54 w0091_0027_piece55)

private theorem w0091_0028_piece56 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 56=true := by decide +kernel
private theorem w0091_0028_piece57 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 57=true := by decide +kernel
private theorem w0091_0028 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 28=true :=
  (join_windows (step := 48) (j := 28) w0091_0028_piece56 w0091_0028_piece57)

private theorem w0091_0029_piece58 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 58=true := by decide +kernel
private theorem w0091_0029_piece59 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 59=true := by decide +kernel
private theorem w0091_0029 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 29=true :=
  (join_windows (step := 48) (j := 29) w0091_0029_piece58 w0091_0029_piece59)

private theorem w0091_0030_piece60 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 60=true := by decide +kernel
private theorem w0091_0030_piece61 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 61=true := by decide +kernel
private theorem w0091_0030 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 30=true :=
  (join_windows (step := 48) (j := 30) w0091_0030_piece60 w0091_0030_piece61)

private theorem w0091_0031_piece62 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 62=true := by decide +kernel
private theorem w0091_0031_piece63 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 63=true := by decide +kernel
private theorem w0091_0031 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 31=true :=
  (join_windows (step := 48) (j := 31) w0091_0031_piece62 w0091_0031_piece63)

private theorem w0091_0032_piece64 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 64=true := by decide +kernel
private theorem w0091_0032_piece65 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 65=true := by decide +kernel
private theorem w0091_0032 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 32=true :=
  (join_windows (step := 48) (j := 32) w0091_0032_piece64 w0091_0032_piece65)

private theorem w0091_0033_piece66 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 66=true := by decide +kernel
private theorem w0091_0033_piece67 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 67=true := by decide +kernel
private theorem w0091_0033 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 33=true :=
  (join_windows (step := 48) (j := 33) w0091_0033_piece66 w0091_0033_piece67)

private theorem w0091_0034_piece68 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 68=true := by decide +kernel
private theorem w0091_0034_piece69 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 48 69=true := by decide +kernel
private theorem w0091_0034 : Machine.window 10 0 Numbers.base0091 PriceData.ledger0091 96 34=true :=
  (join_windows (step := 48) (j := 34) w0091_0034_piece68 w0091_0034_piece69)

theorem batch0091_0000 : Machine.batch 10 0 Numbers.base0091 PriceData.ledger0091 96 0 35=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0091_0000) w0091_0001) w0091_0002) w0091_0003) w0091_0004) w0091_0005) w0091_0006) w0091_0007) w0091_0008) w0091_0009) w0091_0010) w0091_0011) w0091_0012) w0091_0013) w0091_0014) w0091_0015) w0091_0016) w0091_0017) w0091_0018) w0091_0019) w0091_0020) w0091_0021) w0091_0022) w0091_0023) w0091_0024) w0091_0025) w0091_0026) w0091_0027) w0091_0028) w0091_0029) w0091_0030) w0091_0031) w0091_0032) w0091_0033) w0091_0034)

end Levine.BookPair.IntegerChecks
