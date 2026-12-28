import Levine.BookPairNumbers.Part058
import Levine.BookPairPriceData.Part058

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

private theorem w2941_0000_piece0 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 0=true := by decide +kernel
private theorem w2941_0000_piece1 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 1=true := by decide +kernel
private theorem w2941_0000 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 0=true :=
  (join_windows (step := 48) (j := 0) w2941_0000_piece0 w2941_0000_piece1)

private theorem w2941_0001_piece2 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 2=true := by decide +kernel
private theorem w2941_0001_piece3 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 3=true := by decide +kernel
private theorem w2941_0001 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 1=true :=
  (join_windows (step := 48) (j := 1) w2941_0001_piece2 w2941_0001_piece3)

private theorem w2941_0002_piece4 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 4=true := by decide +kernel
private theorem w2941_0002_piece5 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 5=true := by decide +kernel
private theorem w2941_0002 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 2=true :=
  (join_windows (step := 48) (j := 2) w2941_0002_piece4 w2941_0002_piece5)

private theorem w2941_0003_piece6 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 6=true := by decide +kernel
private theorem w2941_0003_piece7 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 7=true := by decide +kernel
private theorem w2941_0003 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 3=true :=
  (join_windows (step := 48) (j := 3) w2941_0003_piece6 w2941_0003_piece7)

private theorem w2941_0004_piece8 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 8=true := by decide +kernel
private theorem w2941_0004_piece9 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 9=true := by decide +kernel
private theorem w2941_0004 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 4=true :=
  (join_windows (step := 48) (j := 4) w2941_0004_piece8 w2941_0004_piece9)

private theorem w2941_0005_piece10 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 10=true := by decide +kernel
private theorem w2941_0005_piece11 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 11=true := by decide +kernel
private theorem w2941_0005 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 5=true :=
  (join_windows (step := 48) (j := 5) w2941_0005_piece10 w2941_0005_piece11)

private theorem w2941_0006_piece12 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 12=true := by decide +kernel
private theorem w2941_0006_piece13 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 13=true := by decide +kernel
private theorem w2941_0006 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 6=true :=
  (join_windows (step := 48) (j := 6) w2941_0006_piece12 w2941_0006_piece13)

private theorem w2941_0007_piece14 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 14=true := by decide +kernel
private theorem w2941_0007_piece15 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 15=true := by decide +kernel
private theorem w2941_0007 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 7=true :=
  (join_windows (step := 48) (j := 7) w2941_0007_piece14 w2941_0007_piece15)

private theorem w2941_0008_piece16 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 16=true := by decide +kernel
private theorem w2941_0008_piece17 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 17=true := by decide +kernel
private theorem w2941_0008 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 8=true :=
  (join_windows (step := 48) (j := 8) w2941_0008_piece16 w2941_0008_piece17)

private theorem w2941_0009_piece18 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 18=true := by decide +kernel
private theorem w2941_0009_piece19 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 19=true := by decide +kernel
private theorem w2941_0009 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 9=true :=
  (join_windows (step := 48) (j := 9) w2941_0009_piece18 w2941_0009_piece19)

private theorem w2941_0010_piece20 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 20=true := by decide +kernel
private theorem w2941_0010_piece21 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 21=true := by decide +kernel
private theorem w2941_0010 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 10=true :=
  (join_windows (step := 48) (j := 10) w2941_0010_piece20 w2941_0010_piece21)

private theorem w2941_0011_piece22 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 22=true := by decide +kernel
private theorem w2941_0011_piece23 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 23=true := by decide +kernel
private theorem w2941_0011 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 11=true :=
  (join_windows (step := 48) (j := 11) w2941_0011_piece22 w2941_0011_piece23)

private theorem w2941_0012_piece24 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 24=true := by decide +kernel
private theorem w2941_0012_piece25 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 25=true := by decide +kernel
private theorem w2941_0012 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 12=true :=
  (join_windows (step := 48) (j := 12) w2941_0012_piece24 w2941_0012_piece25)

private theorem w2941_0013_piece26 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 26=true := by decide +kernel
private theorem w2941_0013_piece27 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 27=true := by decide +kernel
private theorem w2941_0013 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 13=true :=
  (join_windows (step := 48) (j := 13) w2941_0013_piece26 w2941_0013_piece27)

private theorem w2941_0014_piece28 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 28=true := by decide +kernel
private theorem w2941_0014_piece29 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 29=true := by decide +kernel
private theorem w2941_0014 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 14=true :=
  (join_windows (step := 48) (j := 14) w2941_0014_piece28 w2941_0014_piece29)

private theorem w2941_0015_piece30 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 30=true := by decide +kernel
private theorem w2941_0015_piece31 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 31=true := by decide +kernel
private theorem w2941_0015 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 15=true :=
  (join_windows (step := 48) (j := 15) w2941_0015_piece30 w2941_0015_piece31)

private theorem w2941_0016_piece32 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 32=true := by decide +kernel
private theorem w2941_0016_piece33 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 33=true := by decide +kernel
private theorem w2941_0016 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 16=true :=
  (join_windows (step := 48) (j := 16) w2941_0016_piece32 w2941_0016_piece33)

private theorem w2941_0017_piece34 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 34=true := by decide +kernel
private theorem w2941_0017_piece35 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 35=true := by decide +kernel
private theorem w2941_0017 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 17=true :=
  (join_windows (step := 48) (j := 17) w2941_0017_piece34 w2941_0017_piece35)

private theorem w2941_0018_piece36 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 36=true := by decide +kernel
private theorem w2941_0018_piece37 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 37=true := by decide +kernel
private theorem w2941_0018 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 18=true :=
  (join_windows (step := 48) (j := 18) w2941_0018_piece36 w2941_0018_piece37)

private theorem w2941_0019_piece38 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 38=true := by decide +kernel
private theorem w2941_0019_piece39 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 39=true := by decide +kernel
private theorem w2941_0019 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 19=true :=
  (join_windows (step := 48) (j := 19) w2941_0019_piece38 w2941_0019_piece39)

private theorem w2941_0020_piece40 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 40=true := by decide +kernel
private theorem w2941_0020_piece41 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 41=true := by decide +kernel
private theorem w2941_0020 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 20=true :=
  (join_windows (step := 48) (j := 20) w2941_0020_piece40 w2941_0020_piece41)

private theorem w2941_0021_piece42 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 42=true := by decide +kernel
private theorem w2941_0021_piece43 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 43=true := by decide +kernel
private theorem w2941_0021 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 21=true :=
  (join_windows (step := 48) (j := 21) w2941_0021_piece42 w2941_0021_piece43)

private theorem w2941_0022_piece44 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 44=true := by decide +kernel
private theorem w2941_0022_piece45 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 45=true := by decide +kernel
private theorem w2941_0022 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 22=true :=
  (join_windows (step := 48) (j := 22) w2941_0022_piece44 w2941_0022_piece45)

private theorem w2941_0023_piece46 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 46=true := by decide +kernel
private theorem w2941_0023_piece47 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 47=true := by decide +kernel
private theorem w2941_0023 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 23=true :=
  (join_windows (step := 48) (j := 23) w2941_0023_piece46 w2941_0023_piece47)

private theorem w2941_0024_piece48 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 48=true := by decide +kernel
private theorem w2941_0024_piece49 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 49=true := by decide +kernel
private theorem w2941_0024 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 24=true :=
  (join_windows (step := 48) (j := 24) w2941_0024_piece48 w2941_0024_piece49)

private theorem w2941_0025_piece50 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 50=true := by decide +kernel
private theorem w2941_0025_piece51 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 51=true := by decide +kernel
private theorem w2941_0025 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 25=true :=
  (join_windows (step := 48) (j := 25) w2941_0025_piece50 w2941_0025_piece51)

private theorem w2941_0026_piece52 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 52=true := by decide +kernel
private theorem w2941_0026_piece53 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 53=true := by decide +kernel
private theorem w2941_0026 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 26=true :=
  (join_windows (step := 48) (j := 26) w2941_0026_piece52 w2941_0026_piece53)

private theorem w2941_0027_piece54 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 54=true := by decide +kernel
private theorem w2941_0027_piece55 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 55=true := by decide +kernel
private theorem w2941_0027 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 27=true :=
  (join_windows (step := 48) (j := 27) w2941_0027_piece54 w2941_0027_piece55)

private theorem w2941_0028_piece56 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 56=true := by decide +kernel
private theorem w2941_0028_piece57 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 57=true := by decide +kernel
private theorem w2941_0028 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 28=true :=
  (join_windows (step := 48) (j := 28) w2941_0028_piece56 w2941_0028_piece57)

private theorem w2941_0029_piece58 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 58=true := by decide +kernel
private theorem w2941_0029_piece59 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 59=true := by decide +kernel
private theorem w2941_0029 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 29=true :=
  (join_windows (step := 48) (j := 29) w2941_0029_piece58 w2941_0029_piece59)

private theorem w2941_0030_piece60 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 60=true := by decide +kernel
private theorem w2941_0030_piece61 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 61=true := by decide +kernel
private theorem w2941_0030 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 30=true :=
  (join_windows (step := 48) (j := 30) w2941_0030_piece60 w2941_0030_piece61)

private theorem w2941_0031_piece62 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 62=true := by decide +kernel
private theorem w2941_0031_piece63 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 48 63=true := by decide +kernel
private theorem w2941_0031 : Machine.window 10 0 Numbers.base2941 PriceData.ledger2941 96 31=true :=
  (join_windows (step := 48) (j := 31) w2941_0031_piece62 w2941_0031_piece63)

theorem batch2941_0000 : Machine.batch 10 0 Numbers.base2941 PriceData.ledger2941 96 0 32=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2941_0000) w2941_0001) w2941_0002) w2941_0003) w2941_0004) w2941_0005) w2941_0006) w2941_0007) w2941_0008) w2941_0009) w2941_0010) w2941_0011) w2941_0012) w2941_0013) w2941_0014) w2941_0015) w2941_0016) w2941_0017) w2941_0018) w2941_0019) w2941_0020) w2941_0021) w2941_0022) w2941_0023) w2941_0024) w2941_0025) w2941_0026) w2941_0027) w2941_0028) w2941_0029) w2941_0030) w2941_0031)

private theorem w2953_0000_piece0 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 0=true := by decide +kernel
private theorem w2953_0000_piece1 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 1=true := by decide +kernel
private theorem w2953_0000 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 0=true :=
  (join_windows (step := 48) (j := 0) w2953_0000_piece0 w2953_0000_piece1)

private theorem w2953_0001_piece2 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 2=true := by decide +kernel
private theorem w2953_0001_piece3 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 3=true := by decide +kernel
private theorem w2953_0001 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 1=true :=
  (join_windows (step := 48) (j := 1) w2953_0001_piece2 w2953_0001_piece3)

private theorem w2953_0002_piece4 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 4=true := by decide +kernel
private theorem w2953_0002_piece5 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 5=true := by decide +kernel
private theorem w2953_0002 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 2=true :=
  (join_windows (step := 48) (j := 2) w2953_0002_piece4 w2953_0002_piece5)

private theorem w2953_0003_piece6 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 6=true := by decide +kernel
private theorem w2953_0003_piece7 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 7=true := by decide +kernel
private theorem w2953_0003 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 3=true :=
  (join_windows (step := 48) (j := 3) w2953_0003_piece6 w2953_0003_piece7)

private theorem w2953_0004_piece8 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 8=true := by decide +kernel
private theorem w2953_0004_piece9 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 9=true := by decide +kernel
private theorem w2953_0004 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 4=true :=
  (join_windows (step := 48) (j := 4) w2953_0004_piece8 w2953_0004_piece9)

private theorem w2953_0005_piece10 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 10=true := by decide +kernel
private theorem w2953_0005_piece11 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 11=true := by decide +kernel
private theorem w2953_0005 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 5=true :=
  (join_windows (step := 48) (j := 5) w2953_0005_piece10 w2953_0005_piece11)

private theorem w2953_0006_piece12 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 12=true := by decide +kernel
private theorem w2953_0006_piece13 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 13=true := by decide +kernel
private theorem w2953_0006 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 6=true :=
  (join_windows (step := 48) (j := 6) w2953_0006_piece12 w2953_0006_piece13)

private theorem w2953_0007_piece14 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 14=true := by decide +kernel
private theorem w2953_0007_piece15 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 15=true := by decide +kernel
private theorem w2953_0007 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 7=true :=
  (join_windows (step := 48) (j := 7) w2953_0007_piece14 w2953_0007_piece15)

private theorem w2953_0008_piece16 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 16=true := by decide +kernel
private theorem w2953_0008_piece17 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 17=true := by decide +kernel
private theorem w2953_0008 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 8=true :=
  (join_windows (step := 48) (j := 8) w2953_0008_piece16 w2953_0008_piece17)

private theorem w2953_0009_piece18 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 18=true := by decide +kernel
private theorem w2953_0009_piece19 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 19=true := by decide +kernel
private theorem w2953_0009 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 9=true :=
  (join_windows (step := 48) (j := 9) w2953_0009_piece18 w2953_0009_piece19)

private theorem w2953_0010_piece20 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 20=true := by decide +kernel
private theorem w2953_0010_piece21 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 21=true := by decide +kernel
private theorem w2953_0010 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 10=true :=
  (join_windows (step := 48) (j := 10) w2953_0010_piece20 w2953_0010_piece21)

private theorem w2953_0011_piece22 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 22=true := by decide +kernel
private theorem w2953_0011_piece23 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 23=true := by decide +kernel
private theorem w2953_0011 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 11=true :=
  (join_windows (step := 48) (j := 11) w2953_0011_piece22 w2953_0011_piece23)

private theorem w2953_0012_piece24 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 24=true := by decide +kernel
private theorem w2953_0012_piece25 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 25=true := by decide +kernel
private theorem w2953_0012 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 12=true :=
  (join_windows (step := 48) (j := 12) w2953_0012_piece24 w2953_0012_piece25)

private theorem w2953_0013_piece26 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 26=true := by decide +kernel
private theorem w2953_0013_piece27 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 27=true := by decide +kernel
private theorem w2953_0013 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 13=true :=
  (join_windows (step := 48) (j := 13) w2953_0013_piece26 w2953_0013_piece27)

private theorem w2953_0014_piece28 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 28=true := by decide +kernel
private theorem w2953_0014_piece29 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 29=true := by decide +kernel
private theorem w2953_0014 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 14=true :=
  (join_windows (step := 48) (j := 14) w2953_0014_piece28 w2953_0014_piece29)

private theorem w2953_0015_piece30 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 30=true := by decide +kernel
private theorem w2953_0015_piece31 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 31=true := by decide +kernel
private theorem w2953_0015 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 15=true :=
  (join_windows (step := 48) (j := 15) w2953_0015_piece30 w2953_0015_piece31)

private theorem w2953_0016_piece32 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 32=true := by decide +kernel
private theorem w2953_0016_piece33 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 33=true := by decide +kernel
private theorem w2953_0016 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 16=true :=
  (join_windows (step := 48) (j := 16) w2953_0016_piece32 w2953_0016_piece33)

private theorem w2953_0017_piece34 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 34=true := by decide +kernel
private theorem w2953_0017_piece35 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 35=true := by decide +kernel
private theorem w2953_0017 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 17=true :=
  (join_windows (step := 48) (j := 17) w2953_0017_piece34 w2953_0017_piece35)

private theorem w2953_0018_piece36 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 36=true := by decide +kernel
private theorem w2953_0018_piece37 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 37=true := by decide +kernel
private theorem w2953_0018 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 18=true :=
  (join_windows (step := 48) (j := 18) w2953_0018_piece36 w2953_0018_piece37)

private theorem w2953_0019_piece38 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 38=true := by decide +kernel
private theorem w2953_0019_piece39 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 39=true := by decide +kernel
private theorem w2953_0019 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 19=true :=
  (join_windows (step := 48) (j := 19) w2953_0019_piece38 w2953_0019_piece39)

private theorem w2953_0020_piece40 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 40=true := by decide +kernel
private theorem w2953_0020_piece41 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 41=true := by decide +kernel
private theorem w2953_0020 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 20=true :=
  (join_windows (step := 48) (j := 20) w2953_0020_piece40 w2953_0020_piece41)

private theorem w2953_0021_piece42 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 42=true := by decide +kernel
private theorem w2953_0021_piece43 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 43=true := by decide +kernel
private theorem w2953_0021 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 21=true :=
  (join_windows (step := 48) (j := 21) w2953_0021_piece42 w2953_0021_piece43)

private theorem w2953_0022_piece44 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 44=true := by decide +kernel
private theorem w2953_0022_piece45 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 45=true := by decide +kernel
private theorem w2953_0022 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 22=true :=
  (join_windows (step := 48) (j := 22) w2953_0022_piece44 w2953_0022_piece45)

private theorem w2953_0023_piece46 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 46=true := by decide +kernel
private theorem w2953_0023_piece47 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 47=true := by decide +kernel
private theorem w2953_0023 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 23=true :=
  (join_windows (step := 48) (j := 23) w2953_0023_piece46 w2953_0023_piece47)

private theorem w2953_0024_piece48 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 48=true := by decide +kernel
private theorem w2953_0024_piece49 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 49=true := by decide +kernel
private theorem w2953_0024 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 24=true :=
  (join_windows (step := 48) (j := 24) w2953_0024_piece48 w2953_0024_piece49)

private theorem w2953_0025_piece50 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 50=true := by decide +kernel
private theorem w2953_0025_piece51 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 51=true := by decide +kernel
private theorem w2953_0025 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 25=true :=
  (join_windows (step := 48) (j := 25) w2953_0025_piece50 w2953_0025_piece51)

private theorem w2953_0026_piece52 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 52=true := by decide +kernel
private theorem w2953_0026_piece53 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 53=true := by decide +kernel
private theorem w2953_0026 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 26=true :=
  (join_windows (step := 48) (j := 26) w2953_0026_piece52 w2953_0026_piece53)

private theorem w2953_0027_piece54 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 54=true := by decide +kernel
private theorem w2953_0027_piece55 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 55=true := by decide +kernel
private theorem w2953_0027 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 27=true :=
  (join_windows (step := 48) (j := 27) w2953_0027_piece54 w2953_0027_piece55)

private theorem w2953_0028_piece56 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 56=true := by decide +kernel
private theorem w2953_0028_piece57 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 57=true := by decide +kernel
private theorem w2953_0028 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 28=true :=
  (join_windows (step := 48) (j := 28) w2953_0028_piece56 w2953_0028_piece57)

private theorem w2953_0029_piece58 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 58=true := by decide +kernel
private theorem w2953_0029_piece59 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 59=true := by decide +kernel
private theorem w2953_0029 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 29=true :=
  (join_windows (step := 48) (j := 29) w2953_0029_piece58 w2953_0029_piece59)

private theorem w2953_0030_piece60 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 60=true := by decide +kernel
private theorem w2953_0030_piece61 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 61=true := by decide +kernel
private theorem w2953_0030 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 30=true :=
  (join_windows (step := 48) (j := 30) w2953_0030_piece60 w2953_0030_piece61)

private theorem w2953_0031_piece62 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 62=true := by decide +kernel
private theorem w2953_0031_piece63 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 63=true := by decide +kernel
private theorem w2953_0031 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 31=true :=
  (join_windows (step := 48) (j := 31) w2953_0031_piece62 w2953_0031_piece63)

private theorem w2953_0032_piece64 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 64=true := by decide +kernel
private theorem w2953_0032_piece65 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 48 65=true := by decide +kernel
private theorem w2953_0032 : Machine.window 10 0 Numbers.base2953 PriceData.ledger2953 96 32=true :=
  (join_windows (step := 48) (j := 32) w2953_0032_piece64 w2953_0032_piece65)

theorem batch2953_0000 : Machine.batch 10 0 Numbers.base2953 PriceData.ledger2953 96 0 33=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2953_0000) w2953_0001) w2953_0002) w2953_0003) w2953_0004) w2953_0005) w2953_0006) w2953_0007) w2953_0008) w2953_0009) w2953_0010) w2953_0011) w2953_0012) w2953_0013) w2953_0014) w2953_0015) w2953_0016) w2953_0017) w2953_0018) w2953_0019) w2953_0020) w2953_0021) w2953_0022) w2953_0023) w2953_0024) w2953_0025) w2953_0026) w2953_0027) w2953_0028) w2953_0029) w2953_0030) w2953_0031) w2953_0032)

end Levine.BookPair.IntegerChecks
