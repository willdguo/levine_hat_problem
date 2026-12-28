import Levine.BookPairNumbers.Part069
import Levine.BookPairPriceData.Part069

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

private theorem w8140_0000_piece0 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 0=true := by decide +kernel
private theorem w8140_0000_piece1 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 1=true := by decide +kernel
private theorem w8140_0000 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 0=true :=
  (join_windows (step := 48) (j := 0) w8140_0000_piece0 w8140_0000_piece1)

private theorem w8140_0001_piece2 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 2=true := by decide +kernel
private theorem w8140_0001_piece3 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 3=true := by decide +kernel
private theorem w8140_0001 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 1=true :=
  (join_windows (step := 48) (j := 1) w8140_0001_piece2 w8140_0001_piece3)

private theorem w8140_0002_piece4 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 4=true := by decide +kernel
private theorem w8140_0002_piece5 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 5=true := by decide +kernel
private theorem w8140_0002 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 2=true :=
  (join_windows (step := 48) (j := 2) w8140_0002_piece4 w8140_0002_piece5)

private theorem w8140_0003_piece6 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 6=true := by decide +kernel
private theorem w8140_0003_piece7 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 7=true := by decide +kernel
private theorem w8140_0003 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 3=true :=
  (join_windows (step := 48) (j := 3) w8140_0003_piece6 w8140_0003_piece7)

private theorem w8140_0004_piece8 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 8=true := by decide +kernel
private theorem w8140_0004_piece9 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 9=true := by decide +kernel
private theorem w8140_0004 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 4=true :=
  (join_windows (step := 48) (j := 4) w8140_0004_piece8 w8140_0004_piece9)

private theorem w8140_0005_piece10 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 10=true := by decide +kernel
private theorem w8140_0005_piece11 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 11=true := by decide +kernel
private theorem w8140_0005 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 5=true :=
  (join_windows (step := 48) (j := 5) w8140_0005_piece10 w8140_0005_piece11)

private theorem w8140_0006_piece12 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 12=true := by decide +kernel
private theorem w8140_0006_piece13 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 13=true := by decide +kernel
private theorem w8140_0006 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 6=true :=
  (join_windows (step := 48) (j := 6) w8140_0006_piece12 w8140_0006_piece13)

private theorem w8140_0007_piece14 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 14=true := by decide +kernel
private theorem w8140_0007_piece15 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 15=true := by decide +kernel
private theorem w8140_0007 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 7=true :=
  (join_windows (step := 48) (j := 7) w8140_0007_piece14 w8140_0007_piece15)

private theorem w8140_0008_piece16 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 16=true := by decide +kernel
private theorem w8140_0008_piece17 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 17=true := by decide +kernel
private theorem w8140_0008 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 8=true :=
  (join_windows (step := 48) (j := 8) w8140_0008_piece16 w8140_0008_piece17)

private theorem w8140_0009_piece18 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 18=true := by decide +kernel
private theorem w8140_0009_piece19 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 19=true := by decide +kernel
private theorem w8140_0009 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 9=true :=
  (join_windows (step := 48) (j := 9) w8140_0009_piece18 w8140_0009_piece19)

private theorem w8140_0010_piece20 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 20=true := by decide +kernel
private theorem w8140_0010_piece21 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 21=true := by decide +kernel
private theorem w8140_0010 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 10=true :=
  (join_windows (step := 48) (j := 10) w8140_0010_piece20 w8140_0010_piece21)

private theorem w8140_0011_piece22 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 22=true := by decide +kernel
private theorem w8140_0011_piece23 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 23=true := by decide +kernel
private theorem w8140_0011 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 11=true :=
  (join_windows (step := 48) (j := 11) w8140_0011_piece22 w8140_0011_piece23)

private theorem w8140_0012_piece24 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 24=true := by decide +kernel
private theorem w8140_0012_piece25 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 25=true := by decide +kernel
private theorem w8140_0012 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 12=true :=
  (join_windows (step := 48) (j := 12) w8140_0012_piece24 w8140_0012_piece25)

private theorem w8140_0013_piece26 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 26=true := by decide +kernel
private theorem w8140_0013_piece27 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 27=true := by decide +kernel
private theorem w8140_0013 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 13=true :=
  (join_windows (step := 48) (j := 13) w8140_0013_piece26 w8140_0013_piece27)

private theorem w8140_0014_piece28 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 28=true := by decide +kernel
private theorem w8140_0014_piece29 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 29=true := by decide +kernel
private theorem w8140_0014 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 14=true :=
  (join_windows (step := 48) (j := 14) w8140_0014_piece28 w8140_0014_piece29)

private theorem w8140_0015_piece30 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 30=true := by decide +kernel
private theorem w8140_0015_piece31 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 31=true := by decide +kernel
private theorem w8140_0015 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 15=true :=
  (join_windows (step := 48) (j := 15) w8140_0015_piece30 w8140_0015_piece31)

private theorem w8140_0016_piece32 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 32=true := by decide +kernel
private theorem w8140_0016_piece33 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 33=true := by decide +kernel
private theorem w8140_0016 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 16=true :=
  (join_windows (step := 48) (j := 16) w8140_0016_piece32 w8140_0016_piece33)

private theorem w8140_0017_piece34 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 34=true := by decide +kernel
private theorem w8140_0017_piece35 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 35=true := by decide +kernel
private theorem w8140_0017 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 17=true :=
  (join_windows (step := 48) (j := 17) w8140_0017_piece34 w8140_0017_piece35)

private theorem w8140_0018_piece36 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 36=true := by decide +kernel
private theorem w8140_0018_piece37 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 37=true := by decide +kernel
private theorem w8140_0018 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 18=true :=
  (join_windows (step := 48) (j := 18) w8140_0018_piece36 w8140_0018_piece37)

private theorem w8140_0019_piece38 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 38=true := by decide +kernel
private theorem w8140_0019_piece39 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 39=true := by decide +kernel
private theorem w8140_0019 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 19=true :=
  (join_windows (step := 48) (j := 19) w8140_0019_piece38 w8140_0019_piece39)

private theorem w8140_0020_piece40 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 40=true := by decide +kernel
private theorem w8140_0020_piece41 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 48 41=true := by decide +kernel
private theorem w8140_0020 : Machine.window 9 1 Numbers.base8140 PriceData.ledger8140 96 20=true :=
  (join_windows (step := 48) (j := 20) w8140_0020_piece40 w8140_0020_piece41)

theorem batch8140_0000 : Machine.batch 9 1 Numbers.base8140 PriceData.ledger8140 96 0 21=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8140_0000) w8140_0001) w8140_0002) w8140_0003) w8140_0004) w8140_0005) w8140_0006) w8140_0007) w8140_0008) w8140_0009) w8140_0010) w8140_0011) w8140_0012) w8140_0013) w8140_0014) w8140_0015) w8140_0016) w8140_0017) w8140_0018) w8140_0019) w8140_0020)

private theorem w8138_0000_piece0 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 0=true := by decide +kernel
private theorem w8138_0000_piece1 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 1=true := by decide +kernel
private theorem w8138_0000 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 0=true :=
  (join_windows (step := 48) (j := 0) w8138_0000_piece0 w8138_0000_piece1)

private theorem w8138_0001_piece2 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 2=true := by decide +kernel
private theorem w8138_0001_piece3 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 3=true := by decide +kernel
private theorem w8138_0001 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 1=true :=
  (join_windows (step := 48) (j := 1) w8138_0001_piece2 w8138_0001_piece3)

private theorem w8138_0002_piece4 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 4=true := by decide +kernel
private theorem w8138_0002_piece5 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 5=true := by decide +kernel
private theorem w8138_0002 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 2=true :=
  (join_windows (step := 48) (j := 2) w8138_0002_piece4 w8138_0002_piece5)

private theorem w8138_0003_piece6 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 6=true := by decide +kernel
private theorem w8138_0003_piece7 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 7=true := by decide +kernel
private theorem w8138_0003 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 3=true :=
  (join_windows (step := 48) (j := 3) w8138_0003_piece6 w8138_0003_piece7)

private theorem w8138_0004_piece8 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 8=true := by decide +kernel
private theorem w8138_0004_piece9 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 9=true := by decide +kernel
private theorem w8138_0004 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 4=true :=
  (join_windows (step := 48) (j := 4) w8138_0004_piece8 w8138_0004_piece9)

private theorem w8138_0005_piece10 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 10=true := by decide +kernel
private theorem w8138_0005_piece11 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 11=true := by decide +kernel
private theorem w8138_0005 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 5=true :=
  (join_windows (step := 48) (j := 5) w8138_0005_piece10 w8138_0005_piece11)

private theorem w8138_0006_piece12 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 12=true := by decide +kernel
private theorem w8138_0006_piece13 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 13=true := by decide +kernel
private theorem w8138_0006 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 6=true :=
  (join_windows (step := 48) (j := 6) w8138_0006_piece12 w8138_0006_piece13)

private theorem w8138_0007_piece14 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 14=true := by decide +kernel
private theorem w8138_0007_piece15 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 15=true := by decide +kernel
private theorem w8138_0007 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 7=true :=
  (join_windows (step := 48) (j := 7) w8138_0007_piece14 w8138_0007_piece15)

private theorem w8138_0008_piece16 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 16=true := by decide +kernel
private theorem w8138_0008_piece17 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 17=true := by decide +kernel
private theorem w8138_0008 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 8=true :=
  (join_windows (step := 48) (j := 8) w8138_0008_piece16 w8138_0008_piece17)

private theorem w8138_0009_piece18 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 18=true := by decide +kernel
private theorem w8138_0009_piece19 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 19=true := by decide +kernel
private theorem w8138_0009 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 9=true :=
  (join_windows (step := 48) (j := 9) w8138_0009_piece18 w8138_0009_piece19)

private theorem w8138_0010_piece20 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 20=true := by decide +kernel
private theorem w8138_0010_piece21 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 21=true := by decide +kernel
private theorem w8138_0010 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 10=true :=
  (join_windows (step := 48) (j := 10) w8138_0010_piece20 w8138_0010_piece21)

private theorem w8138_0011_piece22 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 22=true := by decide +kernel
private theorem w8138_0011_piece23 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 23=true := by decide +kernel
private theorem w8138_0011 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 11=true :=
  (join_windows (step := 48) (j := 11) w8138_0011_piece22 w8138_0011_piece23)

private theorem w8138_0012_piece24 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 24=true := by decide +kernel
private theorem w8138_0012_piece25 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 25=true := by decide +kernel
private theorem w8138_0012 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 12=true :=
  (join_windows (step := 48) (j := 12) w8138_0012_piece24 w8138_0012_piece25)

private theorem w8138_0013_piece26 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 26=true := by decide +kernel
private theorem w8138_0013_piece27 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 27=true := by decide +kernel
private theorem w8138_0013 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 13=true :=
  (join_windows (step := 48) (j := 13) w8138_0013_piece26 w8138_0013_piece27)

private theorem w8138_0014_piece28 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 28=true := by decide +kernel
private theorem w8138_0014_piece29 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 29=true := by decide +kernel
private theorem w8138_0014 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 14=true :=
  (join_windows (step := 48) (j := 14) w8138_0014_piece28 w8138_0014_piece29)

private theorem w8138_0015_piece30 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 30=true := by decide +kernel
private theorem w8138_0015_piece31 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 31=true := by decide +kernel
private theorem w8138_0015 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 15=true :=
  (join_windows (step := 48) (j := 15) w8138_0015_piece30 w8138_0015_piece31)

private theorem w8138_0016_piece32 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 32=true := by decide +kernel
private theorem w8138_0016_piece33 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 33=true := by decide +kernel
private theorem w8138_0016 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 16=true :=
  (join_windows (step := 48) (j := 16) w8138_0016_piece32 w8138_0016_piece33)

private theorem w8138_0017_piece34 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 34=true := by decide +kernel
private theorem w8138_0017_piece35 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 35=true := by decide +kernel
private theorem w8138_0017 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 17=true :=
  (join_windows (step := 48) (j := 17) w8138_0017_piece34 w8138_0017_piece35)

private theorem w8138_0018_piece36 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 36=true := by decide +kernel
private theorem w8138_0018_piece37 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 37=true := by decide +kernel
private theorem w8138_0018 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 18=true :=
  (join_windows (step := 48) (j := 18) w8138_0018_piece36 w8138_0018_piece37)

private theorem w8138_0019_piece38 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 38=true := by decide +kernel
private theorem w8138_0019_piece39 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 39=true := by decide +kernel
private theorem w8138_0019 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 19=true :=
  (join_windows (step := 48) (j := 19) w8138_0019_piece38 w8138_0019_piece39)

private theorem w8138_0020_piece40 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 40=true := by decide +kernel
private theorem w8138_0020_piece41 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 41=true := by decide +kernel
private theorem w8138_0020 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 20=true :=
  (join_windows (step := 48) (j := 20) w8138_0020_piece40 w8138_0020_piece41)

private theorem w8138_0021_piece42 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 42=true := by decide +kernel
private theorem w8138_0021_piece43 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 43=true := by decide +kernel
private theorem w8138_0021 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 21=true :=
  (join_windows (step := 48) (j := 21) w8138_0021_piece42 w8138_0021_piece43)

private theorem w8138_0022_piece44 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 44=true := by decide +kernel
private theorem w8138_0022_piece45 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 45=true := by decide +kernel
private theorem w8138_0022 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 22=true :=
  (join_windows (step := 48) (j := 22) w8138_0022_piece44 w8138_0022_piece45)

private theorem w8138_0023_piece46 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 46=true := by decide +kernel
private theorem w8138_0023_piece47 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 47=true := by decide +kernel
private theorem w8138_0023 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 23=true :=
  (join_windows (step := 48) (j := 23) w8138_0023_piece46 w8138_0023_piece47)

private theorem w8138_0024_piece48 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 48=true := by decide +kernel
private theorem w8138_0024_piece49 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 49=true := by decide +kernel
private theorem w8138_0024 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 24=true :=
  (join_windows (step := 48) (j := 24) w8138_0024_piece48 w8138_0024_piece49)

private theorem w8138_0025_piece50 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 50=true := by decide +kernel
private theorem w8138_0025_piece51 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 51=true := by decide +kernel
private theorem w8138_0025 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 25=true :=
  (join_windows (step := 48) (j := 25) w8138_0025_piece50 w8138_0025_piece51)

private theorem w8138_0026_piece52 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 52=true := by decide +kernel
private theorem w8138_0026_piece53 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 53=true := by decide +kernel
private theorem w8138_0026 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 26=true :=
  (join_windows (step := 48) (j := 26) w8138_0026_piece52 w8138_0026_piece53)

private theorem w8138_0027_piece54 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 54=true := by decide +kernel
private theorem w8138_0027_piece55 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 55=true := by decide +kernel
private theorem w8138_0027 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 27=true :=
  (join_windows (step := 48) (j := 27) w8138_0027_piece54 w8138_0027_piece55)

private theorem w8138_0028_piece56 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 56=true := by decide +kernel
private theorem w8138_0028_piece57 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 57=true := by decide +kernel
private theorem w8138_0028 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 28=true :=
  (join_windows (step := 48) (j := 28) w8138_0028_piece56 w8138_0028_piece57)

private theorem w8138_0029_piece58 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 58=true := by decide +kernel
private theorem w8138_0029_piece59 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 48 59=true := by decide +kernel
private theorem w8138_0029 : Machine.window 8 1 Numbers.base8138 PriceData.ledger8138 96 29=true :=
  (join_windows (step := 48) (j := 29) w8138_0029_piece58 w8138_0029_piece59)

theorem batch8138_0000 : Machine.batch 8 1 Numbers.base8138 PriceData.ledger8138 96 0 30=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8138_0000) w8138_0001) w8138_0002) w8138_0003) w8138_0004) w8138_0005) w8138_0006) w8138_0007) w8138_0008) w8138_0009) w8138_0010) w8138_0011) w8138_0012) w8138_0013) w8138_0014) w8138_0015) w8138_0016) w8138_0017) w8138_0018) w8138_0019) w8138_0020) w8138_0021) w8138_0022) w8138_0023) w8138_0024) w8138_0025) w8138_0026) w8138_0027) w8138_0028) w8138_0029)

end Levine.BookPair.IntegerChecks
