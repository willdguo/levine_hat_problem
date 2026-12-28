import Levine.BookPairNumbers.Part049
import Levine.BookPairPriceData.Part049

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

private theorem w1378_0000_piece0 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 0=true := by decide +kernel
private theorem w1378_0000_piece1 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 1=true := by decide +kernel
private theorem w1378_0000 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 0=true :=
  (join_windows (step := 48) (j := 0) w1378_0000_piece0 w1378_0000_piece1)

private theorem w1378_0001_piece2 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 2=true := by decide +kernel
private theorem w1378_0001_piece3 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 3=true := by decide +kernel
private theorem w1378_0001 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 1=true :=
  (join_windows (step := 48) (j := 1) w1378_0001_piece2 w1378_0001_piece3)

private theorem w1378_0002_piece4 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 4=true := by decide +kernel
private theorem w1378_0002_piece5 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 5=true := by decide +kernel
private theorem w1378_0002 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 2=true :=
  (join_windows (step := 48) (j := 2) w1378_0002_piece4 w1378_0002_piece5)

private theorem w1378_0003_piece6 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 6=true := by decide +kernel
private theorem w1378_0003_piece7 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 7=true := by decide +kernel
private theorem w1378_0003 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 3=true :=
  (join_windows (step := 48) (j := 3) w1378_0003_piece6 w1378_0003_piece7)

private theorem w1378_0004_piece8 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 8=true := by decide +kernel
private theorem w1378_0004_piece9 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 9=true := by decide +kernel
private theorem w1378_0004 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 4=true :=
  (join_windows (step := 48) (j := 4) w1378_0004_piece8 w1378_0004_piece9)

private theorem w1378_0005_piece10 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 10=true := by decide +kernel
private theorem w1378_0005_piece11 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 11=true := by decide +kernel
private theorem w1378_0005 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 5=true :=
  (join_windows (step := 48) (j := 5) w1378_0005_piece10 w1378_0005_piece11)

private theorem w1378_0006_piece12 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 12=true := by decide +kernel
private theorem w1378_0006_piece13 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 13=true := by decide +kernel
private theorem w1378_0006 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 6=true :=
  (join_windows (step := 48) (j := 6) w1378_0006_piece12 w1378_0006_piece13)

private theorem w1378_0007_piece14 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 14=true := by decide +kernel
private theorem w1378_0007_piece15 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 15=true := by decide +kernel
private theorem w1378_0007 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 7=true :=
  (join_windows (step := 48) (j := 7) w1378_0007_piece14 w1378_0007_piece15)

private theorem w1378_0008_piece16 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 16=true := by decide +kernel
private theorem w1378_0008_piece17 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 17=true := by decide +kernel
private theorem w1378_0008 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 8=true :=
  (join_windows (step := 48) (j := 8) w1378_0008_piece16 w1378_0008_piece17)

private theorem w1378_0009_piece18 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 18=true := by decide +kernel
private theorem w1378_0009_piece19 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 19=true := by decide +kernel
private theorem w1378_0009 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 9=true :=
  (join_windows (step := 48) (j := 9) w1378_0009_piece18 w1378_0009_piece19)

private theorem w1378_0010_piece20 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 20=true := by decide +kernel
private theorem w1378_0010_piece21 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 21=true := by decide +kernel
private theorem w1378_0010 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 10=true :=
  (join_windows (step := 48) (j := 10) w1378_0010_piece20 w1378_0010_piece21)

private theorem w1378_0011_piece22 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 22=true := by decide +kernel
private theorem w1378_0011_piece23 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 23=true := by decide +kernel
private theorem w1378_0011 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 11=true :=
  (join_windows (step := 48) (j := 11) w1378_0011_piece22 w1378_0011_piece23)

private theorem w1378_0012_piece24 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 24=true := by decide +kernel
private theorem w1378_0012_piece25 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 25=true := by decide +kernel
private theorem w1378_0012 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 12=true :=
  (join_windows (step := 48) (j := 12) w1378_0012_piece24 w1378_0012_piece25)

private theorem w1378_0013_piece26 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 26=true := by decide +kernel
private theorem w1378_0013_piece27 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 27=true := by decide +kernel
private theorem w1378_0013 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 13=true :=
  (join_windows (step := 48) (j := 13) w1378_0013_piece26 w1378_0013_piece27)

private theorem w1378_0014_piece28 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 28=true := by decide +kernel
private theorem w1378_0014_piece29 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 29=true := by decide +kernel
private theorem w1378_0014 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 14=true :=
  (join_windows (step := 48) (j := 14) w1378_0014_piece28 w1378_0014_piece29)

private theorem w1378_0015_piece30 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 30=true := by decide +kernel
private theorem w1378_0015_piece31 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 31=true := by decide +kernel
private theorem w1378_0015 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 15=true :=
  (join_windows (step := 48) (j := 15) w1378_0015_piece30 w1378_0015_piece31)

private theorem w1378_0016_piece32 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 32=true := by decide +kernel
private theorem w1378_0016_piece33 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 33=true := by decide +kernel
private theorem w1378_0016 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 16=true :=
  (join_windows (step := 48) (j := 16) w1378_0016_piece32 w1378_0016_piece33)

private theorem w1378_0017_piece34 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 34=true := by decide +kernel
private theorem w1378_0017_piece35 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 35=true := by decide +kernel
private theorem w1378_0017 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 17=true :=
  (join_windows (step := 48) (j := 17) w1378_0017_piece34 w1378_0017_piece35)

private theorem w1378_0018_piece36 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 36=true := by decide +kernel
private theorem w1378_0018_piece37 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 37=true := by decide +kernel
private theorem w1378_0018 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 18=true :=
  (join_windows (step := 48) (j := 18) w1378_0018_piece36 w1378_0018_piece37)

private theorem w1378_0019_piece38 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 38=true := by decide +kernel
private theorem w1378_0019_piece39 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 39=true := by decide +kernel
private theorem w1378_0019 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 19=true :=
  (join_windows (step := 48) (j := 19) w1378_0019_piece38 w1378_0019_piece39)

private theorem w1378_0020_piece40 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 40=true := by decide +kernel
private theorem w1378_0020_piece41 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 41=true := by decide +kernel
private theorem w1378_0020 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 20=true :=
  (join_windows (step := 48) (j := 20) w1378_0020_piece40 w1378_0020_piece41)

private theorem w1378_0021_piece42 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 42=true := by decide +kernel
private theorem w1378_0021_piece43 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 43=true := by decide +kernel
private theorem w1378_0021 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 21=true :=
  (join_windows (step := 48) (j := 21) w1378_0021_piece42 w1378_0021_piece43)

private theorem w1378_0022_piece44 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 44=true := by decide +kernel
private theorem w1378_0022_piece45 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 45=true := by decide +kernel
private theorem w1378_0022 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 22=true :=
  (join_windows (step := 48) (j := 22) w1378_0022_piece44 w1378_0022_piece45)

private theorem w1378_0023_piece46 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 46=true := by decide +kernel
private theorem w1378_0023_piece47 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 47=true := by decide +kernel
private theorem w1378_0023 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 23=true :=
  (join_windows (step := 48) (j := 23) w1378_0023_piece46 w1378_0023_piece47)

private theorem w1378_0024_piece48 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 48=true := by decide +kernel
private theorem w1378_0024_piece49 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 49=true := by decide +kernel
private theorem w1378_0024 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 24=true :=
  (join_windows (step := 48) (j := 24) w1378_0024_piece48 w1378_0024_piece49)

private theorem w1378_0025_piece50 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 50=true := by decide +kernel
private theorem w1378_0025_piece51 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 51=true := by decide +kernel
private theorem w1378_0025 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 25=true :=
  (join_windows (step := 48) (j := 25) w1378_0025_piece50 w1378_0025_piece51)

private theorem w1378_0026_piece52 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 52=true := by decide +kernel
private theorem w1378_0026_piece53 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 53=true := by decide +kernel
private theorem w1378_0026 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 26=true :=
  (join_windows (step := 48) (j := 26) w1378_0026_piece52 w1378_0026_piece53)

private theorem w1378_0027_piece54 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 54=true := by decide +kernel
private theorem w1378_0027_piece55 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 55=true := by decide +kernel
private theorem w1378_0027 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 27=true :=
  (join_windows (step := 48) (j := 27) w1378_0027_piece54 w1378_0027_piece55)

private theorem w1378_0028_piece56 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 56=true := by decide +kernel
private theorem w1378_0028_piece57 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 57=true := by decide +kernel
private theorem w1378_0028 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 28=true :=
  (join_windows (step := 48) (j := 28) w1378_0028_piece56 w1378_0028_piece57)

private theorem w1378_0029_piece58 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 58=true := by decide +kernel
private theorem w1378_0029_piece59 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 59=true := by decide +kernel
private theorem w1378_0029 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 29=true :=
  (join_windows (step := 48) (j := 29) w1378_0029_piece58 w1378_0029_piece59)

private theorem w1378_0030_piece60 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 60=true := by decide +kernel
private theorem w1378_0030_piece61 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 61=true := by decide +kernel
private theorem w1378_0030 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 30=true :=
  (join_windows (step := 48) (j := 30) w1378_0030_piece60 w1378_0030_piece61)

private theorem w1378_0031_piece62 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 62=true := by decide +kernel
private theorem w1378_0031_piece63 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 63=true := by decide +kernel
private theorem w1378_0031 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 31=true :=
  (join_windows (step := 48) (j := 31) w1378_0031_piece62 w1378_0031_piece63)

private theorem w1378_0032_piece64 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 64=true := by decide +kernel
private theorem w1378_0032_piece65 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 65=true := by decide +kernel
private theorem w1378_0032 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 32=true :=
  (join_windows (step := 48) (j := 32) w1378_0032_piece64 w1378_0032_piece65)

private theorem w1378_0033_piece66 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 66=true := by decide +kernel
private theorem w1378_0033_piece67 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 67=true := by decide +kernel
private theorem w1378_0033 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 33=true :=
  (join_windows (step := 48) (j := 33) w1378_0033_piece66 w1378_0033_piece67)

private theorem w1378_0034_piece68 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 68=true := by decide +kernel
private theorem w1378_0034_piece69 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 69=true := by decide +kernel
private theorem w1378_0034 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 34=true :=
  (join_windows (step := 48) (j := 34) w1378_0034_piece68 w1378_0034_piece69)

private theorem w1378_0035_piece70 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 70=true := by decide +kernel
private theorem w1378_0035_piece71 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 71=true := by decide +kernel
private theorem w1378_0035 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 35=true :=
  (join_windows (step := 48) (j := 35) w1378_0035_piece70 w1378_0035_piece71)

private theorem w1378_0036_piece72 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 72=true := by decide +kernel
private theorem w1378_0036_piece73 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 73=true := by decide +kernel
private theorem w1378_0036 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 36=true :=
  (join_windows (step := 48) (j := 36) w1378_0036_piece72 w1378_0036_piece73)

private theorem w1378_0037_piece74 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 74=true := by decide +kernel
private theorem w1378_0037_piece75 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 75=true := by decide +kernel
private theorem w1378_0037 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 37=true :=
  (join_windows (step := 48) (j := 37) w1378_0037_piece74 w1378_0037_piece75)

private theorem w1378_0038_piece76 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 76=true := by decide +kernel
private theorem w1378_0038_piece77 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 77=true := by decide +kernel
private theorem w1378_0038 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 38=true :=
  (join_windows (step := 48) (j := 38) w1378_0038_piece76 w1378_0038_piece77)

private theorem w1378_0039_piece78 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 78=true := by decide +kernel
private theorem w1378_0039_piece79 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 79=true := by decide +kernel
private theorem w1378_0039 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 39=true :=
  (join_windows (step := 48) (j := 39) w1378_0039_piece78 w1378_0039_piece79)

private theorem w1378_0040_piece80 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 80=true := by decide +kernel
private theorem w1378_0040_piece81 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 81=true := by decide +kernel
private theorem w1378_0040 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 40=true :=
  (join_windows (step := 48) (j := 40) w1378_0040_piece80 w1378_0040_piece81)

private theorem w1378_0041_piece82 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 82=true := by decide +kernel
private theorem w1378_0041_piece83 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 83=true := by decide +kernel
private theorem w1378_0041 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 41=true :=
  (join_windows (step := 48) (j := 41) w1378_0041_piece82 w1378_0041_piece83)

private theorem w1378_0042_piece84 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 84=true := by decide +kernel
private theorem w1378_0042_piece85 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 85=true := by decide +kernel
private theorem w1378_0042 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 42=true :=
  (join_windows (step := 48) (j := 42) w1378_0042_piece84 w1378_0042_piece85)

private theorem w1378_0043_piece86 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 86=true := by decide +kernel
private theorem w1378_0043_piece87 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 87=true := by decide +kernel
private theorem w1378_0043 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 43=true :=
  (join_windows (step := 48) (j := 43) w1378_0043_piece86 w1378_0043_piece87)

private theorem w1378_0044_piece88 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 88=true := by decide +kernel
private theorem w1378_0044_piece89 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 89=true := by decide +kernel
private theorem w1378_0044 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 44=true :=
  (join_windows (step := 48) (j := 44) w1378_0044_piece88 w1378_0044_piece89)

private theorem w1378_0045_piece90 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 90=true := by decide +kernel
private theorem w1378_0045_piece91 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 91=true := by decide +kernel
private theorem w1378_0045 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 45=true :=
  (join_windows (step := 48) (j := 45) w1378_0045_piece90 w1378_0045_piece91)

private theorem w1378_0046_piece92 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 92=true := by decide +kernel
private theorem w1378_0046_piece93 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 93=true := by decide +kernel
private theorem w1378_0046 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 46=true :=
  (join_windows (step := 48) (j := 46) w1378_0046_piece92 w1378_0046_piece93)

private theorem w1378_0047_piece94 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 94=true := by decide +kernel
private theorem w1378_0047_piece95 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 95=true := by decide +kernel
private theorem w1378_0047 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 47=true :=
  (join_windows (step := 48) (j := 47) w1378_0047_piece94 w1378_0047_piece95)

private theorem w1378_0048_piece96 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 96=true := by decide +kernel
private theorem w1378_0048_piece97 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 97=true := by decide +kernel
private theorem w1378_0048 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 48=true :=
  (join_windows (step := 48) (j := 48) w1378_0048_piece96 w1378_0048_piece97)

private theorem w1378_0049_piece98 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 98=true := by decide +kernel
private theorem w1378_0049_piece99 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 99=true := by decide +kernel
private theorem w1378_0049 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 49=true :=
  (join_windows (step := 48) (j := 49) w1378_0049_piece98 w1378_0049_piece99)

private theorem w1378_0050_piece100 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 100=true := by decide +kernel
private theorem w1378_0050_piece101 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 101=true := by decide +kernel
private theorem w1378_0050 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 50=true :=
  (join_windows (step := 48) (j := 50) w1378_0050_piece100 w1378_0050_piece101)

private theorem w1378_0051_piece102 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 102=true := by decide +kernel
private theorem w1378_0051_piece103 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 103=true := by decide +kernel
private theorem w1378_0051 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 51=true :=
  (join_windows (step := 48) (j := 51) w1378_0051_piece102 w1378_0051_piece103)

private theorem w1378_0052_piece104 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 104=true := by decide +kernel
private theorem w1378_0052_piece105 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 105=true := by decide +kernel
private theorem w1378_0052 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 52=true :=
  (join_windows (step := 48) (j := 52) w1378_0052_piece104 w1378_0052_piece105)

private theorem w1378_0053_piece106 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 106=true := by decide +kernel
private theorem w1378_0053_piece107 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 107=true := by decide +kernel
private theorem w1378_0053 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 53=true :=
  (join_windows (step := 48) (j := 53) w1378_0053_piece106 w1378_0053_piece107)

private theorem w1378_0054_piece108 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 108=true := by decide +kernel
private theorem w1378_0054_piece109 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 109=true := by decide +kernel
private theorem w1378_0054 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 54=true :=
  (join_windows (step := 48) (j := 54) w1378_0054_piece108 w1378_0054_piece109)

private theorem w1378_0055_piece110 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 110=true := by decide +kernel
private theorem w1378_0055_piece111 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 111=true := by decide +kernel
private theorem w1378_0055 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 55=true :=
  (join_windows (step := 48) (j := 55) w1378_0055_piece110 w1378_0055_piece111)

private theorem w1378_0056_piece112 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 112=true := by decide +kernel
private theorem w1378_0056_piece113 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 113=true := by decide +kernel
private theorem w1378_0056 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 56=true :=
  (join_windows (step := 48) (j := 56) w1378_0056_piece112 w1378_0056_piece113)

private theorem w1378_0057_piece114 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 114=true := by decide +kernel
private theorem w1378_0057_piece115 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 115=true := by decide +kernel
private theorem w1378_0057 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 57=true :=
  (join_windows (step := 48) (j := 57) w1378_0057_piece114 w1378_0057_piece115)

private theorem w1378_0058_piece116 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 116=true := by decide +kernel
private theorem w1378_0058_piece117 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 117=true := by decide +kernel
private theorem w1378_0058 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 58=true :=
  (join_windows (step := 48) (j := 58) w1378_0058_piece116 w1378_0058_piece117)

private theorem w1378_0059_piece118 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 118=true := by decide +kernel
private theorem w1378_0059_piece119 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 119=true := by decide +kernel
private theorem w1378_0059 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 59=true :=
  (join_windows (step := 48) (j := 59) w1378_0059_piece118 w1378_0059_piece119)

private theorem w1378_0060_piece120 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 120=true := by decide +kernel
private theorem w1378_0060_piece121 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 121=true := by decide +kernel
private theorem w1378_0060 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 60=true :=
  (join_windows (step := 48) (j := 60) w1378_0060_piece120 w1378_0060_piece121)

private theorem w1378_0061_piece122 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 122=true := by decide +kernel
private theorem w1378_0061_piece123 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 123=true := by decide +kernel
private theorem w1378_0061 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 61=true :=
  (join_windows (step := 48) (j := 61) w1378_0061_piece122 w1378_0061_piece123)

private theorem w1378_0062_piece124 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 124=true := by decide +kernel
private theorem w1378_0062_piece125 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 125=true := by decide +kernel
private theorem w1378_0062 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 62=true :=
  (join_windows (step := 48) (j := 62) w1378_0062_piece124 w1378_0062_piece125)

private theorem w1378_0063_piece126 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 126=true := by decide +kernel
private theorem w1378_0063_piece127 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 127=true := by decide +kernel
private theorem w1378_0063 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 63=true :=
  (join_windows (step := 48) (j := 63) w1378_0063_piece126 w1378_0063_piece127)

private theorem w1378_0064_piece128 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 128=true := by decide +kernel
private theorem w1378_0064_piece129 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 129=true := by decide +kernel
private theorem w1378_0064 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 64=true :=
  (join_windows (step := 48) (j := 64) w1378_0064_piece128 w1378_0064_piece129)

private theorem w1378_0065_piece130 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 130=true := by decide +kernel
private theorem w1378_0065_piece131 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 131=true := by decide +kernel
private theorem w1378_0065 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 65=true :=
  (join_windows (step := 48) (j := 65) w1378_0065_piece130 w1378_0065_piece131)

private theorem w1378_0066_piece132 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 132=true := by decide +kernel
private theorem w1378_0066_piece133 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 133=true := by decide +kernel
private theorem w1378_0066 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 66=true :=
  (join_windows (step := 48) (j := 66) w1378_0066_piece132 w1378_0066_piece133)

private theorem w1378_0067_piece134 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 134=true := by decide +kernel
private theorem w1378_0067_piece135 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 135=true := by decide +kernel
private theorem w1378_0067 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 67=true :=
  (join_windows (step := 48) (j := 67) w1378_0067_piece134 w1378_0067_piece135)

private theorem w1378_0068_piece136 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 136=true := by decide +kernel
private theorem w1378_0068_piece137 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 137=true := by decide +kernel
private theorem w1378_0068 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 68=true :=
  (join_windows (step := 48) (j := 68) w1378_0068_piece136 w1378_0068_piece137)

private theorem w1378_0069_piece138 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 138=true := by decide +kernel
private theorem w1378_0069_piece139 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 139=true := by decide +kernel
private theorem w1378_0069 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 69=true :=
  (join_windows (step := 48) (j := 69) w1378_0069_piece138 w1378_0069_piece139)

private theorem w1378_0070_piece140 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 140=true := by decide +kernel
private theorem w1378_0070_piece141 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 141=true := by decide +kernel
private theorem w1378_0070 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 70=true :=
  (join_windows (step := 48) (j := 70) w1378_0070_piece140 w1378_0070_piece141)

private theorem w1378_0071_piece142 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 142=true := by decide +kernel
private theorem w1378_0071_piece143 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 143=true := by decide +kernel
private theorem w1378_0071 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 71=true :=
  (join_windows (step := 48) (j := 71) w1378_0071_piece142 w1378_0071_piece143)

private theorem w1378_0072_piece144 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 144=true := by decide +kernel
private theorem w1378_0072_piece145 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 145=true := by decide +kernel
private theorem w1378_0072 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 72=true :=
  (join_windows (step := 48) (j := 72) w1378_0072_piece144 w1378_0072_piece145)

private theorem w1378_0073_piece146 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 146=true := by decide +kernel
private theorem w1378_0073_piece147 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 147=true := by decide +kernel
private theorem w1378_0073 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 73=true :=
  (join_windows (step := 48) (j := 73) w1378_0073_piece146 w1378_0073_piece147)

private theorem w1378_0074_piece148 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 148=true := by decide +kernel
private theorem w1378_0074_piece149 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 149=true := by decide +kernel
private theorem w1378_0074 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 74=true :=
  (join_windows (step := 48) (j := 74) w1378_0074_piece148 w1378_0074_piece149)

private theorem w1378_0075_piece150 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 150=true := by decide +kernel
private theorem w1378_0075_piece151 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 151=true := by decide +kernel
private theorem w1378_0075 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 75=true :=
  (join_windows (step := 48) (j := 75) w1378_0075_piece150 w1378_0075_piece151)

private theorem w1378_0076_piece152 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 152=true := by decide +kernel
private theorem w1378_0076_piece153 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 153=true := by decide +kernel
private theorem w1378_0076 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 76=true :=
  (join_windows (step := 48) (j := 76) w1378_0076_piece152 w1378_0076_piece153)

private theorem w1378_0077_piece154 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 154=true := by decide +kernel
private theorem w1378_0077_piece155 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 155=true := by decide +kernel
private theorem w1378_0077 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 77=true :=
  (join_windows (step := 48) (j := 77) w1378_0077_piece154 w1378_0077_piece155)

private theorem w1378_0078_piece156 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 156=true := by decide +kernel
private theorem w1378_0078_piece157 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 157=true := by decide +kernel
private theorem w1378_0078 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 78=true :=
  (join_windows (step := 48) (j := 78) w1378_0078_piece156 w1378_0078_piece157)

private theorem w1378_0079_piece158 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 158=true := by decide +kernel
private theorem w1378_0079_piece159 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 159=true := by decide +kernel
private theorem w1378_0079 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 79=true :=
  (join_windows (step := 48) (j := 79) w1378_0079_piece158 w1378_0079_piece159)

private theorem w1378_0080_piece160 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 160=true := by decide +kernel
private theorem w1378_0080_piece161 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 161=true := by decide +kernel
private theorem w1378_0080 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 80=true :=
  (join_windows (step := 48) (j := 80) w1378_0080_piece160 w1378_0080_piece161)

private theorem w1378_0081_piece162 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 162=true := by decide +kernel
private theorem w1378_0081_piece163 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 163=true := by decide +kernel
private theorem w1378_0081 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 81=true :=
  (join_windows (step := 48) (j := 81) w1378_0081_piece162 w1378_0081_piece163)

private theorem w1378_0082_piece164 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 164=true := by decide +kernel
private theorem w1378_0082_piece165 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 165=true := by decide +kernel
private theorem w1378_0082 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 82=true :=
  (join_windows (step := 48) (j := 82) w1378_0082_piece164 w1378_0082_piece165)

private theorem w1378_0083_piece166 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 166=true := by decide +kernel
private theorem w1378_0083_piece167 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 167=true := by decide +kernel
private theorem w1378_0083 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 83=true :=
  (join_windows (step := 48) (j := 83) w1378_0083_piece166 w1378_0083_piece167)

private theorem w1378_0084_piece168 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 168=true := by decide +kernel
private theorem w1378_0084_piece169 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 169=true := by decide +kernel
private theorem w1378_0084 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 84=true :=
  (join_windows (step := 48) (j := 84) w1378_0084_piece168 w1378_0084_piece169)

private theorem w1378_0085_piece170 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 170=true := by decide +kernel
private theorem w1378_0085_piece171 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 171=true := by decide +kernel
private theorem w1378_0085 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 85=true :=
  (join_windows (step := 48) (j := 85) w1378_0085_piece170 w1378_0085_piece171)

private theorem w1378_0086_piece172 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 172=true := by decide +kernel
private theorem w1378_0086_piece173 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 173=true := by decide +kernel
private theorem w1378_0086 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 86=true :=
  (join_windows (step := 48) (j := 86) w1378_0086_piece172 w1378_0086_piece173)

private theorem w1378_0087_piece174 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 174=true := by decide +kernel
private theorem w1378_0087_piece175 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 175=true := by decide +kernel
private theorem w1378_0087 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 87=true :=
  (join_windows (step := 48) (j := 87) w1378_0087_piece174 w1378_0087_piece175)

private theorem w1378_0088_piece176 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 176=true := by decide +kernel
private theorem w1378_0088_piece177 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 177=true := by decide +kernel
private theorem w1378_0088 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 88=true :=
  (join_windows (step := 48) (j := 88) w1378_0088_piece176 w1378_0088_piece177)

private theorem w1378_0089_piece178 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 178=true := by decide +kernel
private theorem w1378_0089_piece179 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 179=true := by decide +kernel
private theorem w1378_0089 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 89=true :=
  (join_windows (step := 48) (j := 89) w1378_0089_piece178 w1378_0089_piece179)

private theorem w1378_0090_piece180 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 180=true := by decide +kernel
private theorem w1378_0090_piece181 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 181=true := by decide +kernel
private theorem w1378_0090 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 90=true :=
  (join_windows (step := 48) (j := 90) w1378_0090_piece180 w1378_0090_piece181)

private theorem w1378_0091_piece182 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 182=true := by decide +kernel
private theorem w1378_0091_piece183 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 183=true := by decide +kernel
private theorem w1378_0091 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 91=true :=
  (join_windows (step := 48) (j := 91) w1378_0091_piece182 w1378_0091_piece183)

private theorem w1378_0092_piece184 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 184=true := by decide +kernel
private theorem w1378_0092_piece185 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 185=true := by decide +kernel
private theorem w1378_0092 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 92=true :=
  (join_windows (step := 48) (j := 92) w1378_0092_piece184 w1378_0092_piece185)

private theorem w1378_0093_piece186 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 186=true := by decide +kernel
private theorem w1378_0093_piece187 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 187=true := by decide +kernel
private theorem w1378_0093 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 93=true :=
  (join_windows (step := 48) (j := 93) w1378_0093_piece186 w1378_0093_piece187)

private theorem w1378_0094_piece188 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 188=true := by decide +kernel
private theorem w1378_0094_piece189 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 48 189=true := by decide +kernel
private theorem w1378_0094 : Machine.window 10 0 Numbers.base1378 PriceData.ledger1378 96 94=true :=
  (join_windows (step := 48) (j := 94) w1378_0094_piece188 w1378_0094_piece189)

theorem batch1378_0000 : Machine.batch 10 0 Numbers.base1378 PriceData.ledger1378 96 0 95=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1378_0000) w1378_0001) w1378_0002) w1378_0003) w1378_0004) w1378_0005) w1378_0006) w1378_0007) w1378_0008) w1378_0009) w1378_0010) w1378_0011) w1378_0012) w1378_0013) w1378_0014) w1378_0015) w1378_0016) w1378_0017) w1378_0018) w1378_0019) w1378_0020) w1378_0021) w1378_0022) w1378_0023) w1378_0024) w1378_0025) w1378_0026) w1378_0027) w1378_0028) w1378_0029) w1378_0030) w1378_0031) w1378_0032) w1378_0033) w1378_0034) w1378_0035) w1378_0036) w1378_0037) w1378_0038) w1378_0039) w1378_0040) w1378_0041) w1378_0042) w1378_0043) w1378_0044) w1378_0045) w1378_0046) w1378_0047) w1378_0048) w1378_0049) w1378_0050) w1378_0051) w1378_0052) w1378_0053) w1378_0054) w1378_0055) w1378_0056) w1378_0057) w1378_0058) w1378_0059) w1378_0060) w1378_0061) w1378_0062) w1378_0063) w1378_0064) w1378_0065) w1378_0066) w1378_0067) w1378_0068) w1378_0069) w1378_0070) w1378_0071) w1378_0072) w1378_0073) w1378_0074) w1378_0075) w1378_0076) w1378_0077) w1378_0078) w1378_0079) w1378_0080) w1378_0081) w1378_0082) w1378_0083) w1378_0084) w1378_0085) w1378_0086) w1378_0087) w1378_0088) w1378_0089) w1378_0090) w1378_0091) w1378_0092) w1378_0093) w1378_0094)

end Levine.BookPair.IntegerChecks
