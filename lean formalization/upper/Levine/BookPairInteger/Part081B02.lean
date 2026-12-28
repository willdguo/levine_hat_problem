import Levine.BookPairNumbers.Part081
import Levine.BookPairPriceData.Part081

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

private theorem w8260_0000_piece0 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 0=true := by decide +kernel
private theorem w8260_0000_piece1 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 1=true := by decide +kernel
private theorem w8260_0000_piece2 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 2=true := by decide +kernel
private theorem w8260_0000_piece3 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 3=true := by decide +kernel
private theorem w8260_0000 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8260_0000_piece0 w8260_0000_piece1) (join_windows (step := 24) (j := 1) w8260_0000_piece2 w8260_0000_piece3))

private theorem w8260_0001_piece4 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 4=true := by decide +kernel
private theorem w8260_0001_piece5 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 5=true := by decide +kernel
private theorem w8260_0001_piece6 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 6=true := by decide +kernel
private theorem w8260_0001_piece7 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 7=true := by decide +kernel
private theorem w8260_0001 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8260_0001_piece4 w8260_0001_piece5) (join_windows (step := 24) (j := 3) w8260_0001_piece6 w8260_0001_piece7))

private theorem w8260_0002_piece8 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 8=true := by decide +kernel
private theorem w8260_0002_piece9 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 9=true := by decide +kernel
private theorem w8260_0002_piece10 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 10=true := by decide +kernel
private theorem w8260_0002_piece11 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 11=true := by decide +kernel
private theorem w8260_0002 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8260_0002_piece8 w8260_0002_piece9) (join_windows (step := 24) (j := 5) w8260_0002_piece10 w8260_0002_piece11))

private theorem w8260_0003_piece12 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 12=true := by decide +kernel
private theorem w8260_0003_piece13 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 13=true := by decide +kernel
private theorem w8260_0003_piece14 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 14=true := by decide +kernel
private theorem w8260_0003_piece15 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 15=true := by decide +kernel
private theorem w8260_0003 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8260_0003_piece12 w8260_0003_piece13) (join_windows (step := 24) (j := 7) w8260_0003_piece14 w8260_0003_piece15))

private theorem w8260_0004_piece16 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 16=true := by decide +kernel
private theorem w8260_0004_piece17 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 17=true := by decide +kernel
private theorem w8260_0004_piece18 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 18=true := by decide +kernel
private theorem w8260_0004_piece19 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 19=true := by decide +kernel
private theorem w8260_0004 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8260_0004_piece16 w8260_0004_piece17) (join_windows (step := 24) (j := 9) w8260_0004_piece18 w8260_0004_piece19))

private theorem w8260_0005_piece20 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 20=true := by decide +kernel
private theorem w8260_0005_piece21 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 21=true := by decide +kernel
private theorem w8260_0005_piece22 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 22=true := by decide +kernel
private theorem w8260_0005_piece23 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 23=true := by decide +kernel
private theorem w8260_0005 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8260_0005_piece20 w8260_0005_piece21) (join_windows (step := 24) (j := 11) w8260_0005_piece22 w8260_0005_piece23))

private theorem w8260_0006_piece24 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 24=true := by decide +kernel
private theorem w8260_0006_piece25 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 25=true := by decide +kernel
private theorem w8260_0006_piece26 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 26=true := by decide +kernel
private theorem w8260_0006_piece27 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 27=true := by decide +kernel
private theorem w8260_0006 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8260_0006_piece24 w8260_0006_piece25) (join_windows (step := 24) (j := 13) w8260_0006_piece26 w8260_0006_piece27))

private theorem w8260_0007_piece28 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 28=true := by decide +kernel
private theorem w8260_0007_piece29 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 29=true := by decide +kernel
private theorem w8260_0007_piece30 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 30=true := by decide +kernel
private theorem w8260_0007_piece31 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 31=true := by decide +kernel
private theorem w8260_0007 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8260_0007_piece28 w8260_0007_piece29) (join_windows (step := 24) (j := 15) w8260_0007_piece30 w8260_0007_piece31))

private theorem w8260_0008_piece32 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 32=true := by decide +kernel
private theorem w8260_0008_piece33 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 33=true := by decide +kernel
private theorem w8260_0008_piece34 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 34=true := by decide +kernel
private theorem w8260_0008_piece35 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 35=true := by decide +kernel
private theorem w8260_0008 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8260_0008_piece32 w8260_0008_piece33) (join_windows (step := 24) (j := 17) w8260_0008_piece34 w8260_0008_piece35))

private theorem w8260_0009_piece36 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 36=true := by decide +kernel
private theorem w8260_0009_piece37 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 37=true := by decide +kernel
private theorem w8260_0009_piece38 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 38=true := by decide +kernel
private theorem w8260_0009_piece39 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 39=true := by decide +kernel
private theorem w8260_0009 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8260_0009_piece36 w8260_0009_piece37) (join_windows (step := 24) (j := 19) w8260_0009_piece38 w8260_0009_piece39))

private theorem w8260_0010_piece40 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 40=true := by decide +kernel
private theorem w8260_0010_piece41 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 41=true := by decide +kernel
private theorem w8260_0010_piece42 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 42=true := by decide +kernel
private theorem w8260_0010_piece43 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 43=true := by decide +kernel
private theorem w8260_0010 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8260_0010_piece40 w8260_0010_piece41) (join_windows (step := 24) (j := 21) w8260_0010_piece42 w8260_0010_piece43))

private theorem w8260_0011_piece44 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 44=true := by decide +kernel
private theorem w8260_0011_piece45 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 45=true := by decide +kernel
private theorem w8260_0011_piece46 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 46=true := by decide +kernel
private theorem w8260_0011_piece47 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 47=true := by decide +kernel
private theorem w8260_0011 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8260_0011_piece44 w8260_0011_piece45) (join_windows (step := 24) (j := 23) w8260_0011_piece46 w8260_0011_piece47))

private theorem w8260_0012_piece48 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 48=true := by decide +kernel
private theorem w8260_0012_piece49 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 49=true := by decide +kernel
private theorem w8260_0012_piece50 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 50=true := by decide +kernel
private theorem w8260_0012_piece51 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 51=true := by decide +kernel
private theorem w8260_0012 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w8260_0012_piece48 w8260_0012_piece49) (join_windows (step := 24) (j := 25) w8260_0012_piece50 w8260_0012_piece51))

private theorem w8260_0013_piece52 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 52=true := by decide +kernel
private theorem w8260_0013_piece53 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 53=true := by decide +kernel
private theorem w8260_0013_piece54 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 54=true := by decide +kernel
private theorem w8260_0013_piece55 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 55=true := by decide +kernel
private theorem w8260_0013 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w8260_0013_piece52 w8260_0013_piece53) (join_windows (step := 24) (j := 27) w8260_0013_piece54 w8260_0013_piece55))

private theorem w8260_0014_piece56 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 56=true := by decide +kernel
private theorem w8260_0014_piece57 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 57=true := by decide +kernel
private theorem w8260_0014_piece58 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 58=true := by decide +kernel
private theorem w8260_0014_piece59 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 59=true := by decide +kernel
private theorem w8260_0014 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w8260_0014_piece56 w8260_0014_piece57) (join_windows (step := 24) (j := 29) w8260_0014_piece58 w8260_0014_piece59))

private theorem w8260_0015_piece60 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 60=true := by decide +kernel
private theorem w8260_0015_piece61 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 61=true := by decide +kernel
private theorem w8260_0015_piece62 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 62=true := by decide +kernel
private theorem w8260_0015_piece63 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 63=true := by decide +kernel
private theorem w8260_0015 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w8260_0015_piece60 w8260_0015_piece61) (join_windows (step := 24) (j := 31) w8260_0015_piece62 w8260_0015_piece63))

private theorem w8260_0016_piece64 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 64=true := by decide +kernel
private theorem w8260_0016_piece65 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 65=true := by decide +kernel
private theorem w8260_0016_piece66 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 66=true := by decide +kernel
private theorem w8260_0016_piece67 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 67=true := by decide +kernel
private theorem w8260_0016 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w8260_0016_piece64 w8260_0016_piece65) (join_windows (step := 24) (j := 33) w8260_0016_piece66 w8260_0016_piece67))

private theorem w8260_0017_piece68 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 68=true := by decide +kernel
private theorem w8260_0017_piece69 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 69=true := by decide +kernel
private theorem w8260_0017_piece70 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 70=true := by decide +kernel
private theorem w8260_0017_piece71 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 71=true := by decide +kernel
private theorem w8260_0017 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w8260_0017_piece68 w8260_0017_piece69) (join_windows (step := 24) (j := 35) w8260_0017_piece70 w8260_0017_piece71))

private theorem w8260_0018_piece72 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 72=true := by decide +kernel
private theorem w8260_0018_piece73 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 73=true := by decide +kernel
private theorem w8260_0018_piece74 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 74=true := by decide +kernel
private theorem w8260_0018_piece75 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 75=true := by decide +kernel
private theorem w8260_0018 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w8260_0018_piece72 w8260_0018_piece73) (join_windows (step := 24) (j := 37) w8260_0018_piece74 w8260_0018_piece75))

private theorem w8260_0019_piece76 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 76=true := by decide +kernel
private theorem w8260_0019_piece77 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 77=true := by decide +kernel
private theorem w8260_0019_piece78 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 78=true := by decide +kernel
private theorem w8260_0019_piece79 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 79=true := by decide +kernel
private theorem w8260_0019 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w8260_0019_piece76 w8260_0019_piece77) (join_windows (step := 24) (j := 39) w8260_0019_piece78 w8260_0019_piece79))

private theorem w8260_0020_piece80 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 80=true := by decide +kernel
private theorem w8260_0020_piece81 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 81=true := by decide +kernel
private theorem w8260_0020_piece82 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 82=true := by decide +kernel
private theorem w8260_0020_piece83 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 83=true := by decide +kernel
private theorem w8260_0020 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w8260_0020_piece80 w8260_0020_piece81) (join_windows (step := 24) (j := 41) w8260_0020_piece82 w8260_0020_piece83))

private theorem w8260_0021_piece84 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 84=true := by decide +kernel
private theorem w8260_0021_piece85 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 85=true := by decide +kernel
private theorem w8260_0021_piece86 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 86=true := by decide +kernel
private theorem w8260_0021_piece87 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 87=true := by decide +kernel
private theorem w8260_0021 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w8260_0021_piece84 w8260_0021_piece85) (join_windows (step := 24) (j := 43) w8260_0021_piece86 w8260_0021_piece87))

private theorem w8260_0022_piece88 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 88=true := by decide +kernel
private theorem w8260_0022_piece89 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 89=true := by decide +kernel
private theorem w8260_0022_piece90 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 90=true := by decide +kernel
private theorem w8260_0022_piece91 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 91=true := by decide +kernel
private theorem w8260_0022 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w8260_0022_piece88 w8260_0022_piece89) (join_windows (step := 24) (j := 45) w8260_0022_piece90 w8260_0022_piece91))

private theorem w8260_0023_piece92 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 92=true := by decide +kernel
private theorem w8260_0023_piece93 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 93=true := by decide +kernel
private theorem w8260_0023_piece94 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 94=true := by decide +kernel
private theorem w8260_0023_piece95 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 95=true := by decide +kernel
private theorem w8260_0023 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w8260_0023_piece92 w8260_0023_piece93) (join_windows (step := 24) (j := 47) w8260_0023_piece94 w8260_0023_piece95))

private theorem w8260_0024_piece96 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 96=true := by decide +kernel
private theorem w8260_0024_piece97 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 97=true := by decide +kernel
private theorem w8260_0024_piece98 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 98=true := by decide +kernel
private theorem w8260_0024_piece99 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 99=true := by decide +kernel
private theorem w8260_0024 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 24=true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) w8260_0024_piece96 w8260_0024_piece97) (join_windows (step := 24) (j := 49) w8260_0024_piece98 w8260_0024_piece99))

private theorem w8260_0025_piece100 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 100=true := by decide +kernel
private theorem w8260_0025_piece101 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 101=true := by decide +kernel
private theorem w8260_0025_piece102 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 102=true := by decide +kernel
private theorem w8260_0025_piece103 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 24 103=true := by decide +kernel
private theorem w8260_0025 : Machine.window 11 2 Numbers.base8260 PriceData.ledger8260 96 25=true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) w8260_0025_piece100 w8260_0025_piece101) (join_windows (step := 24) (j := 51) w8260_0025_piece102 w8260_0025_piece103))

theorem batch8260_0000 : Machine.batch 11 2 Numbers.base8260 PriceData.ledger8260 96 0 26=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8260_0000) w8260_0001) w8260_0002) w8260_0003) w8260_0004) w8260_0005) w8260_0006) w8260_0007) w8260_0008) w8260_0009) w8260_0010) w8260_0011) w8260_0012) w8260_0013) w8260_0014) w8260_0015) w8260_0016) w8260_0017) w8260_0018) w8260_0019) w8260_0020) w8260_0021) w8260_0022) w8260_0023) w8260_0024) w8260_0025)

private theorem w8262_0000_piece0 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 0=true := by decide +kernel
private theorem w8262_0000_piece1 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 1=true := by decide +kernel
private theorem w8262_0000_piece2 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 2=true := by decide +kernel
private theorem w8262_0000_piece3 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 3=true := by decide +kernel
private theorem w8262_0000 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8262_0000_piece0 w8262_0000_piece1) (join_windows (step := 24) (j := 1) w8262_0000_piece2 w8262_0000_piece3))

private theorem w8262_0001_piece4 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 4=true := by decide +kernel
private theorem w8262_0001_piece5 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 5=true := by decide +kernel
private theorem w8262_0001_piece6 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 6=true := by decide +kernel
private theorem w8262_0001_piece7 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 7=true := by decide +kernel
private theorem w8262_0001 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8262_0001_piece4 w8262_0001_piece5) (join_windows (step := 24) (j := 3) w8262_0001_piece6 w8262_0001_piece7))

private theorem w8262_0002_piece8 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 8=true := by decide +kernel
private theorem w8262_0002_piece9 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 9=true := by decide +kernel
private theorem w8262_0002_piece10 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 10=true := by decide +kernel
private theorem w8262_0002_piece11 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 11=true := by decide +kernel
private theorem w8262_0002 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8262_0002_piece8 w8262_0002_piece9) (join_windows (step := 24) (j := 5) w8262_0002_piece10 w8262_0002_piece11))

private theorem w8262_0003_piece12 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 12=true := by decide +kernel
private theorem w8262_0003_piece13 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 13=true := by decide +kernel
private theorem w8262_0003_piece14 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 14=true := by decide +kernel
private theorem w8262_0003_piece15 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 15=true := by decide +kernel
private theorem w8262_0003 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8262_0003_piece12 w8262_0003_piece13) (join_windows (step := 24) (j := 7) w8262_0003_piece14 w8262_0003_piece15))

private theorem w8262_0004_piece16 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 16=true := by decide +kernel
private theorem w8262_0004_piece17 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 17=true := by decide +kernel
private theorem w8262_0004_piece18 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 18=true := by decide +kernel
private theorem w8262_0004_piece19 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 19=true := by decide +kernel
private theorem w8262_0004 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8262_0004_piece16 w8262_0004_piece17) (join_windows (step := 24) (j := 9) w8262_0004_piece18 w8262_0004_piece19))

private theorem w8262_0005_piece20 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 20=true := by decide +kernel
private theorem w8262_0005_piece21 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 21=true := by decide +kernel
private theorem w8262_0005_piece22 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 22=true := by decide +kernel
private theorem w8262_0005_piece23 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 23=true := by decide +kernel
private theorem w8262_0005 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8262_0005_piece20 w8262_0005_piece21) (join_windows (step := 24) (j := 11) w8262_0005_piece22 w8262_0005_piece23))

private theorem w8262_0006_piece24 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 24=true := by decide +kernel
private theorem w8262_0006_piece25 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 25=true := by decide +kernel
private theorem w8262_0006_piece26 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 26=true := by decide +kernel
private theorem w8262_0006_piece27 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 27=true := by decide +kernel
private theorem w8262_0006 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8262_0006_piece24 w8262_0006_piece25) (join_windows (step := 24) (j := 13) w8262_0006_piece26 w8262_0006_piece27))

private theorem w8262_0007_piece28 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 28=true := by decide +kernel
private theorem w8262_0007_piece29 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 29=true := by decide +kernel
private theorem w8262_0007_piece30 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 30=true := by decide +kernel
private theorem w8262_0007_piece31 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 31=true := by decide +kernel
private theorem w8262_0007 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8262_0007_piece28 w8262_0007_piece29) (join_windows (step := 24) (j := 15) w8262_0007_piece30 w8262_0007_piece31))

private theorem w8262_0008_piece32 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 32=true := by decide +kernel
private theorem w8262_0008_piece33 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 33=true := by decide +kernel
private theorem w8262_0008_piece34 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 34=true := by decide +kernel
private theorem w8262_0008_piece35 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 35=true := by decide +kernel
private theorem w8262_0008 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8262_0008_piece32 w8262_0008_piece33) (join_windows (step := 24) (j := 17) w8262_0008_piece34 w8262_0008_piece35))

private theorem w8262_0009_piece36 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 36=true := by decide +kernel
private theorem w8262_0009_piece37 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 37=true := by decide +kernel
private theorem w8262_0009_piece38 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 38=true := by decide +kernel
private theorem w8262_0009_piece39 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 39=true := by decide +kernel
private theorem w8262_0009 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8262_0009_piece36 w8262_0009_piece37) (join_windows (step := 24) (j := 19) w8262_0009_piece38 w8262_0009_piece39))

private theorem w8262_0010_piece40 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 40=true := by decide +kernel
private theorem w8262_0010_piece41 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 41=true := by decide +kernel
private theorem w8262_0010_piece42 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 42=true := by decide +kernel
private theorem w8262_0010_piece43 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 43=true := by decide +kernel
private theorem w8262_0010 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8262_0010_piece40 w8262_0010_piece41) (join_windows (step := 24) (j := 21) w8262_0010_piece42 w8262_0010_piece43))

private theorem w8262_0011_piece44 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 44=true := by decide +kernel
private theorem w8262_0011_piece45 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 45=true := by decide +kernel
private theorem w8262_0011_piece46 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 46=true := by decide +kernel
private theorem w8262_0011_piece47 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 47=true := by decide +kernel
private theorem w8262_0011 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8262_0011_piece44 w8262_0011_piece45) (join_windows (step := 24) (j := 23) w8262_0011_piece46 w8262_0011_piece47))

private theorem w8262_0012_piece48 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 48=true := by decide +kernel
private theorem w8262_0012_piece49 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 49=true := by decide +kernel
private theorem w8262_0012_piece50 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 50=true := by decide +kernel
private theorem w8262_0012_piece51 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 51=true := by decide +kernel
private theorem w8262_0012 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w8262_0012_piece48 w8262_0012_piece49) (join_windows (step := 24) (j := 25) w8262_0012_piece50 w8262_0012_piece51))

private theorem w8262_0013_piece52 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 52=true := by decide +kernel
private theorem w8262_0013_piece53 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 53=true := by decide +kernel
private theorem w8262_0013_piece54 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 54=true := by decide +kernel
private theorem w8262_0013_piece55 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 55=true := by decide +kernel
private theorem w8262_0013 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w8262_0013_piece52 w8262_0013_piece53) (join_windows (step := 24) (j := 27) w8262_0013_piece54 w8262_0013_piece55))

private theorem w8262_0014_piece56 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 56=true := by decide +kernel
private theorem w8262_0014_piece57 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 57=true := by decide +kernel
private theorem w8262_0014_piece58 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 58=true := by decide +kernel
private theorem w8262_0014_piece59 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 59=true := by decide +kernel
private theorem w8262_0014 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w8262_0014_piece56 w8262_0014_piece57) (join_windows (step := 24) (j := 29) w8262_0014_piece58 w8262_0014_piece59))

private theorem w8262_0015_piece60 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 60=true := by decide +kernel
private theorem w8262_0015_piece61 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 61=true := by decide +kernel
private theorem w8262_0015_piece62 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 62=true := by decide +kernel
private theorem w8262_0015_piece63 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 63=true := by decide +kernel
private theorem w8262_0015 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w8262_0015_piece60 w8262_0015_piece61) (join_windows (step := 24) (j := 31) w8262_0015_piece62 w8262_0015_piece63))

private theorem w8262_0016_piece64 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 64=true := by decide +kernel
private theorem w8262_0016_piece65 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 65=true := by decide +kernel
private theorem w8262_0016_piece66 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 66=true := by decide +kernel
private theorem w8262_0016_piece67 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 67=true := by decide +kernel
private theorem w8262_0016 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w8262_0016_piece64 w8262_0016_piece65) (join_windows (step := 24) (j := 33) w8262_0016_piece66 w8262_0016_piece67))

private theorem w8262_0017_piece68 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 68=true := by decide +kernel
private theorem w8262_0017_piece69 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 69=true := by decide +kernel
private theorem w8262_0017_piece70 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 70=true := by decide +kernel
private theorem w8262_0017_piece71 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 71=true := by decide +kernel
private theorem w8262_0017 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w8262_0017_piece68 w8262_0017_piece69) (join_windows (step := 24) (j := 35) w8262_0017_piece70 w8262_0017_piece71))

private theorem w8262_0018_piece72 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 72=true := by decide +kernel
private theorem w8262_0018_piece73 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 73=true := by decide +kernel
private theorem w8262_0018_piece74 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 74=true := by decide +kernel
private theorem w8262_0018_piece75 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 75=true := by decide +kernel
private theorem w8262_0018 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w8262_0018_piece72 w8262_0018_piece73) (join_windows (step := 24) (j := 37) w8262_0018_piece74 w8262_0018_piece75))

private theorem w8262_0019_piece76 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 76=true := by decide +kernel
private theorem w8262_0019_piece77 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 77=true := by decide +kernel
private theorem w8262_0019_piece78 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 78=true := by decide +kernel
private theorem w8262_0019_piece79 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 79=true := by decide +kernel
private theorem w8262_0019 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w8262_0019_piece76 w8262_0019_piece77) (join_windows (step := 24) (j := 39) w8262_0019_piece78 w8262_0019_piece79))

private theorem w8262_0020_piece80 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 80=true := by decide +kernel
private theorem w8262_0020_piece81 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 81=true := by decide +kernel
private theorem w8262_0020_piece82 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 82=true := by decide +kernel
private theorem w8262_0020_piece83 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 83=true := by decide +kernel
private theorem w8262_0020 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w8262_0020_piece80 w8262_0020_piece81) (join_windows (step := 24) (j := 41) w8262_0020_piece82 w8262_0020_piece83))

private theorem w8262_0021_piece84 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 84=true := by decide +kernel
private theorem w8262_0021_piece85 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 85=true := by decide +kernel
private theorem w8262_0021_piece86 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 86=true := by decide +kernel
private theorem w8262_0021_piece87 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 87=true := by decide +kernel
private theorem w8262_0021 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w8262_0021_piece84 w8262_0021_piece85) (join_windows (step := 24) (j := 43) w8262_0021_piece86 w8262_0021_piece87))

private theorem w8262_0022_piece88 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 88=true := by decide +kernel
private theorem w8262_0022_piece89 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 89=true := by decide +kernel
private theorem w8262_0022_piece90 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 90=true := by decide +kernel
private theorem w8262_0022_piece91 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 91=true := by decide +kernel
private theorem w8262_0022 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w8262_0022_piece88 w8262_0022_piece89) (join_windows (step := 24) (j := 45) w8262_0022_piece90 w8262_0022_piece91))

private theorem w8262_0023_piece92 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 92=true := by decide +kernel
private theorem w8262_0023_piece93 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 93=true := by decide +kernel
private theorem w8262_0023_piece94 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 94=true := by decide +kernel
private theorem w8262_0023_piece95 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 95=true := by decide +kernel
private theorem w8262_0023 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w8262_0023_piece92 w8262_0023_piece93) (join_windows (step := 24) (j := 47) w8262_0023_piece94 w8262_0023_piece95))

private theorem w8262_0024_piece96 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 96=true := by decide +kernel
private theorem w8262_0024_piece97 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 97=true := by decide +kernel
private theorem w8262_0024_piece98 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 98=true := by decide +kernel
private theorem w8262_0024_piece99 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 99=true := by decide +kernel
private theorem w8262_0024 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 24=true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) w8262_0024_piece96 w8262_0024_piece97) (join_windows (step := 24) (j := 49) w8262_0024_piece98 w8262_0024_piece99))

private theorem w8262_0025_piece100 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 100=true := by decide +kernel
private theorem w8262_0025_piece101 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 101=true := by decide +kernel
private theorem w8262_0025_piece102 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 102=true := by decide +kernel
private theorem w8262_0025_piece103 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 103=true := by decide +kernel
private theorem w8262_0025 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 25=true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) w8262_0025_piece100 w8262_0025_piece101) (join_windows (step := 24) (j := 51) w8262_0025_piece102 w8262_0025_piece103))

private theorem w8262_0026_piece104 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 104=true := by decide +kernel
private theorem w8262_0026_piece105 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 105=true := by decide +kernel
private theorem w8262_0026_piece106 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 106=true := by decide +kernel
private theorem w8262_0026_piece107 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 107=true := by decide +kernel
private theorem w8262_0026 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 26=true :=
  (join_windows (step := 48) (j := 26) (join_windows (step := 24) (j := 52) w8262_0026_piece104 w8262_0026_piece105) (join_windows (step := 24) (j := 53) w8262_0026_piece106 w8262_0026_piece107))

private theorem w8262_0027_piece108 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 108=true := by decide +kernel
private theorem w8262_0027_piece109 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 109=true := by decide +kernel
private theorem w8262_0027_piece110 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 110=true := by decide +kernel
private theorem w8262_0027_piece111 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 111=true := by decide +kernel
private theorem w8262_0027 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 27=true :=
  (join_windows (step := 48) (j := 27) (join_windows (step := 24) (j := 54) w8262_0027_piece108 w8262_0027_piece109) (join_windows (step := 24) (j := 55) w8262_0027_piece110 w8262_0027_piece111))

private theorem w8262_0028_piece112 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 112=true := by decide +kernel
private theorem w8262_0028_piece113 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 113=true := by decide +kernel
private theorem w8262_0028_piece114 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 114=true := by decide +kernel
private theorem w8262_0028_piece115 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 115=true := by decide +kernel
private theorem w8262_0028 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 28=true :=
  (join_windows (step := 48) (j := 28) (join_windows (step := 24) (j := 56) w8262_0028_piece112 w8262_0028_piece113) (join_windows (step := 24) (j := 57) w8262_0028_piece114 w8262_0028_piece115))

private theorem w8262_0029_piece116 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 116=true := by decide +kernel
private theorem w8262_0029_piece117 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 117=true := by decide +kernel
private theorem w8262_0029_piece118 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 118=true := by decide +kernel
private theorem w8262_0029_piece119 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 119=true := by decide +kernel
private theorem w8262_0029 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 29=true :=
  (join_windows (step := 48) (j := 29) (join_windows (step := 24) (j := 58) w8262_0029_piece116 w8262_0029_piece117) (join_windows (step := 24) (j := 59) w8262_0029_piece118 w8262_0029_piece119))

private theorem w8262_0030_piece120 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 120=true := by decide +kernel
private theorem w8262_0030_piece121 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 121=true := by decide +kernel
private theorem w8262_0030_piece122 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 122=true := by decide +kernel
private theorem w8262_0030_piece123 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 123=true := by decide +kernel
private theorem w8262_0030 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 30=true :=
  (join_windows (step := 48) (j := 30) (join_windows (step := 24) (j := 60) w8262_0030_piece120 w8262_0030_piece121) (join_windows (step := 24) (j := 61) w8262_0030_piece122 w8262_0030_piece123))

private theorem w8262_0031_piece124 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 124=true := by decide +kernel
private theorem w8262_0031_piece125 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 125=true := by decide +kernel
private theorem w8262_0031_piece126 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 126=true := by decide +kernel
private theorem w8262_0031_piece127 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 127=true := by decide +kernel
private theorem w8262_0031 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 31=true :=
  (join_windows (step := 48) (j := 31) (join_windows (step := 24) (j := 62) w8262_0031_piece124 w8262_0031_piece125) (join_windows (step := 24) (j := 63) w8262_0031_piece126 w8262_0031_piece127))

private theorem w8262_0032_piece128 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 128=true := by decide +kernel
private theorem w8262_0032_piece129 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 129=true := by decide +kernel
private theorem w8262_0032_piece130 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 130=true := by decide +kernel
private theorem w8262_0032_piece131 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 131=true := by decide +kernel
private theorem w8262_0032 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 32=true :=
  (join_windows (step := 48) (j := 32) (join_windows (step := 24) (j := 64) w8262_0032_piece128 w8262_0032_piece129) (join_windows (step := 24) (j := 65) w8262_0032_piece130 w8262_0032_piece131))

private theorem w8262_0033_piece132 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 132=true := by decide +kernel
private theorem w8262_0033_piece133 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 133=true := by decide +kernel
private theorem w8262_0033_piece134 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 134=true := by decide +kernel
private theorem w8262_0033_piece135 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 135=true := by decide +kernel
private theorem w8262_0033 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 33=true :=
  (join_windows (step := 48) (j := 33) (join_windows (step := 24) (j := 66) w8262_0033_piece132 w8262_0033_piece133) (join_windows (step := 24) (j := 67) w8262_0033_piece134 w8262_0033_piece135))

private theorem w8262_0034_piece136 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 136=true := by decide +kernel
private theorem w8262_0034_piece137 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 137=true := by decide +kernel
private theorem w8262_0034_piece138 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 138=true := by decide +kernel
private theorem w8262_0034_piece139 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 139=true := by decide +kernel
private theorem w8262_0034 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 34=true :=
  (join_windows (step := 48) (j := 34) (join_windows (step := 24) (j := 68) w8262_0034_piece136 w8262_0034_piece137) (join_windows (step := 24) (j := 69) w8262_0034_piece138 w8262_0034_piece139))

private theorem w8262_0035_piece140 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 140=true := by decide +kernel
private theorem w8262_0035_piece141 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 141=true := by decide +kernel
private theorem w8262_0035_piece142 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 142=true := by decide +kernel
private theorem w8262_0035_piece143 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 143=true := by decide +kernel
private theorem w8262_0035 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 35=true :=
  (join_windows (step := 48) (j := 35) (join_windows (step := 24) (j := 70) w8262_0035_piece140 w8262_0035_piece141) (join_windows (step := 24) (j := 71) w8262_0035_piece142 w8262_0035_piece143))

private theorem w8262_0036_piece144 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 144=true := by decide +kernel
private theorem w8262_0036_piece145 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 145=true := by decide +kernel
private theorem w8262_0036_piece146 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 146=true := by decide +kernel
private theorem w8262_0036_piece147 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 147=true := by decide +kernel
private theorem w8262_0036 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 36=true :=
  (join_windows (step := 48) (j := 36) (join_windows (step := 24) (j := 72) w8262_0036_piece144 w8262_0036_piece145) (join_windows (step := 24) (j := 73) w8262_0036_piece146 w8262_0036_piece147))

private theorem w8262_0037_piece148 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 148=true := by decide +kernel
private theorem w8262_0037_piece149 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 149=true := by decide +kernel
private theorem w8262_0037_piece150 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 150=true := by decide +kernel
private theorem w8262_0037_piece151 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 151=true := by decide +kernel
private theorem w8262_0037 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 37=true :=
  (join_windows (step := 48) (j := 37) (join_windows (step := 24) (j := 74) w8262_0037_piece148 w8262_0037_piece149) (join_windows (step := 24) (j := 75) w8262_0037_piece150 w8262_0037_piece151))

private theorem w8262_0038_piece152 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 152=true := by decide +kernel
private theorem w8262_0038_piece153 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 153=true := by decide +kernel
private theorem w8262_0038_piece154 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 154=true := by decide +kernel
private theorem w8262_0038_piece155 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 155=true := by decide +kernel
private theorem w8262_0038 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 38=true :=
  (join_windows (step := 48) (j := 38) (join_windows (step := 24) (j := 76) w8262_0038_piece152 w8262_0038_piece153) (join_windows (step := 24) (j := 77) w8262_0038_piece154 w8262_0038_piece155))

private theorem w8262_0039_piece156 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 156=true := by decide +kernel
private theorem w8262_0039_piece157 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 157=true := by decide +kernel
private theorem w8262_0039_piece158 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 158=true := by decide +kernel
private theorem w8262_0039_piece159 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 159=true := by decide +kernel
private theorem w8262_0039 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 39=true :=
  (join_windows (step := 48) (j := 39) (join_windows (step := 24) (j := 78) w8262_0039_piece156 w8262_0039_piece157) (join_windows (step := 24) (j := 79) w8262_0039_piece158 w8262_0039_piece159))

private theorem w8262_0040_piece160 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 160=true := by decide +kernel
private theorem w8262_0040_piece161 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 161=true := by decide +kernel
private theorem w8262_0040_piece162 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 162=true := by decide +kernel
private theorem w8262_0040_piece163 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 163=true := by decide +kernel
private theorem w8262_0040 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 40=true :=
  (join_windows (step := 48) (j := 40) (join_windows (step := 24) (j := 80) w8262_0040_piece160 w8262_0040_piece161) (join_windows (step := 24) (j := 81) w8262_0040_piece162 w8262_0040_piece163))

private theorem w8262_0041_piece164 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 164=true := by decide +kernel
private theorem w8262_0041_piece165 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 165=true := by decide +kernel
private theorem w8262_0041_piece166 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 166=true := by decide +kernel
private theorem w8262_0041_piece167 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 167=true := by decide +kernel
private theorem w8262_0041 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 41=true :=
  (join_windows (step := 48) (j := 41) (join_windows (step := 24) (j := 82) w8262_0041_piece164 w8262_0041_piece165) (join_windows (step := 24) (j := 83) w8262_0041_piece166 w8262_0041_piece167))

private theorem w8262_0042_piece168 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 168=true := by decide +kernel
private theorem w8262_0042_piece169 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 169=true := by decide +kernel
private theorem w8262_0042_piece170 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 170=true := by decide +kernel
private theorem w8262_0042_piece171 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 171=true := by decide +kernel
private theorem w8262_0042 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 42=true :=
  (join_windows (step := 48) (j := 42) (join_windows (step := 24) (j := 84) w8262_0042_piece168 w8262_0042_piece169) (join_windows (step := 24) (j := 85) w8262_0042_piece170 w8262_0042_piece171))

private theorem w8262_0043_piece172 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 172=true := by decide +kernel
private theorem w8262_0043_piece173 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 173=true := by decide +kernel
private theorem w8262_0043_piece174 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 174=true := by decide +kernel
private theorem w8262_0043_piece175 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 24 175=true := by decide +kernel
private theorem w8262_0043 : Machine.window 11 2 Numbers.base8262 PriceData.ledger8262 96 43=true :=
  (join_windows (step := 48) (j := 43) (join_windows (step := 24) (j := 86) w8262_0043_piece172 w8262_0043_piece173) (join_windows (step := 24) (j := 87) w8262_0043_piece174 w8262_0043_piece175))

theorem batch8262_0000 : Machine.batch 11 2 Numbers.base8262 PriceData.ledger8262 96 0 44=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8262_0000) w8262_0001) w8262_0002) w8262_0003) w8262_0004) w8262_0005) w8262_0006) w8262_0007) w8262_0008) w8262_0009) w8262_0010) w8262_0011) w8262_0012) w8262_0013) w8262_0014) w8262_0015) w8262_0016) w8262_0017) w8262_0018) w8262_0019) w8262_0020) w8262_0021) w8262_0022) w8262_0023) w8262_0024) w8262_0025) w8262_0026) w8262_0027) w8262_0028) w8262_0029) w8262_0030) w8262_0031) w8262_0032) w8262_0033) w8262_0034) w8262_0035) w8262_0036) w8262_0037) w8262_0038) w8262_0039) w8262_0040) w8262_0041) w8262_0042) w8262_0043)

end Levine.BookPair.IntegerChecks
