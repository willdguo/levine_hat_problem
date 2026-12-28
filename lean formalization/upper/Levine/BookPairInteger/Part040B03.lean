import Levine.BookPairNumbers.Part040
import Levine.BookPairPriceData.Part040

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

private theorem w0968_0000_piece0 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 0=true := by decide +kernel
private theorem w0968_0000_piece1 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 1=true := by decide +kernel
private theorem w0968_0000 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 0=true :=
  (join_windows (step := 48) (j := 0) w0968_0000_piece0 w0968_0000_piece1)

private theorem w0968_0001_piece2 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 2=true := by decide +kernel
private theorem w0968_0001_piece3 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 3=true := by decide +kernel
private theorem w0968_0001 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 1=true :=
  (join_windows (step := 48) (j := 1) w0968_0001_piece2 w0968_0001_piece3)

private theorem w0968_0002_piece4 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 4=true := by decide +kernel
private theorem w0968_0002_piece5 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 5=true := by decide +kernel
private theorem w0968_0002 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 2=true :=
  (join_windows (step := 48) (j := 2) w0968_0002_piece4 w0968_0002_piece5)

private theorem w0968_0003_piece6 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 6=true := by decide +kernel
private theorem w0968_0003_piece7 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 7=true := by decide +kernel
private theorem w0968_0003 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 3=true :=
  (join_windows (step := 48) (j := 3) w0968_0003_piece6 w0968_0003_piece7)

private theorem w0968_0004_piece8 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 8=true := by decide +kernel
private theorem w0968_0004_piece9 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 9=true := by decide +kernel
private theorem w0968_0004 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 4=true :=
  (join_windows (step := 48) (j := 4) w0968_0004_piece8 w0968_0004_piece9)

private theorem w0968_0005_piece10 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 10=true := by decide +kernel
private theorem w0968_0005_piece11 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 11=true := by decide +kernel
private theorem w0968_0005 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 5=true :=
  (join_windows (step := 48) (j := 5) w0968_0005_piece10 w0968_0005_piece11)

private theorem w0968_0006_piece12 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 12=true := by decide +kernel
private theorem w0968_0006_piece13 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 13=true := by decide +kernel
private theorem w0968_0006 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 6=true :=
  (join_windows (step := 48) (j := 6) w0968_0006_piece12 w0968_0006_piece13)

private theorem w0968_0007_piece14 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 14=true := by decide +kernel
private theorem w0968_0007_piece15 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 15=true := by decide +kernel
private theorem w0968_0007 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 7=true :=
  (join_windows (step := 48) (j := 7) w0968_0007_piece14 w0968_0007_piece15)

private theorem w0968_0008_piece16 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 16=true := by decide +kernel
private theorem w0968_0008_piece17 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 17=true := by decide +kernel
private theorem w0968_0008 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 8=true :=
  (join_windows (step := 48) (j := 8) w0968_0008_piece16 w0968_0008_piece17)

private theorem w0968_0009_piece18 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 18=true := by decide +kernel
private theorem w0968_0009_piece19 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 19=true := by decide +kernel
private theorem w0968_0009 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 9=true :=
  (join_windows (step := 48) (j := 9) w0968_0009_piece18 w0968_0009_piece19)

private theorem w0968_0010_piece20 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 20=true := by decide +kernel
private theorem w0968_0010_piece21 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 21=true := by decide +kernel
private theorem w0968_0010 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 10=true :=
  (join_windows (step := 48) (j := 10) w0968_0010_piece20 w0968_0010_piece21)

private theorem w0968_0011_piece22 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 22=true := by decide +kernel
private theorem w0968_0011_piece23 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 23=true := by decide +kernel
private theorem w0968_0011 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 11=true :=
  (join_windows (step := 48) (j := 11) w0968_0011_piece22 w0968_0011_piece23)

private theorem w0968_0012_piece24 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 24=true := by decide +kernel
private theorem w0968_0012_piece25 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 25=true := by decide +kernel
private theorem w0968_0012 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 12=true :=
  (join_windows (step := 48) (j := 12) w0968_0012_piece24 w0968_0012_piece25)

private theorem w0968_0013_piece26 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 26=true := by decide +kernel
private theorem w0968_0013_piece27 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 27=true := by decide +kernel
private theorem w0968_0013 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 13=true :=
  (join_windows (step := 48) (j := 13) w0968_0013_piece26 w0968_0013_piece27)

private theorem w0968_0014_piece28 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 28=true := by decide +kernel
private theorem w0968_0014_piece29 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 29=true := by decide +kernel
private theorem w0968_0014 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 14=true :=
  (join_windows (step := 48) (j := 14) w0968_0014_piece28 w0968_0014_piece29)

private theorem w0968_0015_piece30 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 30=true := by decide +kernel
private theorem w0968_0015_piece31 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 31=true := by decide +kernel
private theorem w0968_0015 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 15=true :=
  (join_windows (step := 48) (j := 15) w0968_0015_piece30 w0968_0015_piece31)

private theorem w0968_0016_piece32 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 32=true := by decide +kernel
private theorem w0968_0016_piece33 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 33=true := by decide +kernel
private theorem w0968_0016 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 16=true :=
  (join_windows (step := 48) (j := 16) w0968_0016_piece32 w0968_0016_piece33)

private theorem w0968_0017_piece34 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 34=true := by decide +kernel
private theorem w0968_0017_piece35 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 35=true := by decide +kernel
private theorem w0968_0017 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 17=true :=
  (join_windows (step := 48) (j := 17) w0968_0017_piece34 w0968_0017_piece35)

private theorem w0968_0018_piece36 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 36=true := by decide +kernel
private theorem w0968_0018_piece37 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 37=true := by decide +kernel
private theorem w0968_0018 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 18=true :=
  (join_windows (step := 48) (j := 18) w0968_0018_piece36 w0968_0018_piece37)

private theorem w0968_0019_piece38 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 38=true := by decide +kernel
private theorem w0968_0019_piece39 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 39=true := by decide +kernel
private theorem w0968_0019 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 19=true :=
  (join_windows (step := 48) (j := 19) w0968_0019_piece38 w0968_0019_piece39)

private theorem w0968_0020_piece40 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 40=true := by decide +kernel
private theorem w0968_0020_piece41 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 41=true := by decide +kernel
private theorem w0968_0020 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 20=true :=
  (join_windows (step := 48) (j := 20) w0968_0020_piece40 w0968_0020_piece41)

private theorem w0968_0021_piece42 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 42=true := by decide +kernel
private theorem w0968_0021_piece43 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 43=true := by decide +kernel
private theorem w0968_0021 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 21=true :=
  (join_windows (step := 48) (j := 21) w0968_0021_piece42 w0968_0021_piece43)

private theorem w0968_0022_piece44 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 44=true := by decide +kernel
private theorem w0968_0022_piece45 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 45=true := by decide +kernel
private theorem w0968_0022 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 22=true :=
  (join_windows (step := 48) (j := 22) w0968_0022_piece44 w0968_0022_piece45)

private theorem w0968_0023_piece46 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 46=true := by decide +kernel
private theorem w0968_0023_piece47 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 47=true := by decide +kernel
private theorem w0968_0023 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 23=true :=
  (join_windows (step := 48) (j := 23) w0968_0023_piece46 w0968_0023_piece47)

private theorem w0968_0024_piece48 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 48=true := by decide +kernel
private theorem w0968_0024_piece49 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 49=true := by decide +kernel
private theorem w0968_0024 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 24=true :=
  (join_windows (step := 48) (j := 24) w0968_0024_piece48 w0968_0024_piece49)

private theorem w0968_0025_piece50 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 50=true := by decide +kernel
private theorem w0968_0025_piece51 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 51=true := by decide +kernel
private theorem w0968_0025 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 25=true :=
  (join_windows (step := 48) (j := 25) w0968_0025_piece50 w0968_0025_piece51)

private theorem w0968_0026_piece52 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 52=true := by decide +kernel
private theorem w0968_0026_piece53 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 53=true := by decide +kernel
private theorem w0968_0026 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 26=true :=
  (join_windows (step := 48) (j := 26) w0968_0026_piece52 w0968_0026_piece53)

private theorem w0968_0027_piece54 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 54=true := by decide +kernel
private theorem w0968_0027_piece55 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 55=true := by decide +kernel
private theorem w0968_0027 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 27=true :=
  (join_windows (step := 48) (j := 27) w0968_0027_piece54 w0968_0027_piece55)

private theorem w0968_0028_piece56 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 56=true := by decide +kernel
private theorem w0968_0028_piece57 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 57=true := by decide +kernel
private theorem w0968_0028 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 28=true :=
  (join_windows (step := 48) (j := 28) w0968_0028_piece56 w0968_0028_piece57)

private theorem w0968_0029_piece58 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 58=true := by decide +kernel
private theorem w0968_0029_piece59 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 59=true := by decide +kernel
private theorem w0968_0029 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 29=true :=
  (join_windows (step := 48) (j := 29) w0968_0029_piece58 w0968_0029_piece59)

private theorem w0968_0030_piece60 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 60=true := by decide +kernel
private theorem w0968_0030_piece61 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 61=true := by decide +kernel
private theorem w0968_0030 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 30=true :=
  (join_windows (step := 48) (j := 30) w0968_0030_piece60 w0968_0030_piece61)

private theorem w0968_0031_piece62 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 62=true := by decide +kernel
private theorem w0968_0031_piece63 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 63=true := by decide +kernel
private theorem w0968_0031 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 31=true :=
  (join_windows (step := 48) (j := 31) w0968_0031_piece62 w0968_0031_piece63)

private theorem w0968_0032_piece64 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 64=true := by decide +kernel
private theorem w0968_0032_piece65 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 65=true := by decide +kernel
private theorem w0968_0032 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 32=true :=
  (join_windows (step := 48) (j := 32) w0968_0032_piece64 w0968_0032_piece65)

private theorem w0968_0033_piece66 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 66=true := by decide +kernel
private theorem w0968_0033_piece67 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 67=true := by decide +kernel
private theorem w0968_0033 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 33=true :=
  (join_windows (step := 48) (j := 33) w0968_0033_piece66 w0968_0033_piece67)

private theorem w0968_0034_piece68 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 68=true := by decide +kernel
private theorem w0968_0034_piece69 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 69=true := by decide +kernel
private theorem w0968_0034 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 34=true :=
  (join_windows (step := 48) (j := 34) w0968_0034_piece68 w0968_0034_piece69)

private theorem w0968_0035_piece70 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 70=true := by decide +kernel
private theorem w0968_0035_piece71 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 71=true := by decide +kernel
private theorem w0968_0035 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 35=true :=
  (join_windows (step := 48) (j := 35) w0968_0035_piece70 w0968_0035_piece71)

private theorem w0968_0036_piece72 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 72=true := by decide +kernel
private theorem w0968_0036_piece73 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 73=true := by decide +kernel
private theorem w0968_0036 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 36=true :=
  (join_windows (step := 48) (j := 36) w0968_0036_piece72 w0968_0036_piece73)

private theorem w0968_0037_piece74 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 74=true := by decide +kernel
private theorem w0968_0037_piece75 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 75=true := by decide +kernel
private theorem w0968_0037 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 37=true :=
  (join_windows (step := 48) (j := 37) w0968_0037_piece74 w0968_0037_piece75)

private theorem w0968_0038_piece76 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 76=true := by decide +kernel
private theorem w0968_0038_piece77 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 77=true := by decide +kernel
private theorem w0968_0038 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 38=true :=
  (join_windows (step := 48) (j := 38) w0968_0038_piece76 w0968_0038_piece77)

private theorem w0968_0039_piece78 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 78=true := by decide +kernel
private theorem w0968_0039_piece79 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 79=true := by decide +kernel
private theorem w0968_0039 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 39=true :=
  (join_windows (step := 48) (j := 39) w0968_0039_piece78 w0968_0039_piece79)

private theorem w0968_0040_piece80 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 80=true := by decide +kernel
private theorem w0968_0040_piece81 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 81=true := by decide +kernel
private theorem w0968_0040 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 40=true :=
  (join_windows (step := 48) (j := 40) w0968_0040_piece80 w0968_0040_piece81)

private theorem w0968_0041_piece82 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 82=true := by decide +kernel
private theorem w0968_0041_piece83 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 83=true := by decide +kernel
private theorem w0968_0041 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 41=true :=
  (join_windows (step := 48) (j := 41) w0968_0041_piece82 w0968_0041_piece83)

private theorem w0968_0042_piece84 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 84=true := by decide +kernel
private theorem w0968_0042_piece85 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 85=true := by decide +kernel
private theorem w0968_0042 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 42=true :=
  (join_windows (step := 48) (j := 42) w0968_0042_piece84 w0968_0042_piece85)

private theorem w0968_0043_piece86 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 86=true := by decide +kernel
private theorem w0968_0043_piece87 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 87=true := by decide +kernel
private theorem w0968_0043 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 43=true :=
  (join_windows (step := 48) (j := 43) w0968_0043_piece86 w0968_0043_piece87)

private theorem w0968_0044_piece88 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 88=true := by decide +kernel
private theorem w0968_0044_piece89 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 89=true := by decide +kernel
private theorem w0968_0044 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 44=true :=
  (join_windows (step := 48) (j := 44) w0968_0044_piece88 w0968_0044_piece89)

private theorem w0968_0045_piece90 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 90=true := by decide +kernel
private theorem w0968_0045_piece91 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 91=true := by decide +kernel
private theorem w0968_0045 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 45=true :=
  (join_windows (step := 48) (j := 45) w0968_0045_piece90 w0968_0045_piece91)

private theorem w0968_0046_piece92 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 92=true := by decide +kernel
private theorem w0968_0046_piece93 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 93=true := by decide +kernel
private theorem w0968_0046 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 46=true :=
  (join_windows (step := 48) (j := 46) w0968_0046_piece92 w0968_0046_piece93)

private theorem w0968_0047_piece94 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 94=true := by decide +kernel
private theorem w0968_0047_piece95 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 95=true := by decide +kernel
private theorem w0968_0047 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 47=true :=
  (join_windows (step := 48) (j := 47) w0968_0047_piece94 w0968_0047_piece95)

private theorem w0968_0048_piece96 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 96=true := by decide +kernel
private theorem w0968_0048_piece97 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 97=true := by decide +kernel
private theorem w0968_0048 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 48=true :=
  (join_windows (step := 48) (j := 48) w0968_0048_piece96 w0968_0048_piece97)

private theorem w0968_0049_piece98 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 98=true := by decide +kernel
private theorem w0968_0049_piece99 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 99=true := by decide +kernel
private theorem w0968_0049 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 49=true :=
  (join_windows (step := 48) (j := 49) w0968_0049_piece98 w0968_0049_piece99)

private theorem w0968_0050_piece100 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 100=true := by decide +kernel
private theorem w0968_0050_piece101 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 101=true := by decide +kernel
private theorem w0968_0050 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 50=true :=
  (join_windows (step := 48) (j := 50) w0968_0050_piece100 w0968_0050_piece101)

private theorem w0968_0051_piece102 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 102=true := by decide +kernel
private theorem w0968_0051_piece103 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 103=true := by decide +kernel
private theorem w0968_0051 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 51=true :=
  (join_windows (step := 48) (j := 51) w0968_0051_piece102 w0968_0051_piece103)

private theorem w0968_0052_piece104 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 104=true := by decide +kernel
private theorem w0968_0052_piece105 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 105=true := by decide +kernel
private theorem w0968_0052 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 52=true :=
  (join_windows (step := 48) (j := 52) w0968_0052_piece104 w0968_0052_piece105)

private theorem w0968_0053_piece106 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 106=true := by decide +kernel
private theorem w0968_0053_piece107 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 107=true := by decide +kernel
private theorem w0968_0053 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 53=true :=
  (join_windows (step := 48) (j := 53) w0968_0053_piece106 w0968_0053_piece107)

private theorem w0968_0054_piece108 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 108=true := by decide +kernel
private theorem w0968_0054_piece109 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 109=true := by decide +kernel
private theorem w0968_0054 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 54=true :=
  (join_windows (step := 48) (j := 54) w0968_0054_piece108 w0968_0054_piece109)

private theorem w0968_0055_piece110 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 110=true := by decide +kernel
private theorem w0968_0055_piece111 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 111=true := by decide +kernel
private theorem w0968_0055 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 55=true :=
  (join_windows (step := 48) (j := 55) w0968_0055_piece110 w0968_0055_piece111)

private theorem w0968_0056_piece112 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 112=true := by decide +kernel
private theorem w0968_0056_piece113 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 113=true := by decide +kernel
private theorem w0968_0056 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 56=true :=
  (join_windows (step := 48) (j := 56) w0968_0056_piece112 w0968_0056_piece113)

private theorem w0968_0057_piece114 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 114=true := by decide +kernel
private theorem w0968_0057_piece115 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 115=true := by decide +kernel
private theorem w0968_0057 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 57=true :=
  (join_windows (step := 48) (j := 57) w0968_0057_piece114 w0968_0057_piece115)

private theorem w0968_0058_piece116 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 116=true := by decide +kernel
private theorem w0968_0058_piece117 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 117=true := by decide +kernel
private theorem w0968_0058 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 58=true :=
  (join_windows (step := 48) (j := 58) w0968_0058_piece116 w0968_0058_piece117)

private theorem w0968_0059_piece118 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 118=true := by decide +kernel
private theorem w0968_0059_piece119 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 119=true := by decide +kernel
private theorem w0968_0059 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 59=true :=
  (join_windows (step := 48) (j := 59) w0968_0059_piece118 w0968_0059_piece119)

private theorem w0968_0060_piece120 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 120=true := by decide +kernel
private theorem w0968_0060_piece121 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 121=true := by decide +kernel
private theorem w0968_0060 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 60=true :=
  (join_windows (step := 48) (j := 60) w0968_0060_piece120 w0968_0060_piece121)

private theorem w0968_0061_piece122 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 122=true := by decide +kernel
private theorem w0968_0061_piece123 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 123=true := by decide +kernel
private theorem w0968_0061 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 61=true :=
  (join_windows (step := 48) (j := 61) w0968_0061_piece122 w0968_0061_piece123)

private theorem w0968_0062_piece124 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 124=true := by decide +kernel
private theorem w0968_0062_piece125 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 125=true := by decide +kernel
private theorem w0968_0062 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 62=true :=
  (join_windows (step := 48) (j := 62) w0968_0062_piece124 w0968_0062_piece125)

private theorem w0968_0063_piece126 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 126=true := by decide +kernel
private theorem w0968_0063_piece127 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 127=true := by decide +kernel
private theorem w0968_0063 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 63=true :=
  (join_windows (step := 48) (j := 63) w0968_0063_piece126 w0968_0063_piece127)

private theorem w0968_0064_piece128 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 128=true := by decide +kernel
private theorem w0968_0064_piece129 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 129=true := by decide +kernel
private theorem w0968_0064 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 64=true :=
  (join_windows (step := 48) (j := 64) w0968_0064_piece128 w0968_0064_piece129)

private theorem w0968_0065_piece130 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 130=true := by decide +kernel
private theorem w0968_0065_piece131 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 131=true := by decide +kernel
private theorem w0968_0065 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 65=true :=
  (join_windows (step := 48) (j := 65) w0968_0065_piece130 w0968_0065_piece131)

private theorem w0968_0066_piece132 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 132=true := by decide +kernel
private theorem w0968_0066_piece133 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 133=true := by decide +kernel
private theorem w0968_0066 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 66=true :=
  (join_windows (step := 48) (j := 66) w0968_0066_piece132 w0968_0066_piece133)

private theorem w0968_0067_piece134 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 134=true := by decide +kernel
private theorem w0968_0067_piece135 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 135=true := by decide +kernel
private theorem w0968_0067 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 67=true :=
  (join_windows (step := 48) (j := 67) w0968_0067_piece134 w0968_0067_piece135)

private theorem w0968_0068_piece136 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 136=true := by decide +kernel
private theorem w0968_0068_piece137 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 137=true := by decide +kernel
private theorem w0968_0068 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 68=true :=
  (join_windows (step := 48) (j := 68) w0968_0068_piece136 w0968_0068_piece137)

private theorem w0968_0069_piece138 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 138=true := by decide +kernel
private theorem w0968_0069_piece139 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 139=true := by decide +kernel
private theorem w0968_0069 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 69=true :=
  (join_windows (step := 48) (j := 69) w0968_0069_piece138 w0968_0069_piece139)

private theorem w0968_0070_piece140 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 140=true := by decide +kernel
private theorem w0968_0070_piece141 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 141=true := by decide +kernel
private theorem w0968_0070 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 70=true :=
  (join_windows (step := 48) (j := 70) w0968_0070_piece140 w0968_0070_piece141)

private theorem w0968_0071_piece142 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 142=true := by decide +kernel
private theorem w0968_0071_piece143 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 143=true := by decide +kernel
private theorem w0968_0071 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 71=true :=
  (join_windows (step := 48) (j := 71) w0968_0071_piece142 w0968_0071_piece143)

private theorem w0968_0072_piece144 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 144=true := by decide +kernel
private theorem w0968_0072_piece145 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 145=true := by decide +kernel
private theorem w0968_0072 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 72=true :=
  (join_windows (step := 48) (j := 72) w0968_0072_piece144 w0968_0072_piece145)

private theorem w0968_0073_piece146 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 146=true := by decide +kernel
private theorem w0968_0073_piece147 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 147=true := by decide +kernel
private theorem w0968_0073 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 73=true :=
  (join_windows (step := 48) (j := 73) w0968_0073_piece146 w0968_0073_piece147)

private theorem w0968_0074_piece148 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 148=true := by decide +kernel
private theorem w0968_0074_piece149 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 149=true := by decide +kernel
private theorem w0968_0074 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 74=true :=
  (join_windows (step := 48) (j := 74) w0968_0074_piece148 w0968_0074_piece149)

private theorem w0968_0075_piece150 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 150=true := by decide +kernel
private theorem w0968_0075_piece151 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 151=true := by decide +kernel
private theorem w0968_0075 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 75=true :=
  (join_windows (step := 48) (j := 75) w0968_0075_piece150 w0968_0075_piece151)

private theorem w0968_0076_piece152 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 152=true := by decide +kernel
private theorem w0968_0076_piece153 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 153=true := by decide +kernel
private theorem w0968_0076 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 76=true :=
  (join_windows (step := 48) (j := 76) w0968_0076_piece152 w0968_0076_piece153)

private theorem w0968_0077_piece154 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 154=true := by decide +kernel
private theorem w0968_0077_piece155 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 155=true := by decide +kernel
private theorem w0968_0077 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 77=true :=
  (join_windows (step := 48) (j := 77) w0968_0077_piece154 w0968_0077_piece155)

private theorem w0968_0078_piece156 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 156=true := by decide +kernel
private theorem w0968_0078_piece157 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 157=true := by decide +kernel
private theorem w0968_0078 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 78=true :=
  (join_windows (step := 48) (j := 78) w0968_0078_piece156 w0968_0078_piece157)

private theorem w0968_0079_piece158 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 158=true := by decide +kernel
private theorem w0968_0079_piece159 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 159=true := by decide +kernel
private theorem w0968_0079 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 79=true :=
  (join_windows (step := 48) (j := 79) w0968_0079_piece158 w0968_0079_piece159)

private theorem w0968_0080_piece160 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 160=true := by decide +kernel
private theorem w0968_0080_piece161 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 161=true := by decide +kernel
private theorem w0968_0080 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 80=true :=
  (join_windows (step := 48) (j := 80) w0968_0080_piece160 w0968_0080_piece161)

private theorem w0968_0081_piece162 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 162=true := by decide +kernel
private theorem w0968_0081_piece163 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 163=true := by decide +kernel
private theorem w0968_0081 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 81=true :=
  (join_windows (step := 48) (j := 81) w0968_0081_piece162 w0968_0081_piece163)

private theorem w0968_0082_piece164 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 164=true := by decide +kernel
private theorem w0968_0082_piece165 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 165=true := by decide +kernel
private theorem w0968_0082 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 82=true :=
  (join_windows (step := 48) (j := 82) w0968_0082_piece164 w0968_0082_piece165)

private theorem w0968_0083_piece166 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 166=true := by decide +kernel
private theorem w0968_0083_piece167 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 167=true := by decide +kernel
private theorem w0968_0083 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 83=true :=
  (join_windows (step := 48) (j := 83) w0968_0083_piece166 w0968_0083_piece167)

private theorem w0968_0084_piece168 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 168=true := by decide +kernel
private theorem w0968_0084_piece169 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 169=true := by decide +kernel
private theorem w0968_0084 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 84=true :=
  (join_windows (step := 48) (j := 84) w0968_0084_piece168 w0968_0084_piece169)

private theorem w0968_0085_piece170 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 170=true := by decide +kernel
private theorem w0968_0085_piece171 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 171=true := by decide +kernel
private theorem w0968_0085 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 85=true :=
  (join_windows (step := 48) (j := 85) w0968_0085_piece170 w0968_0085_piece171)

private theorem w0968_0086_piece172 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 172=true := by decide +kernel
private theorem w0968_0086_piece173 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 173=true := by decide +kernel
private theorem w0968_0086 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 86=true :=
  (join_windows (step := 48) (j := 86) w0968_0086_piece172 w0968_0086_piece173)

private theorem w0968_0087_piece174 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 174=true := by decide +kernel
private theorem w0968_0087_piece175 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 175=true := by decide +kernel
private theorem w0968_0087 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 87=true :=
  (join_windows (step := 48) (j := 87) w0968_0087_piece174 w0968_0087_piece175)

private theorem w0968_0088_piece176 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 176=true := by decide +kernel
private theorem w0968_0088_piece177 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 177=true := by decide +kernel
private theorem w0968_0088 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 88=true :=
  (join_windows (step := 48) (j := 88) w0968_0088_piece176 w0968_0088_piece177)

private theorem w0968_0089_piece178 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 178=true := by decide +kernel
private theorem w0968_0089_piece179 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 179=true := by decide +kernel
private theorem w0968_0089 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 89=true :=
  (join_windows (step := 48) (j := 89) w0968_0089_piece178 w0968_0089_piece179)

private theorem w0968_0090_piece180 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 180=true := by decide +kernel
private theorem w0968_0090_piece181 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 181=true := by decide +kernel
private theorem w0968_0090 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 90=true :=
  (join_windows (step := 48) (j := 90) w0968_0090_piece180 w0968_0090_piece181)

private theorem w0968_0091_piece182 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 182=true := by decide +kernel
private theorem w0968_0091_piece183 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 48 183=true := by decide +kernel
private theorem w0968_0091 : Machine.window 8 0 Numbers.base0968 PriceData.ledger0968 96 91=true :=
  (join_windows (step := 48) (j := 91) w0968_0091_piece182 w0968_0091_piece183)

theorem batch0968_0000 : Machine.batch 8 0 Numbers.base0968 PriceData.ledger0968 96 0 92=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0968_0000) w0968_0001) w0968_0002) w0968_0003) w0968_0004) w0968_0005) w0968_0006) w0968_0007) w0968_0008) w0968_0009) w0968_0010) w0968_0011) w0968_0012) w0968_0013) w0968_0014) w0968_0015) w0968_0016) w0968_0017) w0968_0018) w0968_0019) w0968_0020) w0968_0021) w0968_0022) w0968_0023) w0968_0024) w0968_0025) w0968_0026) w0968_0027) w0968_0028) w0968_0029) w0968_0030) w0968_0031) w0968_0032) w0968_0033) w0968_0034) w0968_0035) w0968_0036) w0968_0037) w0968_0038) w0968_0039) w0968_0040) w0968_0041) w0968_0042) w0968_0043) w0968_0044) w0968_0045) w0968_0046) w0968_0047) w0968_0048) w0968_0049) w0968_0050) w0968_0051) w0968_0052) w0968_0053) w0968_0054) w0968_0055) w0968_0056) w0968_0057) w0968_0058) w0968_0059) w0968_0060) w0968_0061) w0968_0062) w0968_0063) w0968_0064) w0968_0065) w0968_0066) w0968_0067) w0968_0068) w0968_0069) w0968_0070) w0968_0071) w0968_0072) w0968_0073) w0968_0074) w0968_0075) w0968_0076) w0968_0077) w0968_0078) w0968_0079) w0968_0080) w0968_0081) w0968_0082) w0968_0083) w0968_0084) w0968_0085) w0968_0086) w0968_0087) w0968_0088) w0968_0089) w0968_0090) w0968_0091)

end Levine.BookPair.IntegerChecks
