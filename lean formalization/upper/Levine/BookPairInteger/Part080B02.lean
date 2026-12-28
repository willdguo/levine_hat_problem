import Levine.BookPairNumbers.Part080
import Levine.BookPairPriceData.Part080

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

private theorem w8240_0000_piece0 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 0=true := by decide +kernel
private theorem w8240_0000_piece1 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 1=true := by decide +kernel
private theorem w8240_0000 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 0=true :=
  (join_windows (step := 48) (j := 0) w8240_0000_piece0 w8240_0000_piece1)

private theorem w8240_0001_piece2 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 2=true := by decide +kernel
private theorem w8240_0001_piece3 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 3=true := by decide +kernel
private theorem w8240_0001 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 1=true :=
  (join_windows (step := 48) (j := 1) w8240_0001_piece2 w8240_0001_piece3)

private theorem w8240_0002_piece4 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 4=true := by decide +kernel
private theorem w8240_0002_piece5 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 5=true := by decide +kernel
private theorem w8240_0002 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 2=true :=
  (join_windows (step := 48) (j := 2) w8240_0002_piece4 w8240_0002_piece5)

private theorem w8240_0003_piece6 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 6=true := by decide +kernel
private theorem w8240_0003_piece7 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 7=true := by decide +kernel
private theorem w8240_0003 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 3=true :=
  (join_windows (step := 48) (j := 3) w8240_0003_piece6 w8240_0003_piece7)

private theorem w8240_0004_piece8 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 8=true := by decide +kernel
private theorem w8240_0004_piece9 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 9=true := by decide +kernel
private theorem w8240_0004 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 4=true :=
  (join_windows (step := 48) (j := 4) w8240_0004_piece8 w8240_0004_piece9)

private theorem w8240_0005_piece10 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 10=true := by decide +kernel
private theorem w8240_0005_piece11 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 11=true := by decide +kernel
private theorem w8240_0005 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 5=true :=
  (join_windows (step := 48) (j := 5) w8240_0005_piece10 w8240_0005_piece11)

private theorem w8240_0006_piece12 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 12=true := by decide +kernel
private theorem w8240_0006_piece13 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 13=true := by decide +kernel
private theorem w8240_0006 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 6=true :=
  (join_windows (step := 48) (j := 6) w8240_0006_piece12 w8240_0006_piece13)

private theorem w8240_0007_piece14 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 14=true := by decide +kernel
private theorem w8240_0007_piece15 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 15=true := by decide +kernel
private theorem w8240_0007 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 7=true :=
  (join_windows (step := 48) (j := 7) w8240_0007_piece14 w8240_0007_piece15)

private theorem w8240_0008_piece16 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 16=true := by decide +kernel
private theorem w8240_0008_piece17 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 17=true := by decide +kernel
private theorem w8240_0008 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 8=true :=
  (join_windows (step := 48) (j := 8) w8240_0008_piece16 w8240_0008_piece17)

private theorem w8240_0009_piece18 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 18=true := by decide +kernel
private theorem w8240_0009_piece19 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 19=true := by decide +kernel
private theorem w8240_0009 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 9=true :=
  (join_windows (step := 48) (j := 9) w8240_0009_piece18 w8240_0009_piece19)

private theorem w8240_0010_piece20 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 20=true := by decide +kernel
private theorem w8240_0010_piece21 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 21=true := by decide +kernel
private theorem w8240_0010 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 10=true :=
  (join_windows (step := 48) (j := 10) w8240_0010_piece20 w8240_0010_piece21)

private theorem w8240_0011_piece22 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 22=true := by decide +kernel
private theorem w8240_0011_piece23 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 23=true := by decide +kernel
private theorem w8240_0011 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 11=true :=
  (join_windows (step := 48) (j := 11) w8240_0011_piece22 w8240_0011_piece23)

private theorem w8240_0012_piece24 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 24=true := by decide +kernel
private theorem w8240_0012_piece25 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 25=true := by decide +kernel
private theorem w8240_0012 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 12=true :=
  (join_windows (step := 48) (j := 12) w8240_0012_piece24 w8240_0012_piece25)

private theorem w8240_0013_piece26 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 26=true := by decide +kernel
private theorem w8240_0013_piece27 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 27=true := by decide +kernel
private theorem w8240_0013 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 13=true :=
  (join_windows (step := 48) (j := 13) w8240_0013_piece26 w8240_0013_piece27)

private theorem w8240_0014_piece28 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 28=true := by decide +kernel
private theorem w8240_0014_piece29 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 29=true := by decide +kernel
private theorem w8240_0014 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 14=true :=
  (join_windows (step := 48) (j := 14) w8240_0014_piece28 w8240_0014_piece29)

private theorem w8240_0015_piece30 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 30=true := by decide +kernel
private theorem w8240_0015_piece31 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 31=true := by decide +kernel
private theorem w8240_0015 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 15=true :=
  (join_windows (step := 48) (j := 15) w8240_0015_piece30 w8240_0015_piece31)

private theorem w8240_0016_piece32 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 32=true := by decide +kernel
private theorem w8240_0016_piece33 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 33=true := by decide +kernel
private theorem w8240_0016 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 16=true :=
  (join_windows (step := 48) (j := 16) w8240_0016_piece32 w8240_0016_piece33)

private theorem w8240_0017_piece34 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 34=true := by decide +kernel
private theorem w8240_0017_piece35 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 35=true := by decide +kernel
private theorem w8240_0017 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 17=true :=
  (join_windows (step := 48) (j := 17) w8240_0017_piece34 w8240_0017_piece35)

private theorem w8240_0018_piece36 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 36=true := by decide +kernel
private theorem w8240_0018_piece37 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 37=true := by decide +kernel
private theorem w8240_0018 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 18=true :=
  (join_windows (step := 48) (j := 18) w8240_0018_piece36 w8240_0018_piece37)

private theorem w8240_0019_piece38 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 38=true := by decide +kernel
private theorem w8240_0019_piece39 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 39=true := by decide +kernel
private theorem w8240_0019 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 19=true :=
  (join_windows (step := 48) (j := 19) w8240_0019_piece38 w8240_0019_piece39)

private theorem w8240_0020_piece40 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 40=true := by decide +kernel
private theorem w8240_0020_piece41 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 41=true := by decide +kernel
private theorem w8240_0020 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 20=true :=
  (join_windows (step := 48) (j := 20) w8240_0020_piece40 w8240_0020_piece41)

private theorem w8240_0021_piece42 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 42=true := by decide +kernel
private theorem w8240_0021_piece43 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 43=true := by decide +kernel
private theorem w8240_0021 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 21=true :=
  (join_windows (step := 48) (j := 21) w8240_0021_piece42 w8240_0021_piece43)

private theorem w8240_0022_piece44 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 44=true := by decide +kernel
private theorem w8240_0022_piece45 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 45=true := by decide +kernel
private theorem w8240_0022 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 22=true :=
  (join_windows (step := 48) (j := 22) w8240_0022_piece44 w8240_0022_piece45)

private theorem w8240_0023_piece46 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 46=true := by decide +kernel
private theorem w8240_0023_piece47 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 47=true := by decide +kernel
private theorem w8240_0023 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 23=true :=
  (join_windows (step := 48) (j := 23) w8240_0023_piece46 w8240_0023_piece47)

private theorem w8240_0024_piece48 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 48=true := by decide +kernel
private theorem w8240_0024_piece49 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 49=true := by decide +kernel
private theorem w8240_0024 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 24=true :=
  (join_windows (step := 48) (j := 24) w8240_0024_piece48 w8240_0024_piece49)

private theorem w8240_0025_piece50 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 50=true := by decide +kernel
private theorem w8240_0025_piece51 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 51=true := by decide +kernel
private theorem w8240_0025 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 25=true :=
  (join_windows (step := 48) (j := 25) w8240_0025_piece50 w8240_0025_piece51)

private theorem w8240_0026_piece52 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 52=true := by decide +kernel
private theorem w8240_0026_piece53 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 53=true := by decide +kernel
private theorem w8240_0026 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 26=true :=
  (join_windows (step := 48) (j := 26) w8240_0026_piece52 w8240_0026_piece53)

private theorem w8240_0027_piece54 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 54=true := by decide +kernel
private theorem w8240_0027_piece55 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 55=true := by decide +kernel
private theorem w8240_0027 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 27=true :=
  (join_windows (step := 48) (j := 27) w8240_0027_piece54 w8240_0027_piece55)

private theorem w8240_0028_piece56 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 56=true := by decide +kernel
private theorem w8240_0028_piece57 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 57=true := by decide +kernel
private theorem w8240_0028 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 28=true :=
  (join_windows (step := 48) (j := 28) w8240_0028_piece56 w8240_0028_piece57)

private theorem w8240_0029_piece58 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 58=true := by decide +kernel
private theorem w8240_0029_piece59 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 48 59=true := by decide +kernel
private theorem w8240_0029 : Machine.window 8 2 Numbers.base8240 PriceData.ledger8240 96 29=true :=
  (join_windows (step := 48) (j := 29) w8240_0029_piece58 w8240_0029_piece59)

theorem batch8240_0000 : Machine.batch 8 2 Numbers.base8240 PriceData.ledger8240 96 0 30=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8240_0000) w8240_0001) w8240_0002) w8240_0003) w8240_0004) w8240_0005) w8240_0006) w8240_0007) w8240_0008) w8240_0009) w8240_0010) w8240_0011) w8240_0012) w8240_0013) w8240_0014) w8240_0015) w8240_0016) w8240_0017) w8240_0018) w8240_0019) w8240_0020) w8240_0021) w8240_0022) w8240_0023) w8240_0024) w8240_0025) w8240_0026) w8240_0027) w8240_0028) w8240_0029)

private theorem w8244_0000_piece0 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 0=true := by decide +kernel
private theorem w8244_0000_piece1 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 1=true := by decide +kernel
private theorem w8244_0000_piece2 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 2=true := by decide +kernel
private theorem w8244_0000_piece3 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 3=true := by decide +kernel
private theorem w8244_0000 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8244_0000_piece0 w8244_0000_piece1) (join_windows (step := 24) (j := 1) w8244_0000_piece2 w8244_0000_piece3))

private theorem w8244_0001_piece4 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 4=true := by decide +kernel
private theorem w8244_0001_piece5 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 5=true := by decide +kernel
private theorem w8244_0001_piece6 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 6=true := by decide +kernel
private theorem w8244_0001_piece7 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 7=true := by decide +kernel
private theorem w8244_0001 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8244_0001_piece4 w8244_0001_piece5) (join_windows (step := 24) (j := 3) w8244_0001_piece6 w8244_0001_piece7))

private theorem w8244_0002_piece8 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 8=true := by decide +kernel
private theorem w8244_0002_piece9 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 9=true := by decide +kernel
private theorem w8244_0002_piece10 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 10=true := by decide +kernel
private theorem w8244_0002_piece11 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 11=true := by decide +kernel
private theorem w8244_0002 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8244_0002_piece8 w8244_0002_piece9) (join_windows (step := 24) (j := 5) w8244_0002_piece10 w8244_0002_piece11))

private theorem w8244_0003_piece12 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 12=true := by decide +kernel
private theorem w8244_0003_piece13 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 13=true := by decide +kernel
private theorem w8244_0003_piece14 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 14=true := by decide +kernel
private theorem w8244_0003_piece15 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 15=true := by decide +kernel
private theorem w8244_0003 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8244_0003_piece12 w8244_0003_piece13) (join_windows (step := 24) (j := 7) w8244_0003_piece14 w8244_0003_piece15))

private theorem w8244_0004_piece16 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 16=true := by decide +kernel
private theorem w8244_0004_piece17 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 17=true := by decide +kernel
private theorem w8244_0004_piece18 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 18=true := by decide +kernel
private theorem w8244_0004_piece19 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 19=true := by decide +kernel
private theorem w8244_0004 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8244_0004_piece16 w8244_0004_piece17) (join_windows (step := 24) (j := 9) w8244_0004_piece18 w8244_0004_piece19))

private theorem w8244_0005_piece20 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 20=true := by decide +kernel
private theorem w8244_0005_piece21 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 21=true := by decide +kernel
private theorem w8244_0005_piece22 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 22=true := by decide +kernel
private theorem w8244_0005_piece23 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 23=true := by decide +kernel
private theorem w8244_0005 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8244_0005_piece20 w8244_0005_piece21) (join_windows (step := 24) (j := 11) w8244_0005_piece22 w8244_0005_piece23))

private theorem w8244_0006_piece24 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 24=true := by decide +kernel
private theorem w8244_0006_piece25 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 25=true := by decide +kernel
private theorem w8244_0006_piece26 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 26=true := by decide +kernel
private theorem w8244_0006_piece27 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 27=true := by decide +kernel
private theorem w8244_0006 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8244_0006_piece24 w8244_0006_piece25) (join_windows (step := 24) (j := 13) w8244_0006_piece26 w8244_0006_piece27))

private theorem w8244_0007_piece28 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 28=true := by decide +kernel
private theorem w8244_0007_piece29 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 29=true := by decide +kernel
private theorem w8244_0007_piece30 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 30=true := by decide +kernel
private theorem w8244_0007_piece31 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 31=true := by decide +kernel
private theorem w8244_0007 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8244_0007_piece28 w8244_0007_piece29) (join_windows (step := 24) (j := 15) w8244_0007_piece30 w8244_0007_piece31))

private theorem w8244_0008_piece32 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 32=true := by decide +kernel
private theorem w8244_0008_piece33 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 33=true := by decide +kernel
private theorem w8244_0008_piece34 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 34=true := by decide +kernel
private theorem w8244_0008_piece35 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 35=true := by decide +kernel
private theorem w8244_0008 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8244_0008_piece32 w8244_0008_piece33) (join_windows (step := 24) (j := 17) w8244_0008_piece34 w8244_0008_piece35))

private theorem w8244_0009_piece36 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 36=true := by decide +kernel
private theorem w8244_0009_piece37 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 37=true := by decide +kernel
private theorem w8244_0009_piece38 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 38=true := by decide +kernel
private theorem w8244_0009_piece39 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 39=true := by decide +kernel
private theorem w8244_0009 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8244_0009_piece36 w8244_0009_piece37) (join_windows (step := 24) (j := 19) w8244_0009_piece38 w8244_0009_piece39))

private theorem w8244_0010_piece40 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 40=true := by decide +kernel
private theorem w8244_0010_piece41 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 41=true := by decide +kernel
private theorem w8244_0010_piece42 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 42=true := by decide +kernel
private theorem w8244_0010_piece43 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 43=true := by decide +kernel
private theorem w8244_0010 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8244_0010_piece40 w8244_0010_piece41) (join_windows (step := 24) (j := 21) w8244_0010_piece42 w8244_0010_piece43))

private theorem w8244_0011_piece44 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 44=true := by decide +kernel
private theorem w8244_0011_piece45 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 45=true := by decide +kernel
private theorem w8244_0011_piece46 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 46=true := by decide +kernel
private theorem w8244_0011_piece47 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 47=true := by decide +kernel
private theorem w8244_0011 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8244_0011_piece44 w8244_0011_piece45) (join_windows (step := 24) (j := 23) w8244_0011_piece46 w8244_0011_piece47))

private theorem w8244_0012_piece48 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 48=true := by decide +kernel
private theorem w8244_0012_piece49 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 49=true := by decide +kernel
private theorem w8244_0012_piece50 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 50=true := by decide +kernel
private theorem w8244_0012_piece51 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 51=true := by decide +kernel
private theorem w8244_0012 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w8244_0012_piece48 w8244_0012_piece49) (join_windows (step := 24) (j := 25) w8244_0012_piece50 w8244_0012_piece51))

private theorem w8244_0013_piece52 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 52=true := by decide +kernel
private theorem w8244_0013_piece53 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 53=true := by decide +kernel
private theorem w8244_0013_piece54 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 54=true := by decide +kernel
private theorem w8244_0013_piece55 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 55=true := by decide +kernel
private theorem w8244_0013 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w8244_0013_piece52 w8244_0013_piece53) (join_windows (step := 24) (j := 27) w8244_0013_piece54 w8244_0013_piece55))

private theorem w8244_0014_piece56 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 56=true := by decide +kernel
private theorem w8244_0014_piece57 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 57=true := by decide +kernel
private theorem w8244_0014_piece58 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 58=true := by decide +kernel
private theorem w8244_0014_piece59 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 59=true := by decide +kernel
private theorem w8244_0014 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w8244_0014_piece56 w8244_0014_piece57) (join_windows (step := 24) (j := 29) w8244_0014_piece58 w8244_0014_piece59))

private theorem w8244_0015_piece60 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 60=true := by decide +kernel
private theorem w8244_0015_piece61 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 61=true := by decide +kernel
private theorem w8244_0015_piece62 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 62=true := by decide +kernel
private theorem w8244_0015_piece63 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 63=true := by decide +kernel
private theorem w8244_0015 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w8244_0015_piece60 w8244_0015_piece61) (join_windows (step := 24) (j := 31) w8244_0015_piece62 w8244_0015_piece63))

private theorem w8244_0016_piece64 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 64=true := by decide +kernel
private theorem w8244_0016_piece65 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 65=true := by decide +kernel
private theorem w8244_0016_piece66 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 66=true := by decide +kernel
private theorem w8244_0016_piece67 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 67=true := by decide +kernel
private theorem w8244_0016 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w8244_0016_piece64 w8244_0016_piece65) (join_windows (step := 24) (j := 33) w8244_0016_piece66 w8244_0016_piece67))

private theorem w8244_0017_piece68 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 68=true := by decide +kernel
private theorem w8244_0017_piece69 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 69=true := by decide +kernel
private theorem w8244_0017_piece70 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 70=true := by decide +kernel
private theorem w8244_0017_piece71 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 71=true := by decide +kernel
private theorem w8244_0017 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w8244_0017_piece68 w8244_0017_piece69) (join_windows (step := 24) (j := 35) w8244_0017_piece70 w8244_0017_piece71))

private theorem w8244_0018_piece72 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 72=true := by decide +kernel
private theorem w8244_0018_piece73 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 73=true := by decide +kernel
private theorem w8244_0018_piece74 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 74=true := by decide +kernel
private theorem w8244_0018_piece75 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 75=true := by decide +kernel
private theorem w8244_0018 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w8244_0018_piece72 w8244_0018_piece73) (join_windows (step := 24) (j := 37) w8244_0018_piece74 w8244_0018_piece75))

private theorem w8244_0019_piece76 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 76=true := by decide +kernel
private theorem w8244_0019_piece77 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 77=true := by decide +kernel
private theorem w8244_0019_piece78 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 78=true := by decide +kernel
private theorem w8244_0019_piece79 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 79=true := by decide +kernel
private theorem w8244_0019 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w8244_0019_piece76 w8244_0019_piece77) (join_windows (step := 24) (j := 39) w8244_0019_piece78 w8244_0019_piece79))

private theorem w8244_0020_piece80 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 80=true := by decide +kernel
private theorem w8244_0020_piece81 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 81=true := by decide +kernel
private theorem w8244_0020_piece82 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 82=true := by decide +kernel
private theorem w8244_0020_piece83 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 83=true := by decide +kernel
private theorem w8244_0020 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w8244_0020_piece80 w8244_0020_piece81) (join_windows (step := 24) (j := 41) w8244_0020_piece82 w8244_0020_piece83))

private theorem w8244_0021_piece84 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 84=true := by decide +kernel
private theorem w8244_0021_piece85 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 85=true := by decide +kernel
private theorem w8244_0021_piece86 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 86=true := by decide +kernel
private theorem w8244_0021_piece87 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 87=true := by decide +kernel
private theorem w8244_0021 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w8244_0021_piece84 w8244_0021_piece85) (join_windows (step := 24) (j := 43) w8244_0021_piece86 w8244_0021_piece87))

private theorem w8244_0022_piece88 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 88=true := by decide +kernel
private theorem w8244_0022_piece89 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 89=true := by decide +kernel
private theorem w8244_0022_piece90 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 90=true := by decide +kernel
private theorem w8244_0022_piece91 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 91=true := by decide +kernel
private theorem w8244_0022 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w8244_0022_piece88 w8244_0022_piece89) (join_windows (step := 24) (j := 45) w8244_0022_piece90 w8244_0022_piece91))

private theorem w8244_0023_piece92 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 92=true := by decide +kernel
private theorem w8244_0023_piece93 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 93=true := by decide +kernel
private theorem w8244_0023_piece94 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 94=true := by decide +kernel
private theorem w8244_0023_piece95 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 95=true := by decide +kernel
private theorem w8244_0023 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w8244_0023_piece92 w8244_0023_piece93) (join_windows (step := 24) (j := 47) w8244_0023_piece94 w8244_0023_piece95))

private theorem w8244_0024_piece96 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 96=true := by decide +kernel
private theorem w8244_0024_piece97 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 97=true := by decide +kernel
private theorem w8244_0024_piece98 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 98=true := by decide +kernel
private theorem w8244_0024_piece99 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 99=true := by decide +kernel
private theorem w8244_0024 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 24=true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) w8244_0024_piece96 w8244_0024_piece97) (join_windows (step := 24) (j := 49) w8244_0024_piece98 w8244_0024_piece99))

private theorem w8244_0025_piece100 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 100=true := by decide +kernel
private theorem w8244_0025_piece101 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 101=true := by decide +kernel
private theorem w8244_0025_piece102 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 102=true := by decide +kernel
private theorem w8244_0025_piece103 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 103=true := by decide +kernel
private theorem w8244_0025 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 25=true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) w8244_0025_piece100 w8244_0025_piece101) (join_windows (step := 24) (j := 51) w8244_0025_piece102 w8244_0025_piece103))

private theorem w8244_0026_piece104 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 104=true := by decide +kernel
private theorem w8244_0026_piece105 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 105=true := by decide +kernel
private theorem w8244_0026_piece106 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 106=true := by decide +kernel
private theorem w8244_0026_piece107 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 107=true := by decide +kernel
private theorem w8244_0026 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 26=true :=
  (join_windows (step := 48) (j := 26) (join_windows (step := 24) (j := 52) w8244_0026_piece104 w8244_0026_piece105) (join_windows (step := 24) (j := 53) w8244_0026_piece106 w8244_0026_piece107))

private theorem w8244_0027_piece108 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 108=true := by decide +kernel
private theorem w8244_0027_piece109 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 109=true := by decide +kernel
private theorem w8244_0027_piece110 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 110=true := by decide +kernel
private theorem w8244_0027_piece111 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 111=true := by decide +kernel
private theorem w8244_0027 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 27=true :=
  (join_windows (step := 48) (j := 27) (join_windows (step := 24) (j := 54) w8244_0027_piece108 w8244_0027_piece109) (join_windows (step := 24) (j := 55) w8244_0027_piece110 w8244_0027_piece111))

private theorem w8244_0028_piece112 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 112=true := by decide +kernel
private theorem w8244_0028_piece113 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 113=true := by decide +kernel
private theorem w8244_0028_piece114 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 114=true := by decide +kernel
private theorem w8244_0028_piece115 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 115=true := by decide +kernel
private theorem w8244_0028 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 28=true :=
  (join_windows (step := 48) (j := 28) (join_windows (step := 24) (j := 56) w8244_0028_piece112 w8244_0028_piece113) (join_windows (step := 24) (j := 57) w8244_0028_piece114 w8244_0028_piece115))

private theorem w8244_0029_piece116 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 116=true := by decide +kernel
private theorem w8244_0029_piece117 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 117=true := by decide +kernel
private theorem w8244_0029_piece118 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 118=true := by decide +kernel
private theorem w8244_0029_piece119 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 119=true := by decide +kernel
private theorem w8244_0029 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 29=true :=
  (join_windows (step := 48) (j := 29) (join_windows (step := 24) (j := 58) w8244_0029_piece116 w8244_0029_piece117) (join_windows (step := 24) (j := 59) w8244_0029_piece118 w8244_0029_piece119))

private theorem w8244_0030_piece120 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 120=true := by decide +kernel
private theorem w8244_0030_piece121 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 121=true := by decide +kernel
private theorem w8244_0030_piece122 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 122=true := by decide +kernel
private theorem w8244_0030_piece123 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 123=true := by decide +kernel
private theorem w8244_0030 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 30=true :=
  (join_windows (step := 48) (j := 30) (join_windows (step := 24) (j := 60) w8244_0030_piece120 w8244_0030_piece121) (join_windows (step := 24) (j := 61) w8244_0030_piece122 w8244_0030_piece123))

private theorem w8244_0031_piece124 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 124=true := by decide +kernel
private theorem w8244_0031_piece125 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 125=true := by decide +kernel
private theorem w8244_0031_piece126 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 126=true := by decide +kernel
private theorem w8244_0031_piece127 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 127=true := by decide +kernel
private theorem w8244_0031 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 31=true :=
  (join_windows (step := 48) (j := 31) (join_windows (step := 24) (j := 62) w8244_0031_piece124 w8244_0031_piece125) (join_windows (step := 24) (j := 63) w8244_0031_piece126 w8244_0031_piece127))

private theorem w8244_0032_piece128 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 128=true := by decide +kernel
private theorem w8244_0032_piece129 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 129=true := by decide +kernel
private theorem w8244_0032_piece130 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 130=true := by decide +kernel
private theorem w8244_0032_piece131 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 131=true := by decide +kernel
private theorem w8244_0032 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 32=true :=
  (join_windows (step := 48) (j := 32) (join_windows (step := 24) (j := 64) w8244_0032_piece128 w8244_0032_piece129) (join_windows (step := 24) (j := 65) w8244_0032_piece130 w8244_0032_piece131))

private theorem w8244_0033_piece132 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 132=true := by decide +kernel
private theorem w8244_0033_piece133 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 133=true := by decide +kernel
private theorem w8244_0033_piece134 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 134=true := by decide +kernel
private theorem w8244_0033_piece135 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 135=true := by decide +kernel
private theorem w8244_0033 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 33=true :=
  (join_windows (step := 48) (j := 33) (join_windows (step := 24) (j := 66) w8244_0033_piece132 w8244_0033_piece133) (join_windows (step := 24) (j := 67) w8244_0033_piece134 w8244_0033_piece135))

private theorem w8244_0034_piece136 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 136=true := by decide +kernel
private theorem w8244_0034_piece137 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 137=true := by decide +kernel
private theorem w8244_0034_piece138 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 138=true := by decide +kernel
private theorem w8244_0034_piece139 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 139=true := by decide +kernel
private theorem w8244_0034 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 34=true :=
  (join_windows (step := 48) (j := 34) (join_windows (step := 24) (j := 68) w8244_0034_piece136 w8244_0034_piece137) (join_windows (step := 24) (j := 69) w8244_0034_piece138 w8244_0034_piece139))

private theorem w8244_0035_piece140 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 140=true := by decide +kernel
private theorem w8244_0035_piece141 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 141=true := by decide +kernel
private theorem w8244_0035_piece142 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 142=true := by decide +kernel
private theorem w8244_0035_piece143 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 143=true := by decide +kernel
private theorem w8244_0035 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 35=true :=
  (join_windows (step := 48) (j := 35) (join_windows (step := 24) (j := 70) w8244_0035_piece140 w8244_0035_piece141) (join_windows (step := 24) (j := 71) w8244_0035_piece142 w8244_0035_piece143))

private theorem w8244_0036_piece144 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 144=true := by decide +kernel
private theorem w8244_0036_piece145 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 145=true := by decide +kernel
private theorem w8244_0036_piece146 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 146=true := by decide +kernel
private theorem w8244_0036_piece147 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 147=true := by decide +kernel
private theorem w8244_0036 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 36=true :=
  (join_windows (step := 48) (j := 36) (join_windows (step := 24) (j := 72) w8244_0036_piece144 w8244_0036_piece145) (join_windows (step := 24) (j := 73) w8244_0036_piece146 w8244_0036_piece147))

private theorem w8244_0037_piece148 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 148=true := by decide +kernel
private theorem w8244_0037_piece149 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 149=true := by decide +kernel
private theorem w8244_0037_piece150 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 150=true := by decide +kernel
private theorem w8244_0037_piece151 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 151=true := by decide +kernel
private theorem w8244_0037 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 37=true :=
  (join_windows (step := 48) (j := 37) (join_windows (step := 24) (j := 74) w8244_0037_piece148 w8244_0037_piece149) (join_windows (step := 24) (j := 75) w8244_0037_piece150 w8244_0037_piece151))

private theorem w8244_0038_piece152 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 152=true := by decide +kernel
private theorem w8244_0038_piece153 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 153=true := by decide +kernel
private theorem w8244_0038_piece154 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 154=true := by decide +kernel
private theorem w8244_0038_piece155 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 155=true := by decide +kernel
private theorem w8244_0038 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 38=true :=
  (join_windows (step := 48) (j := 38) (join_windows (step := 24) (j := 76) w8244_0038_piece152 w8244_0038_piece153) (join_windows (step := 24) (j := 77) w8244_0038_piece154 w8244_0038_piece155))

private theorem w8244_0039_piece156 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 156=true := by decide +kernel
private theorem w8244_0039_piece157 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 157=true := by decide +kernel
private theorem w8244_0039_piece158 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 158=true := by decide +kernel
private theorem w8244_0039_piece159 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 159=true := by decide +kernel
private theorem w8244_0039 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 39=true :=
  (join_windows (step := 48) (j := 39) (join_windows (step := 24) (j := 78) w8244_0039_piece156 w8244_0039_piece157) (join_windows (step := 24) (j := 79) w8244_0039_piece158 w8244_0039_piece159))

private theorem w8244_0040_piece160 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 160=true := by decide +kernel
private theorem w8244_0040_piece161 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 161=true := by decide +kernel
private theorem w8244_0040_piece162 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 162=true := by decide +kernel
private theorem w8244_0040_piece163 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 163=true := by decide +kernel
private theorem w8244_0040 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 40=true :=
  (join_windows (step := 48) (j := 40) (join_windows (step := 24) (j := 80) w8244_0040_piece160 w8244_0040_piece161) (join_windows (step := 24) (j := 81) w8244_0040_piece162 w8244_0040_piece163))

private theorem w8244_0041_piece164 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 164=true := by decide +kernel
private theorem w8244_0041_piece165 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 165=true := by decide +kernel
private theorem w8244_0041_piece166 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 166=true := by decide +kernel
private theorem w8244_0041_piece167 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 24 167=true := by decide +kernel
private theorem w8244_0041 : Machine.window 11 2 Numbers.base8244 PriceData.ledger8244 96 41=true :=
  (join_windows (step := 48) (j := 41) (join_windows (step := 24) (j := 82) w8244_0041_piece164 w8244_0041_piece165) (join_windows (step := 24) (j := 83) w8244_0041_piece166 w8244_0041_piece167))

theorem batch8244_0000 : Machine.batch 11 2 Numbers.base8244 PriceData.ledger8244 96 0 42=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8244_0000) w8244_0001) w8244_0002) w8244_0003) w8244_0004) w8244_0005) w8244_0006) w8244_0007) w8244_0008) w8244_0009) w8244_0010) w8244_0011) w8244_0012) w8244_0013) w8244_0014) w8244_0015) w8244_0016) w8244_0017) w8244_0018) w8244_0019) w8244_0020) w8244_0021) w8244_0022) w8244_0023) w8244_0024) w8244_0025) w8244_0026) w8244_0027) w8244_0028) w8244_0029) w8244_0030) w8244_0031) w8244_0032) w8244_0033) w8244_0034) w8244_0035) w8244_0036) w8244_0037) w8244_0038) w8244_0039) w8244_0040) w8244_0041)

end Levine.BookPair.IntegerChecks
