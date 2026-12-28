import Levine.BookPairNumbers.Part033
import Levine.BookPairPriceData.Part033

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

private theorem w0273_0000_piece0 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 0=true := by decide +kernel
private theorem w0273_0000_piece1 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 1=true := by decide +kernel
private theorem w0273_0000 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 0=true :=
  (join_windows (step := 48) (j := 0) w0273_0000_piece0 w0273_0000_piece1)

private theorem w0273_0001_piece2 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 2=true := by decide +kernel
private theorem w0273_0001_piece3 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 3=true := by decide +kernel
private theorem w0273_0001 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 1=true :=
  (join_windows (step := 48) (j := 1) w0273_0001_piece2 w0273_0001_piece3)

private theorem w0273_0002_piece4 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 4=true := by decide +kernel
private theorem w0273_0002_piece5 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 5=true := by decide +kernel
private theorem w0273_0002 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 2=true :=
  (join_windows (step := 48) (j := 2) w0273_0002_piece4 w0273_0002_piece5)

private theorem w0273_0003_piece6 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 6=true := by decide +kernel
private theorem w0273_0003_piece7 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 7=true := by decide +kernel
private theorem w0273_0003 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 3=true :=
  (join_windows (step := 48) (j := 3) w0273_0003_piece6 w0273_0003_piece7)

private theorem w0273_0004_piece8 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 8=true := by decide +kernel
private theorem w0273_0004_piece9 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 9=true := by decide +kernel
private theorem w0273_0004 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 4=true :=
  (join_windows (step := 48) (j := 4) w0273_0004_piece8 w0273_0004_piece9)

private theorem w0273_0005_piece10 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 10=true := by decide +kernel
private theorem w0273_0005_piece11 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 11=true := by decide +kernel
private theorem w0273_0005 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 5=true :=
  (join_windows (step := 48) (j := 5) w0273_0005_piece10 w0273_0005_piece11)

private theorem w0273_0006_piece12 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 12=true := by decide +kernel
private theorem w0273_0006_piece13 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 13=true := by decide +kernel
private theorem w0273_0006 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 6=true :=
  (join_windows (step := 48) (j := 6) w0273_0006_piece12 w0273_0006_piece13)

private theorem w0273_0007_piece14 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 14=true := by decide +kernel
private theorem w0273_0007_piece15 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 15=true := by decide +kernel
private theorem w0273_0007 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 7=true :=
  (join_windows (step := 48) (j := 7) w0273_0007_piece14 w0273_0007_piece15)

private theorem w0273_0008_piece16 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 16=true := by decide +kernel
private theorem w0273_0008_piece17 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 17=true := by decide +kernel
private theorem w0273_0008 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 8=true :=
  (join_windows (step := 48) (j := 8) w0273_0008_piece16 w0273_0008_piece17)

private theorem w0273_0009_piece18 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 18=true := by decide +kernel
private theorem w0273_0009_piece19 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 19=true := by decide +kernel
private theorem w0273_0009 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 9=true :=
  (join_windows (step := 48) (j := 9) w0273_0009_piece18 w0273_0009_piece19)

private theorem w0273_0010_piece20 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 20=true := by decide +kernel
private theorem w0273_0010_piece21 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 21=true := by decide +kernel
private theorem w0273_0010 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 10=true :=
  (join_windows (step := 48) (j := 10) w0273_0010_piece20 w0273_0010_piece21)

private theorem w0273_0011_piece22 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 22=true := by decide +kernel
private theorem w0273_0011_piece23 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 23=true := by decide +kernel
private theorem w0273_0011 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 11=true :=
  (join_windows (step := 48) (j := 11) w0273_0011_piece22 w0273_0011_piece23)

private theorem w0273_0012_piece24 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 24=true := by decide +kernel
private theorem w0273_0012_piece25 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 25=true := by decide +kernel
private theorem w0273_0012 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 12=true :=
  (join_windows (step := 48) (j := 12) w0273_0012_piece24 w0273_0012_piece25)

private theorem w0273_0013_piece26 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 26=true := by decide +kernel
private theorem w0273_0013_piece27 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 27=true := by decide +kernel
private theorem w0273_0013 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 13=true :=
  (join_windows (step := 48) (j := 13) w0273_0013_piece26 w0273_0013_piece27)

private theorem w0273_0014_piece28 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 28=true := by decide +kernel
private theorem w0273_0014_piece29 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 29=true := by decide +kernel
private theorem w0273_0014 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 14=true :=
  (join_windows (step := 48) (j := 14) w0273_0014_piece28 w0273_0014_piece29)

private theorem w0273_0015_piece30 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 30=true := by decide +kernel
private theorem w0273_0015_piece31 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 31=true := by decide +kernel
private theorem w0273_0015 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 15=true :=
  (join_windows (step := 48) (j := 15) w0273_0015_piece30 w0273_0015_piece31)

private theorem w0273_0016_piece32 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 32=true := by decide +kernel
private theorem w0273_0016_piece33 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 33=true := by decide +kernel
private theorem w0273_0016 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 16=true :=
  (join_windows (step := 48) (j := 16) w0273_0016_piece32 w0273_0016_piece33)

private theorem w0273_0017_piece34 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 34=true := by decide +kernel
private theorem w0273_0017_piece35 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 35=true := by decide +kernel
private theorem w0273_0017 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 17=true :=
  (join_windows (step := 48) (j := 17) w0273_0017_piece34 w0273_0017_piece35)

private theorem w0273_0018_piece36 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 36=true := by decide +kernel
private theorem w0273_0018_piece37 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 37=true := by decide +kernel
private theorem w0273_0018 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 18=true :=
  (join_windows (step := 48) (j := 18) w0273_0018_piece36 w0273_0018_piece37)

private theorem w0273_0019_piece38 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 38=true := by decide +kernel
private theorem w0273_0019_piece39 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 48 39=true := by decide +kernel
private theorem w0273_0019 : Machine.window 9 0 Numbers.base0273 PriceData.ledger0273 96 19=true :=
  (join_windows (step := 48) (j := 19) w0273_0019_piece38 w0273_0019_piece39)

theorem batch0273_0000 : Machine.batch 9 0 Numbers.base0273 PriceData.ledger0273 96 0 20=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0273_0000) w0273_0001) w0273_0002) w0273_0003) w0273_0004) w0273_0005) w0273_0006) w0273_0007) w0273_0008) w0273_0009) w0273_0010) w0273_0011) w0273_0012) w0273_0013) w0273_0014) w0273_0015) w0273_0016) w0273_0017) w0273_0018) w0273_0019)

private theorem w0266_0000_piece0 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 0=true := by decide +kernel
private theorem w0266_0000_piece1 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 1=true := by decide +kernel
private theorem w0266_0000 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 0=true :=
  (join_windows (step := 48) (j := 0) w0266_0000_piece0 w0266_0000_piece1)

private theorem w0266_0001_piece2 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 2=true := by decide +kernel
private theorem w0266_0001_piece3 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 3=true := by decide +kernel
private theorem w0266_0001 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 1=true :=
  (join_windows (step := 48) (j := 1) w0266_0001_piece2 w0266_0001_piece3)

private theorem w0266_0002_piece4 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 4=true := by decide +kernel
private theorem w0266_0002_piece5 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 5=true := by decide +kernel
private theorem w0266_0002 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 2=true :=
  (join_windows (step := 48) (j := 2) w0266_0002_piece4 w0266_0002_piece5)

private theorem w0266_0003_piece6 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 6=true := by decide +kernel
private theorem w0266_0003_piece7 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 7=true := by decide +kernel
private theorem w0266_0003 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 3=true :=
  (join_windows (step := 48) (j := 3) w0266_0003_piece6 w0266_0003_piece7)

private theorem w0266_0004_piece8 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 8=true := by decide +kernel
private theorem w0266_0004_piece9 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 9=true := by decide +kernel
private theorem w0266_0004 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 4=true :=
  (join_windows (step := 48) (j := 4) w0266_0004_piece8 w0266_0004_piece9)

private theorem w0266_0005_piece10 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 10=true := by decide +kernel
private theorem w0266_0005_piece11 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 11=true := by decide +kernel
private theorem w0266_0005 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 5=true :=
  (join_windows (step := 48) (j := 5) w0266_0005_piece10 w0266_0005_piece11)

private theorem w0266_0006_piece12 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 12=true := by decide +kernel
private theorem w0266_0006_piece13 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 13=true := by decide +kernel
private theorem w0266_0006 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 6=true :=
  (join_windows (step := 48) (j := 6) w0266_0006_piece12 w0266_0006_piece13)

private theorem w0266_0007_piece14 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 14=true := by decide +kernel
private theorem w0266_0007_piece15 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 15=true := by decide +kernel
private theorem w0266_0007 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 7=true :=
  (join_windows (step := 48) (j := 7) w0266_0007_piece14 w0266_0007_piece15)

private theorem w0266_0008_piece16 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 16=true := by decide +kernel
private theorem w0266_0008_piece17 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 17=true := by decide +kernel
private theorem w0266_0008 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 8=true :=
  (join_windows (step := 48) (j := 8) w0266_0008_piece16 w0266_0008_piece17)

private theorem w0266_0009_piece18 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 18=true := by decide +kernel
private theorem w0266_0009_piece19 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 19=true := by decide +kernel
private theorem w0266_0009 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 9=true :=
  (join_windows (step := 48) (j := 9) w0266_0009_piece18 w0266_0009_piece19)

private theorem w0266_0010_piece20 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 20=true := by decide +kernel
private theorem w0266_0010_piece21 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 21=true := by decide +kernel
private theorem w0266_0010 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 10=true :=
  (join_windows (step := 48) (j := 10) w0266_0010_piece20 w0266_0010_piece21)

private theorem w0266_0011_piece22 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 22=true := by decide +kernel
private theorem w0266_0011_piece23 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 23=true := by decide +kernel
private theorem w0266_0011 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 11=true :=
  (join_windows (step := 48) (j := 11) w0266_0011_piece22 w0266_0011_piece23)

private theorem w0266_0012_piece24 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 24=true := by decide +kernel
private theorem w0266_0012_piece25 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 25=true := by decide +kernel
private theorem w0266_0012 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 12=true :=
  (join_windows (step := 48) (j := 12) w0266_0012_piece24 w0266_0012_piece25)

private theorem w0266_0013_piece26 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 26=true := by decide +kernel
private theorem w0266_0013_piece27 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 27=true := by decide +kernel
private theorem w0266_0013 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 13=true :=
  (join_windows (step := 48) (j := 13) w0266_0013_piece26 w0266_0013_piece27)

private theorem w0266_0014_piece28 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 28=true := by decide +kernel
private theorem w0266_0014_piece29 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 29=true := by decide +kernel
private theorem w0266_0014 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 14=true :=
  (join_windows (step := 48) (j := 14) w0266_0014_piece28 w0266_0014_piece29)

private theorem w0266_0015_piece30 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 30=true := by decide +kernel
private theorem w0266_0015_piece31 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 31=true := by decide +kernel
private theorem w0266_0015 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 15=true :=
  (join_windows (step := 48) (j := 15) w0266_0015_piece30 w0266_0015_piece31)

private theorem w0266_0016_piece32 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 32=true := by decide +kernel
private theorem w0266_0016_piece33 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 33=true := by decide +kernel
private theorem w0266_0016 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 16=true :=
  (join_windows (step := 48) (j := 16) w0266_0016_piece32 w0266_0016_piece33)

private theorem w0266_0017_piece34 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 34=true := by decide +kernel
private theorem w0266_0017_piece35 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 35=true := by decide +kernel
private theorem w0266_0017 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 17=true :=
  (join_windows (step := 48) (j := 17) w0266_0017_piece34 w0266_0017_piece35)

private theorem w0266_0018_piece36 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 36=true := by decide +kernel
private theorem w0266_0018_piece37 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 37=true := by decide +kernel
private theorem w0266_0018 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 18=true :=
  (join_windows (step := 48) (j := 18) w0266_0018_piece36 w0266_0018_piece37)

private theorem w0266_0019_piece38 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 38=true := by decide +kernel
private theorem w0266_0019_piece39 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 39=true := by decide +kernel
private theorem w0266_0019 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 19=true :=
  (join_windows (step := 48) (j := 19) w0266_0019_piece38 w0266_0019_piece39)

private theorem w0266_0020_piece40 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 40=true := by decide +kernel
private theorem w0266_0020_piece41 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 41=true := by decide +kernel
private theorem w0266_0020 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 20=true :=
  (join_windows (step := 48) (j := 20) w0266_0020_piece40 w0266_0020_piece41)

private theorem w0266_0021_piece42 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 42=true := by decide +kernel
private theorem w0266_0021_piece43 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 43=true := by decide +kernel
private theorem w0266_0021 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 21=true :=
  (join_windows (step := 48) (j := 21) w0266_0021_piece42 w0266_0021_piece43)

private theorem w0266_0022_piece44 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 44=true := by decide +kernel
private theorem w0266_0022_piece45 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 48 45=true := by decide +kernel
private theorem w0266_0022 : Machine.window 9 0 Numbers.base0266 PriceData.ledger0266 96 22=true :=
  (join_windows (step := 48) (j := 22) w0266_0022_piece44 w0266_0022_piece45)

theorem batch0266_0000 : Machine.batch 9 0 Numbers.base0266 PriceData.ledger0266 96 0 23=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0266_0000) w0266_0001) w0266_0002) w0266_0003) w0266_0004) w0266_0005) w0266_0006) w0266_0007) w0266_0008) w0266_0009) w0266_0010) w0266_0011) w0266_0012) w0266_0013) w0266_0014) w0266_0015) w0266_0016) w0266_0017) w0266_0018) w0266_0019) w0266_0020) w0266_0021) w0266_0022)

private theorem w0263_0000_piece0 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 0=true := by decide +kernel
private theorem w0263_0000_piece1 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 1=true := by decide +kernel
private theorem w0263_0000 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 0=true :=
  (join_windows (step := 48) (j := 0) w0263_0000_piece0 w0263_0000_piece1)

private theorem w0263_0001_piece2 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 2=true := by decide +kernel
private theorem w0263_0001_piece3 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 3=true := by decide +kernel
private theorem w0263_0001 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 1=true :=
  (join_windows (step := 48) (j := 1) w0263_0001_piece2 w0263_0001_piece3)

private theorem w0263_0002_piece4 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 4=true := by decide +kernel
private theorem w0263_0002_piece5 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 5=true := by decide +kernel
private theorem w0263_0002 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 2=true :=
  (join_windows (step := 48) (j := 2) w0263_0002_piece4 w0263_0002_piece5)

private theorem w0263_0003_piece6 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 6=true := by decide +kernel
private theorem w0263_0003_piece7 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 7=true := by decide +kernel
private theorem w0263_0003 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 3=true :=
  (join_windows (step := 48) (j := 3) w0263_0003_piece6 w0263_0003_piece7)

private theorem w0263_0004_piece8 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 8=true := by decide +kernel
private theorem w0263_0004_piece9 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 9=true := by decide +kernel
private theorem w0263_0004 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 4=true :=
  (join_windows (step := 48) (j := 4) w0263_0004_piece8 w0263_0004_piece9)

private theorem w0263_0005_piece10 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 10=true := by decide +kernel
private theorem w0263_0005_piece11 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 11=true := by decide +kernel
private theorem w0263_0005 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 5=true :=
  (join_windows (step := 48) (j := 5) w0263_0005_piece10 w0263_0005_piece11)

private theorem w0263_0006_piece12 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 12=true := by decide +kernel
private theorem w0263_0006_piece13 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 13=true := by decide +kernel
private theorem w0263_0006 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 6=true :=
  (join_windows (step := 48) (j := 6) w0263_0006_piece12 w0263_0006_piece13)

private theorem w0263_0007_piece14 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 14=true := by decide +kernel
private theorem w0263_0007_piece15 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 15=true := by decide +kernel
private theorem w0263_0007 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 7=true :=
  (join_windows (step := 48) (j := 7) w0263_0007_piece14 w0263_0007_piece15)

private theorem w0263_0008_piece16 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 16=true := by decide +kernel
private theorem w0263_0008_piece17 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 17=true := by decide +kernel
private theorem w0263_0008 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 8=true :=
  (join_windows (step := 48) (j := 8) w0263_0008_piece16 w0263_0008_piece17)

private theorem w0263_0009_piece18 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 18=true := by decide +kernel
private theorem w0263_0009_piece19 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 19=true := by decide +kernel
private theorem w0263_0009 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 9=true :=
  (join_windows (step := 48) (j := 9) w0263_0009_piece18 w0263_0009_piece19)

private theorem w0263_0010_piece20 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 20=true := by decide +kernel
private theorem w0263_0010_piece21 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 21=true := by decide +kernel
private theorem w0263_0010 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 10=true :=
  (join_windows (step := 48) (j := 10) w0263_0010_piece20 w0263_0010_piece21)

private theorem w0263_0011_piece22 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 22=true := by decide +kernel
private theorem w0263_0011_piece23 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 23=true := by decide +kernel
private theorem w0263_0011 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 11=true :=
  (join_windows (step := 48) (j := 11) w0263_0011_piece22 w0263_0011_piece23)

private theorem w0263_0012_piece24 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 24=true := by decide +kernel
private theorem w0263_0012_piece25 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 25=true := by decide +kernel
private theorem w0263_0012 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 12=true :=
  (join_windows (step := 48) (j := 12) w0263_0012_piece24 w0263_0012_piece25)

private theorem w0263_0013_piece26 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 26=true := by decide +kernel
private theorem w0263_0013_piece27 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 27=true := by decide +kernel
private theorem w0263_0013 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 13=true :=
  (join_windows (step := 48) (j := 13) w0263_0013_piece26 w0263_0013_piece27)

private theorem w0263_0014_piece28 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 28=true := by decide +kernel
private theorem w0263_0014_piece29 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 29=true := by decide +kernel
private theorem w0263_0014 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 14=true :=
  (join_windows (step := 48) (j := 14) w0263_0014_piece28 w0263_0014_piece29)

private theorem w0263_0015_piece30 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 30=true := by decide +kernel
private theorem w0263_0015_piece31 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 31=true := by decide +kernel
private theorem w0263_0015 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 15=true :=
  (join_windows (step := 48) (j := 15) w0263_0015_piece30 w0263_0015_piece31)

private theorem w0263_0016_piece32 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 32=true := by decide +kernel
private theorem w0263_0016_piece33 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 33=true := by decide +kernel
private theorem w0263_0016 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 16=true :=
  (join_windows (step := 48) (j := 16) w0263_0016_piece32 w0263_0016_piece33)

private theorem w0263_0017_piece34 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 34=true := by decide +kernel
private theorem w0263_0017_piece35 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 35=true := by decide +kernel
private theorem w0263_0017 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 17=true :=
  (join_windows (step := 48) (j := 17) w0263_0017_piece34 w0263_0017_piece35)

private theorem w0263_0018_piece36 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 36=true := by decide +kernel
private theorem w0263_0018_piece37 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 37=true := by decide +kernel
private theorem w0263_0018 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 18=true :=
  (join_windows (step := 48) (j := 18) w0263_0018_piece36 w0263_0018_piece37)

private theorem w0263_0019_piece38 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 38=true := by decide +kernel
private theorem w0263_0019_piece39 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 39=true := by decide +kernel
private theorem w0263_0019 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 19=true :=
  (join_windows (step := 48) (j := 19) w0263_0019_piece38 w0263_0019_piece39)

private theorem w0263_0020_piece40 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 40=true := by decide +kernel
private theorem w0263_0020_piece41 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 41=true := by decide +kernel
private theorem w0263_0020 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 20=true :=
  (join_windows (step := 48) (j := 20) w0263_0020_piece40 w0263_0020_piece41)

private theorem w0263_0021_piece42 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 42=true := by decide +kernel
private theorem w0263_0021_piece43 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 43=true := by decide +kernel
private theorem w0263_0021 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 21=true :=
  (join_windows (step := 48) (j := 21) w0263_0021_piece42 w0263_0021_piece43)

private theorem w0263_0022_piece44 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 44=true := by decide +kernel
private theorem w0263_0022_piece45 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 45=true := by decide +kernel
private theorem w0263_0022 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 22=true :=
  (join_windows (step := 48) (j := 22) w0263_0022_piece44 w0263_0022_piece45)

private theorem w0263_0023_piece46 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 46=true := by decide +kernel
private theorem w0263_0023_piece47 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 48 47=true := by decide +kernel
private theorem w0263_0023 : Machine.window 9 0 Numbers.base0263 PriceData.ledger0263 96 23=true :=
  (join_windows (step := 48) (j := 23) w0263_0023_piece46 w0263_0023_piece47)

theorem batch0263_0000 : Machine.batch 9 0 Numbers.base0263 PriceData.ledger0263 96 0 24=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0263_0000) w0263_0001) w0263_0002) w0263_0003) w0263_0004) w0263_0005) w0263_0006) w0263_0007) w0263_0008) w0263_0009) w0263_0010) w0263_0011) w0263_0012) w0263_0013) w0263_0014) w0263_0015) w0263_0016) w0263_0017) w0263_0018) w0263_0019) w0263_0020) w0263_0021) w0263_0022) w0263_0023)

end Levine.BookPair.IntegerChecks
