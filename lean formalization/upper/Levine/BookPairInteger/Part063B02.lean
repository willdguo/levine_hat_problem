import Levine.BookPairNumbers.Part063
import Levine.BookPairPriceData.Part063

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

private theorem w7864_0000_piece0 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 0=true := by decide +kernel
private theorem w7864_0000_piece1 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 1=true := by decide +kernel
private theorem w7864_0000 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 0=true :=
  (join_windows (step := 48) (j := 0) w7864_0000_piece0 w7864_0000_piece1)

private theorem w7864_0001_piece2 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 2=true := by decide +kernel
private theorem w7864_0001_piece3 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 3=true := by decide +kernel
private theorem w7864_0001 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 1=true :=
  (join_windows (step := 48) (j := 1) w7864_0001_piece2 w7864_0001_piece3)

private theorem w7864_0002_piece4 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 4=true := by decide +kernel
private theorem w7864_0002_piece5 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 5=true := by decide +kernel
private theorem w7864_0002 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 2=true :=
  (join_windows (step := 48) (j := 2) w7864_0002_piece4 w7864_0002_piece5)

private theorem w7864_0003_piece6 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 6=true := by decide +kernel
private theorem w7864_0003_piece7 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 7=true := by decide +kernel
private theorem w7864_0003 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 3=true :=
  (join_windows (step := 48) (j := 3) w7864_0003_piece6 w7864_0003_piece7)

private theorem w7864_0004_piece8 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 8=true := by decide +kernel
private theorem w7864_0004_piece9 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 9=true := by decide +kernel
private theorem w7864_0004 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 4=true :=
  (join_windows (step := 48) (j := 4) w7864_0004_piece8 w7864_0004_piece9)

private theorem w7864_0005_piece10 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 10=true := by decide +kernel
private theorem w7864_0005_piece11 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 11=true := by decide +kernel
private theorem w7864_0005 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 5=true :=
  (join_windows (step := 48) (j := 5) w7864_0005_piece10 w7864_0005_piece11)

private theorem w7864_0006_piece12 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 12=true := by decide +kernel
private theorem w7864_0006_piece13 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 13=true := by decide +kernel
private theorem w7864_0006 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 6=true :=
  (join_windows (step := 48) (j := 6) w7864_0006_piece12 w7864_0006_piece13)

private theorem w7864_0007_piece14 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 14=true := by decide +kernel
private theorem w7864_0007_piece15 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 15=true := by decide +kernel
private theorem w7864_0007 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 7=true :=
  (join_windows (step := 48) (j := 7) w7864_0007_piece14 w7864_0007_piece15)

private theorem w7864_0008_piece16 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 16=true := by decide +kernel
private theorem w7864_0008_piece17 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 17=true := by decide +kernel
private theorem w7864_0008 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 8=true :=
  (join_windows (step := 48) (j := 8) w7864_0008_piece16 w7864_0008_piece17)

private theorem w7864_0009_piece18 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 18=true := by decide +kernel
private theorem w7864_0009_piece19 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 19=true := by decide +kernel
private theorem w7864_0009 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 9=true :=
  (join_windows (step := 48) (j := 9) w7864_0009_piece18 w7864_0009_piece19)

private theorem w7864_0010_piece20 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 20=true := by decide +kernel
private theorem w7864_0010_piece21 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 21=true := by decide +kernel
private theorem w7864_0010 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 10=true :=
  (join_windows (step := 48) (j := 10) w7864_0010_piece20 w7864_0010_piece21)

private theorem w7864_0011_piece22 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 22=true := by decide +kernel
private theorem w7864_0011_piece23 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 23=true := by decide +kernel
private theorem w7864_0011 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 11=true :=
  (join_windows (step := 48) (j := 11) w7864_0011_piece22 w7864_0011_piece23)

private theorem w7864_0012_piece24 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 24=true := by decide +kernel
private theorem w7864_0012_piece25 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 25=true := by decide +kernel
private theorem w7864_0012 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 12=true :=
  (join_windows (step := 48) (j := 12) w7864_0012_piece24 w7864_0012_piece25)

private theorem w7864_0013_piece26 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 26=true := by decide +kernel
private theorem w7864_0013_piece27 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 27=true := by decide +kernel
private theorem w7864_0013 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 13=true :=
  (join_windows (step := 48) (j := 13) w7864_0013_piece26 w7864_0013_piece27)

private theorem w7864_0014_piece28 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 28=true := by decide +kernel
private theorem w7864_0014_piece29 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 29=true := by decide +kernel
private theorem w7864_0014 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 14=true :=
  (join_windows (step := 48) (j := 14) w7864_0014_piece28 w7864_0014_piece29)

private theorem w7864_0015_piece30 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 30=true := by decide +kernel
private theorem w7864_0015_piece31 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 31=true := by decide +kernel
private theorem w7864_0015 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 15=true :=
  (join_windows (step := 48) (j := 15) w7864_0015_piece30 w7864_0015_piece31)

private theorem w7864_0016_piece32 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 32=true := by decide +kernel
private theorem w7864_0016_piece33 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 33=true := by decide +kernel
private theorem w7864_0016 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 16=true :=
  (join_windows (step := 48) (j := 16) w7864_0016_piece32 w7864_0016_piece33)

private theorem w7864_0017_piece34 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 34=true := by decide +kernel
private theorem w7864_0017_piece35 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 35=true := by decide +kernel
private theorem w7864_0017 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 17=true :=
  (join_windows (step := 48) (j := 17) w7864_0017_piece34 w7864_0017_piece35)

private theorem w7864_0018_piece36 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 36=true := by decide +kernel
private theorem w7864_0018_piece37 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 37=true := by decide +kernel
private theorem w7864_0018 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 18=true :=
  (join_windows (step := 48) (j := 18) w7864_0018_piece36 w7864_0018_piece37)

private theorem w7864_0019_piece38 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 38=true := by decide +kernel
private theorem w7864_0019_piece39 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 39=true := by decide +kernel
private theorem w7864_0019 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 19=true :=
  (join_windows (step := 48) (j := 19) w7864_0019_piece38 w7864_0019_piece39)

private theorem w7864_0020_piece40 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 40=true := by decide +kernel
private theorem w7864_0020_piece41 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 41=true := by decide +kernel
private theorem w7864_0020 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 20=true :=
  (join_windows (step := 48) (j := 20) w7864_0020_piece40 w7864_0020_piece41)

private theorem w7864_0021_piece42 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 42=true := by decide +kernel
private theorem w7864_0021_piece43 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 43=true := by decide +kernel
private theorem w7864_0021 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 21=true :=
  (join_windows (step := 48) (j := 21) w7864_0021_piece42 w7864_0021_piece43)

private theorem w7864_0022_piece44 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 44=true := by decide +kernel
private theorem w7864_0022_piece45 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 45=true := by decide +kernel
private theorem w7864_0022 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 22=true :=
  (join_windows (step := 48) (j := 22) w7864_0022_piece44 w7864_0022_piece45)

private theorem w7864_0023_piece46 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 46=true := by decide +kernel
private theorem w7864_0023_piece47 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 47=true := by decide +kernel
private theorem w7864_0023 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 23=true :=
  (join_windows (step := 48) (j := 23) w7864_0023_piece46 w7864_0023_piece47)

private theorem w7864_0024_piece48 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 48=true := by decide +kernel
private theorem w7864_0024_piece49 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 49=true := by decide +kernel
private theorem w7864_0024 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 24=true :=
  (join_windows (step := 48) (j := 24) w7864_0024_piece48 w7864_0024_piece49)

private theorem w7864_0025_piece50 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 50=true := by decide +kernel
private theorem w7864_0025_piece51 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 48 51=true := by decide +kernel
private theorem w7864_0025 : Machine.window 9 0 Numbers.base7864 PriceData.ledger7864 96 25=true :=
  (join_windows (step := 48) (j := 25) w7864_0025_piece50 w7864_0025_piece51)

theorem batch7864_0000 : Machine.batch 9 0 Numbers.base7864 PriceData.ledger7864 96 0 26=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7864_0000) w7864_0001) w7864_0002) w7864_0003) w7864_0004) w7864_0005) w7864_0006) w7864_0007) w7864_0008) w7864_0009) w7864_0010) w7864_0011) w7864_0012) w7864_0013) w7864_0014) w7864_0015) w7864_0016) w7864_0017) w7864_0018) w7864_0019) w7864_0020) w7864_0021) w7864_0022) w7864_0023) w7864_0024) w7864_0025)

end Levine.BookPair.IntegerChecks
