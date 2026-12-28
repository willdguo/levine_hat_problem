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

private theorem w8248_0000_piece0 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 0=true := by decide +kernel
private theorem w8248_0000_piece1 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 1=true := by decide +kernel
private theorem w8248_0000_piece2 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 2=true := by decide +kernel
private theorem w8248_0000_piece3 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 3=true := by decide +kernel
private theorem w8248_0000 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8248_0000_piece0 w8248_0000_piece1) (join_windows (step := 24) (j := 1) w8248_0000_piece2 w8248_0000_piece3))

private theorem w8248_0001_piece4 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 4=true := by decide +kernel
private theorem w8248_0001_piece5 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 5=true := by decide +kernel
private theorem w8248_0001_piece6 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 6=true := by decide +kernel
private theorem w8248_0001_piece7 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 7=true := by decide +kernel
private theorem w8248_0001 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8248_0001_piece4 w8248_0001_piece5) (join_windows (step := 24) (j := 3) w8248_0001_piece6 w8248_0001_piece7))

private theorem w8248_0002_piece8 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 8=true := by decide +kernel
private theorem w8248_0002_piece9 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 9=true := by decide +kernel
private theorem w8248_0002_piece10 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 10=true := by decide +kernel
private theorem w8248_0002_piece11 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 11=true := by decide +kernel
private theorem w8248_0002 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8248_0002_piece8 w8248_0002_piece9) (join_windows (step := 24) (j := 5) w8248_0002_piece10 w8248_0002_piece11))

private theorem w8248_0003_piece12 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 12=true := by decide +kernel
private theorem w8248_0003_piece13 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 13=true := by decide +kernel
private theorem w8248_0003_piece14 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 14=true := by decide +kernel
private theorem w8248_0003_piece15 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 15=true := by decide +kernel
private theorem w8248_0003 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8248_0003_piece12 w8248_0003_piece13) (join_windows (step := 24) (j := 7) w8248_0003_piece14 w8248_0003_piece15))

private theorem w8248_0004_piece16 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 16=true := by decide +kernel
private theorem w8248_0004_piece17 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 17=true := by decide +kernel
private theorem w8248_0004_piece18 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 18=true := by decide +kernel
private theorem w8248_0004_piece19 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 19=true := by decide +kernel
private theorem w8248_0004 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8248_0004_piece16 w8248_0004_piece17) (join_windows (step := 24) (j := 9) w8248_0004_piece18 w8248_0004_piece19))

private theorem w8248_0005_piece20 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 20=true := by decide +kernel
private theorem w8248_0005_piece21 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 21=true := by decide +kernel
private theorem w8248_0005_piece22 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 22=true := by decide +kernel
private theorem w8248_0005_piece23 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 23=true := by decide +kernel
private theorem w8248_0005 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8248_0005_piece20 w8248_0005_piece21) (join_windows (step := 24) (j := 11) w8248_0005_piece22 w8248_0005_piece23))

private theorem w8248_0006_piece24 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 24=true := by decide +kernel
private theorem w8248_0006_piece25 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 25=true := by decide +kernel
private theorem w8248_0006_piece26 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 26=true := by decide +kernel
private theorem w8248_0006_piece27 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 27=true := by decide +kernel
private theorem w8248_0006 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8248_0006_piece24 w8248_0006_piece25) (join_windows (step := 24) (j := 13) w8248_0006_piece26 w8248_0006_piece27))

private theorem w8248_0007_piece28 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 28=true := by decide +kernel
private theorem w8248_0007_piece29 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 29=true := by decide +kernel
private theorem w8248_0007_piece30 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 30=true := by decide +kernel
private theorem w8248_0007_piece31 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 31=true := by decide +kernel
private theorem w8248_0007 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8248_0007_piece28 w8248_0007_piece29) (join_windows (step := 24) (j := 15) w8248_0007_piece30 w8248_0007_piece31))

private theorem w8248_0008_piece32 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 32=true := by decide +kernel
private theorem w8248_0008_piece33 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 33=true := by decide +kernel
private theorem w8248_0008_piece34 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 34=true := by decide +kernel
private theorem w8248_0008_piece35 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 35=true := by decide +kernel
private theorem w8248_0008 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8248_0008_piece32 w8248_0008_piece33) (join_windows (step := 24) (j := 17) w8248_0008_piece34 w8248_0008_piece35))

private theorem w8248_0009_piece36 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 36=true := by decide +kernel
private theorem w8248_0009_piece37 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 37=true := by decide +kernel
private theorem w8248_0009_piece38 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 38=true := by decide +kernel
private theorem w8248_0009_piece39 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 39=true := by decide +kernel
private theorem w8248_0009 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8248_0009_piece36 w8248_0009_piece37) (join_windows (step := 24) (j := 19) w8248_0009_piece38 w8248_0009_piece39))

private theorem w8248_0010_piece40 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 40=true := by decide +kernel
private theorem w8248_0010_piece41 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 41=true := by decide +kernel
private theorem w8248_0010_piece42 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 42=true := by decide +kernel
private theorem w8248_0010_piece43 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 43=true := by decide +kernel
private theorem w8248_0010 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8248_0010_piece40 w8248_0010_piece41) (join_windows (step := 24) (j := 21) w8248_0010_piece42 w8248_0010_piece43))

private theorem w8248_0011_piece44 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 44=true := by decide +kernel
private theorem w8248_0011_piece45 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 45=true := by decide +kernel
private theorem w8248_0011_piece46 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 46=true := by decide +kernel
private theorem w8248_0011_piece47 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 47=true := by decide +kernel
private theorem w8248_0011 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8248_0011_piece44 w8248_0011_piece45) (join_windows (step := 24) (j := 23) w8248_0011_piece46 w8248_0011_piece47))

private theorem w8248_0012_piece48 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 48=true := by decide +kernel
private theorem w8248_0012_piece49 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 49=true := by decide +kernel
private theorem w8248_0012_piece50 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 50=true := by decide +kernel
private theorem w8248_0012_piece51 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 51=true := by decide +kernel
private theorem w8248_0012 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w8248_0012_piece48 w8248_0012_piece49) (join_windows (step := 24) (j := 25) w8248_0012_piece50 w8248_0012_piece51))

private theorem w8248_0013_piece52 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 52=true := by decide +kernel
private theorem w8248_0013_piece53 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 53=true := by decide +kernel
private theorem w8248_0013_piece54 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 54=true := by decide +kernel
private theorem w8248_0013_piece55 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 55=true := by decide +kernel
private theorem w8248_0013 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w8248_0013_piece52 w8248_0013_piece53) (join_windows (step := 24) (j := 27) w8248_0013_piece54 w8248_0013_piece55))

private theorem w8248_0014_piece56 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 56=true := by decide +kernel
private theorem w8248_0014_piece57 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 57=true := by decide +kernel
private theorem w8248_0014_piece58 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 58=true := by decide +kernel
private theorem w8248_0014_piece59 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 59=true := by decide +kernel
private theorem w8248_0014 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w8248_0014_piece56 w8248_0014_piece57) (join_windows (step := 24) (j := 29) w8248_0014_piece58 w8248_0014_piece59))

private theorem w8248_0015_piece60 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 60=true := by decide +kernel
private theorem w8248_0015_piece61 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 61=true := by decide +kernel
private theorem w8248_0015_piece62 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 62=true := by decide +kernel
private theorem w8248_0015_piece63 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 63=true := by decide +kernel
private theorem w8248_0015 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w8248_0015_piece60 w8248_0015_piece61) (join_windows (step := 24) (j := 31) w8248_0015_piece62 w8248_0015_piece63))

private theorem w8248_0016_piece64 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 64=true := by decide +kernel
private theorem w8248_0016_piece65 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 65=true := by decide +kernel
private theorem w8248_0016_piece66 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 66=true := by decide +kernel
private theorem w8248_0016_piece67 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 67=true := by decide +kernel
private theorem w8248_0016 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w8248_0016_piece64 w8248_0016_piece65) (join_windows (step := 24) (j := 33) w8248_0016_piece66 w8248_0016_piece67))

private theorem w8248_0017_piece68 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 68=true := by decide +kernel
private theorem w8248_0017_piece69 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 69=true := by decide +kernel
private theorem w8248_0017_piece70 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 70=true := by decide +kernel
private theorem w8248_0017_piece71 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 71=true := by decide +kernel
private theorem w8248_0017 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w8248_0017_piece68 w8248_0017_piece69) (join_windows (step := 24) (j := 35) w8248_0017_piece70 w8248_0017_piece71))

private theorem w8248_0018_piece72 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 72=true := by decide +kernel
private theorem w8248_0018_piece73 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 73=true := by decide +kernel
private theorem w8248_0018_piece74 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 74=true := by decide +kernel
private theorem w8248_0018_piece75 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 75=true := by decide +kernel
private theorem w8248_0018 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w8248_0018_piece72 w8248_0018_piece73) (join_windows (step := 24) (j := 37) w8248_0018_piece74 w8248_0018_piece75))

private theorem w8248_0019_piece76 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 76=true := by decide +kernel
private theorem w8248_0019_piece77 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 77=true := by decide +kernel
private theorem w8248_0019_piece78 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 78=true := by decide +kernel
private theorem w8248_0019_piece79 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 79=true := by decide +kernel
private theorem w8248_0019 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w8248_0019_piece76 w8248_0019_piece77) (join_windows (step := 24) (j := 39) w8248_0019_piece78 w8248_0019_piece79))

private theorem w8248_0020_piece80 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 80=true := by decide +kernel
private theorem w8248_0020_piece81 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 81=true := by decide +kernel
private theorem w8248_0020_piece82 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 82=true := by decide +kernel
private theorem w8248_0020_piece83 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 83=true := by decide +kernel
private theorem w8248_0020 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w8248_0020_piece80 w8248_0020_piece81) (join_windows (step := 24) (j := 41) w8248_0020_piece82 w8248_0020_piece83))

private theorem w8248_0021_piece84 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 84=true := by decide +kernel
private theorem w8248_0021_piece85 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 85=true := by decide +kernel
private theorem w8248_0021_piece86 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 86=true := by decide +kernel
private theorem w8248_0021_piece87 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 87=true := by decide +kernel
private theorem w8248_0021 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w8248_0021_piece84 w8248_0021_piece85) (join_windows (step := 24) (j := 43) w8248_0021_piece86 w8248_0021_piece87))

private theorem w8248_0022_piece88 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 88=true := by decide +kernel
private theorem w8248_0022_piece89 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 89=true := by decide +kernel
private theorem w8248_0022_piece90 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 90=true := by decide +kernel
private theorem w8248_0022_piece91 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 91=true := by decide +kernel
private theorem w8248_0022 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w8248_0022_piece88 w8248_0022_piece89) (join_windows (step := 24) (j := 45) w8248_0022_piece90 w8248_0022_piece91))

private theorem w8248_0023_piece92 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 92=true := by decide +kernel
private theorem w8248_0023_piece93 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 93=true := by decide +kernel
private theorem w8248_0023_piece94 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 94=true := by decide +kernel
private theorem w8248_0023_piece95 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 24 95=true := by decide +kernel
private theorem w8248_0023 : Machine.window 11 2 Numbers.base8248 PriceData.ledger8248 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w8248_0023_piece92 w8248_0023_piece93) (join_windows (step := 24) (j := 47) w8248_0023_piece94 w8248_0023_piece95))

theorem batch8248_0000 : Machine.batch 11 2 Numbers.base8248 PriceData.ledger8248 96 0 24=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8248_0000) w8248_0001) w8248_0002) w8248_0003) w8248_0004) w8248_0005) w8248_0006) w8248_0007) w8248_0008) w8248_0009) w8248_0010) w8248_0011) w8248_0012) w8248_0013) w8248_0014) w8248_0015) w8248_0016) w8248_0017) w8248_0018) w8248_0019) w8248_0020) w8248_0021) w8248_0022) w8248_0023)

private theorem w8246_0000_piece0 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 0=true := by decide +kernel
private theorem w8246_0000_piece1 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 1=true := by decide +kernel
private theorem w8246_0000_piece2 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 2=true := by decide +kernel
private theorem w8246_0000_piece3 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 3=true := by decide +kernel
private theorem w8246_0000 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8246_0000_piece0 w8246_0000_piece1) (join_windows (step := 24) (j := 1) w8246_0000_piece2 w8246_0000_piece3))

private theorem w8246_0001_piece4 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 4=true := by decide +kernel
private theorem w8246_0001_piece5 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 5=true := by decide +kernel
private theorem w8246_0001_piece6 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 6=true := by decide +kernel
private theorem w8246_0001_piece7 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 7=true := by decide +kernel
private theorem w8246_0001 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8246_0001_piece4 w8246_0001_piece5) (join_windows (step := 24) (j := 3) w8246_0001_piece6 w8246_0001_piece7))

private theorem w8246_0002_piece8 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 8=true := by decide +kernel
private theorem w8246_0002_piece9 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 9=true := by decide +kernel
private theorem w8246_0002_piece10 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 10=true := by decide +kernel
private theorem w8246_0002_piece11 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 11=true := by decide +kernel
private theorem w8246_0002 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8246_0002_piece8 w8246_0002_piece9) (join_windows (step := 24) (j := 5) w8246_0002_piece10 w8246_0002_piece11))

private theorem w8246_0003_piece12 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 12=true := by decide +kernel
private theorem w8246_0003_piece13 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 13=true := by decide +kernel
private theorem w8246_0003_piece14 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 14=true := by decide +kernel
private theorem w8246_0003_piece15 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 15=true := by decide +kernel
private theorem w8246_0003 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8246_0003_piece12 w8246_0003_piece13) (join_windows (step := 24) (j := 7) w8246_0003_piece14 w8246_0003_piece15))

private theorem w8246_0004_piece16 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 16=true := by decide +kernel
private theorem w8246_0004_piece17 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 17=true := by decide +kernel
private theorem w8246_0004_piece18 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 18=true := by decide +kernel
private theorem w8246_0004_piece19 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 19=true := by decide +kernel
private theorem w8246_0004 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8246_0004_piece16 w8246_0004_piece17) (join_windows (step := 24) (j := 9) w8246_0004_piece18 w8246_0004_piece19))

private theorem w8246_0005_piece20 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 20=true := by decide +kernel
private theorem w8246_0005_piece21 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 21=true := by decide +kernel
private theorem w8246_0005_piece22 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 22=true := by decide +kernel
private theorem w8246_0005_piece23 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 23=true := by decide +kernel
private theorem w8246_0005 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8246_0005_piece20 w8246_0005_piece21) (join_windows (step := 24) (j := 11) w8246_0005_piece22 w8246_0005_piece23))

private theorem w8246_0006_piece24 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 24=true := by decide +kernel
private theorem w8246_0006_piece25 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 25=true := by decide +kernel
private theorem w8246_0006_piece26 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 26=true := by decide +kernel
private theorem w8246_0006_piece27 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 27=true := by decide +kernel
private theorem w8246_0006 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8246_0006_piece24 w8246_0006_piece25) (join_windows (step := 24) (j := 13) w8246_0006_piece26 w8246_0006_piece27))

private theorem w8246_0007_piece28 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 28=true := by decide +kernel
private theorem w8246_0007_piece29 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 29=true := by decide +kernel
private theorem w8246_0007_piece30 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 30=true := by decide +kernel
private theorem w8246_0007_piece31 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 31=true := by decide +kernel
private theorem w8246_0007 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8246_0007_piece28 w8246_0007_piece29) (join_windows (step := 24) (j := 15) w8246_0007_piece30 w8246_0007_piece31))

private theorem w8246_0008_piece32 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 32=true := by decide +kernel
private theorem w8246_0008_piece33 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 33=true := by decide +kernel
private theorem w8246_0008_piece34 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 34=true := by decide +kernel
private theorem w8246_0008_piece35 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 35=true := by decide +kernel
private theorem w8246_0008 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8246_0008_piece32 w8246_0008_piece33) (join_windows (step := 24) (j := 17) w8246_0008_piece34 w8246_0008_piece35))

private theorem w8246_0009_piece36 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 36=true := by decide +kernel
private theorem w8246_0009_piece37 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 37=true := by decide +kernel
private theorem w8246_0009_piece38 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 38=true := by decide +kernel
private theorem w8246_0009_piece39 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 39=true := by decide +kernel
private theorem w8246_0009 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8246_0009_piece36 w8246_0009_piece37) (join_windows (step := 24) (j := 19) w8246_0009_piece38 w8246_0009_piece39))

private theorem w8246_0010_piece40 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 40=true := by decide +kernel
private theorem w8246_0010_piece41 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 41=true := by decide +kernel
private theorem w8246_0010_piece42 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 42=true := by decide +kernel
private theorem w8246_0010_piece43 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 43=true := by decide +kernel
private theorem w8246_0010 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8246_0010_piece40 w8246_0010_piece41) (join_windows (step := 24) (j := 21) w8246_0010_piece42 w8246_0010_piece43))

private theorem w8246_0011_piece44 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 44=true := by decide +kernel
private theorem w8246_0011_piece45 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 45=true := by decide +kernel
private theorem w8246_0011_piece46 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 46=true := by decide +kernel
private theorem w8246_0011_piece47 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 47=true := by decide +kernel
private theorem w8246_0011 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8246_0011_piece44 w8246_0011_piece45) (join_windows (step := 24) (j := 23) w8246_0011_piece46 w8246_0011_piece47))

private theorem w8246_0012_piece48 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 48=true := by decide +kernel
private theorem w8246_0012_piece49 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 49=true := by decide +kernel
private theorem w8246_0012_piece50 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 50=true := by decide +kernel
private theorem w8246_0012_piece51 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 51=true := by decide +kernel
private theorem w8246_0012 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w8246_0012_piece48 w8246_0012_piece49) (join_windows (step := 24) (j := 25) w8246_0012_piece50 w8246_0012_piece51))

private theorem w8246_0013_piece52 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 52=true := by decide +kernel
private theorem w8246_0013_piece53 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 53=true := by decide +kernel
private theorem w8246_0013_piece54 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 54=true := by decide +kernel
private theorem w8246_0013_piece55 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 55=true := by decide +kernel
private theorem w8246_0013 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w8246_0013_piece52 w8246_0013_piece53) (join_windows (step := 24) (j := 27) w8246_0013_piece54 w8246_0013_piece55))

private theorem w8246_0014_piece56 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 56=true := by decide +kernel
private theorem w8246_0014_piece57 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 57=true := by decide +kernel
private theorem w8246_0014_piece58 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 58=true := by decide +kernel
private theorem w8246_0014_piece59 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 59=true := by decide +kernel
private theorem w8246_0014 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w8246_0014_piece56 w8246_0014_piece57) (join_windows (step := 24) (j := 29) w8246_0014_piece58 w8246_0014_piece59))

private theorem w8246_0015_piece60 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 60=true := by decide +kernel
private theorem w8246_0015_piece61 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 61=true := by decide +kernel
private theorem w8246_0015_piece62 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 62=true := by decide +kernel
private theorem w8246_0015_piece63 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 63=true := by decide +kernel
private theorem w8246_0015 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w8246_0015_piece60 w8246_0015_piece61) (join_windows (step := 24) (j := 31) w8246_0015_piece62 w8246_0015_piece63))

private theorem w8246_0016_piece64 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 64=true := by decide +kernel
private theorem w8246_0016_piece65 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 65=true := by decide +kernel
private theorem w8246_0016_piece66 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 66=true := by decide +kernel
private theorem w8246_0016_piece67 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 67=true := by decide +kernel
private theorem w8246_0016 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w8246_0016_piece64 w8246_0016_piece65) (join_windows (step := 24) (j := 33) w8246_0016_piece66 w8246_0016_piece67))

private theorem w8246_0017_piece68 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 68=true := by decide +kernel
private theorem w8246_0017_piece69 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 69=true := by decide +kernel
private theorem w8246_0017_piece70 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 70=true := by decide +kernel
private theorem w8246_0017_piece71 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 71=true := by decide +kernel
private theorem w8246_0017 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w8246_0017_piece68 w8246_0017_piece69) (join_windows (step := 24) (j := 35) w8246_0017_piece70 w8246_0017_piece71))

private theorem w8246_0018_piece72 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 72=true := by decide +kernel
private theorem w8246_0018_piece73 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 73=true := by decide +kernel
private theorem w8246_0018_piece74 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 74=true := by decide +kernel
private theorem w8246_0018_piece75 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 75=true := by decide +kernel
private theorem w8246_0018 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w8246_0018_piece72 w8246_0018_piece73) (join_windows (step := 24) (j := 37) w8246_0018_piece74 w8246_0018_piece75))

private theorem w8246_0019_piece76 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 76=true := by decide +kernel
private theorem w8246_0019_piece77 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 77=true := by decide +kernel
private theorem w8246_0019_piece78 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 78=true := by decide +kernel
private theorem w8246_0019_piece79 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 79=true := by decide +kernel
private theorem w8246_0019 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w8246_0019_piece76 w8246_0019_piece77) (join_windows (step := 24) (j := 39) w8246_0019_piece78 w8246_0019_piece79))

private theorem w8246_0020_piece80 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 80=true := by decide +kernel
private theorem w8246_0020_piece81 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 81=true := by decide +kernel
private theorem w8246_0020_piece82 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 82=true := by decide +kernel
private theorem w8246_0020_piece83 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 83=true := by decide +kernel
private theorem w8246_0020 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w8246_0020_piece80 w8246_0020_piece81) (join_windows (step := 24) (j := 41) w8246_0020_piece82 w8246_0020_piece83))

private theorem w8246_0021_piece84 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 84=true := by decide +kernel
private theorem w8246_0021_piece85 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 85=true := by decide +kernel
private theorem w8246_0021_piece86 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 86=true := by decide +kernel
private theorem w8246_0021_piece87 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 87=true := by decide +kernel
private theorem w8246_0021 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w8246_0021_piece84 w8246_0021_piece85) (join_windows (step := 24) (j := 43) w8246_0021_piece86 w8246_0021_piece87))

private theorem w8246_0022_piece88 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 88=true := by decide +kernel
private theorem w8246_0022_piece89 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 89=true := by decide +kernel
private theorem w8246_0022_piece90 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 90=true := by decide +kernel
private theorem w8246_0022_piece91 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 91=true := by decide +kernel
private theorem w8246_0022 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w8246_0022_piece88 w8246_0022_piece89) (join_windows (step := 24) (j := 45) w8246_0022_piece90 w8246_0022_piece91))

private theorem w8246_0023_piece92 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 92=true := by decide +kernel
private theorem w8246_0023_piece93 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 93=true := by decide +kernel
private theorem w8246_0023_piece94 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 94=true := by decide +kernel
private theorem w8246_0023_piece95 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 95=true := by decide +kernel
private theorem w8246_0023 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w8246_0023_piece92 w8246_0023_piece93) (join_windows (step := 24) (j := 47) w8246_0023_piece94 w8246_0023_piece95))

private theorem w8246_0024_piece96 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 96=true := by decide +kernel
private theorem w8246_0024_piece97 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 97=true := by decide +kernel
private theorem w8246_0024_piece98 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 98=true := by decide +kernel
private theorem w8246_0024_piece99 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 99=true := by decide +kernel
private theorem w8246_0024 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 24=true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) w8246_0024_piece96 w8246_0024_piece97) (join_windows (step := 24) (j := 49) w8246_0024_piece98 w8246_0024_piece99))

private theorem w8246_0025_piece100 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 100=true := by decide +kernel
private theorem w8246_0025_piece101 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 101=true := by decide +kernel
private theorem w8246_0025_piece102 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 102=true := by decide +kernel
private theorem w8246_0025_piece103 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 24 103=true := by decide +kernel
private theorem w8246_0025 : Machine.window 11 2 Numbers.base8246 PriceData.ledger8246 96 25=true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) w8246_0025_piece100 w8246_0025_piece101) (join_windows (step := 24) (j := 51) w8246_0025_piece102 w8246_0025_piece103))

theorem batch8246_0000 : Machine.batch 11 2 Numbers.base8246 PriceData.ledger8246 96 0 26=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8246_0000) w8246_0001) w8246_0002) w8246_0003) w8246_0004) w8246_0005) w8246_0006) w8246_0007) w8246_0008) w8246_0009) w8246_0010) w8246_0011) w8246_0012) w8246_0013) w8246_0014) w8246_0015) w8246_0016) w8246_0017) w8246_0018) w8246_0019) w8246_0020) w8246_0021) w8246_0022) w8246_0023) w8246_0024) w8246_0025)

end Levine.BookPair.IntegerChecks
