import Levine.BookPairNumbers.Part032
import Levine.BookPairPriceData.Part032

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

private theorem w0243_0000_piece0 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 0=true := by decide +kernel
private theorem w0243_0000_piece1 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 1=true := by decide +kernel
private theorem w0243_0000 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 0=true :=
  (join_windows (step := 48) (j := 0) w0243_0000_piece0 w0243_0000_piece1)

private theorem w0243_0001_piece2 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 2=true := by decide +kernel
private theorem w0243_0001_piece3 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 3=true := by decide +kernel
private theorem w0243_0001 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 1=true :=
  (join_windows (step := 48) (j := 1) w0243_0001_piece2 w0243_0001_piece3)

private theorem w0243_0002_piece4 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 4=true := by decide +kernel
private theorem w0243_0002_piece5 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 5=true := by decide +kernel
private theorem w0243_0002 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 2=true :=
  (join_windows (step := 48) (j := 2) w0243_0002_piece4 w0243_0002_piece5)

private theorem w0243_0003_piece6 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 6=true := by decide +kernel
private theorem w0243_0003_piece7 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 7=true := by decide +kernel
private theorem w0243_0003 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 3=true :=
  (join_windows (step := 48) (j := 3) w0243_0003_piece6 w0243_0003_piece7)

private theorem w0243_0004_piece8 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 8=true := by decide +kernel
private theorem w0243_0004_piece9 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 9=true := by decide +kernel
private theorem w0243_0004 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 4=true :=
  (join_windows (step := 48) (j := 4) w0243_0004_piece8 w0243_0004_piece9)

private theorem w0243_0005_piece10 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 10=true := by decide +kernel
private theorem w0243_0005_piece11 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 11=true := by decide +kernel
private theorem w0243_0005 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 5=true :=
  (join_windows (step := 48) (j := 5) w0243_0005_piece10 w0243_0005_piece11)

private theorem w0243_0006_piece12 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 12=true := by decide +kernel
private theorem w0243_0006_piece13 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 13=true := by decide +kernel
private theorem w0243_0006 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 6=true :=
  (join_windows (step := 48) (j := 6) w0243_0006_piece12 w0243_0006_piece13)

private theorem w0243_0007_piece14 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 14=true := by decide +kernel
private theorem w0243_0007_piece15 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 15=true := by decide +kernel
private theorem w0243_0007 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 7=true :=
  (join_windows (step := 48) (j := 7) w0243_0007_piece14 w0243_0007_piece15)

private theorem w0243_0008_piece16 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 16=true := by decide +kernel
private theorem w0243_0008_piece17 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 17=true := by decide +kernel
private theorem w0243_0008 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 8=true :=
  (join_windows (step := 48) (j := 8) w0243_0008_piece16 w0243_0008_piece17)

private theorem w0243_0009_piece18 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 18=true := by decide +kernel
private theorem w0243_0009_piece19 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 19=true := by decide +kernel
private theorem w0243_0009 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 9=true :=
  (join_windows (step := 48) (j := 9) w0243_0009_piece18 w0243_0009_piece19)

private theorem w0243_0010_piece20 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 20=true := by decide +kernel
private theorem w0243_0010_piece21 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 21=true := by decide +kernel
private theorem w0243_0010 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 10=true :=
  (join_windows (step := 48) (j := 10) w0243_0010_piece20 w0243_0010_piece21)

private theorem w0243_0011_piece22 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 22=true := by decide +kernel
private theorem w0243_0011_piece23 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 23=true := by decide +kernel
private theorem w0243_0011 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 11=true :=
  (join_windows (step := 48) (j := 11) w0243_0011_piece22 w0243_0011_piece23)

private theorem w0243_0012_piece24 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 24=true := by decide +kernel
private theorem w0243_0012_piece25 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 25=true := by decide +kernel
private theorem w0243_0012 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 12=true :=
  (join_windows (step := 48) (j := 12) w0243_0012_piece24 w0243_0012_piece25)

private theorem w0243_0013_piece26 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 26=true := by decide +kernel
private theorem w0243_0013_piece27 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 27=true := by decide +kernel
private theorem w0243_0013 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 13=true :=
  (join_windows (step := 48) (j := 13) w0243_0013_piece26 w0243_0013_piece27)

private theorem w0243_0014_piece28 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 28=true := by decide +kernel
private theorem w0243_0014_piece29 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 29=true := by decide +kernel
private theorem w0243_0014 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 14=true :=
  (join_windows (step := 48) (j := 14) w0243_0014_piece28 w0243_0014_piece29)

private theorem w0243_0015_piece30 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 30=true := by decide +kernel
private theorem w0243_0015_piece31 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 31=true := by decide +kernel
private theorem w0243_0015 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 15=true :=
  (join_windows (step := 48) (j := 15) w0243_0015_piece30 w0243_0015_piece31)

private theorem w0243_0016_piece32 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 32=true := by decide +kernel
private theorem w0243_0016_piece33 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 33=true := by decide +kernel
private theorem w0243_0016 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 16=true :=
  (join_windows (step := 48) (j := 16) w0243_0016_piece32 w0243_0016_piece33)

private theorem w0243_0017_piece34 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 34=true := by decide +kernel
private theorem w0243_0017_piece35 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 35=true := by decide +kernel
private theorem w0243_0017 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 17=true :=
  (join_windows (step := 48) (j := 17) w0243_0017_piece34 w0243_0017_piece35)

private theorem w0243_0018_piece36 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 36=true := by decide +kernel
private theorem w0243_0018_piece37 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 37=true := by decide +kernel
private theorem w0243_0018 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 18=true :=
  (join_windows (step := 48) (j := 18) w0243_0018_piece36 w0243_0018_piece37)

private theorem w0243_0019_piece38 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 38=true := by decide +kernel
private theorem w0243_0019_piece39 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 39=true := by decide +kernel
private theorem w0243_0019 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 19=true :=
  (join_windows (step := 48) (j := 19) w0243_0019_piece38 w0243_0019_piece39)

private theorem w0243_0020_piece40 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 40=true := by decide +kernel
private theorem w0243_0020_piece41 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 41=true := by decide +kernel
private theorem w0243_0020 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 20=true :=
  (join_windows (step := 48) (j := 20) w0243_0020_piece40 w0243_0020_piece41)

private theorem w0243_0021_piece42 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 42=true := by decide +kernel
private theorem w0243_0021_piece43 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 43=true := by decide +kernel
private theorem w0243_0021 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 21=true :=
  (join_windows (step := 48) (j := 21) w0243_0021_piece42 w0243_0021_piece43)

private theorem w0243_0022_piece44 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 44=true := by decide +kernel
private theorem w0243_0022_piece45 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 45=true := by decide +kernel
private theorem w0243_0022 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 22=true :=
  (join_windows (step := 48) (j := 22) w0243_0022_piece44 w0243_0022_piece45)

private theorem w0243_0023_piece46 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 46=true := by decide +kernel
private theorem w0243_0023_piece47 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 48 47=true := by decide +kernel
private theorem w0243_0023 : Machine.window 9 0 Numbers.base0243 PriceData.ledger0243 96 23=true :=
  (join_windows (step := 48) (j := 23) w0243_0023_piece46 w0243_0023_piece47)

theorem batch0243_0000 : Machine.batch 9 0 Numbers.base0243 PriceData.ledger0243 96 0 24=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0243_0000) w0243_0001) w0243_0002) w0243_0003) w0243_0004) w0243_0005) w0243_0006) w0243_0007) w0243_0008) w0243_0009) w0243_0010) w0243_0011) w0243_0012) w0243_0013) w0243_0014) w0243_0015) w0243_0016) w0243_0017) w0243_0018) w0243_0019) w0243_0020) w0243_0021) w0243_0022) w0243_0023)

private theorem w0256_0000_piece0 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 0=true := by decide +kernel
private theorem w0256_0000_piece1 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 1=true := by decide +kernel
private theorem w0256_0000 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 0=true :=
  (join_windows (step := 48) (j := 0) w0256_0000_piece0 w0256_0000_piece1)

private theorem w0256_0001_piece2 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 2=true := by decide +kernel
private theorem w0256_0001_piece3 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 3=true := by decide +kernel
private theorem w0256_0001 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 1=true :=
  (join_windows (step := 48) (j := 1) w0256_0001_piece2 w0256_0001_piece3)

private theorem w0256_0002_piece4 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 4=true := by decide +kernel
private theorem w0256_0002_piece5 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 5=true := by decide +kernel
private theorem w0256_0002 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 2=true :=
  (join_windows (step := 48) (j := 2) w0256_0002_piece4 w0256_0002_piece5)

private theorem w0256_0003_piece6 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 6=true := by decide +kernel
private theorem w0256_0003_piece7 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 7=true := by decide +kernel
private theorem w0256_0003 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 3=true :=
  (join_windows (step := 48) (j := 3) w0256_0003_piece6 w0256_0003_piece7)

private theorem w0256_0004_piece8 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 8=true := by decide +kernel
private theorem w0256_0004_piece9 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 9=true := by decide +kernel
private theorem w0256_0004 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 4=true :=
  (join_windows (step := 48) (j := 4) w0256_0004_piece8 w0256_0004_piece9)

private theorem w0256_0005_piece10 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 10=true := by decide +kernel
private theorem w0256_0005_piece11 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 11=true := by decide +kernel
private theorem w0256_0005 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 5=true :=
  (join_windows (step := 48) (j := 5) w0256_0005_piece10 w0256_0005_piece11)

private theorem w0256_0006_piece12 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 12=true := by decide +kernel
private theorem w0256_0006_piece13 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 13=true := by decide +kernel
private theorem w0256_0006 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 6=true :=
  (join_windows (step := 48) (j := 6) w0256_0006_piece12 w0256_0006_piece13)

private theorem w0256_0007_piece14 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 14=true := by decide +kernel
private theorem w0256_0007_piece15 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 15=true := by decide +kernel
private theorem w0256_0007 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 7=true :=
  (join_windows (step := 48) (j := 7) w0256_0007_piece14 w0256_0007_piece15)

private theorem w0256_0008_piece16 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 16=true := by decide +kernel
private theorem w0256_0008_piece17 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 17=true := by decide +kernel
private theorem w0256_0008 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 8=true :=
  (join_windows (step := 48) (j := 8) w0256_0008_piece16 w0256_0008_piece17)

private theorem w0256_0009_piece18 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 18=true := by decide +kernel
private theorem w0256_0009_piece19 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 19=true := by decide +kernel
private theorem w0256_0009 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 9=true :=
  (join_windows (step := 48) (j := 9) w0256_0009_piece18 w0256_0009_piece19)

private theorem w0256_0010_piece20 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 20=true := by decide +kernel
private theorem w0256_0010_piece21 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 21=true := by decide +kernel
private theorem w0256_0010 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 10=true :=
  (join_windows (step := 48) (j := 10) w0256_0010_piece20 w0256_0010_piece21)

private theorem w0256_0011_piece22 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 22=true := by decide +kernel
private theorem w0256_0011_piece23 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 23=true := by decide +kernel
private theorem w0256_0011 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 11=true :=
  (join_windows (step := 48) (j := 11) w0256_0011_piece22 w0256_0011_piece23)

private theorem w0256_0012_piece24 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 24=true := by decide +kernel
private theorem w0256_0012_piece25 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 25=true := by decide +kernel
private theorem w0256_0012 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 12=true :=
  (join_windows (step := 48) (j := 12) w0256_0012_piece24 w0256_0012_piece25)

private theorem w0256_0013_piece26 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 26=true := by decide +kernel
private theorem w0256_0013_piece27 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 27=true := by decide +kernel
private theorem w0256_0013 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 13=true :=
  (join_windows (step := 48) (j := 13) w0256_0013_piece26 w0256_0013_piece27)

private theorem w0256_0014_piece28 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 28=true := by decide +kernel
private theorem w0256_0014_piece29 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 29=true := by decide +kernel
private theorem w0256_0014 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 14=true :=
  (join_windows (step := 48) (j := 14) w0256_0014_piece28 w0256_0014_piece29)

private theorem w0256_0015_piece30 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 30=true := by decide +kernel
private theorem w0256_0015_piece31 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 31=true := by decide +kernel
private theorem w0256_0015 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 15=true :=
  (join_windows (step := 48) (j := 15) w0256_0015_piece30 w0256_0015_piece31)

private theorem w0256_0016_piece32 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 32=true := by decide +kernel
private theorem w0256_0016_piece33 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 33=true := by decide +kernel
private theorem w0256_0016 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 16=true :=
  (join_windows (step := 48) (j := 16) w0256_0016_piece32 w0256_0016_piece33)

private theorem w0256_0017_piece34 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 34=true := by decide +kernel
private theorem w0256_0017_piece35 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 35=true := by decide +kernel
private theorem w0256_0017 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 17=true :=
  (join_windows (step := 48) (j := 17) w0256_0017_piece34 w0256_0017_piece35)

private theorem w0256_0018_piece36 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 36=true := by decide +kernel
private theorem w0256_0018_piece37 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 37=true := by decide +kernel
private theorem w0256_0018 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 18=true :=
  (join_windows (step := 48) (j := 18) w0256_0018_piece36 w0256_0018_piece37)

private theorem w0256_0019_piece38 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 38=true := by decide +kernel
private theorem w0256_0019_piece39 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 39=true := by decide +kernel
private theorem w0256_0019 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 19=true :=
  (join_windows (step := 48) (j := 19) w0256_0019_piece38 w0256_0019_piece39)

private theorem w0256_0020_piece40 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 40=true := by decide +kernel
private theorem w0256_0020_piece41 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 41=true := by decide +kernel
private theorem w0256_0020 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 20=true :=
  (join_windows (step := 48) (j := 20) w0256_0020_piece40 w0256_0020_piece41)

private theorem w0256_0021_piece42 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 42=true := by decide +kernel
private theorem w0256_0021_piece43 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 43=true := by decide +kernel
private theorem w0256_0021 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 21=true :=
  (join_windows (step := 48) (j := 21) w0256_0021_piece42 w0256_0021_piece43)

private theorem w0256_0022_piece44 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 44=true := by decide +kernel
private theorem w0256_0022_piece45 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 45=true := by decide +kernel
private theorem w0256_0022 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 22=true :=
  (join_windows (step := 48) (j := 22) w0256_0022_piece44 w0256_0022_piece45)

private theorem w0256_0023_piece46 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 46=true := by decide +kernel
private theorem w0256_0023_piece47 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 48 47=true := by decide +kernel
private theorem w0256_0023 : Machine.window 9 0 Numbers.base0256 PriceData.ledger0256 96 23=true :=
  (join_windows (step := 48) (j := 23) w0256_0023_piece46 w0256_0023_piece47)

theorem batch0256_0000 : Machine.batch 9 0 Numbers.base0256 PriceData.ledger0256 96 0 24=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0256_0000) w0256_0001) w0256_0002) w0256_0003) w0256_0004) w0256_0005) w0256_0006) w0256_0007) w0256_0008) w0256_0009) w0256_0010) w0256_0011) w0256_0012) w0256_0013) w0256_0014) w0256_0015) w0256_0016) w0256_0017) w0256_0018) w0256_0019) w0256_0020) w0256_0021) w0256_0022) w0256_0023)

end Levine.BookPair.IntegerChecks
