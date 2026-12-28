import Levine.BookPairNumbers.Part022
import Levine.BookPairPriceData.Part022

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

private theorem w0131_0000_piece0 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 0=true := by decide +kernel
private theorem w0131_0000_piece1 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 1=true := by decide +kernel
private theorem w0131_0000 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 0=true :=
  (join_windows (step := 48) (j := 0) w0131_0000_piece0 w0131_0000_piece1)

private theorem w0131_0001_piece2 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 2=true := by decide +kernel
private theorem w0131_0001_piece3 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 3=true := by decide +kernel
private theorem w0131_0001 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 1=true :=
  (join_windows (step := 48) (j := 1) w0131_0001_piece2 w0131_0001_piece3)

private theorem w0131_0002_piece4 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 4=true := by decide +kernel
private theorem w0131_0002_piece5 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 5=true := by decide +kernel
private theorem w0131_0002 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 2=true :=
  (join_windows (step := 48) (j := 2) w0131_0002_piece4 w0131_0002_piece5)

private theorem w0131_0003_piece6 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 6=true := by decide +kernel
private theorem w0131_0003_piece7 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 7=true := by decide +kernel
private theorem w0131_0003 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 3=true :=
  (join_windows (step := 48) (j := 3) w0131_0003_piece6 w0131_0003_piece7)

private theorem w0131_0004_piece8 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 8=true := by decide +kernel
private theorem w0131_0004_piece9 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 9=true := by decide +kernel
private theorem w0131_0004 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 4=true :=
  (join_windows (step := 48) (j := 4) w0131_0004_piece8 w0131_0004_piece9)

private theorem w0131_0005_piece10 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 10=true := by decide +kernel
private theorem w0131_0005_piece11 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 11=true := by decide +kernel
private theorem w0131_0005 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 5=true :=
  (join_windows (step := 48) (j := 5) w0131_0005_piece10 w0131_0005_piece11)

private theorem w0131_0006_piece12 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 12=true := by decide +kernel
private theorem w0131_0006_piece13 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 13=true := by decide +kernel
private theorem w0131_0006 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 6=true :=
  (join_windows (step := 48) (j := 6) w0131_0006_piece12 w0131_0006_piece13)

private theorem w0131_0007_piece14 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 14=true := by decide +kernel
private theorem w0131_0007_piece15 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 15=true := by decide +kernel
private theorem w0131_0007 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 7=true :=
  (join_windows (step := 48) (j := 7) w0131_0007_piece14 w0131_0007_piece15)

private theorem w0131_0008_piece16 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 16=true := by decide +kernel
private theorem w0131_0008_piece17 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 17=true := by decide +kernel
private theorem w0131_0008 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 8=true :=
  (join_windows (step := 48) (j := 8) w0131_0008_piece16 w0131_0008_piece17)

private theorem w0131_0009_piece18 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 18=true := by decide +kernel
private theorem w0131_0009_piece19 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 19=true := by decide +kernel
private theorem w0131_0009 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 9=true :=
  (join_windows (step := 48) (j := 9) w0131_0009_piece18 w0131_0009_piece19)

private theorem w0131_0010_piece20 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 20=true := by decide +kernel
private theorem w0131_0010_piece21 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 21=true := by decide +kernel
private theorem w0131_0010 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 10=true :=
  (join_windows (step := 48) (j := 10) w0131_0010_piece20 w0131_0010_piece21)

private theorem w0131_0011_piece22 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 22=true := by decide +kernel
private theorem w0131_0011_piece23 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 23=true := by decide +kernel
private theorem w0131_0011 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 11=true :=
  (join_windows (step := 48) (j := 11) w0131_0011_piece22 w0131_0011_piece23)

private theorem w0131_0012_piece24 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 24=true := by decide +kernel
private theorem w0131_0012_piece25 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 25=true := by decide +kernel
private theorem w0131_0012 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 12=true :=
  (join_windows (step := 48) (j := 12) w0131_0012_piece24 w0131_0012_piece25)

private theorem w0131_0013_piece26 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 26=true := by decide +kernel
private theorem w0131_0013_piece27 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 27=true := by decide +kernel
private theorem w0131_0013 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 13=true :=
  (join_windows (step := 48) (j := 13) w0131_0013_piece26 w0131_0013_piece27)

private theorem w0131_0014_piece28 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 28=true := by decide +kernel
private theorem w0131_0014_piece29 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 29=true := by decide +kernel
private theorem w0131_0014 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 14=true :=
  (join_windows (step := 48) (j := 14) w0131_0014_piece28 w0131_0014_piece29)

private theorem w0131_0015_piece30 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 30=true := by decide +kernel
private theorem w0131_0015_piece31 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 31=true := by decide +kernel
private theorem w0131_0015 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 15=true :=
  (join_windows (step := 48) (j := 15) w0131_0015_piece30 w0131_0015_piece31)

private theorem w0131_0016_piece32 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 32=true := by decide +kernel
private theorem w0131_0016_piece33 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 33=true := by decide +kernel
private theorem w0131_0016 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 16=true :=
  (join_windows (step := 48) (j := 16) w0131_0016_piece32 w0131_0016_piece33)

private theorem w0131_0017_piece34 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 34=true := by decide +kernel
private theorem w0131_0017_piece35 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 35=true := by decide +kernel
private theorem w0131_0017 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 17=true :=
  (join_windows (step := 48) (j := 17) w0131_0017_piece34 w0131_0017_piece35)

private theorem w0131_0018_piece36 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 36=true := by decide +kernel
private theorem w0131_0018_piece37 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 37=true := by decide +kernel
private theorem w0131_0018 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 18=true :=
  (join_windows (step := 48) (j := 18) w0131_0018_piece36 w0131_0018_piece37)

private theorem w0131_0019_piece38 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 38=true := by decide +kernel
private theorem w0131_0019_piece39 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 39=true := by decide +kernel
private theorem w0131_0019 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 19=true :=
  (join_windows (step := 48) (j := 19) w0131_0019_piece38 w0131_0019_piece39)

private theorem w0131_0020_piece40 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 40=true := by decide +kernel
private theorem w0131_0020_piece41 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 41=true := by decide +kernel
private theorem w0131_0020 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 20=true :=
  (join_windows (step := 48) (j := 20) w0131_0020_piece40 w0131_0020_piece41)

private theorem w0131_0021_piece42 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 42=true := by decide +kernel
private theorem w0131_0021_piece43 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 43=true := by decide +kernel
private theorem w0131_0021 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 21=true :=
  (join_windows (step := 48) (j := 21) w0131_0021_piece42 w0131_0021_piece43)

private theorem w0131_0022_piece44 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 44=true := by decide +kernel
private theorem w0131_0022_piece45 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 45=true := by decide +kernel
private theorem w0131_0022 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 22=true :=
  (join_windows (step := 48) (j := 22) w0131_0022_piece44 w0131_0022_piece45)

private theorem w0131_0023_piece46 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 46=true := by decide +kernel
private theorem w0131_0023_piece47 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 47=true := by decide +kernel
private theorem w0131_0023 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 23=true :=
  (join_windows (step := 48) (j := 23) w0131_0023_piece46 w0131_0023_piece47)

private theorem w0131_0024_piece48 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 48=true := by decide +kernel
private theorem w0131_0024_piece49 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 49=true := by decide +kernel
private theorem w0131_0024 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 24=true :=
  (join_windows (step := 48) (j := 24) w0131_0024_piece48 w0131_0024_piece49)

private theorem w0131_0025_piece50 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 50=true := by decide +kernel
private theorem w0131_0025_piece51 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 51=true := by decide +kernel
private theorem w0131_0025 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 25=true :=
  (join_windows (step := 48) (j := 25) w0131_0025_piece50 w0131_0025_piece51)

private theorem w0131_0026_piece52 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 52=true := by decide +kernel
private theorem w0131_0026_piece53 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 53=true := by decide +kernel
private theorem w0131_0026 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 26=true :=
  (join_windows (step := 48) (j := 26) w0131_0026_piece52 w0131_0026_piece53)

private theorem w0131_0027_piece54 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 54=true := by decide +kernel
private theorem w0131_0027_piece55 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 55=true := by decide +kernel
private theorem w0131_0027 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 27=true :=
  (join_windows (step := 48) (j := 27) w0131_0027_piece54 w0131_0027_piece55)

private theorem w0131_0028_piece56 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 56=true := by decide +kernel
private theorem w0131_0028_piece57 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 57=true := by decide +kernel
private theorem w0131_0028 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 28=true :=
  (join_windows (step := 48) (j := 28) w0131_0028_piece56 w0131_0028_piece57)

private theorem w0131_0029_piece58 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 58=true := by decide +kernel
private theorem w0131_0029_piece59 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 59=true := by decide +kernel
private theorem w0131_0029 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 29=true :=
  (join_windows (step := 48) (j := 29) w0131_0029_piece58 w0131_0029_piece59)

private theorem w0131_0030_piece60 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 60=true := by decide +kernel
private theorem w0131_0030_piece61 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 61=true := by decide +kernel
private theorem w0131_0030 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 30=true :=
  (join_windows (step := 48) (j := 30) w0131_0030_piece60 w0131_0030_piece61)

private theorem w0131_0031_piece62 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 62=true := by decide +kernel
private theorem w0131_0031_piece63 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 63=true := by decide +kernel
private theorem w0131_0031 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 31=true :=
  (join_windows (step := 48) (j := 31) w0131_0031_piece62 w0131_0031_piece63)

private theorem w0131_0032_piece64 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 64=true := by decide +kernel
private theorem w0131_0032_piece65 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 65=true := by decide +kernel
private theorem w0131_0032 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 32=true :=
  (join_windows (step := 48) (j := 32) w0131_0032_piece64 w0131_0032_piece65)

private theorem w0131_0033_piece66 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 66=true := by decide +kernel
private theorem w0131_0033_piece67 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 67=true := by decide +kernel
private theorem w0131_0033 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 33=true :=
  (join_windows (step := 48) (j := 33) w0131_0033_piece66 w0131_0033_piece67)

private theorem w0131_0034_piece68 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 68=true := by decide +kernel
private theorem w0131_0034_piece69 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 69=true := by decide +kernel
private theorem w0131_0034 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 34=true :=
  (join_windows (step := 48) (j := 34) w0131_0034_piece68 w0131_0034_piece69)

private theorem w0131_0035_piece70 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 70=true := by decide +kernel
private theorem w0131_0035_piece71 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 71=true := by decide +kernel
private theorem w0131_0035 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 35=true :=
  (join_windows (step := 48) (j := 35) w0131_0035_piece70 w0131_0035_piece71)

private theorem w0131_0036_piece72 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 72=true := by decide +kernel
private theorem w0131_0036_piece73 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 73=true := by decide +kernel
private theorem w0131_0036 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 36=true :=
  (join_windows (step := 48) (j := 36) w0131_0036_piece72 w0131_0036_piece73)

private theorem w0131_0037_piece74 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 74=true := by decide +kernel
private theorem w0131_0037_piece75 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 75=true := by decide +kernel
private theorem w0131_0037 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 37=true :=
  (join_windows (step := 48) (j := 37) w0131_0037_piece74 w0131_0037_piece75)

private theorem w0131_0038_piece76 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 76=true := by decide +kernel
private theorem w0131_0038_piece77 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 77=true := by decide +kernel
private theorem w0131_0038 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 38=true :=
  (join_windows (step := 48) (j := 38) w0131_0038_piece76 w0131_0038_piece77)

private theorem w0131_0039_piece78 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 78=true := by decide +kernel
private theorem w0131_0039_piece79 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 79=true := by decide +kernel
private theorem w0131_0039 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 39=true :=
  (join_windows (step := 48) (j := 39) w0131_0039_piece78 w0131_0039_piece79)

private theorem w0131_0040_piece80 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 80=true := by decide +kernel
private theorem w0131_0040_piece81 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 81=true := by decide +kernel
private theorem w0131_0040 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 40=true :=
  (join_windows (step := 48) (j := 40) w0131_0040_piece80 w0131_0040_piece81)

private theorem w0131_0041_piece82 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 82=true := by decide +kernel
private theorem w0131_0041_piece83 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 83=true := by decide +kernel
private theorem w0131_0041 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 41=true :=
  (join_windows (step := 48) (j := 41) w0131_0041_piece82 w0131_0041_piece83)

private theorem w0131_0042_piece84 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 84=true := by decide +kernel
private theorem w0131_0042_piece85 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 85=true := by decide +kernel
private theorem w0131_0042 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 42=true :=
  (join_windows (step := 48) (j := 42) w0131_0042_piece84 w0131_0042_piece85)

private theorem w0131_0043_piece86 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 86=true := by decide +kernel
private theorem w0131_0043_piece87 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 87=true := by decide +kernel
private theorem w0131_0043 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 43=true :=
  (join_windows (step := 48) (j := 43) w0131_0043_piece86 w0131_0043_piece87)

private theorem w0131_0044_piece88 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 88=true := by decide +kernel
private theorem w0131_0044_piece89 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 89=true := by decide +kernel
private theorem w0131_0044 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 44=true :=
  (join_windows (step := 48) (j := 44) w0131_0044_piece88 w0131_0044_piece89)

private theorem w0131_0045_piece90 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 90=true := by decide +kernel
private theorem w0131_0045_piece91 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 91=true := by decide +kernel
private theorem w0131_0045 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 45=true :=
  (join_windows (step := 48) (j := 45) w0131_0045_piece90 w0131_0045_piece91)

private theorem w0131_0046_piece92 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 92=true := by decide +kernel
private theorem w0131_0046_piece93 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 48 93=true := by decide +kernel
private theorem w0131_0046 : Machine.window 10 0 Numbers.base0131 PriceData.ledger0131 96 46=true :=
  (join_windows (step := 48) (j := 46) w0131_0046_piece92 w0131_0046_piece93)

theorem batch0131_0000 : Machine.batch 10 0 Numbers.base0131 PriceData.ledger0131 96 0 47=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0131_0000) w0131_0001) w0131_0002) w0131_0003) w0131_0004) w0131_0005) w0131_0006) w0131_0007) w0131_0008) w0131_0009) w0131_0010) w0131_0011) w0131_0012) w0131_0013) w0131_0014) w0131_0015) w0131_0016) w0131_0017) w0131_0018) w0131_0019) w0131_0020) w0131_0021) w0131_0022) w0131_0023) w0131_0024) w0131_0025) w0131_0026) w0131_0027) w0131_0028) w0131_0029) w0131_0030) w0131_0031) w0131_0032) w0131_0033) w0131_0034) w0131_0035) w0131_0036) w0131_0037) w0131_0038) w0131_0039) w0131_0040) w0131_0041) w0131_0042) w0131_0043) w0131_0044) w0131_0045) w0131_0046)

end Levine.BookPair.IntegerChecks
