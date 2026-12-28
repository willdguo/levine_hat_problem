import Levine.BookPairNumbers.Part036
import Levine.BookPairPriceData.Part036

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

private theorem w0398_0000_piece0 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 0=true := by decide +kernel
private theorem w0398_0000_piece1 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 1=true := by decide +kernel
private theorem w0398_0000 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 0=true :=
  (join_windows (step := 48) (j := 0) w0398_0000_piece0 w0398_0000_piece1)

private theorem w0398_0001_piece2 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 2=true := by decide +kernel
private theorem w0398_0001_piece3 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 3=true := by decide +kernel
private theorem w0398_0001 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 1=true :=
  (join_windows (step := 48) (j := 1) w0398_0001_piece2 w0398_0001_piece3)

private theorem w0398_0002_piece4 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 4=true := by decide +kernel
private theorem w0398_0002_piece5 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 5=true := by decide +kernel
private theorem w0398_0002 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 2=true :=
  (join_windows (step := 48) (j := 2) w0398_0002_piece4 w0398_0002_piece5)

private theorem w0398_0003_piece6 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 6=true := by decide +kernel
private theorem w0398_0003_piece7 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 7=true := by decide +kernel
private theorem w0398_0003 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 3=true :=
  (join_windows (step := 48) (j := 3) w0398_0003_piece6 w0398_0003_piece7)

private theorem w0398_0004_piece8 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 8=true := by decide +kernel
private theorem w0398_0004_piece9 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 9=true := by decide +kernel
private theorem w0398_0004 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 4=true :=
  (join_windows (step := 48) (j := 4) w0398_0004_piece8 w0398_0004_piece9)

private theorem w0398_0005_piece10 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 10=true := by decide +kernel
private theorem w0398_0005_piece11 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 11=true := by decide +kernel
private theorem w0398_0005 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 5=true :=
  (join_windows (step := 48) (j := 5) w0398_0005_piece10 w0398_0005_piece11)

private theorem w0398_0006_piece12 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 12=true := by decide +kernel
private theorem w0398_0006_piece13 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 13=true := by decide +kernel
private theorem w0398_0006 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 6=true :=
  (join_windows (step := 48) (j := 6) w0398_0006_piece12 w0398_0006_piece13)

private theorem w0398_0007_piece14 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 14=true := by decide +kernel
private theorem w0398_0007_piece15 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 15=true := by decide +kernel
private theorem w0398_0007 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 7=true :=
  (join_windows (step := 48) (j := 7) w0398_0007_piece14 w0398_0007_piece15)

private theorem w0398_0008_piece16 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 16=true := by decide +kernel
private theorem w0398_0008_piece17 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 17=true := by decide +kernel
private theorem w0398_0008 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 8=true :=
  (join_windows (step := 48) (j := 8) w0398_0008_piece16 w0398_0008_piece17)

private theorem w0398_0009_piece18 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 18=true := by decide +kernel
private theorem w0398_0009_piece19 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 19=true := by decide +kernel
private theorem w0398_0009 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 9=true :=
  (join_windows (step := 48) (j := 9) w0398_0009_piece18 w0398_0009_piece19)

private theorem w0398_0010_piece20 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 20=true := by decide +kernel
private theorem w0398_0010_piece21 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 21=true := by decide +kernel
private theorem w0398_0010 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 10=true :=
  (join_windows (step := 48) (j := 10) w0398_0010_piece20 w0398_0010_piece21)

private theorem w0398_0011_piece22 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 22=true := by decide +kernel
private theorem w0398_0011_piece23 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 23=true := by decide +kernel
private theorem w0398_0011 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 11=true :=
  (join_windows (step := 48) (j := 11) w0398_0011_piece22 w0398_0011_piece23)

private theorem w0398_0012_piece24 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 24=true := by decide +kernel
private theorem w0398_0012_piece25 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 25=true := by decide +kernel
private theorem w0398_0012 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 12=true :=
  (join_windows (step := 48) (j := 12) w0398_0012_piece24 w0398_0012_piece25)

private theorem w0398_0013_piece26 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 26=true := by decide +kernel
private theorem w0398_0013_piece27 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 27=true := by decide +kernel
private theorem w0398_0013 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 13=true :=
  (join_windows (step := 48) (j := 13) w0398_0013_piece26 w0398_0013_piece27)

private theorem w0398_0014_piece28 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 28=true := by decide +kernel
private theorem w0398_0014_piece29 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 29=true := by decide +kernel
private theorem w0398_0014 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 14=true :=
  (join_windows (step := 48) (j := 14) w0398_0014_piece28 w0398_0014_piece29)

private theorem w0398_0015_piece30 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 30=true := by decide +kernel
private theorem w0398_0015_piece31 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 31=true := by decide +kernel
private theorem w0398_0015 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 15=true :=
  (join_windows (step := 48) (j := 15) w0398_0015_piece30 w0398_0015_piece31)

private theorem w0398_0016_piece32 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 32=true := by decide +kernel
private theorem w0398_0016_piece33 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 33=true := by decide +kernel
private theorem w0398_0016 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 16=true :=
  (join_windows (step := 48) (j := 16) w0398_0016_piece32 w0398_0016_piece33)

private theorem w0398_0017_piece34 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 34=true := by decide +kernel
private theorem w0398_0017_piece35 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 35=true := by decide +kernel
private theorem w0398_0017 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 17=true :=
  (join_windows (step := 48) (j := 17) w0398_0017_piece34 w0398_0017_piece35)

private theorem w0398_0018_piece36 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 36=true := by decide +kernel
private theorem w0398_0018_piece37 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 37=true := by decide +kernel
private theorem w0398_0018 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 18=true :=
  (join_windows (step := 48) (j := 18) w0398_0018_piece36 w0398_0018_piece37)

private theorem w0398_0019_piece38 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 38=true := by decide +kernel
private theorem w0398_0019_piece39 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 39=true := by decide +kernel
private theorem w0398_0019 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 19=true :=
  (join_windows (step := 48) (j := 19) w0398_0019_piece38 w0398_0019_piece39)

private theorem w0398_0020_piece40 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 40=true := by decide +kernel
private theorem w0398_0020_piece41 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 41=true := by decide +kernel
private theorem w0398_0020 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 20=true :=
  (join_windows (step := 48) (j := 20) w0398_0020_piece40 w0398_0020_piece41)

private theorem w0398_0021_piece42 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 42=true := by decide +kernel
private theorem w0398_0021_piece43 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 43=true := by decide +kernel
private theorem w0398_0021 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 21=true :=
  (join_windows (step := 48) (j := 21) w0398_0021_piece42 w0398_0021_piece43)

private theorem w0398_0022_piece44 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 44=true := by decide +kernel
private theorem w0398_0022_piece45 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 45=true := by decide +kernel
private theorem w0398_0022 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 22=true :=
  (join_windows (step := 48) (j := 22) w0398_0022_piece44 w0398_0022_piece45)

private theorem w0398_0023_piece46 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 46=true := by decide +kernel
private theorem w0398_0023_piece47 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 47=true := by decide +kernel
private theorem w0398_0023 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 23=true :=
  (join_windows (step := 48) (j := 23) w0398_0023_piece46 w0398_0023_piece47)

private theorem w0398_0024_piece48 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 48=true := by decide +kernel
private theorem w0398_0024_piece49 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 49=true := by decide +kernel
private theorem w0398_0024 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 24=true :=
  (join_windows (step := 48) (j := 24) w0398_0024_piece48 w0398_0024_piece49)

private theorem w0398_0025_piece50 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 50=true := by decide +kernel
private theorem w0398_0025_piece51 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 51=true := by decide +kernel
private theorem w0398_0025 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 25=true :=
  (join_windows (step := 48) (j := 25) w0398_0025_piece50 w0398_0025_piece51)

private theorem w0398_0026_piece52 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 52=true := by decide +kernel
private theorem w0398_0026_piece53 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 53=true := by decide +kernel
private theorem w0398_0026 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 26=true :=
  (join_windows (step := 48) (j := 26) w0398_0026_piece52 w0398_0026_piece53)

private theorem w0398_0027_piece54 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 54=true := by decide +kernel
private theorem w0398_0027_piece55 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 55=true := by decide +kernel
private theorem w0398_0027 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 27=true :=
  (join_windows (step := 48) (j := 27) w0398_0027_piece54 w0398_0027_piece55)

private theorem w0398_0028_piece56 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 56=true := by decide +kernel
private theorem w0398_0028_piece57 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 57=true := by decide +kernel
private theorem w0398_0028 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 28=true :=
  (join_windows (step := 48) (j := 28) w0398_0028_piece56 w0398_0028_piece57)

private theorem w0398_0029_piece58 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 58=true := by decide +kernel
private theorem w0398_0029_piece59 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 59=true := by decide +kernel
private theorem w0398_0029 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 29=true :=
  (join_windows (step := 48) (j := 29) w0398_0029_piece58 w0398_0029_piece59)

private theorem w0398_0030_piece60 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 60=true := by decide +kernel
private theorem w0398_0030_piece61 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 61=true := by decide +kernel
private theorem w0398_0030 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 30=true :=
  (join_windows (step := 48) (j := 30) w0398_0030_piece60 w0398_0030_piece61)

private theorem w0398_0031_piece62 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 62=true := by decide +kernel
private theorem w0398_0031_piece63 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 63=true := by decide +kernel
private theorem w0398_0031 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 31=true :=
  (join_windows (step := 48) (j := 31) w0398_0031_piece62 w0398_0031_piece63)

private theorem w0398_0032_piece64 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 64=true := by decide +kernel
private theorem w0398_0032_piece65 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 65=true := by decide +kernel
private theorem w0398_0032 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 32=true :=
  (join_windows (step := 48) (j := 32) w0398_0032_piece64 w0398_0032_piece65)

private theorem w0398_0033_piece66 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 66=true := by decide +kernel
private theorem w0398_0033_piece67 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 67=true := by decide +kernel
private theorem w0398_0033 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 33=true :=
  (join_windows (step := 48) (j := 33) w0398_0033_piece66 w0398_0033_piece67)

private theorem w0398_0034_piece68 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 68=true := by decide +kernel
private theorem w0398_0034_piece69 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 69=true := by decide +kernel
private theorem w0398_0034 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 34=true :=
  (join_windows (step := 48) (j := 34) w0398_0034_piece68 w0398_0034_piece69)

private theorem w0398_0035_piece70 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 70=true := by decide +kernel
private theorem w0398_0035_piece71 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 71=true := by decide +kernel
private theorem w0398_0035 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 35=true :=
  (join_windows (step := 48) (j := 35) w0398_0035_piece70 w0398_0035_piece71)

private theorem w0398_0036_piece72 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 72=true := by decide +kernel
private theorem w0398_0036_piece73 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 73=true := by decide +kernel
private theorem w0398_0036 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 36=true :=
  (join_windows (step := 48) (j := 36) w0398_0036_piece72 w0398_0036_piece73)

private theorem w0398_0037_piece74 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 74=true := by decide +kernel
private theorem w0398_0037_piece75 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 75=true := by decide +kernel
private theorem w0398_0037 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 37=true :=
  (join_windows (step := 48) (j := 37) w0398_0037_piece74 w0398_0037_piece75)

private theorem w0398_0038_piece76 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 76=true := by decide +kernel
private theorem w0398_0038_piece77 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 77=true := by decide +kernel
private theorem w0398_0038 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 38=true :=
  (join_windows (step := 48) (j := 38) w0398_0038_piece76 w0398_0038_piece77)

private theorem w0398_0039_piece78 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 78=true := by decide +kernel
private theorem w0398_0039_piece79 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 79=true := by decide +kernel
private theorem w0398_0039 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 39=true :=
  (join_windows (step := 48) (j := 39) w0398_0039_piece78 w0398_0039_piece79)

private theorem w0398_0040_piece80 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 80=true := by decide +kernel
private theorem w0398_0040_piece81 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 81=true := by decide +kernel
private theorem w0398_0040 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 40=true :=
  (join_windows (step := 48) (j := 40) w0398_0040_piece80 w0398_0040_piece81)

private theorem w0398_0041_piece82 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 82=true := by decide +kernel
private theorem w0398_0041_piece83 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 83=true := by decide +kernel
private theorem w0398_0041 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 41=true :=
  (join_windows (step := 48) (j := 41) w0398_0041_piece82 w0398_0041_piece83)

private theorem w0398_0042_piece84 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 84=true := by decide +kernel
private theorem w0398_0042_piece85 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 85=true := by decide +kernel
private theorem w0398_0042 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 42=true :=
  (join_windows (step := 48) (j := 42) w0398_0042_piece84 w0398_0042_piece85)

private theorem w0398_0043_piece86 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 86=true := by decide +kernel
private theorem w0398_0043_piece87 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 87=true := by decide +kernel
private theorem w0398_0043 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 43=true :=
  (join_windows (step := 48) (j := 43) w0398_0043_piece86 w0398_0043_piece87)

private theorem w0398_0044_piece88 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 88=true := by decide +kernel
private theorem w0398_0044_piece89 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 89=true := by decide +kernel
private theorem w0398_0044 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 44=true :=
  (join_windows (step := 48) (j := 44) w0398_0044_piece88 w0398_0044_piece89)

private theorem w0398_0045_piece90 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 90=true := by decide +kernel
private theorem w0398_0045_piece91 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 91=true := by decide +kernel
private theorem w0398_0045 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 45=true :=
  (join_windows (step := 48) (j := 45) w0398_0045_piece90 w0398_0045_piece91)

private theorem w0398_0046_piece92 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 92=true := by decide +kernel
private theorem w0398_0046_piece93 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 93=true := by decide +kernel
private theorem w0398_0046 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 46=true :=
  (join_windows (step := 48) (j := 46) w0398_0046_piece92 w0398_0046_piece93)

private theorem w0398_0047_piece94 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 94=true := by decide +kernel
private theorem w0398_0047_piece95 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 95=true := by decide +kernel
private theorem w0398_0047 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 47=true :=
  (join_windows (step := 48) (j := 47) w0398_0047_piece94 w0398_0047_piece95)

private theorem w0398_0048_piece96 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 96=true := by decide +kernel
private theorem w0398_0048_piece97 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 97=true := by decide +kernel
private theorem w0398_0048 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 48=true :=
  (join_windows (step := 48) (j := 48) w0398_0048_piece96 w0398_0048_piece97)

private theorem w0398_0049_piece98 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 98=true := by decide +kernel
private theorem w0398_0049_piece99 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 99=true := by decide +kernel
private theorem w0398_0049 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 49=true :=
  (join_windows (step := 48) (j := 49) w0398_0049_piece98 w0398_0049_piece99)

private theorem w0398_0050_piece100 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 100=true := by decide +kernel
private theorem w0398_0050_piece101 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 101=true := by decide +kernel
private theorem w0398_0050 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 50=true :=
  (join_windows (step := 48) (j := 50) w0398_0050_piece100 w0398_0050_piece101)

private theorem w0398_0051_piece102 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 102=true := by decide +kernel
private theorem w0398_0051_piece103 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 103=true := by decide +kernel
private theorem w0398_0051 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 51=true :=
  (join_windows (step := 48) (j := 51) w0398_0051_piece102 w0398_0051_piece103)

private theorem w0398_0052_piece104 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 104=true := by decide +kernel
private theorem w0398_0052_piece105 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 105=true := by decide +kernel
private theorem w0398_0052 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 52=true :=
  (join_windows (step := 48) (j := 52) w0398_0052_piece104 w0398_0052_piece105)

private theorem w0398_0053_piece106 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 106=true := by decide +kernel
private theorem w0398_0053_piece107 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 107=true := by decide +kernel
private theorem w0398_0053 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 53=true :=
  (join_windows (step := 48) (j := 53) w0398_0053_piece106 w0398_0053_piece107)

private theorem w0398_0054_piece108 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 108=true := by decide +kernel
private theorem w0398_0054_piece109 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 109=true := by decide +kernel
private theorem w0398_0054 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 54=true :=
  (join_windows (step := 48) (j := 54) w0398_0054_piece108 w0398_0054_piece109)

private theorem w0398_0055_piece110 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 110=true := by decide +kernel
private theorem w0398_0055_piece111 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 48 111=true := by decide +kernel
private theorem w0398_0055 : Machine.window 9 0 Numbers.base0398 PriceData.ledger0398 96 55=true :=
  (join_windows (step := 48) (j := 55) w0398_0055_piece110 w0398_0055_piece111)

theorem batch0398_0000 : Machine.batch 9 0 Numbers.base0398 PriceData.ledger0398 96 0 56=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0398_0000) w0398_0001) w0398_0002) w0398_0003) w0398_0004) w0398_0005) w0398_0006) w0398_0007) w0398_0008) w0398_0009) w0398_0010) w0398_0011) w0398_0012) w0398_0013) w0398_0014) w0398_0015) w0398_0016) w0398_0017) w0398_0018) w0398_0019) w0398_0020) w0398_0021) w0398_0022) w0398_0023) w0398_0024) w0398_0025) w0398_0026) w0398_0027) w0398_0028) w0398_0029) w0398_0030) w0398_0031) w0398_0032) w0398_0033) w0398_0034) w0398_0035) w0398_0036) w0398_0037) w0398_0038) w0398_0039) w0398_0040) w0398_0041) w0398_0042) w0398_0043) w0398_0044) w0398_0045) w0398_0046) w0398_0047) w0398_0048) w0398_0049) w0398_0050) w0398_0051) w0398_0052) w0398_0053) w0398_0054) w0398_0055)

end Levine.BookPair.IntegerChecks
