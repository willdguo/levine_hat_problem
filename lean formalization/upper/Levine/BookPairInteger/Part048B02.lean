import Levine.BookPairNumbers.Part048
import Levine.BookPairPriceData.Part048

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

private theorem w1330_0000_piece0 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 0=true := by decide +kernel
private theorem w1330_0000_piece1 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 1=true := by decide +kernel
private theorem w1330_0000 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 0=true :=
  (join_windows (step := 48) (j := 0) w1330_0000_piece0 w1330_0000_piece1)

private theorem w1330_0001_piece2 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 2=true := by decide +kernel
private theorem w1330_0001_piece3 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 3=true := by decide +kernel
private theorem w1330_0001 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 1=true :=
  (join_windows (step := 48) (j := 1) w1330_0001_piece2 w1330_0001_piece3)

private theorem w1330_0002_piece4 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 4=true := by decide +kernel
private theorem w1330_0002_piece5 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 5=true := by decide +kernel
private theorem w1330_0002 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 2=true :=
  (join_windows (step := 48) (j := 2) w1330_0002_piece4 w1330_0002_piece5)

private theorem w1330_0003_piece6 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 6=true := by decide +kernel
private theorem w1330_0003_piece7 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 7=true := by decide +kernel
private theorem w1330_0003 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 3=true :=
  (join_windows (step := 48) (j := 3) w1330_0003_piece6 w1330_0003_piece7)

private theorem w1330_0004_piece8 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 8=true := by decide +kernel
private theorem w1330_0004_piece9 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 9=true := by decide +kernel
private theorem w1330_0004 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 4=true :=
  (join_windows (step := 48) (j := 4) w1330_0004_piece8 w1330_0004_piece9)

private theorem w1330_0005_piece10 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 10=true := by decide +kernel
private theorem w1330_0005_piece11 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 11=true := by decide +kernel
private theorem w1330_0005 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 5=true :=
  (join_windows (step := 48) (j := 5) w1330_0005_piece10 w1330_0005_piece11)

private theorem w1330_0006_piece12 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 12=true := by decide +kernel
private theorem w1330_0006_piece13 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 13=true := by decide +kernel
private theorem w1330_0006 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 6=true :=
  (join_windows (step := 48) (j := 6) w1330_0006_piece12 w1330_0006_piece13)

private theorem w1330_0007_piece14 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 14=true := by decide +kernel
private theorem w1330_0007_piece15 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 15=true := by decide +kernel
private theorem w1330_0007 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 7=true :=
  (join_windows (step := 48) (j := 7) w1330_0007_piece14 w1330_0007_piece15)

private theorem w1330_0008_piece16 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 16=true := by decide +kernel
private theorem w1330_0008_piece17 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 17=true := by decide +kernel
private theorem w1330_0008 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 8=true :=
  (join_windows (step := 48) (j := 8) w1330_0008_piece16 w1330_0008_piece17)

private theorem w1330_0009_piece18 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 18=true := by decide +kernel
private theorem w1330_0009_piece19 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 19=true := by decide +kernel
private theorem w1330_0009 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 9=true :=
  (join_windows (step := 48) (j := 9) w1330_0009_piece18 w1330_0009_piece19)

private theorem w1330_0010_piece20 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 20=true := by decide +kernel
private theorem w1330_0010_piece21 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 21=true := by decide +kernel
private theorem w1330_0010 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 10=true :=
  (join_windows (step := 48) (j := 10) w1330_0010_piece20 w1330_0010_piece21)

private theorem w1330_0011_piece22 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 22=true := by decide +kernel
private theorem w1330_0011_piece23 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 23=true := by decide +kernel
private theorem w1330_0011 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 11=true :=
  (join_windows (step := 48) (j := 11) w1330_0011_piece22 w1330_0011_piece23)

private theorem w1330_0012_piece24 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 24=true := by decide +kernel
private theorem w1330_0012_piece25 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 25=true := by decide +kernel
private theorem w1330_0012 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 12=true :=
  (join_windows (step := 48) (j := 12) w1330_0012_piece24 w1330_0012_piece25)

private theorem w1330_0013_piece26 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 26=true := by decide +kernel
private theorem w1330_0013_piece27 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 27=true := by decide +kernel
private theorem w1330_0013 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 13=true :=
  (join_windows (step := 48) (j := 13) w1330_0013_piece26 w1330_0013_piece27)

private theorem w1330_0014_piece28 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 28=true := by decide +kernel
private theorem w1330_0014_piece29 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 29=true := by decide +kernel
private theorem w1330_0014 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 14=true :=
  (join_windows (step := 48) (j := 14) w1330_0014_piece28 w1330_0014_piece29)

private theorem w1330_0015_piece30 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 30=true := by decide +kernel
private theorem w1330_0015_piece31 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 31=true := by decide +kernel
private theorem w1330_0015 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 15=true :=
  (join_windows (step := 48) (j := 15) w1330_0015_piece30 w1330_0015_piece31)

private theorem w1330_0016_piece32 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 32=true := by decide +kernel
private theorem w1330_0016_piece33 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 33=true := by decide +kernel
private theorem w1330_0016 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 16=true :=
  (join_windows (step := 48) (j := 16) w1330_0016_piece32 w1330_0016_piece33)

private theorem w1330_0017_piece34 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 34=true := by decide +kernel
private theorem w1330_0017_piece35 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 35=true := by decide +kernel
private theorem w1330_0017 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 17=true :=
  (join_windows (step := 48) (j := 17) w1330_0017_piece34 w1330_0017_piece35)

private theorem w1330_0018_piece36 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 36=true := by decide +kernel
private theorem w1330_0018_piece37 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 37=true := by decide +kernel
private theorem w1330_0018 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 18=true :=
  (join_windows (step := 48) (j := 18) w1330_0018_piece36 w1330_0018_piece37)

private theorem w1330_0019_piece38 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 38=true := by decide +kernel
private theorem w1330_0019_piece39 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 39=true := by decide +kernel
private theorem w1330_0019 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 19=true :=
  (join_windows (step := 48) (j := 19) w1330_0019_piece38 w1330_0019_piece39)

private theorem w1330_0020_piece40 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 40=true := by decide +kernel
private theorem w1330_0020_piece41 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 41=true := by decide +kernel
private theorem w1330_0020 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 20=true :=
  (join_windows (step := 48) (j := 20) w1330_0020_piece40 w1330_0020_piece41)

private theorem w1330_0021_piece42 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 42=true := by decide +kernel
private theorem w1330_0021_piece43 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 43=true := by decide +kernel
private theorem w1330_0021 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 21=true :=
  (join_windows (step := 48) (j := 21) w1330_0021_piece42 w1330_0021_piece43)

private theorem w1330_0022_piece44 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 44=true := by decide +kernel
private theorem w1330_0022_piece45 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 45=true := by decide +kernel
private theorem w1330_0022 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 22=true :=
  (join_windows (step := 48) (j := 22) w1330_0022_piece44 w1330_0022_piece45)

private theorem w1330_0023_piece46 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 46=true := by decide +kernel
private theorem w1330_0023_piece47 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 47=true := by decide +kernel
private theorem w1330_0023 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 23=true :=
  (join_windows (step := 48) (j := 23) w1330_0023_piece46 w1330_0023_piece47)

private theorem w1330_0024_piece48 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 48=true := by decide +kernel
private theorem w1330_0024_piece49 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 49=true := by decide +kernel
private theorem w1330_0024 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 24=true :=
  (join_windows (step := 48) (j := 24) w1330_0024_piece48 w1330_0024_piece49)

private theorem w1330_0025_piece50 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 50=true := by decide +kernel
private theorem w1330_0025_piece51 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 51=true := by decide +kernel
private theorem w1330_0025 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 25=true :=
  (join_windows (step := 48) (j := 25) w1330_0025_piece50 w1330_0025_piece51)

private theorem w1330_0026_piece52 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 52=true := by decide +kernel
private theorem w1330_0026_piece53 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 53=true := by decide +kernel
private theorem w1330_0026 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 26=true :=
  (join_windows (step := 48) (j := 26) w1330_0026_piece52 w1330_0026_piece53)

private theorem w1330_0027_piece54 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 54=true := by decide +kernel
private theorem w1330_0027_piece55 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 55=true := by decide +kernel
private theorem w1330_0027 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 27=true :=
  (join_windows (step := 48) (j := 27) w1330_0027_piece54 w1330_0027_piece55)

private theorem w1330_0028_piece56 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 56=true := by decide +kernel
private theorem w1330_0028_piece57 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 57=true := by decide +kernel
private theorem w1330_0028 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 28=true :=
  (join_windows (step := 48) (j := 28) w1330_0028_piece56 w1330_0028_piece57)

private theorem w1330_0029_piece58 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 58=true := by decide +kernel
private theorem w1330_0029_piece59 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 59=true := by decide +kernel
private theorem w1330_0029 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 29=true :=
  (join_windows (step := 48) (j := 29) w1330_0029_piece58 w1330_0029_piece59)

private theorem w1330_0030_piece60 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 60=true := by decide +kernel
private theorem w1330_0030_piece61 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 61=true := by decide +kernel
private theorem w1330_0030 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 30=true :=
  (join_windows (step := 48) (j := 30) w1330_0030_piece60 w1330_0030_piece61)

private theorem w1330_0031_piece62 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 62=true := by decide +kernel
private theorem w1330_0031_piece63 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 63=true := by decide +kernel
private theorem w1330_0031 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 31=true :=
  (join_windows (step := 48) (j := 31) w1330_0031_piece62 w1330_0031_piece63)

private theorem w1330_0032_piece64 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 64=true := by decide +kernel
private theorem w1330_0032_piece65 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 48 65=true := by decide +kernel
private theorem w1330_0032 : Machine.window 8 0 Numbers.base1330 PriceData.ledger1330 96 32=true :=
  (join_windows (step := 48) (j := 32) w1330_0032_piece64 w1330_0032_piece65)

theorem batch1330_0000 : Machine.batch 8 0 Numbers.base1330 PriceData.ledger1330 96 0 33=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1330_0000) w1330_0001) w1330_0002) w1330_0003) w1330_0004) w1330_0005) w1330_0006) w1330_0007) w1330_0008) w1330_0009) w1330_0010) w1330_0011) w1330_0012) w1330_0013) w1330_0014) w1330_0015) w1330_0016) w1330_0017) w1330_0018) w1330_0019) w1330_0020) w1330_0021) w1330_0022) w1330_0023) w1330_0024) w1330_0025) w1330_0026) w1330_0027) w1330_0028) w1330_0029) w1330_0030) w1330_0031) w1330_0032)

private theorem w1352_0000_piece0 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 0=true := by decide +kernel
private theorem w1352_0000_piece1 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 1=true := by decide +kernel
private theorem w1352_0000 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 0=true :=
  (join_windows (step := 48) (j := 0) w1352_0000_piece0 w1352_0000_piece1)

private theorem w1352_0001_piece2 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 2=true := by decide +kernel
private theorem w1352_0001_piece3 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 3=true := by decide +kernel
private theorem w1352_0001 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 1=true :=
  (join_windows (step := 48) (j := 1) w1352_0001_piece2 w1352_0001_piece3)

private theorem w1352_0002_piece4 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 4=true := by decide +kernel
private theorem w1352_0002_piece5 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 5=true := by decide +kernel
private theorem w1352_0002 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 2=true :=
  (join_windows (step := 48) (j := 2) w1352_0002_piece4 w1352_0002_piece5)

private theorem w1352_0003_piece6 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 6=true := by decide +kernel
private theorem w1352_0003_piece7 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 7=true := by decide +kernel
private theorem w1352_0003 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 3=true :=
  (join_windows (step := 48) (j := 3) w1352_0003_piece6 w1352_0003_piece7)

private theorem w1352_0004_piece8 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 8=true := by decide +kernel
private theorem w1352_0004_piece9 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 9=true := by decide +kernel
private theorem w1352_0004 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 4=true :=
  (join_windows (step := 48) (j := 4) w1352_0004_piece8 w1352_0004_piece9)

private theorem w1352_0005_piece10 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 10=true := by decide +kernel
private theorem w1352_0005_piece11 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 11=true := by decide +kernel
private theorem w1352_0005 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 5=true :=
  (join_windows (step := 48) (j := 5) w1352_0005_piece10 w1352_0005_piece11)

private theorem w1352_0006_piece12 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 12=true := by decide +kernel
private theorem w1352_0006_piece13 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 13=true := by decide +kernel
private theorem w1352_0006 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 6=true :=
  (join_windows (step := 48) (j := 6) w1352_0006_piece12 w1352_0006_piece13)

private theorem w1352_0007_piece14 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 14=true := by decide +kernel
private theorem w1352_0007_piece15 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 15=true := by decide +kernel
private theorem w1352_0007 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 7=true :=
  (join_windows (step := 48) (j := 7) w1352_0007_piece14 w1352_0007_piece15)

private theorem w1352_0008_piece16 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 16=true := by decide +kernel
private theorem w1352_0008_piece17 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 17=true := by decide +kernel
private theorem w1352_0008 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 8=true :=
  (join_windows (step := 48) (j := 8) w1352_0008_piece16 w1352_0008_piece17)

private theorem w1352_0009_piece18 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 18=true := by decide +kernel
private theorem w1352_0009_piece19 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 19=true := by decide +kernel
private theorem w1352_0009 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 9=true :=
  (join_windows (step := 48) (j := 9) w1352_0009_piece18 w1352_0009_piece19)

private theorem w1352_0010_piece20 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 20=true := by decide +kernel
private theorem w1352_0010_piece21 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 21=true := by decide +kernel
private theorem w1352_0010 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 10=true :=
  (join_windows (step := 48) (j := 10) w1352_0010_piece20 w1352_0010_piece21)

private theorem w1352_0011_piece22 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 22=true := by decide +kernel
private theorem w1352_0011_piece23 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 23=true := by decide +kernel
private theorem w1352_0011 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 11=true :=
  (join_windows (step := 48) (j := 11) w1352_0011_piece22 w1352_0011_piece23)

private theorem w1352_0012_piece24 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 24=true := by decide +kernel
private theorem w1352_0012_piece25 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 25=true := by decide +kernel
private theorem w1352_0012 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 12=true :=
  (join_windows (step := 48) (j := 12) w1352_0012_piece24 w1352_0012_piece25)

private theorem w1352_0013_piece26 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 26=true := by decide +kernel
private theorem w1352_0013_piece27 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 27=true := by decide +kernel
private theorem w1352_0013 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 13=true :=
  (join_windows (step := 48) (j := 13) w1352_0013_piece26 w1352_0013_piece27)

private theorem w1352_0014_piece28 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 28=true := by decide +kernel
private theorem w1352_0014_piece29 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 29=true := by decide +kernel
private theorem w1352_0014 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 14=true :=
  (join_windows (step := 48) (j := 14) w1352_0014_piece28 w1352_0014_piece29)

private theorem w1352_0015_piece30 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 30=true := by decide +kernel
private theorem w1352_0015_piece31 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 31=true := by decide +kernel
private theorem w1352_0015 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 15=true :=
  (join_windows (step := 48) (j := 15) w1352_0015_piece30 w1352_0015_piece31)

private theorem w1352_0016_piece32 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 32=true := by decide +kernel
private theorem w1352_0016_piece33 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 33=true := by decide +kernel
private theorem w1352_0016 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 16=true :=
  (join_windows (step := 48) (j := 16) w1352_0016_piece32 w1352_0016_piece33)

private theorem w1352_0017_piece34 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 34=true := by decide +kernel
private theorem w1352_0017_piece35 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 35=true := by decide +kernel
private theorem w1352_0017 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 17=true :=
  (join_windows (step := 48) (j := 17) w1352_0017_piece34 w1352_0017_piece35)

private theorem w1352_0018_piece36 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 36=true := by decide +kernel
private theorem w1352_0018_piece37 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 37=true := by decide +kernel
private theorem w1352_0018 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 18=true :=
  (join_windows (step := 48) (j := 18) w1352_0018_piece36 w1352_0018_piece37)

private theorem w1352_0019_piece38 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 38=true := by decide +kernel
private theorem w1352_0019_piece39 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 39=true := by decide +kernel
private theorem w1352_0019 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 19=true :=
  (join_windows (step := 48) (j := 19) w1352_0019_piece38 w1352_0019_piece39)

private theorem w1352_0020_piece40 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 40=true := by decide +kernel
private theorem w1352_0020_piece41 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 41=true := by decide +kernel
private theorem w1352_0020 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 20=true :=
  (join_windows (step := 48) (j := 20) w1352_0020_piece40 w1352_0020_piece41)

private theorem w1352_0021_piece42 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 42=true := by decide +kernel
private theorem w1352_0021_piece43 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 43=true := by decide +kernel
private theorem w1352_0021 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 21=true :=
  (join_windows (step := 48) (j := 21) w1352_0021_piece42 w1352_0021_piece43)

private theorem w1352_0022_piece44 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 44=true := by decide +kernel
private theorem w1352_0022_piece45 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 45=true := by decide +kernel
private theorem w1352_0022 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 22=true :=
  (join_windows (step := 48) (j := 22) w1352_0022_piece44 w1352_0022_piece45)

private theorem w1352_0023_piece46 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 46=true := by decide +kernel
private theorem w1352_0023_piece47 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 47=true := by decide +kernel
private theorem w1352_0023 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 23=true :=
  (join_windows (step := 48) (j := 23) w1352_0023_piece46 w1352_0023_piece47)

private theorem w1352_0024_piece48 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 48=true := by decide +kernel
private theorem w1352_0024_piece49 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 49=true := by decide +kernel
private theorem w1352_0024 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 24=true :=
  (join_windows (step := 48) (j := 24) w1352_0024_piece48 w1352_0024_piece49)

private theorem w1352_0025_piece50 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 50=true := by decide +kernel
private theorem w1352_0025_piece51 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 51=true := by decide +kernel
private theorem w1352_0025 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 25=true :=
  (join_windows (step := 48) (j := 25) w1352_0025_piece50 w1352_0025_piece51)

private theorem w1352_0026_piece52 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 52=true := by decide +kernel
private theorem w1352_0026_piece53 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 53=true := by decide +kernel
private theorem w1352_0026 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 26=true :=
  (join_windows (step := 48) (j := 26) w1352_0026_piece52 w1352_0026_piece53)

private theorem w1352_0027_piece54 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 54=true := by decide +kernel
private theorem w1352_0027_piece55 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 55=true := by decide +kernel
private theorem w1352_0027 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 27=true :=
  (join_windows (step := 48) (j := 27) w1352_0027_piece54 w1352_0027_piece55)

private theorem w1352_0028_piece56 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 56=true := by decide +kernel
private theorem w1352_0028_piece57 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 57=true := by decide +kernel
private theorem w1352_0028 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 28=true :=
  (join_windows (step := 48) (j := 28) w1352_0028_piece56 w1352_0028_piece57)

private theorem w1352_0029_piece58 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 58=true := by decide +kernel
private theorem w1352_0029_piece59 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 59=true := by decide +kernel
private theorem w1352_0029 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 29=true :=
  (join_windows (step := 48) (j := 29) w1352_0029_piece58 w1352_0029_piece59)

private theorem w1352_0030_piece60 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 60=true := by decide +kernel
private theorem w1352_0030_piece61 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 61=true := by decide +kernel
private theorem w1352_0030 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 30=true :=
  (join_windows (step := 48) (j := 30) w1352_0030_piece60 w1352_0030_piece61)

private theorem w1352_0031_piece62 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 62=true := by decide +kernel
private theorem w1352_0031_piece63 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 63=true := by decide +kernel
private theorem w1352_0031 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 31=true :=
  (join_windows (step := 48) (j := 31) w1352_0031_piece62 w1352_0031_piece63)

private theorem w1352_0032_piece64 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 64=true := by decide +kernel
private theorem w1352_0032_piece65 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 48 65=true := by decide +kernel
private theorem w1352_0032 : Machine.window 8 0 Numbers.base1352 PriceData.ledger1352 96 32=true :=
  (join_windows (step := 48) (j := 32) w1352_0032_piece64 w1352_0032_piece65)

theorem batch1352_0000 : Machine.batch 8 0 Numbers.base1352 PriceData.ledger1352 96 0 33=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1352_0000) w1352_0001) w1352_0002) w1352_0003) w1352_0004) w1352_0005) w1352_0006) w1352_0007) w1352_0008) w1352_0009) w1352_0010) w1352_0011) w1352_0012) w1352_0013) w1352_0014) w1352_0015) w1352_0016) w1352_0017) w1352_0018) w1352_0019) w1352_0020) w1352_0021) w1352_0022) w1352_0023) w1352_0024) w1352_0025) w1352_0026) w1352_0027) w1352_0028) w1352_0029) w1352_0030) w1352_0031) w1352_0032)

end Levine.BookPair.IntegerChecks
