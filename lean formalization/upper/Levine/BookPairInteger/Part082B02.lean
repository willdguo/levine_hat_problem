import Levine.BookPairNumbers.Part082
import Levine.BookPairPriceData.Part082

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

private theorem w8274_0000_piece0 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 0=true := by decide +kernel
private theorem w8274_0000_piece1 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 1=true := by decide +kernel
private theorem w8274_0000 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 0=true :=
  (join_windows (step := 48) (j := 0) w8274_0000_piece0 w8274_0000_piece1)

private theorem w8274_0001_piece2 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 2=true := by decide +kernel
private theorem w8274_0001_piece3 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 3=true := by decide +kernel
private theorem w8274_0001 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 1=true :=
  (join_windows (step := 48) (j := 1) w8274_0001_piece2 w8274_0001_piece3)

private theorem w8274_0002_piece4 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 4=true := by decide +kernel
private theorem w8274_0002_piece5 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 5=true := by decide +kernel
private theorem w8274_0002 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 2=true :=
  (join_windows (step := 48) (j := 2) w8274_0002_piece4 w8274_0002_piece5)

private theorem w8274_0003_piece6 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 6=true := by decide +kernel
private theorem w8274_0003_piece7 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 7=true := by decide +kernel
private theorem w8274_0003 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 3=true :=
  (join_windows (step := 48) (j := 3) w8274_0003_piece6 w8274_0003_piece7)

private theorem w8274_0004_piece8 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 8=true := by decide +kernel
private theorem w8274_0004_piece9 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 9=true := by decide +kernel
private theorem w8274_0004 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 4=true :=
  (join_windows (step := 48) (j := 4) w8274_0004_piece8 w8274_0004_piece9)

private theorem w8274_0005_piece10 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 10=true := by decide +kernel
private theorem w8274_0005_piece11 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 11=true := by decide +kernel
private theorem w8274_0005 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 5=true :=
  (join_windows (step := 48) (j := 5) w8274_0005_piece10 w8274_0005_piece11)

private theorem w8274_0006_piece12 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 12=true := by decide +kernel
private theorem w8274_0006_piece13 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 13=true := by decide +kernel
private theorem w8274_0006 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 6=true :=
  (join_windows (step := 48) (j := 6) w8274_0006_piece12 w8274_0006_piece13)

private theorem w8274_0007_piece14 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 14=true := by decide +kernel
private theorem w8274_0007_piece15 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 15=true := by decide +kernel
private theorem w8274_0007 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 7=true :=
  (join_windows (step := 48) (j := 7) w8274_0007_piece14 w8274_0007_piece15)

private theorem w8274_0008_piece16 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 16=true := by decide +kernel
private theorem w8274_0008_piece17 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 17=true := by decide +kernel
private theorem w8274_0008 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 8=true :=
  (join_windows (step := 48) (j := 8) w8274_0008_piece16 w8274_0008_piece17)

private theorem w8274_0009_piece18 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 18=true := by decide +kernel
private theorem w8274_0009_piece19 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 19=true := by decide +kernel
private theorem w8274_0009 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 9=true :=
  (join_windows (step := 48) (j := 9) w8274_0009_piece18 w8274_0009_piece19)

private theorem w8274_0010_piece20 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 20=true := by decide +kernel
private theorem w8274_0010_piece21 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 21=true := by decide +kernel
private theorem w8274_0010 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 10=true :=
  (join_windows (step := 48) (j := 10) w8274_0010_piece20 w8274_0010_piece21)

private theorem w8274_0011_piece22 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 22=true := by decide +kernel
private theorem w8274_0011_piece23 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 23=true := by decide +kernel
private theorem w8274_0011 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 11=true :=
  (join_windows (step := 48) (j := 11) w8274_0011_piece22 w8274_0011_piece23)

private theorem w8274_0012_piece24 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 24=true := by decide +kernel
private theorem w8274_0012_piece25 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 25=true := by decide +kernel
private theorem w8274_0012 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 12=true :=
  (join_windows (step := 48) (j := 12) w8274_0012_piece24 w8274_0012_piece25)

private theorem w8274_0013_piece26 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 26=true := by decide +kernel
private theorem w8274_0013_piece27 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 27=true := by decide +kernel
private theorem w8274_0013 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 13=true :=
  (join_windows (step := 48) (j := 13) w8274_0013_piece26 w8274_0013_piece27)

private theorem w8274_0014_piece28 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 28=true := by decide +kernel
private theorem w8274_0014_piece29 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 29=true := by decide +kernel
private theorem w8274_0014 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 14=true :=
  (join_windows (step := 48) (j := 14) w8274_0014_piece28 w8274_0014_piece29)

private theorem w8274_0015_piece30 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 30=true := by decide +kernel
private theorem w8274_0015_piece31 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 48 31=true := by decide +kernel
private theorem w8274_0015 : Machine.window 9 2 Numbers.base8274 PriceData.ledger8274 96 15=true :=
  (join_windows (step := 48) (j := 15) w8274_0015_piece30 w8274_0015_piece31)

theorem batch8274_0000 : Machine.batch 9 2 Numbers.base8274 PriceData.ledger8274 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8274_0000) w8274_0001) w8274_0002) w8274_0003) w8274_0004) w8274_0005) w8274_0006) w8274_0007) w8274_0008) w8274_0009) w8274_0010) w8274_0011) w8274_0012) w8274_0013) w8274_0014) w8274_0015)

private theorem w8264_0000_piece0 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 0=true := by decide +kernel
private theorem w8264_0000_piece1 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 1=true := by decide +kernel
private theorem w8264_0000_piece2 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 2=true := by decide +kernel
private theorem w8264_0000_piece3 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 3=true := by decide +kernel
private theorem w8264_0000 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8264_0000_piece0 w8264_0000_piece1) (join_windows (step := 24) (j := 1) w8264_0000_piece2 w8264_0000_piece3))

private theorem w8264_0001_piece4 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 4=true := by decide +kernel
private theorem w8264_0001_piece5 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 5=true := by decide +kernel
private theorem w8264_0001_piece6 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 6=true := by decide +kernel
private theorem w8264_0001_piece7 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 7=true := by decide +kernel
private theorem w8264_0001 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8264_0001_piece4 w8264_0001_piece5) (join_windows (step := 24) (j := 3) w8264_0001_piece6 w8264_0001_piece7))

private theorem w8264_0002_piece8 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 8=true := by decide +kernel
private theorem w8264_0002_piece9 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 9=true := by decide +kernel
private theorem w8264_0002_piece10 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 10=true := by decide +kernel
private theorem w8264_0002_piece11 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 11=true := by decide +kernel
private theorem w8264_0002 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8264_0002_piece8 w8264_0002_piece9) (join_windows (step := 24) (j := 5) w8264_0002_piece10 w8264_0002_piece11))

private theorem w8264_0003_piece12 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 12=true := by decide +kernel
private theorem w8264_0003_piece13 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 13=true := by decide +kernel
private theorem w8264_0003_piece14 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 14=true := by decide +kernel
private theorem w8264_0003_piece15 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 15=true := by decide +kernel
private theorem w8264_0003 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8264_0003_piece12 w8264_0003_piece13) (join_windows (step := 24) (j := 7) w8264_0003_piece14 w8264_0003_piece15))

private theorem w8264_0004_piece16 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 16=true := by decide +kernel
private theorem w8264_0004_piece17 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 17=true := by decide +kernel
private theorem w8264_0004_piece18 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 18=true := by decide +kernel
private theorem w8264_0004_piece19 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 19=true := by decide +kernel
private theorem w8264_0004 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8264_0004_piece16 w8264_0004_piece17) (join_windows (step := 24) (j := 9) w8264_0004_piece18 w8264_0004_piece19))

private theorem w8264_0005_piece20 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 20=true := by decide +kernel
private theorem w8264_0005_piece21 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 21=true := by decide +kernel
private theorem w8264_0005_piece22 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 22=true := by decide +kernel
private theorem w8264_0005_piece23 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 23=true := by decide +kernel
private theorem w8264_0005 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8264_0005_piece20 w8264_0005_piece21) (join_windows (step := 24) (j := 11) w8264_0005_piece22 w8264_0005_piece23))

private theorem w8264_0006_piece24 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 24=true := by decide +kernel
private theorem w8264_0006_piece25 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 25=true := by decide +kernel
private theorem w8264_0006_piece26 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 26=true := by decide +kernel
private theorem w8264_0006_piece27 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 27=true := by decide +kernel
private theorem w8264_0006 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8264_0006_piece24 w8264_0006_piece25) (join_windows (step := 24) (j := 13) w8264_0006_piece26 w8264_0006_piece27))

private theorem w8264_0007_piece28 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 28=true := by decide +kernel
private theorem w8264_0007_piece29 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 29=true := by decide +kernel
private theorem w8264_0007_piece30 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 30=true := by decide +kernel
private theorem w8264_0007_piece31 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 31=true := by decide +kernel
private theorem w8264_0007 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8264_0007_piece28 w8264_0007_piece29) (join_windows (step := 24) (j := 15) w8264_0007_piece30 w8264_0007_piece31))

private theorem w8264_0008_piece32 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 32=true := by decide +kernel
private theorem w8264_0008_piece33 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 33=true := by decide +kernel
private theorem w8264_0008_piece34 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 34=true := by decide +kernel
private theorem w8264_0008_piece35 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 35=true := by decide +kernel
private theorem w8264_0008 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8264_0008_piece32 w8264_0008_piece33) (join_windows (step := 24) (j := 17) w8264_0008_piece34 w8264_0008_piece35))

private theorem w8264_0009_piece36 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 36=true := by decide +kernel
private theorem w8264_0009_piece37 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 37=true := by decide +kernel
private theorem w8264_0009_piece38 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 38=true := by decide +kernel
private theorem w8264_0009_piece39 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 39=true := by decide +kernel
private theorem w8264_0009 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8264_0009_piece36 w8264_0009_piece37) (join_windows (step := 24) (j := 19) w8264_0009_piece38 w8264_0009_piece39))

private theorem w8264_0010_piece40 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 40=true := by decide +kernel
private theorem w8264_0010_piece41 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 41=true := by decide +kernel
private theorem w8264_0010_piece42 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 42=true := by decide +kernel
private theorem w8264_0010_piece43 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 43=true := by decide +kernel
private theorem w8264_0010 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8264_0010_piece40 w8264_0010_piece41) (join_windows (step := 24) (j := 21) w8264_0010_piece42 w8264_0010_piece43))

private theorem w8264_0011_piece44 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 44=true := by decide +kernel
private theorem w8264_0011_piece45 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 45=true := by decide +kernel
private theorem w8264_0011_piece46 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 46=true := by decide +kernel
private theorem w8264_0011_piece47 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 47=true := by decide +kernel
private theorem w8264_0011 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8264_0011_piece44 w8264_0011_piece45) (join_windows (step := 24) (j := 23) w8264_0011_piece46 w8264_0011_piece47))

private theorem w8264_0012_piece48 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 48=true := by decide +kernel
private theorem w8264_0012_piece49 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 49=true := by decide +kernel
private theorem w8264_0012_piece50 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 50=true := by decide +kernel
private theorem w8264_0012_piece51 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 51=true := by decide +kernel
private theorem w8264_0012 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w8264_0012_piece48 w8264_0012_piece49) (join_windows (step := 24) (j := 25) w8264_0012_piece50 w8264_0012_piece51))

private theorem w8264_0013_piece52 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 52=true := by decide +kernel
private theorem w8264_0013_piece53 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 53=true := by decide +kernel
private theorem w8264_0013_piece54 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 54=true := by decide +kernel
private theorem w8264_0013_piece55 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 55=true := by decide +kernel
private theorem w8264_0013 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w8264_0013_piece52 w8264_0013_piece53) (join_windows (step := 24) (j := 27) w8264_0013_piece54 w8264_0013_piece55))

private theorem w8264_0014_piece56 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 56=true := by decide +kernel
private theorem w8264_0014_piece57 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 57=true := by decide +kernel
private theorem w8264_0014_piece58 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 58=true := by decide +kernel
private theorem w8264_0014_piece59 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 59=true := by decide +kernel
private theorem w8264_0014 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w8264_0014_piece56 w8264_0014_piece57) (join_windows (step := 24) (j := 29) w8264_0014_piece58 w8264_0014_piece59))

private theorem w8264_0015_piece60 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 60=true := by decide +kernel
private theorem w8264_0015_piece61 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 61=true := by decide +kernel
private theorem w8264_0015_piece62 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 62=true := by decide +kernel
private theorem w8264_0015_piece63 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 63=true := by decide +kernel
private theorem w8264_0015 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w8264_0015_piece60 w8264_0015_piece61) (join_windows (step := 24) (j := 31) w8264_0015_piece62 w8264_0015_piece63))

private theorem w8264_0016_piece64 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 64=true := by decide +kernel
private theorem w8264_0016_piece65 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 65=true := by decide +kernel
private theorem w8264_0016_piece66 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 66=true := by decide +kernel
private theorem w8264_0016_piece67 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 67=true := by decide +kernel
private theorem w8264_0016 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w8264_0016_piece64 w8264_0016_piece65) (join_windows (step := 24) (j := 33) w8264_0016_piece66 w8264_0016_piece67))

private theorem w8264_0017_piece68 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 68=true := by decide +kernel
private theorem w8264_0017_piece69 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 69=true := by decide +kernel
private theorem w8264_0017_piece70 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 70=true := by decide +kernel
private theorem w8264_0017_piece71 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 71=true := by decide +kernel
private theorem w8264_0017 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w8264_0017_piece68 w8264_0017_piece69) (join_windows (step := 24) (j := 35) w8264_0017_piece70 w8264_0017_piece71))

private theorem w8264_0018_piece72 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 72=true := by decide +kernel
private theorem w8264_0018_piece73 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 73=true := by decide +kernel
private theorem w8264_0018_piece74 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 74=true := by decide +kernel
private theorem w8264_0018_piece75 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 75=true := by decide +kernel
private theorem w8264_0018 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w8264_0018_piece72 w8264_0018_piece73) (join_windows (step := 24) (j := 37) w8264_0018_piece74 w8264_0018_piece75))

private theorem w8264_0019_piece76 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 76=true := by decide +kernel
private theorem w8264_0019_piece77 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 77=true := by decide +kernel
private theorem w8264_0019_piece78 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 78=true := by decide +kernel
private theorem w8264_0019_piece79 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 79=true := by decide +kernel
private theorem w8264_0019 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w8264_0019_piece76 w8264_0019_piece77) (join_windows (step := 24) (j := 39) w8264_0019_piece78 w8264_0019_piece79))

private theorem w8264_0020_piece80 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 80=true := by decide +kernel
private theorem w8264_0020_piece81 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 81=true := by decide +kernel
private theorem w8264_0020_piece82 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 82=true := by decide +kernel
private theorem w8264_0020_piece83 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 83=true := by decide +kernel
private theorem w8264_0020 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w8264_0020_piece80 w8264_0020_piece81) (join_windows (step := 24) (j := 41) w8264_0020_piece82 w8264_0020_piece83))

private theorem w8264_0021_piece84 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 84=true := by decide +kernel
private theorem w8264_0021_piece85 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 85=true := by decide +kernel
private theorem w8264_0021_piece86 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 86=true := by decide +kernel
private theorem w8264_0021_piece87 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 87=true := by decide +kernel
private theorem w8264_0021 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w8264_0021_piece84 w8264_0021_piece85) (join_windows (step := 24) (j := 43) w8264_0021_piece86 w8264_0021_piece87))

private theorem w8264_0022_piece88 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 88=true := by decide +kernel
private theorem w8264_0022_piece89 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 89=true := by decide +kernel
private theorem w8264_0022_piece90 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 90=true := by decide +kernel
private theorem w8264_0022_piece91 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 91=true := by decide +kernel
private theorem w8264_0022 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w8264_0022_piece88 w8264_0022_piece89) (join_windows (step := 24) (j := 45) w8264_0022_piece90 w8264_0022_piece91))

private theorem w8264_0023_piece92 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 92=true := by decide +kernel
private theorem w8264_0023_piece93 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 93=true := by decide +kernel
private theorem w8264_0023_piece94 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 94=true := by decide +kernel
private theorem w8264_0023_piece95 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 95=true := by decide +kernel
private theorem w8264_0023 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w8264_0023_piece92 w8264_0023_piece93) (join_windows (step := 24) (j := 47) w8264_0023_piece94 w8264_0023_piece95))

private theorem w8264_0024_piece96 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 96=true := by decide +kernel
private theorem w8264_0024_piece97 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 97=true := by decide +kernel
private theorem w8264_0024_piece98 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 98=true := by decide +kernel
private theorem w8264_0024_piece99 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 99=true := by decide +kernel
private theorem w8264_0024 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 24=true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) w8264_0024_piece96 w8264_0024_piece97) (join_windows (step := 24) (j := 49) w8264_0024_piece98 w8264_0024_piece99))

private theorem w8264_0025_piece100 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 100=true := by decide +kernel
private theorem w8264_0025_piece101 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 101=true := by decide +kernel
private theorem w8264_0025_piece102 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 102=true := by decide +kernel
private theorem w8264_0025_piece103 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 24 103=true := by decide +kernel
private theorem w8264_0025 : Machine.window 11 2 Numbers.base8264 PriceData.ledger8264 96 25=true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) w8264_0025_piece100 w8264_0025_piece101) (join_windows (step := 24) (j := 51) w8264_0025_piece102 w8264_0025_piece103))

theorem batch8264_0000 : Machine.batch 11 2 Numbers.base8264 PriceData.ledger8264 96 0 26=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8264_0000) w8264_0001) w8264_0002) w8264_0003) w8264_0004) w8264_0005) w8264_0006) w8264_0007) w8264_0008) w8264_0009) w8264_0010) w8264_0011) w8264_0012) w8264_0013) w8264_0014) w8264_0015) w8264_0016) w8264_0017) w8264_0018) w8264_0019) w8264_0020) w8264_0021) w8264_0022) w8264_0023) w8264_0024) w8264_0025)

end Levine.BookPair.IntegerChecks
