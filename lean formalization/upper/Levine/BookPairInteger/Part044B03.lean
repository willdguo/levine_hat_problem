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

private theorem w1041_0000_piece0 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 0=true := by decide +kernel
private theorem w1041_0000_piece1 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 1=true := by decide +kernel
private theorem w1041_0000 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 0=true :=
  (join_windows (step := 48) (j := 0) w1041_0000_piece0 w1041_0000_piece1)

private theorem w1041_0001_piece2 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 2=true := by decide +kernel
private theorem w1041_0001_piece3 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 3=true := by decide +kernel
private theorem w1041_0001 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 1=true :=
  (join_windows (step := 48) (j := 1) w1041_0001_piece2 w1041_0001_piece3)

private theorem w1041_0002_piece4 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 4=true := by decide +kernel
private theorem w1041_0002_piece5 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 5=true := by decide +kernel
private theorem w1041_0002 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 2=true :=
  (join_windows (step := 48) (j := 2) w1041_0002_piece4 w1041_0002_piece5)

private theorem w1041_0003_piece6 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 6=true := by decide +kernel
private theorem w1041_0003_piece7 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 7=true := by decide +kernel
private theorem w1041_0003 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 3=true :=
  (join_windows (step := 48) (j := 3) w1041_0003_piece6 w1041_0003_piece7)

private theorem w1041_0004_piece8 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 8=true := by decide +kernel
private theorem w1041_0004_piece9 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 9=true := by decide +kernel
private theorem w1041_0004 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 4=true :=
  (join_windows (step := 48) (j := 4) w1041_0004_piece8 w1041_0004_piece9)

private theorem w1041_0005_piece10 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 10=true := by decide +kernel
private theorem w1041_0005_piece11 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 11=true := by decide +kernel
private theorem w1041_0005 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 5=true :=
  (join_windows (step := 48) (j := 5) w1041_0005_piece10 w1041_0005_piece11)

private theorem w1041_0006_piece12 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 12=true := by decide +kernel
private theorem w1041_0006_piece13 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 13=true := by decide +kernel
private theorem w1041_0006 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 6=true :=
  (join_windows (step := 48) (j := 6) w1041_0006_piece12 w1041_0006_piece13)

private theorem w1041_0007_piece14 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 14=true := by decide +kernel
private theorem w1041_0007_piece15 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 15=true := by decide +kernel
private theorem w1041_0007 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 7=true :=
  (join_windows (step := 48) (j := 7) w1041_0007_piece14 w1041_0007_piece15)

private theorem w1041_0008_piece16 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 16=true := by decide +kernel
private theorem w1041_0008_piece17 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 17=true := by decide +kernel
private theorem w1041_0008 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 8=true :=
  (join_windows (step := 48) (j := 8) w1041_0008_piece16 w1041_0008_piece17)

private theorem w1041_0009_piece18 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 18=true := by decide +kernel
private theorem w1041_0009_piece19 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 19=true := by decide +kernel
private theorem w1041_0009 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 9=true :=
  (join_windows (step := 48) (j := 9) w1041_0009_piece18 w1041_0009_piece19)

private theorem w1041_0010_piece20 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 20=true := by decide +kernel
private theorem w1041_0010_piece21 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 21=true := by decide +kernel
private theorem w1041_0010 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 10=true :=
  (join_windows (step := 48) (j := 10) w1041_0010_piece20 w1041_0010_piece21)

private theorem w1041_0011_piece22 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 22=true := by decide +kernel
private theorem w1041_0011_piece23 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 23=true := by decide +kernel
private theorem w1041_0011 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 11=true :=
  (join_windows (step := 48) (j := 11) w1041_0011_piece22 w1041_0011_piece23)

private theorem w1041_0012_piece24 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 24=true := by decide +kernel
private theorem w1041_0012_piece25 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 25=true := by decide +kernel
private theorem w1041_0012 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 12=true :=
  (join_windows (step := 48) (j := 12) w1041_0012_piece24 w1041_0012_piece25)

private theorem w1041_0013_piece26 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 26=true := by decide +kernel
private theorem w1041_0013_piece27 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 27=true := by decide +kernel
private theorem w1041_0013 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 13=true :=
  (join_windows (step := 48) (j := 13) w1041_0013_piece26 w1041_0013_piece27)

private theorem w1041_0014_piece28 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 28=true := by decide +kernel
private theorem w1041_0014_piece29 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 29=true := by decide +kernel
private theorem w1041_0014 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 14=true :=
  (join_windows (step := 48) (j := 14) w1041_0014_piece28 w1041_0014_piece29)

private theorem w1041_0015_piece30 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 30=true := by decide +kernel
private theorem w1041_0015_piece31 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 31=true := by decide +kernel
private theorem w1041_0015 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 15=true :=
  (join_windows (step := 48) (j := 15) w1041_0015_piece30 w1041_0015_piece31)

private theorem w1041_0016_piece32 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 32=true := by decide +kernel
private theorem w1041_0016_piece33 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 33=true := by decide +kernel
private theorem w1041_0016 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 16=true :=
  (join_windows (step := 48) (j := 16) w1041_0016_piece32 w1041_0016_piece33)

private theorem w1041_0017_piece34 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 34=true := by decide +kernel
private theorem w1041_0017_piece35 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 35=true := by decide +kernel
private theorem w1041_0017 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 17=true :=
  (join_windows (step := 48) (j := 17) w1041_0017_piece34 w1041_0017_piece35)

private theorem w1041_0018_piece36 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 36=true := by decide +kernel
private theorem w1041_0018_piece37 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 37=true := by decide +kernel
private theorem w1041_0018 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 18=true :=
  (join_windows (step := 48) (j := 18) w1041_0018_piece36 w1041_0018_piece37)

private theorem w1041_0019_piece38 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 38=true := by decide +kernel
private theorem w1041_0019_piece39 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 39=true := by decide +kernel
private theorem w1041_0019 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 19=true :=
  (join_windows (step := 48) (j := 19) w1041_0019_piece38 w1041_0019_piece39)

private theorem w1041_0020_piece40 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 40=true := by decide +kernel
private theorem w1041_0020_piece41 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 41=true := by decide +kernel
private theorem w1041_0020 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 20=true :=
  (join_windows (step := 48) (j := 20) w1041_0020_piece40 w1041_0020_piece41)

private theorem w1041_0021_piece42 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 42=true := by decide +kernel
private theorem w1041_0021_piece43 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 43=true := by decide +kernel
private theorem w1041_0021 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 21=true :=
  (join_windows (step := 48) (j := 21) w1041_0021_piece42 w1041_0021_piece43)

private theorem w1041_0022_piece44 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 44=true := by decide +kernel
private theorem w1041_0022_piece45 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 45=true := by decide +kernel
private theorem w1041_0022 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 22=true :=
  (join_windows (step := 48) (j := 22) w1041_0022_piece44 w1041_0022_piece45)

private theorem w1041_0023_piece46 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 46=true := by decide +kernel
private theorem w1041_0023_piece47 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 47=true := by decide +kernel
private theorem w1041_0023 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 23=true :=
  (join_windows (step := 48) (j := 23) w1041_0023_piece46 w1041_0023_piece47)

private theorem w1041_0024_piece48 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 48=true := by decide +kernel
private theorem w1041_0024_piece49 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 49=true := by decide +kernel
private theorem w1041_0024 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 24=true :=
  (join_windows (step := 48) (j := 24) w1041_0024_piece48 w1041_0024_piece49)

private theorem w1041_0025_piece50 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 50=true := by decide +kernel
private theorem w1041_0025_piece51 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 51=true := by decide +kernel
private theorem w1041_0025 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 25=true :=
  (join_windows (step := 48) (j := 25) w1041_0025_piece50 w1041_0025_piece51)

private theorem w1041_0026_piece52 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 52=true := by decide +kernel
private theorem w1041_0026_piece53 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 53=true := by decide +kernel
private theorem w1041_0026 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 26=true :=
  (join_windows (step := 48) (j := 26) w1041_0026_piece52 w1041_0026_piece53)

private theorem w1041_0027_piece54 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 54=true := by decide +kernel
private theorem w1041_0027_piece55 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 55=true := by decide +kernel
private theorem w1041_0027 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 27=true :=
  (join_windows (step := 48) (j := 27) w1041_0027_piece54 w1041_0027_piece55)

private theorem w1041_0028_piece56 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 56=true := by decide +kernel
private theorem w1041_0028_piece57 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 57=true := by decide +kernel
private theorem w1041_0028 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 28=true :=
  (join_windows (step := 48) (j := 28) w1041_0028_piece56 w1041_0028_piece57)

private theorem w1041_0029_piece58 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 58=true := by decide +kernel
private theorem w1041_0029_piece59 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 59=true := by decide +kernel
private theorem w1041_0029 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 29=true :=
  (join_windows (step := 48) (j := 29) w1041_0029_piece58 w1041_0029_piece59)

private theorem w1041_0030_piece60 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 60=true := by decide +kernel
private theorem w1041_0030_piece61 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 48 61=true := by decide +kernel
private theorem w1041_0030 : Machine.window 10 0 Numbers.base1041 PriceData.ledger1041 96 30=true :=
  (join_windows (step := 48) (j := 30) w1041_0030_piece60 w1041_0030_piece61)

theorem batch1041_0000 : Machine.batch 10 0 Numbers.base1041 PriceData.ledger1041 96 0 31=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1041_0000) w1041_0001) w1041_0002) w1041_0003) w1041_0004) w1041_0005) w1041_0006) w1041_0007) w1041_0008) w1041_0009) w1041_0010) w1041_0011) w1041_0012) w1041_0013) w1041_0014) w1041_0015) w1041_0016) w1041_0017) w1041_0018) w1041_0019) w1041_0020) w1041_0021) w1041_0022) w1041_0023) w1041_0024) w1041_0025) w1041_0026) w1041_0027) w1041_0028) w1041_0029) w1041_0030)

private theorem w1035_0000_piece0 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 0=true := by decide +kernel
private theorem w1035_0000_piece1 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 1=true := by decide +kernel
private theorem w1035_0000 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 0=true :=
  (join_windows (step := 48) (j := 0) w1035_0000_piece0 w1035_0000_piece1)

private theorem w1035_0001_piece2 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 2=true := by decide +kernel
private theorem w1035_0001_piece3 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 3=true := by decide +kernel
private theorem w1035_0001 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 1=true :=
  (join_windows (step := 48) (j := 1) w1035_0001_piece2 w1035_0001_piece3)

private theorem w1035_0002_piece4 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 4=true := by decide +kernel
private theorem w1035_0002_piece5 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 5=true := by decide +kernel
private theorem w1035_0002 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 2=true :=
  (join_windows (step := 48) (j := 2) w1035_0002_piece4 w1035_0002_piece5)

private theorem w1035_0003_piece6 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 6=true := by decide +kernel
private theorem w1035_0003_piece7 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 7=true := by decide +kernel
private theorem w1035_0003 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 3=true :=
  (join_windows (step := 48) (j := 3) w1035_0003_piece6 w1035_0003_piece7)

private theorem w1035_0004_piece8 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 8=true := by decide +kernel
private theorem w1035_0004_piece9 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 9=true := by decide +kernel
private theorem w1035_0004 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 4=true :=
  (join_windows (step := 48) (j := 4) w1035_0004_piece8 w1035_0004_piece9)

private theorem w1035_0005_piece10 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 10=true := by decide +kernel
private theorem w1035_0005_piece11 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 11=true := by decide +kernel
private theorem w1035_0005 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 5=true :=
  (join_windows (step := 48) (j := 5) w1035_0005_piece10 w1035_0005_piece11)

private theorem w1035_0006_piece12 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 12=true := by decide +kernel
private theorem w1035_0006_piece13 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 13=true := by decide +kernel
private theorem w1035_0006 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 6=true :=
  (join_windows (step := 48) (j := 6) w1035_0006_piece12 w1035_0006_piece13)

private theorem w1035_0007_piece14 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 14=true := by decide +kernel
private theorem w1035_0007_piece15 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 15=true := by decide +kernel
private theorem w1035_0007 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 7=true :=
  (join_windows (step := 48) (j := 7) w1035_0007_piece14 w1035_0007_piece15)

private theorem w1035_0008_piece16 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 16=true := by decide +kernel
private theorem w1035_0008_piece17 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 17=true := by decide +kernel
private theorem w1035_0008 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 8=true :=
  (join_windows (step := 48) (j := 8) w1035_0008_piece16 w1035_0008_piece17)

private theorem w1035_0009_piece18 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 18=true := by decide +kernel
private theorem w1035_0009_piece19 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 19=true := by decide +kernel
private theorem w1035_0009 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 9=true :=
  (join_windows (step := 48) (j := 9) w1035_0009_piece18 w1035_0009_piece19)

private theorem w1035_0010_piece20 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 20=true := by decide +kernel
private theorem w1035_0010_piece21 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 21=true := by decide +kernel
private theorem w1035_0010 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 10=true :=
  (join_windows (step := 48) (j := 10) w1035_0010_piece20 w1035_0010_piece21)

private theorem w1035_0011_piece22 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 22=true := by decide +kernel
private theorem w1035_0011_piece23 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 23=true := by decide +kernel
private theorem w1035_0011 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 11=true :=
  (join_windows (step := 48) (j := 11) w1035_0011_piece22 w1035_0011_piece23)

private theorem w1035_0012_piece24 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 24=true := by decide +kernel
private theorem w1035_0012_piece25 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 25=true := by decide +kernel
private theorem w1035_0012 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 12=true :=
  (join_windows (step := 48) (j := 12) w1035_0012_piece24 w1035_0012_piece25)

private theorem w1035_0013_piece26 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 26=true := by decide +kernel
private theorem w1035_0013_piece27 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 27=true := by decide +kernel
private theorem w1035_0013 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 13=true :=
  (join_windows (step := 48) (j := 13) w1035_0013_piece26 w1035_0013_piece27)

private theorem w1035_0014_piece28 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 28=true := by decide +kernel
private theorem w1035_0014_piece29 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 29=true := by decide +kernel
private theorem w1035_0014 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 14=true :=
  (join_windows (step := 48) (j := 14) w1035_0014_piece28 w1035_0014_piece29)

private theorem w1035_0015_piece30 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 30=true := by decide +kernel
private theorem w1035_0015_piece31 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 31=true := by decide +kernel
private theorem w1035_0015 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 15=true :=
  (join_windows (step := 48) (j := 15) w1035_0015_piece30 w1035_0015_piece31)

private theorem w1035_0016_piece32 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 32=true := by decide +kernel
private theorem w1035_0016_piece33 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 33=true := by decide +kernel
private theorem w1035_0016 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 16=true :=
  (join_windows (step := 48) (j := 16) w1035_0016_piece32 w1035_0016_piece33)

private theorem w1035_0017_piece34 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 34=true := by decide +kernel
private theorem w1035_0017_piece35 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 35=true := by decide +kernel
private theorem w1035_0017 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 17=true :=
  (join_windows (step := 48) (j := 17) w1035_0017_piece34 w1035_0017_piece35)

private theorem w1035_0018_piece36 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 36=true := by decide +kernel
private theorem w1035_0018_piece37 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 37=true := by decide +kernel
private theorem w1035_0018 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 18=true :=
  (join_windows (step := 48) (j := 18) w1035_0018_piece36 w1035_0018_piece37)

private theorem w1035_0019_piece38 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 38=true := by decide +kernel
private theorem w1035_0019_piece39 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 39=true := by decide +kernel
private theorem w1035_0019 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 19=true :=
  (join_windows (step := 48) (j := 19) w1035_0019_piece38 w1035_0019_piece39)

private theorem w1035_0020_piece40 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 40=true := by decide +kernel
private theorem w1035_0020_piece41 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 41=true := by decide +kernel
private theorem w1035_0020 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 20=true :=
  (join_windows (step := 48) (j := 20) w1035_0020_piece40 w1035_0020_piece41)

private theorem w1035_0021_piece42 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 42=true := by decide +kernel
private theorem w1035_0021_piece43 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 43=true := by decide +kernel
private theorem w1035_0021 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 21=true :=
  (join_windows (step := 48) (j := 21) w1035_0021_piece42 w1035_0021_piece43)

private theorem w1035_0022_piece44 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 44=true := by decide +kernel
private theorem w1035_0022_piece45 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 45=true := by decide +kernel
private theorem w1035_0022 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 22=true :=
  (join_windows (step := 48) (j := 22) w1035_0022_piece44 w1035_0022_piece45)

private theorem w1035_0023_piece46 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 46=true := by decide +kernel
private theorem w1035_0023_piece47 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 47=true := by decide +kernel
private theorem w1035_0023 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 23=true :=
  (join_windows (step := 48) (j := 23) w1035_0023_piece46 w1035_0023_piece47)

private theorem w1035_0024_piece48 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 48=true := by decide +kernel
private theorem w1035_0024_piece49 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 49=true := by decide +kernel
private theorem w1035_0024 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 24=true :=
  (join_windows (step := 48) (j := 24) w1035_0024_piece48 w1035_0024_piece49)

private theorem w1035_0025_piece50 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 50=true := by decide +kernel
private theorem w1035_0025_piece51 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 51=true := by decide +kernel
private theorem w1035_0025 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 25=true :=
  (join_windows (step := 48) (j := 25) w1035_0025_piece50 w1035_0025_piece51)

private theorem w1035_0026_piece52 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 52=true := by decide +kernel
private theorem w1035_0026_piece53 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 53=true := by decide +kernel
private theorem w1035_0026 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 26=true :=
  (join_windows (step := 48) (j := 26) w1035_0026_piece52 w1035_0026_piece53)

private theorem w1035_0027_piece54 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 54=true := by decide +kernel
private theorem w1035_0027_piece55 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 55=true := by decide +kernel
private theorem w1035_0027 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 27=true :=
  (join_windows (step := 48) (j := 27) w1035_0027_piece54 w1035_0027_piece55)

private theorem w1035_0028_piece56 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 56=true := by decide +kernel
private theorem w1035_0028_piece57 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 57=true := by decide +kernel
private theorem w1035_0028 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 28=true :=
  (join_windows (step := 48) (j := 28) w1035_0028_piece56 w1035_0028_piece57)

private theorem w1035_0029_piece58 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 58=true := by decide +kernel
private theorem w1035_0029_piece59 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 59=true := by decide +kernel
private theorem w1035_0029 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 29=true :=
  (join_windows (step := 48) (j := 29) w1035_0029_piece58 w1035_0029_piece59)

private theorem w1035_0030_piece60 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 60=true := by decide +kernel
private theorem w1035_0030_piece61 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 61=true := by decide +kernel
private theorem w1035_0030 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 30=true :=
  (join_windows (step := 48) (j := 30) w1035_0030_piece60 w1035_0030_piece61)

private theorem w1035_0031_piece62 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 62=true := by decide +kernel
private theorem w1035_0031_piece63 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 48 63=true := by decide +kernel
private theorem w1035_0031 : Machine.window 10 0 Numbers.base1035 PriceData.ledger1035 96 31=true :=
  (join_windows (step := 48) (j := 31) w1035_0031_piece62 w1035_0031_piece63)

theorem batch1035_0000 : Machine.batch 10 0 Numbers.base1035 PriceData.ledger1035 96 0 32=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1035_0000) w1035_0001) w1035_0002) w1035_0003) w1035_0004) w1035_0005) w1035_0006) w1035_0007) w1035_0008) w1035_0009) w1035_0010) w1035_0011) w1035_0012) w1035_0013) w1035_0014) w1035_0015) w1035_0016) w1035_0017) w1035_0018) w1035_0019) w1035_0020) w1035_0021) w1035_0022) w1035_0023) w1035_0024) w1035_0025) w1035_0026) w1035_0027) w1035_0028) w1035_0029) w1035_0030) w1035_0031)

end Levine.BookPair.IntegerChecks
