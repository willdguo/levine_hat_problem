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

private theorem w1020_0000_piece0 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 0=true := by decide +kernel
private theorem w1020_0000_piece1 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 1=true := by decide +kernel
private theorem w1020_0000 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 0=true :=
  (join_windows (step := 48) (j := 0) w1020_0000_piece0 w1020_0000_piece1)

private theorem w1020_0001_piece2 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 2=true := by decide +kernel
private theorem w1020_0001_piece3 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 3=true := by decide +kernel
private theorem w1020_0001 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 1=true :=
  (join_windows (step := 48) (j := 1) w1020_0001_piece2 w1020_0001_piece3)

private theorem w1020_0002_piece4 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 4=true := by decide +kernel
private theorem w1020_0002_piece5 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 5=true := by decide +kernel
private theorem w1020_0002 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 2=true :=
  (join_windows (step := 48) (j := 2) w1020_0002_piece4 w1020_0002_piece5)

private theorem w1020_0003_piece6 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 6=true := by decide +kernel
private theorem w1020_0003_piece7 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 7=true := by decide +kernel
private theorem w1020_0003 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 3=true :=
  (join_windows (step := 48) (j := 3) w1020_0003_piece6 w1020_0003_piece7)

private theorem w1020_0004_piece8 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 8=true := by decide +kernel
private theorem w1020_0004_piece9 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 9=true := by decide +kernel
private theorem w1020_0004 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 4=true :=
  (join_windows (step := 48) (j := 4) w1020_0004_piece8 w1020_0004_piece9)

private theorem w1020_0005_piece10 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 10=true := by decide +kernel
private theorem w1020_0005_piece11 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 11=true := by decide +kernel
private theorem w1020_0005 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 5=true :=
  (join_windows (step := 48) (j := 5) w1020_0005_piece10 w1020_0005_piece11)

private theorem w1020_0006_piece12 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 12=true := by decide +kernel
private theorem w1020_0006_piece13 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 13=true := by decide +kernel
private theorem w1020_0006 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 6=true :=
  (join_windows (step := 48) (j := 6) w1020_0006_piece12 w1020_0006_piece13)

private theorem w1020_0007_piece14 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 14=true := by decide +kernel
private theorem w1020_0007_piece15 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 15=true := by decide +kernel
private theorem w1020_0007 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 7=true :=
  (join_windows (step := 48) (j := 7) w1020_0007_piece14 w1020_0007_piece15)

private theorem w1020_0008_piece16 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 16=true := by decide +kernel
private theorem w1020_0008_piece17 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 17=true := by decide +kernel
private theorem w1020_0008 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 8=true :=
  (join_windows (step := 48) (j := 8) w1020_0008_piece16 w1020_0008_piece17)

private theorem w1020_0009_piece18 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 18=true := by decide +kernel
private theorem w1020_0009_piece19 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 19=true := by decide +kernel
private theorem w1020_0009 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 9=true :=
  (join_windows (step := 48) (j := 9) w1020_0009_piece18 w1020_0009_piece19)

private theorem w1020_0010_piece20 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 20=true := by decide +kernel
private theorem w1020_0010_piece21 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 21=true := by decide +kernel
private theorem w1020_0010 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 10=true :=
  (join_windows (step := 48) (j := 10) w1020_0010_piece20 w1020_0010_piece21)

private theorem w1020_0011_piece22 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 22=true := by decide +kernel
private theorem w1020_0011_piece23 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 23=true := by decide +kernel
private theorem w1020_0011 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 11=true :=
  (join_windows (step := 48) (j := 11) w1020_0011_piece22 w1020_0011_piece23)

private theorem w1020_0012_piece24 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 24=true := by decide +kernel
private theorem w1020_0012_piece25 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 25=true := by decide +kernel
private theorem w1020_0012 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 12=true :=
  (join_windows (step := 48) (j := 12) w1020_0012_piece24 w1020_0012_piece25)

private theorem w1020_0013_piece26 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 26=true := by decide +kernel
private theorem w1020_0013_piece27 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 27=true := by decide +kernel
private theorem w1020_0013 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 13=true :=
  (join_windows (step := 48) (j := 13) w1020_0013_piece26 w1020_0013_piece27)

private theorem w1020_0014_piece28 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 28=true := by decide +kernel
private theorem w1020_0014_piece29 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 29=true := by decide +kernel
private theorem w1020_0014 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 14=true :=
  (join_windows (step := 48) (j := 14) w1020_0014_piece28 w1020_0014_piece29)

private theorem w1020_0015_piece30 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 30=true := by decide +kernel
private theorem w1020_0015_piece31 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 31=true := by decide +kernel
private theorem w1020_0015 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 15=true :=
  (join_windows (step := 48) (j := 15) w1020_0015_piece30 w1020_0015_piece31)

private theorem w1020_0016_piece32 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 32=true := by decide +kernel
private theorem w1020_0016_piece33 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 33=true := by decide +kernel
private theorem w1020_0016 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 16=true :=
  (join_windows (step := 48) (j := 16) w1020_0016_piece32 w1020_0016_piece33)

private theorem w1020_0017_piece34 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 34=true := by decide +kernel
private theorem w1020_0017_piece35 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 35=true := by decide +kernel
private theorem w1020_0017 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 17=true :=
  (join_windows (step := 48) (j := 17) w1020_0017_piece34 w1020_0017_piece35)

private theorem w1020_0018_piece36 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 36=true := by decide +kernel
private theorem w1020_0018_piece37 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 37=true := by decide +kernel
private theorem w1020_0018 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 18=true :=
  (join_windows (step := 48) (j := 18) w1020_0018_piece36 w1020_0018_piece37)

private theorem w1020_0019_piece38 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 38=true := by decide +kernel
private theorem w1020_0019_piece39 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 39=true := by decide +kernel
private theorem w1020_0019 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 19=true :=
  (join_windows (step := 48) (j := 19) w1020_0019_piece38 w1020_0019_piece39)

private theorem w1020_0020_piece40 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 40=true := by decide +kernel
private theorem w1020_0020_piece41 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 41=true := by decide +kernel
private theorem w1020_0020 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 20=true :=
  (join_windows (step := 48) (j := 20) w1020_0020_piece40 w1020_0020_piece41)

private theorem w1020_0021_piece42 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 42=true := by decide +kernel
private theorem w1020_0021_piece43 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 43=true := by decide +kernel
private theorem w1020_0021 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 21=true :=
  (join_windows (step := 48) (j := 21) w1020_0021_piece42 w1020_0021_piece43)

private theorem w1020_0022_piece44 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 44=true := by decide +kernel
private theorem w1020_0022_piece45 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 45=true := by decide +kernel
private theorem w1020_0022 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 22=true :=
  (join_windows (step := 48) (j := 22) w1020_0022_piece44 w1020_0022_piece45)

private theorem w1020_0023_piece46 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 46=true := by decide +kernel
private theorem w1020_0023_piece47 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 47=true := by decide +kernel
private theorem w1020_0023 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 23=true :=
  (join_windows (step := 48) (j := 23) w1020_0023_piece46 w1020_0023_piece47)

private theorem w1020_0024_piece48 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 48=true := by decide +kernel
private theorem w1020_0024_piece49 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 49=true := by decide +kernel
private theorem w1020_0024 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 24=true :=
  (join_windows (step := 48) (j := 24) w1020_0024_piece48 w1020_0024_piece49)

private theorem w1020_0025_piece50 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 50=true := by decide +kernel
private theorem w1020_0025_piece51 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 51=true := by decide +kernel
private theorem w1020_0025 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 25=true :=
  (join_windows (step := 48) (j := 25) w1020_0025_piece50 w1020_0025_piece51)

private theorem w1020_0026_piece52 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 52=true := by decide +kernel
private theorem w1020_0026_piece53 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 48 53=true := by decide +kernel
private theorem w1020_0026 : Machine.window 10 0 Numbers.base1020 PriceData.ledger1020 96 26=true :=
  (join_windows (step := 48) (j := 26) w1020_0026_piece52 w1020_0026_piece53)

theorem batch1020_0000 : Machine.batch 10 0 Numbers.base1020 PriceData.ledger1020 96 0 27=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1020_0000) w1020_0001) w1020_0002) w1020_0003) w1020_0004) w1020_0005) w1020_0006) w1020_0007) w1020_0008) w1020_0009) w1020_0010) w1020_0011) w1020_0012) w1020_0013) w1020_0014) w1020_0015) w1020_0016) w1020_0017) w1020_0018) w1020_0019) w1020_0020) w1020_0021) w1020_0022) w1020_0023) w1020_0024) w1020_0025) w1020_0026)

private theorem w1021_0000_piece0 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 0=true := by decide +kernel
private theorem w1021_0000_piece1 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 1=true := by decide +kernel
private theorem w1021_0000 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 0=true :=
  (join_windows (step := 48) (j := 0) w1021_0000_piece0 w1021_0000_piece1)

private theorem w1021_0001_piece2 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 2=true := by decide +kernel
private theorem w1021_0001_piece3 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 3=true := by decide +kernel
private theorem w1021_0001 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 1=true :=
  (join_windows (step := 48) (j := 1) w1021_0001_piece2 w1021_0001_piece3)

private theorem w1021_0002_piece4 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 4=true := by decide +kernel
private theorem w1021_0002_piece5 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 5=true := by decide +kernel
private theorem w1021_0002 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 2=true :=
  (join_windows (step := 48) (j := 2) w1021_0002_piece4 w1021_0002_piece5)

private theorem w1021_0003_piece6 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 6=true := by decide +kernel
private theorem w1021_0003_piece7 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 7=true := by decide +kernel
private theorem w1021_0003 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 3=true :=
  (join_windows (step := 48) (j := 3) w1021_0003_piece6 w1021_0003_piece7)

private theorem w1021_0004_piece8 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 8=true := by decide +kernel
private theorem w1021_0004_piece9 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 9=true := by decide +kernel
private theorem w1021_0004 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 4=true :=
  (join_windows (step := 48) (j := 4) w1021_0004_piece8 w1021_0004_piece9)

private theorem w1021_0005_piece10 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 10=true := by decide +kernel
private theorem w1021_0005_piece11 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 11=true := by decide +kernel
private theorem w1021_0005 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 5=true :=
  (join_windows (step := 48) (j := 5) w1021_0005_piece10 w1021_0005_piece11)

private theorem w1021_0006_piece12 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 12=true := by decide +kernel
private theorem w1021_0006_piece13 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 13=true := by decide +kernel
private theorem w1021_0006 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 6=true :=
  (join_windows (step := 48) (j := 6) w1021_0006_piece12 w1021_0006_piece13)

private theorem w1021_0007_piece14 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 14=true := by decide +kernel
private theorem w1021_0007_piece15 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 15=true := by decide +kernel
private theorem w1021_0007 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 7=true :=
  (join_windows (step := 48) (j := 7) w1021_0007_piece14 w1021_0007_piece15)

private theorem w1021_0008_piece16 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 16=true := by decide +kernel
private theorem w1021_0008_piece17 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 17=true := by decide +kernel
private theorem w1021_0008 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 8=true :=
  (join_windows (step := 48) (j := 8) w1021_0008_piece16 w1021_0008_piece17)

private theorem w1021_0009_piece18 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 18=true := by decide +kernel
private theorem w1021_0009_piece19 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 19=true := by decide +kernel
private theorem w1021_0009 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 9=true :=
  (join_windows (step := 48) (j := 9) w1021_0009_piece18 w1021_0009_piece19)

private theorem w1021_0010_piece20 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 20=true := by decide +kernel
private theorem w1021_0010_piece21 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 21=true := by decide +kernel
private theorem w1021_0010 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 10=true :=
  (join_windows (step := 48) (j := 10) w1021_0010_piece20 w1021_0010_piece21)

private theorem w1021_0011_piece22 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 22=true := by decide +kernel
private theorem w1021_0011_piece23 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 23=true := by decide +kernel
private theorem w1021_0011 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 11=true :=
  (join_windows (step := 48) (j := 11) w1021_0011_piece22 w1021_0011_piece23)

private theorem w1021_0012_piece24 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 24=true := by decide +kernel
private theorem w1021_0012_piece25 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 25=true := by decide +kernel
private theorem w1021_0012 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 12=true :=
  (join_windows (step := 48) (j := 12) w1021_0012_piece24 w1021_0012_piece25)

private theorem w1021_0013_piece26 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 26=true := by decide +kernel
private theorem w1021_0013_piece27 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 27=true := by decide +kernel
private theorem w1021_0013 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 13=true :=
  (join_windows (step := 48) (j := 13) w1021_0013_piece26 w1021_0013_piece27)

private theorem w1021_0014_piece28 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 28=true := by decide +kernel
private theorem w1021_0014_piece29 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 29=true := by decide +kernel
private theorem w1021_0014 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 14=true :=
  (join_windows (step := 48) (j := 14) w1021_0014_piece28 w1021_0014_piece29)

private theorem w1021_0015_piece30 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 30=true := by decide +kernel
private theorem w1021_0015_piece31 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 31=true := by decide +kernel
private theorem w1021_0015 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 15=true :=
  (join_windows (step := 48) (j := 15) w1021_0015_piece30 w1021_0015_piece31)

private theorem w1021_0016_piece32 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 32=true := by decide +kernel
private theorem w1021_0016_piece33 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 33=true := by decide +kernel
private theorem w1021_0016 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 16=true :=
  (join_windows (step := 48) (j := 16) w1021_0016_piece32 w1021_0016_piece33)

private theorem w1021_0017_piece34 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 34=true := by decide +kernel
private theorem w1021_0017_piece35 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 35=true := by decide +kernel
private theorem w1021_0017 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 17=true :=
  (join_windows (step := 48) (j := 17) w1021_0017_piece34 w1021_0017_piece35)

private theorem w1021_0018_piece36 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 36=true := by decide +kernel
private theorem w1021_0018_piece37 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 37=true := by decide +kernel
private theorem w1021_0018 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 18=true :=
  (join_windows (step := 48) (j := 18) w1021_0018_piece36 w1021_0018_piece37)

private theorem w1021_0019_piece38 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 38=true := by decide +kernel
private theorem w1021_0019_piece39 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 39=true := by decide +kernel
private theorem w1021_0019 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 19=true :=
  (join_windows (step := 48) (j := 19) w1021_0019_piece38 w1021_0019_piece39)

private theorem w1021_0020_piece40 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 40=true := by decide +kernel
private theorem w1021_0020_piece41 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 41=true := by decide +kernel
private theorem w1021_0020 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 20=true :=
  (join_windows (step := 48) (j := 20) w1021_0020_piece40 w1021_0020_piece41)

private theorem w1021_0021_piece42 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 42=true := by decide +kernel
private theorem w1021_0021_piece43 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 43=true := by decide +kernel
private theorem w1021_0021 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 21=true :=
  (join_windows (step := 48) (j := 21) w1021_0021_piece42 w1021_0021_piece43)

private theorem w1021_0022_piece44 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 44=true := by decide +kernel
private theorem w1021_0022_piece45 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 45=true := by decide +kernel
private theorem w1021_0022 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 22=true :=
  (join_windows (step := 48) (j := 22) w1021_0022_piece44 w1021_0022_piece45)

private theorem w1021_0023_piece46 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 46=true := by decide +kernel
private theorem w1021_0023_piece47 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 47=true := by decide +kernel
private theorem w1021_0023 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 23=true :=
  (join_windows (step := 48) (j := 23) w1021_0023_piece46 w1021_0023_piece47)

private theorem w1021_0024_piece48 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 48=true := by decide +kernel
private theorem w1021_0024_piece49 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 49=true := by decide +kernel
private theorem w1021_0024 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 24=true :=
  (join_windows (step := 48) (j := 24) w1021_0024_piece48 w1021_0024_piece49)

private theorem w1021_0025_piece50 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 50=true := by decide +kernel
private theorem w1021_0025_piece51 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 51=true := by decide +kernel
private theorem w1021_0025 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 25=true :=
  (join_windows (step := 48) (j := 25) w1021_0025_piece50 w1021_0025_piece51)

private theorem w1021_0026_piece52 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 52=true := by decide +kernel
private theorem w1021_0026_piece53 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 48 53=true := by decide +kernel
private theorem w1021_0026 : Machine.window 10 0 Numbers.base1021 PriceData.ledger1021 96 26=true :=
  (join_windows (step := 48) (j := 26) w1021_0026_piece52 w1021_0026_piece53)

theorem batch1021_0000 : Machine.batch 10 0 Numbers.base1021 PriceData.ledger1021 96 0 27=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1021_0000) w1021_0001) w1021_0002) w1021_0003) w1021_0004) w1021_0005) w1021_0006) w1021_0007) w1021_0008) w1021_0009) w1021_0010) w1021_0011) w1021_0012) w1021_0013) w1021_0014) w1021_0015) w1021_0016) w1021_0017) w1021_0018) w1021_0019) w1021_0020) w1021_0021) w1021_0022) w1021_0023) w1021_0024) w1021_0025) w1021_0026)

end Levine.BookPair.IntegerChecks
