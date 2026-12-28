import Levine.BookPairNumbers.Part061
import Levine.BookPairPriceData.Part061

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

private theorem w6061_0000_piece0 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 0=true := by decide +kernel
private theorem w6061_0000_piece1 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 1=true := by decide +kernel
private theorem w6061_0000 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 0=true :=
  (join_windows (step := 48) (j := 0) w6061_0000_piece0 w6061_0000_piece1)

private theorem w6061_0001_piece2 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 2=true := by decide +kernel
private theorem w6061_0001_piece3 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 3=true := by decide +kernel
private theorem w6061_0001 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 1=true :=
  (join_windows (step := 48) (j := 1) w6061_0001_piece2 w6061_0001_piece3)

private theorem w6061_0002_piece4 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 4=true := by decide +kernel
private theorem w6061_0002_piece5 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 5=true := by decide +kernel
private theorem w6061_0002 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 2=true :=
  (join_windows (step := 48) (j := 2) w6061_0002_piece4 w6061_0002_piece5)

private theorem w6061_0003_piece6 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 6=true := by decide +kernel
private theorem w6061_0003_piece7 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 7=true := by decide +kernel
private theorem w6061_0003 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 3=true :=
  (join_windows (step := 48) (j := 3) w6061_0003_piece6 w6061_0003_piece7)

private theorem w6061_0004_piece8 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 8=true := by decide +kernel
private theorem w6061_0004_piece9 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 9=true := by decide +kernel
private theorem w6061_0004 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 4=true :=
  (join_windows (step := 48) (j := 4) w6061_0004_piece8 w6061_0004_piece9)

private theorem w6061_0005_piece10 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 10=true := by decide +kernel
private theorem w6061_0005_piece11 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 11=true := by decide +kernel
private theorem w6061_0005 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 5=true :=
  (join_windows (step := 48) (j := 5) w6061_0005_piece10 w6061_0005_piece11)

private theorem w6061_0006_piece12 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 12=true := by decide +kernel
private theorem w6061_0006_piece13 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 13=true := by decide +kernel
private theorem w6061_0006 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 6=true :=
  (join_windows (step := 48) (j := 6) w6061_0006_piece12 w6061_0006_piece13)

private theorem w6061_0007_piece14 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 14=true := by decide +kernel
private theorem w6061_0007_piece15 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 15=true := by decide +kernel
private theorem w6061_0007 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 7=true :=
  (join_windows (step := 48) (j := 7) w6061_0007_piece14 w6061_0007_piece15)

private theorem w6061_0008_piece16 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 16=true := by decide +kernel
private theorem w6061_0008_piece17 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 17=true := by decide +kernel
private theorem w6061_0008 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 8=true :=
  (join_windows (step := 48) (j := 8) w6061_0008_piece16 w6061_0008_piece17)

private theorem w6061_0009_piece18 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 18=true := by decide +kernel
private theorem w6061_0009_piece19 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 19=true := by decide +kernel
private theorem w6061_0009 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 9=true :=
  (join_windows (step := 48) (j := 9) w6061_0009_piece18 w6061_0009_piece19)

private theorem w6061_0010_piece20 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 20=true := by decide +kernel
private theorem w6061_0010_piece21 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 21=true := by decide +kernel
private theorem w6061_0010 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 10=true :=
  (join_windows (step := 48) (j := 10) w6061_0010_piece20 w6061_0010_piece21)

private theorem w6061_0011_piece22 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 22=true := by decide +kernel
private theorem w6061_0011_piece23 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 23=true := by decide +kernel
private theorem w6061_0011 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 11=true :=
  (join_windows (step := 48) (j := 11) w6061_0011_piece22 w6061_0011_piece23)

private theorem w6061_0012_piece24 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 24=true := by decide +kernel
private theorem w6061_0012_piece25 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 25=true := by decide +kernel
private theorem w6061_0012 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 12=true :=
  (join_windows (step := 48) (j := 12) w6061_0012_piece24 w6061_0012_piece25)

private theorem w6061_0013_piece26 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 26=true := by decide +kernel
private theorem w6061_0013_piece27 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 27=true := by decide +kernel
private theorem w6061_0013 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 13=true :=
  (join_windows (step := 48) (j := 13) w6061_0013_piece26 w6061_0013_piece27)

private theorem w6061_0014_piece28 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 28=true := by decide +kernel
private theorem w6061_0014_piece29 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 29=true := by decide +kernel
private theorem w6061_0014 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 14=true :=
  (join_windows (step := 48) (j := 14) w6061_0014_piece28 w6061_0014_piece29)

private theorem w6061_0015_piece30 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 30=true := by decide +kernel
private theorem w6061_0015_piece31 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 31=true := by decide +kernel
private theorem w6061_0015 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 15=true :=
  (join_windows (step := 48) (j := 15) w6061_0015_piece30 w6061_0015_piece31)

private theorem w6061_0016_piece32 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 32=true := by decide +kernel
private theorem w6061_0016_piece33 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 33=true := by decide +kernel
private theorem w6061_0016 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 16=true :=
  (join_windows (step := 48) (j := 16) w6061_0016_piece32 w6061_0016_piece33)

private theorem w6061_0017_piece34 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 34=true := by decide +kernel
private theorem w6061_0017_piece35 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 35=true := by decide +kernel
private theorem w6061_0017 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 17=true :=
  (join_windows (step := 48) (j := 17) w6061_0017_piece34 w6061_0017_piece35)

private theorem w6061_0018_piece36 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 36=true := by decide +kernel
private theorem w6061_0018_piece37 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 37=true := by decide +kernel
private theorem w6061_0018 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 18=true :=
  (join_windows (step := 48) (j := 18) w6061_0018_piece36 w6061_0018_piece37)

private theorem w6061_0019_piece38 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 38=true := by decide +kernel
private theorem w6061_0019_piece39 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 39=true := by decide +kernel
private theorem w6061_0019 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 19=true :=
  (join_windows (step := 48) (j := 19) w6061_0019_piece38 w6061_0019_piece39)

private theorem w6061_0020_piece40 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 40=true := by decide +kernel
private theorem w6061_0020_piece41 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 41=true := by decide +kernel
private theorem w6061_0020 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 20=true :=
  (join_windows (step := 48) (j := 20) w6061_0020_piece40 w6061_0020_piece41)

private theorem w6061_0021_piece42 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 42=true := by decide +kernel
private theorem w6061_0021_piece43 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 43=true := by decide +kernel
private theorem w6061_0021 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 21=true :=
  (join_windows (step := 48) (j := 21) w6061_0021_piece42 w6061_0021_piece43)

private theorem w6061_0022_piece44 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 44=true := by decide +kernel
private theorem w6061_0022_piece45 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 48 45=true := by decide +kernel
private theorem w6061_0022 : Machine.window 9 0 Numbers.base6061 PriceData.ledger6061 96 22=true :=
  (join_windows (step := 48) (j := 22) w6061_0022_piece44 w6061_0022_piece45)

theorem batch6061_0000 : Machine.batch 9 0 Numbers.base6061 PriceData.ledger6061 96 0 23=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6061_0000) w6061_0001) w6061_0002) w6061_0003) w6061_0004) w6061_0005) w6061_0006) w6061_0007) w6061_0008) w6061_0009) w6061_0010) w6061_0011) w6061_0012) w6061_0013) w6061_0014) w6061_0015) w6061_0016) w6061_0017) w6061_0018) w6061_0019) w6061_0020) w6061_0021) w6061_0022)

end Levine.BookPair.IntegerChecks
