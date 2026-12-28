import Levine.BookPairNumbers.Part025
import Levine.BookPairPriceData.Part025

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

private theorem w0155_0000_piece0 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 0=true := by decide +kernel
private theorem w0155_0000_piece1 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 1=true := by decide +kernel
private theorem w0155_0000 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 0=true :=
  (join_windows (step := 48) (j := 0) w0155_0000_piece0 w0155_0000_piece1)

private theorem w0155_0001_piece2 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 2=true := by decide +kernel
private theorem w0155_0001_piece3 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 3=true := by decide +kernel
private theorem w0155_0001 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 1=true :=
  (join_windows (step := 48) (j := 1) w0155_0001_piece2 w0155_0001_piece3)

private theorem w0155_0002_piece4 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 4=true := by decide +kernel
private theorem w0155_0002_piece5 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 5=true := by decide +kernel
private theorem w0155_0002 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 2=true :=
  (join_windows (step := 48) (j := 2) w0155_0002_piece4 w0155_0002_piece5)

private theorem w0155_0003_piece6 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 6=true := by decide +kernel
private theorem w0155_0003_piece7 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 7=true := by decide +kernel
private theorem w0155_0003 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 3=true :=
  (join_windows (step := 48) (j := 3) w0155_0003_piece6 w0155_0003_piece7)

private theorem w0155_0004_piece8 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 8=true := by decide +kernel
private theorem w0155_0004_piece9 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 9=true := by decide +kernel
private theorem w0155_0004 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 4=true :=
  (join_windows (step := 48) (j := 4) w0155_0004_piece8 w0155_0004_piece9)

private theorem w0155_0005_piece10 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 10=true := by decide +kernel
private theorem w0155_0005_piece11 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 11=true := by decide +kernel
private theorem w0155_0005 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 5=true :=
  (join_windows (step := 48) (j := 5) w0155_0005_piece10 w0155_0005_piece11)

private theorem w0155_0006_piece12 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 12=true := by decide +kernel
private theorem w0155_0006_piece13 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 13=true := by decide +kernel
private theorem w0155_0006 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 6=true :=
  (join_windows (step := 48) (j := 6) w0155_0006_piece12 w0155_0006_piece13)

private theorem w0155_0007_piece14 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 14=true := by decide +kernel
private theorem w0155_0007_piece15 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 15=true := by decide +kernel
private theorem w0155_0007 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 7=true :=
  (join_windows (step := 48) (j := 7) w0155_0007_piece14 w0155_0007_piece15)

private theorem w0155_0008_piece16 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 16=true := by decide +kernel
private theorem w0155_0008_piece17 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 17=true := by decide +kernel
private theorem w0155_0008 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 8=true :=
  (join_windows (step := 48) (j := 8) w0155_0008_piece16 w0155_0008_piece17)

private theorem w0155_0009_piece18 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 18=true := by decide +kernel
private theorem w0155_0009_piece19 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 19=true := by decide +kernel
private theorem w0155_0009 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 9=true :=
  (join_windows (step := 48) (j := 9) w0155_0009_piece18 w0155_0009_piece19)

private theorem w0155_0010_piece20 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 20=true := by decide +kernel
private theorem w0155_0010_piece21 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 21=true := by decide +kernel
private theorem w0155_0010 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 10=true :=
  (join_windows (step := 48) (j := 10) w0155_0010_piece20 w0155_0010_piece21)

private theorem w0155_0011_piece22 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 22=true := by decide +kernel
private theorem w0155_0011_piece23 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 23=true := by decide +kernel
private theorem w0155_0011 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 11=true :=
  (join_windows (step := 48) (j := 11) w0155_0011_piece22 w0155_0011_piece23)

private theorem w0155_0012_piece24 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 24=true := by decide +kernel
private theorem w0155_0012_piece25 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 25=true := by decide +kernel
private theorem w0155_0012 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 12=true :=
  (join_windows (step := 48) (j := 12) w0155_0012_piece24 w0155_0012_piece25)

private theorem w0155_0013_piece26 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 26=true := by decide +kernel
private theorem w0155_0013_piece27 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 27=true := by decide +kernel
private theorem w0155_0013 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 13=true :=
  (join_windows (step := 48) (j := 13) w0155_0013_piece26 w0155_0013_piece27)

private theorem w0155_0014_piece28 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 28=true := by decide +kernel
private theorem w0155_0014_piece29 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 29=true := by decide +kernel
private theorem w0155_0014 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 14=true :=
  (join_windows (step := 48) (j := 14) w0155_0014_piece28 w0155_0014_piece29)

private theorem w0155_0015_piece30 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 30=true := by decide +kernel
private theorem w0155_0015_piece31 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 31=true := by decide +kernel
private theorem w0155_0015 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 15=true :=
  (join_windows (step := 48) (j := 15) w0155_0015_piece30 w0155_0015_piece31)

private theorem w0155_0016_piece32 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 32=true := by decide +kernel
private theorem w0155_0016_piece33 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 33=true := by decide +kernel
private theorem w0155_0016 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 16=true :=
  (join_windows (step := 48) (j := 16) w0155_0016_piece32 w0155_0016_piece33)

private theorem w0155_0017_piece34 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 34=true := by decide +kernel
private theorem w0155_0017_piece35 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 35=true := by decide +kernel
private theorem w0155_0017 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 17=true :=
  (join_windows (step := 48) (j := 17) w0155_0017_piece34 w0155_0017_piece35)

private theorem w0155_0018_piece36 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 36=true := by decide +kernel
private theorem w0155_0018_piece37 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 37=true := by decide +kernel
private theorem w0155_0018 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 18=true :=
  (join_windows (step := 48) (j := 18) w0155_0018_piece36 w0155_0018_piece37)

private theorem w0155_0019_piece38 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 38=true := by decide +kernel
private theorem w0155_0019_piece39 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 39=true := by decide +kernel
private theorem w0155_0019 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 19=true :=
  (join_windows (step := 48) (j := 19) w0155_0019_piece38 w0155_0019_piece39)

private theorem w0155_0020_piece40 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 40=true := by decide +kernel
private theorem w0155_0020_piece41 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 41=true := by decide +kernel
private theorem w0155_0020 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 20=true :=
  (join_windows (step := 48) (j := 20) w0155_0020_piece40 w0155_0020_piece41)

private theorem w0155_0021_piece42 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 42=true := by decide +kernel
private theorem w0155_0021_piece43 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 43=true := by decide +kernel
private theorem w0155_0021 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 21=true :=
  (join_windows (step := 48) (j := 21) w0155_0021_piece42 w0155_0021_piece43)

private theorem w0155_0022_piece44 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 44=true := by decide +kernel
private theorem w0155_0022_piece45 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 45=true := by decide +kernel
private theorem w0155_0022 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 22=true :=
  (join_windows (step := 48) (j := 22) w0155_0022_piece44 w0155_0022_piece45)

private theorem w0155_0023_piece46 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 46=true := by decide +kernel
private theorem w0155_0023_piece47 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 47=true := by decide +kernel
private theorem w0155_0023 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 23=true :=
  (join_windows (step := 48) (j := 23) w0155_0023_piece46 w0155_0023_piece47)

private theorem w0155_0024_piece48 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 48=true := by decide +kernel
private theorem w0155_0024_piece49 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 49=true := by decide +kernel
private theorem w0155_0024 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 24=true :=
  (join_windows (step := 48) (j := 24) w0155_0024_piece48 w0155_0024_piece49)

private theorem w0155_0025_piece50 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 50=true := by decide +kernel
private theorem w0155_0025_piece51 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 51=true := by decide +kernel
private theorem w0155_0025 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 25=true :=
  (join_windows (step := 48) (j := 25) w0155_0025_piece50 w0155_0025_piece51)

private theorem w0155_0026_piece52 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 52=true := by decide +kernel
private theorem w0155_0026_piece53 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 53=true := by decide +kernel
private theorem w0155_0026 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 26=true :=
  (join_windows (step := 48) (j := 26) w0155_0026_piece52 w0155_0026_piece53)

private theorem w0155_0027_piece54 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 54=true := by decide +kernel
private theorem w0155_0027_piece55 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 55=true := by decide +kernel
private theorem w0155_0027 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 27=true :=
  (join_windows (step := 48) (j := 27) w0155_0027_piece54 w0155_0027_piece55)

private theorem w0155_0028_piece56 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 56=true := by decide +kernel
private theorem w0155_0028_piece57 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 57=true := by decide +kernel
private theorem w0155_0028 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 28=true :=
  (join_windows (step := 48) (j := 28) w0155_0028_piece56 w0155_0028_piece57)

private theorem w0155_0029_piece58 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 58=true := by decide +kernel
private theorem w0155_0029_piece59 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 59=true := by decide +kernel
private theorem w0155_0029 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 29=true :=
  (join_windows (step := 48) (j := 29) w0155_0029_piece58 w0155_0029_piece59)

private theorem w0155_0030_piece60 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 60=true := by decide +kernel
private theorem w0155_0030_piece61 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 61=true := by decide +kernel
private theorem w0155_0030 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 30=true :=
  (join_windows (step := 48) (j := 30) w0155_0030_piece60 w0155_0030_piece61)

private theorem w0155_0031_piece62 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 62=true := by decide +kernel
private theorem w0155_0031_piece63 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 63=true := by decide +kernel
private theorem w0155_0031 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 31=true :=
  (join_windows (step := 48) (j := 31) w0155_0031_piece62 w0155_0031_piece63)

private theorem w0155_0032_piece64 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 64=true := by decide +kernel
private theorem w0155_0032_piece65 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 48 65=true := by decide +kernel
private theorem w0155_0032 : Machine.window 10 0 Numbers.base0155 PriceData.ledger0155 96 32=true :=
  (join_windows (step := 48) (j := 32) w0155_0032_piece64 w0155_0032_piece65)

theorem batch0155_0000 : Machine.batch 10 0 Numbers.base0155 PriceData.ledger0155 96 0 33=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0155_0000) w0155_0001) w0155_0002) w0155_0003) w0155_0004) w0155_0005) w0155_0006) w0155_0007) w0155_0008) w0155_0009) w0155_0010) w0155_0011) w0155_0012) w0155_0013) w0155_0014) w0155_0015) w0155_0016) w0155_0017) w0155_0018) w0155_0019) w0155_0020) w0155_0021) w0155_0022) w0155_0023) w0155_0024) w0155_0025) w0155_0026) w0155_0027) w0155_0028) w0155_0029) w0155_0030) w0155_0031) w0155_0032)

private theorem w0156_0000_piece0 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 0=true := by decide +kernel
private theorem w0156_0000_piece1 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 1=true := by decide +kernel
private theorem w0156_0000 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 0=true :=
  (join_windows (step := 48) (j := 0) w0156_0000_piece0 w0156_0000_piece1)

private theorem w0156_0001_piece2 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 2=true := by decide +kernel
private theorem w0156_0001_piece3 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 3=true := by decide +kernel
private theorem w0156_0001 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 1=true :=
  (join_windows (step := 48) (j := 1) w0156_0001_piece2 w0156_0001_piece3)

private theorem w0156_0002_piece4 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 4=true := by decide +kernel
private theorem w0156_0002_piece5 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 5=true := by decide +kernel
private theorem w0156_0002 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 2=true :=
  (join_windows (step := 48) (j := 2) w0156_0002_piece4 w0156_0002_piece5)

private theorem w0156_0003_piece6 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 6=true := by decide +kernel
private theorem w0156_0003_piece7 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 7=true := by decide +kernel
private theorem w0156_0003 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 3=true :=
  (join_windows (step := 48) (j := 3) w0156_0003_piece6 w0156_0003_piece7)

private theorem w0156_0004_piece8 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 8=true := by decide +kernel
private theorem w0156_0004_piece9 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 9=true := by decide +kernel
private theorem w0156_0004 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 4=true :=
  (join_windows (step := 48) (j := 4) w0156_0004_piece8 w0156_0004_piece9)

private theorem w0156_0005_piece10 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 10=true := by decide +kernel
private theorem w0156_0005_piece11 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 11=true := by decide +kernel
private theorem w0156_0005 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 5=true :=
  (join_windows (step := 48) (j := 5) w0156_0005_piece10 w0156_0005_piece11)

private theorem w0156_0006_piece12 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 12=true := by decide +kernel
private theorem w0156_0006_piece13 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 13=true := by decide +kernel
private theorem w0156_0006 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 6=true :=
  (join_windows (step := 48) (j := 6) w0156_0006_piece12 w0156_0006_piece13)

private theorem w0156_0007_piece14 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 14=true := by decide +kernel
private theorem w0156_0007_piece15 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 15=true := by decide +kernel
private theorem w0156_0007 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 7=true :=
  (join_windows (step := 48) (j := 7) w0156_0007_piece14 w0156_0007_piece15)

private theorem w0156_0008_piece16 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 16=true := by decide +kernel
private theorem w0156_0008_piece17 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 17=true := by decide +kernel
private theorem w0156_0008 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 8=true :=
  (join_windows (step := 48) (j := 8) w0156_0008_piece16 w0156_0008_piece17)

private theorem w0156_0009_piece18 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 18=true := by decide +kernel
private theorem w0156_0009_piece19 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 19=true := by decide +kernel
private theorem w0156_0009 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 9=true :=
  (join_windows (step := 48) (j := 9) w0156_0009_piece18 w0156_0009_piece19)

private theorem w0156_0010_piece20 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 20=true := by decide +kernel
private theorem w0156_0010_piece21 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 21=true := by decide +kernel
private theorem w0156_0010 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 10=true :=
  (join_windows (step := 48) (j := 10) w0156_0010_piece20 w0156_0010_piece21)

private theorem w0156_0011_piece22 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 22=true := by decide +kernel
private theorem w0156_0011_piece23 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 23=true := by decide +kernel
private theorem w0156_0011 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 11=true :=
  (join_windows (step := 48) (j := 11) w0156_0011_piece22 w0156_0011_piece23)

private theorem w0156_0012_piece24 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 24=true := by decide +kernel
private theorem w0156_0012_piece25 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 25=true := by decide +kernel
private theorem w0156_0012 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 12=true :=
  (join_windows (step := 48) (j := 12) w0156_0012_piece24 w0156_0012_piece25)

private theorem w0156_0013_piece26 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 26=true := by decide +kernel
private theorem w0156_0013_piece27 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 27=true := by decide +kernel
private theorem w0156_0013 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 13=true :=
  (join_windows (step := 48) (j := 13) w0156_0013_piece26 w0156_0013_piece27)

private theorem w0156_0014_piece28 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 28=true := by decide +kernel
private theorem w0156_0014_piece29 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 29=true := by decide +kernel
private theorem w0156_0014 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 14=true :=
  (join_windows (step := 48) (j := 14) w0156_0014_piece28 w0156_0014_piece29)

private theorem w0156_0015_piece30 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 30=true := by decide +kernel
private theorem w0156_0015_piece31 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 31=true := by decide +kernel
private theorem w0156_0015 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 15=true :=
  (join_windows (step := 48) (j := 15) w0156_0015_piece30 w0156_0015_piece31)

private theorem w0156_0016_piece32 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 32=true := by decide +kernel
private theorem w0156_0016_piece33 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 33=true := by decide +kernel
private theorem w0156_0016 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 16=true :=
  (join_windows (step := 48) (j := 16) w0156_0016_piece32 w0156_0016_piece33)

private theorem w0156_0017_piece34 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 34=true := by decide +kernel
private theorem w0156_0017_piece35 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 35=true := by decide +kernel
private theorem w0156_0017 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 17=true :=
  (join_windows (step := 48) (j := 17) w0156_0017_piece34 w0156_0017_piece35)

private theorem w0156_0018_piece36 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 36=true := by decide +kernel
private theorem w0156_0018_piece37 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 37=true := by decide +kernel
private theorem w0156_0018 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 18=true :=
  (join_windows (step := 48) (j := 18) w0156_0018_piece36 w0156_0018_piece37)

private theorem w0156_0019_piece38 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 38=true := by decide +kernel
private theorem w0156_0019_piece39 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 39=true := by decide +kernel
private theorem w0156_0019 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 19=true :=
  (join_windows (step := 48) (j := 19) w0156_0019_piece38 w0156_0019_piece39)

private theorem w0156_0020_piece40 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 40=true := by decide +kernel
private theorem w0156_0020_piece41 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 41=true := by decide +kernel
private theorem w0156_0020 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 20=true :=
  (join_windows (step := 48) (j := 20) w0156_0020_piece40 w0156_0020_piece41)

private theorem w0156_0021_piece42 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 42=true := by decide +kernel
private theorem w0156_0021_piece43 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 43=true := by decide +kernel
private theorem w0156_0021 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 21=true :=
  (join_windows (step := 48) (j := 21) w0156_0021_piece42 w0156_0021_piece43)

private theorem w0156_0022_piece44 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 44=true := by decide +kernel
private theorem w0156_0022_piece45 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 45=true := by decide +kernel
private theorem w0156_0022 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 22=true :=
  (join_windows (step := 48) (j := 22) w0156_0022_piece44 w0156_0022_piece45)

private theorem w0156_0023_piece46 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 46=true := by decide +kernel
private theorem w0156_0023_piece47 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 47=true := by decide +kernel
private theorem w0156_0023 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 23=true :=
  (join_windows (step := 48) (j := 23) w0156_0023_piece46 w0156_0023_piece47)

private theorem w0156_0024_piece48 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 48=true := by decide +kernel
private theorem w0156_0024_piece49 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 49=true := by decide +kernel
private theorem w0156_0024 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 24=true :=
  (join_windows (step := 48) (j := 24) w0156_0024_piece48 w0156_0024_piece49)

private theorem w0156_0025_piece50 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 50=true := by decide +kernel
private theorem w0156_0025_piece51 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 51=true := by decide +kernel
private theorem w0156_0025 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 25=true :=
  (join_windows (step := 48) (j := 25) w0156_0025_piece50 w0156_0025_piece51)

private theorem w0156_0026_piece52 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 52=true := by decide +kernel
private theorem w0156_0026_piece53 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 53=true := by decide +kernel
private theorem w0156_0026 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 26=true :=
  (join_windows (step := 48) (j := 26) w0156_0026_piece52 w0156_0026_piece53)

private theorem w0156_0027_piece54 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 54=true := by decide +kernel
private theorem w0156_0027_piece55 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 55=true := by decide +kernel
private theorem w0156_0027 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 27=true :=
  (join_windows (step := 48) (j := 27) w0156_0027_piece54 w0156_0027_piece55)

private theorem w0156_0028_piece56 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 56=true := by decide +kernel
private theorem w0156_0028_piece57 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 57=true := by decide +kernel
private theorem w0156_0028 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 28=true :=
  (join_windows (step := 48) (j := 28) w0156_0028_piece56 w0156_0028_piece57)

private theorem w0156_0029_piece58 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 58=true := by decide +kernel
private theorem w0156_0029_piece59 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 59=true := by decide +kernel
private theorem w0156_0029 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 29=true :=
  (join_windows (step := 48) (j := 29) w0156_0029_piece58 w0156_0029_piece59)

private theorem w0156_0030_piece60 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 60=true := by decide +kernel
private theorem w0156_0030_piece61 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 61=true := by decide +kernel
private theorem w0156_0030 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 30=true :=
  (join_windows (step := 48) (j := 30) w0156_0030_piece60 w0156_0030_piece61)

private theorem w0156_0031_piece62 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 62=true := by decide +kernel
private theorem w0156_0031_piece63 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 63=true := by decide +kernel
private theorem w0156_0031 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 31=true :=
  (join_windows (step := 48) (j := 31) w0156_0031_piece62 w0156_0031_piece63)

private theorem w0156_0032_piece64 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 64=true := by decide +kernel
private theorem w0156_0032_piece65 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 65=true := by decide +kernel
private theorem w0156_0032 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 32=true :=
  (join_windows (step := 48) (j := 32) w0156_0032_piece64 w0156_0032_piece65)

private theorem w0156_0033_piece66 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 66=true := by decide +kernel
private theorem w0156_0033_piece67 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 48 67=true := by decide +kernel
private theorem w0156_0033 : Machine.window 10 0 Numbers.base0156 PriceData.ledger0156 96 33=true :=
  (join_windows (step := 48) (j := 33) w0156_0033_piece66 w0156_0033_piece67)

theorem batch0156_0000 : Machine.batch 10 0 Numbers.base0156 PriceData.ledger0156 96 0 34=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0156_0000) w0156_0001) w0156_0002) w0156_0003) w0156_0004) w0156_0005) w0156_0006) w0156_0007) w0156_0008) w0156_0009) w0156_0010) w0156_0011) w0156_0012) w0156_0013) w0156_0014) w0156_0015) w0156_0016) w0156_0017) w0156_0018) w0156_0019) w0156_0020) w0156_0021) w0156_0022) w0156_0023) w0156_0024) w0156_0025) w0156_0026) w0156_0027) w0156_0028) w0156_0029) w0156_0030) w0156_0031) w0156_0032) w0156_0033)

end Levine.BookPair.IntegerChecks
