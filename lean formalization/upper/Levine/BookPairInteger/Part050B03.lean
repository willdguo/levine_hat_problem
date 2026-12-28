import Levine.BookPairNumbers.Part050
import Levine.BookPairPriceData.Part050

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

private theorem w1431_0000_piece0 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 0=true := by decide +kernel
private theorem w1431_0000_piece1 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 1=true := by decide +kernel
private theorem w1431_0000_piece2 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 2=true := by decide +kernel
private theorem w1431_0000_piece3 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 3=true := by decide +kernel
private theorem w1431_0000 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1431_0000_piece0 w1431_0000_piece1) (join_windows (step := 24) (j := 1) w1431_0000_piece2 w1431_0000_piece3))

private theorem w1431_0001_piece4 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 4=true := by decide +kernel
private theorem w1431_0001_piece5 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 5=true := by decide +kernel
private theorem w1431_0001_piece6 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 6=true := by decide +kernel
private theorem w1431_0001_piece7 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 7=true := by decide +kernel
private theorem w1431_0001 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1431_0001_piece4 w1431_0001_piece5) (join_windows (step := 24) (j := 3) w1431_0001_piece6 w1431_0001_piece7))

private theorem w1431_0002_piece8 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 8=true := by decide +kernel
private theorem w1431_0002_piece9 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 9=true := by decide +kernel
private theorem w1431_0002_piece10 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 10=true := by decide +kernel
private theorem w1431_0002_piece11 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 11=true := by decide +kernel
private theorem w1431_0002 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1431_0002_piece8 w1431_0002_piece9) (join_windows (step := 24) (j := 5) w1431_0002_piece10 w1431_0002_piece11))

private theorem w1431_0003_piece12 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 12=true := by decide +kernel
private theorem w1431_0003_piece13 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 13=true := by decide +kernel
private theorem w1431_0003_piece14 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 14=true := by decide +kernel
private theorem w1431_0003_piece15 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 15=true := by decide +kernel
private theorem w1431_0003 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1431_0003_piece12 w1431_0003_piece13) (join_windows (step := 24) (j := 7) w1431_0003_piece14 w1431_0003_piece15))

private theorem w1431_0004_piece16 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 16=true := by decide +kernel
private theorem w1431_0004_piece17 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 17=true := by decide +kernel
private theorem w1431_0004_piece18 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 18=true := by decide +kernel
private theorem w1431_0004_piece19 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 19=true := by decide +kernel
private theorem w1431_0004 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1431_0004_piece16 w1431_0004_piece17) (join_windows (step := 24) (j := 9) w1431_0004_piece18 w1431_0004_piece19))

private theorem w1431_0005_piece20 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 20=true := by decide +kernel
private theorem w1431_0005_piece21 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 21=true := by decide +kernel
private theorem w1431_0005_piece22 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 22=true := by decide +kernel
private theorem w1431_0005_piece23 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 23=true := by decide +kernel
private theorem w1431_0005 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1431_0005_piece20 w1431_0005_piece21) (join_windows (step := 24) (j := 11) w1431_0005_piece22 w1431_0005_piece23))

private theorem w1431_0006_piece24 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 24=true := by decide +kernel
private theorem w1431_0006_piece25 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 25=true := by decide +kernel
private theorem w1431_0006_piece26 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 26=true := by decide +kernel
private theorem w1431_0006_piece27 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 27=true := by decide +kernel
private theorem w1431_0006 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1431_0006_piece24 w1431_0006_piece25) (join_windows (step := 24) (j := 13) w1431_0006_piece26 w1431_0006_piece27))

private theorem w1431_0007_piece28 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 28=true := by decide +kernel
private theorem w1431_0007_piece29 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 29=true := by decide +kernel
private theorem w1431_0007_piece30 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 30=true := by decide +kernel
private theorem w1431_0007_piece31 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 31=true := by decide +kernel
private theorem w1431_0007 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1431_0007_piece28 w1431_0007_piece29) (join_windows (step := 24) (j := 15) w1431_0007_piece30 w1431_0007_piece31))

private theorem w1431_0008_piece32 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 32=true := by decide +kernel
private theorem w1431_0008_piece33 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 33=true := by decide +kernel
private theorem w1431_0008_piece34 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 34=true := by decide +kernel
private theorem w1431_0008_piece35 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 35=true := by decide +kernel
private theorem w1431_0008 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1431_0008_piece32 w1431_0008_piece33) (join_windows (step := 24) (j := 17) w1431_0008_piece34 w1431_0008_piece35))

private theorem w1431_0009_piece36 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 36=true := by decide +kernel
private theorem w1431_0009_piece37 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 37=true := by decide +kernel
private theorem w1431_0009_piece38 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 38=true := by decide +kernel
private theorem w1431_0009_piece39 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 39=true := by decide +kernel
private theorem w1431_0009 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1431_0009_piece36 w1431_0009_piece37) (join_windows (step := 24) (j := 19) w1431_0009_piece38 w1431_0009_piece39))

private theorem w1431_0010_piece40 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 40=true := by decide +kernel
private theorem w1431_0010_piece41 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 41=true := by decide +kernel
private theorem w1431_0010_piece42 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 42=true := by decide +kernel
private theorem w1431_0010_piece43 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 43=true := by decide +kernel
private theorem w1431_0010 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1431_0010_piece40 w1431_0010_piece41) (join_windows (step := 24) (j := 21) w1431_0010_piece42 w1431_0010_piece43))

private theorem w1431_0011_piece44 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 44=true := by decide +kernel
private theorem w1431_0011_piece45 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 45=true := by decide +kernel
private theorem w1431_0011_piece46 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 46=true := by decide +kernel
private theorem w1431_0011_piece47 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 47=true := by decide +kernel
private theorem w1431_0011 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1431_0011_piece44 w1431_0011_piece45) (join_windows (step := 24) (j := 23) w1431_0011_piece46 w1431_0011_piece47))

private theorem w1431_0012_piece48 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 48=true := by decide +kernel
private theorem w1431_0012_piece49 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 49=true := by decide +kernel
private theorem w1431_0012_piece50 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 50=true := by decide +kernel
private theorem w1431_0012_piece51 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 51=true := by decide +kernel
private theorem w1431_0012 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1431_0012_piece48 w1431_0012_piece49) (join_windows (step := 24) (j := 25) w1431_0012_piece50 w1431_0012_piece51))

private theorem w1431_0013_piece52 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 52=true := by decide +kernel
private theorem w1431_0013_piece53 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 53=true := by decide +kernel
private theorem w1431_0013_piece54 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 54=true := by decide +kernel
private theorem w1431_0013_piece55 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 55=true := by decide +kernel
private theorem w1431_0013 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1431_0013_piece52 w1431_0013_piece53) (join_windows (step := 24) (j := 27) w1431_0013_piece54 w1431_0013_piece55))

private theorem w1431_0014_piece56 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 56=true := by decide +kernel
private theorem w1431_0014_piece57 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 57=true := by decide +kernel
private theorem w1431_0014_piece58 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 58=true := by decide +kernel
private theorem w1431_0014_piece59 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 59=true := by decide +kernel
private theorem w1431_0014 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w1431_0014_piece56 w1431_0014_piece57) (join_windows (step := 24) (j := 29) w1431_0014_piece58 w1431_0014_piece59))

private theorem w1431_0015_piece60 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 60=true := by decide +kernel
private theorem w1431_0015_piece61 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 61=true := by decide +kernel
private theorem w1431_0015_piece62 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 62=true := by decide +kernel
private theorem w1431_0015_piece63 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 63=true := by decide +kernel
private theorem w1431_0015 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w1431_0015_piece60 w1431_0015_piece61) (join_windows (step := 24) (j := 31) w1431_0015_piece62 w1431_0015_piece63))

private theorem w1431_0016_piece64 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 64=true := by decide +kernel
private theorem w1431_0016_piece65 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 65=true := by decide +kernel
private theorem w1431_0016_piece66 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 66=true := by decide +kernel
private theorem w1431_0016_piece67 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 67=true := by decide +kernel
private theorem w1431_0016 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w1431_0016_piece64 w1431_0016_piece65) (join_windows (step := 24) (j := 33) w1431_0016_piece66 w1431_0016_piece67))

private theorem w1431_0017_piece68 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 68=true := by decide +kernel
private theorem w1431_0017_piece69 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 69=true := by decide +kernel
private theorem w1431_0017_piece70 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 70=true := by decide +kernel
private theorem w1431_0017_piece71 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 71=true := by decide +kernel
private theorem w1431_0017 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w1431_0017_piece68 w1431_0017_piece69) (join_windows (step := 24) (j := 35) w1431_0017_piece70 w1431_0017_piece71))

private theorem w1431_0018_piece72 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 72=true := by decide +kernel
private theorem w1431_0018_piece73 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 73=true := by decide +kernel
private theorem w1431_0018_piece74 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 74=true := by decide +kernel
private theorem w1431_0018_piece75 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 75=true := by decide +kernel
private theorem w1431_0018 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w1431_0018_piece72 w1431_0018_piece73) (join_windows (step := 24) (j := 37) w1431_0018_piece74 w1431_0018_piece75))

private theorem w1431_0019_piece76 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 76=true := by decide +kernel
private theorem w1431_0019_piece77 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 77=true := by decide +kernel
private theorem w1431_0019_piece78 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 78=true := by decide +kernel
private theorem w1431_0019_piece79 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 79=true := by decide +kernel
private theorem w1431_0019 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w1431_0019_piece76 w1431_0019_piece77) (join_windows (step := 24) (j := 39) w1431_0019_piece78 w1431_0019_piece79))

private theorem w1431_0020_piece80 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 80=true := by decide +kernel
private theorem w1431_0020_piece81 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 81=true := by decide +kernel
private theorem w1431_0020_piece82 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 82=true := by decide +kernel
private theorem w1431_0020_piece83 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 83=true := by decide +kernel
private theorem w1431_0020 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w1431_0020_piece80 w1431_0020_piece81) (join_windows (step := 24) (j := 41) w1431_0020_piece82 w1431_0020_piece83))

private theorem w1431_0021_piece84 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 84=true := by decide +kernel
private theorem w1431_0021_piece85 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 85=true := by decide +kernel
private theorem w1431_0021_piece86 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 86=true := by decide +kernel
private theorem w1431_0021_piece87 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 87=true := by decide +kernel
private theorem w1431_0021 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w1431_0021_piece84 w1431_0021_piece85) (join_windows (step := 24) (j := 43) w1431_0021_piece86 w1431_0021_piece87))

private theorem w1431_0022_piece88 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 88=true := by decide +kernel
private theorem w1431_0022_piece89 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 89=true := by decide +kernel
private theorem w1431_0022_piece90 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 90=true := by decide +kernel
private theorem w1431_0022_piece91 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 91=true := by decide +kernel
private theorem w1431_0022 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w1431_0022_piece88 w1431_0022_piece89) (join_windows (step := 24) (j := 45) w1431_0022_piece90 w1431_0022_piece91))

private theorem w1431_0023_piece92 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 92=true := by decide +kernel
private theorem w1431_0023_piece93 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 93=true := by decide +kernel
private theorem w1431_0023_piece94 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 94=true := by decide +kernel
private theorem w1431_0023_piece95 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 95=true := by decide +kernel
private theorem w1431_0023 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w1431_0023_piece92 w1431_0023_piece93) (join_windows (step := 24) (j := 47) w1431_0023_piece94 w1431_0023_piece95))

private theorem w1431_0024_piece96 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 96=true := by decide +kernel
private theorem w1431_0024_piece97 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 97=true := by decide +kernel
private theorem w1431_0024_piece98 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 98=true := by decide +kernel
private theorem w1431_0024_piece99 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 99=true := by decide +kernel
private theorem w1431_0024 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 24=true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) w1431_0024_piece96 w1431_0024_piece97) (join_windows (step := 24) (j := 49) w1431_0024_piece98 w1431_0024_piece99))

private theorem w1431_0025_piece100 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 100=true := by decide +kernel
private theorem w1431_0025_piece101 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 101=true := by decide +kernel
private theorem w1431_0025_piece102 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 102=true := by decide +kernel
private theorem w1431_0025_piece103 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 103=true := by decide +kernel
private theorem w1431_0025 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 25=true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) w1431_0025_piece100 w1431_0025_piece101) (join_windows (step := 24) (j := 51) w1431_0025_piece102 w1431_0025_piece103))

private theorem w1431_0026_piece104 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 104=true := by decide +kernel
private theorem w1431_0026_piece105 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 105=true := by decide +kernel
private theorem w1431_0026_piece106 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 106=true := by decide +kernel
private theorem w1431_0026_piece107 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 107=true := by decide +kernel
private theorem w1431_0026 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 26=true :=
  (join_windows (step := 48) (j := 26) (join_windows (step := 24) (j := 52) w1431_0026_piece104 w1431_0026_piece105) (join_windows (step := 24) (j := 53) w1431_0026_piece106 w1431_0026_piece107))

private theorem w1431_0027_piece108 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 108=true := by decide +kernel
private theorem w1431_0027_piece109 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 109=true := by decide +kernel
private theorem w1431_0027_piece110 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 110=true := by decide +kernel
private theorem w1431_0027_piece111 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 111=true := by decide +kernel
private theorem w1431_0027 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 27=true :=
  (join_windows (step := 48) (j := 27) (join_windows (step := 24) (j := 54) w1431_0027_piece108 w1431_0027_piece109) (join_windows (step := 24) (j := 55) w1431_0027_piece110 w1431_0027_piece111))

private theorem w1431_0028_piece112 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 112=true := by decide +kernel
private theorem w1431_0028_piece113 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 113=true := by decide +kernel
private theorem w1431_0028_piece114 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 114=true := by decide +kernel
private theorem w1431_0028_piece115 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 24 115=true := by decide +kernel
private theorem w1431_0028 : Machine.window 11 0 Numbers.base1431 PriceData.ledger1431 96 28=true :=
  (join_windows (step := 48) (j := 28) (join_windows (step := 24) (j := 56) w1431_0028_piece112 w1431_0028_piece113) (join_windows (step := 24) (j := 57) w1431_0028_piece114 w1431_0028_piece115))

theorem batch1431_0000 : Machine.batch 11 0 Numbers.base1431 PriceData.ledger1431 96 0 29=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1431_0000) w1431_0001) w1431_0002) w1431_0003) w1431_0004) w1431_0005) w1431_0006) w1431_0007) w1431_0008) w1431_0009) w1431_0010) w1431_0011) w1431_0012) w1431_0013) w1431_0014) w1431_0015) w1431_0016) w1431_0017) w1431_0018) w1431_0019) w1431_0020) w1431_0021) w1431_0022) w1431_0023) w1431_0024) w1431_0025) w1431_0026) w1431_0027) w1431_0028)

end Levine.BookPair.IntegerChecks
