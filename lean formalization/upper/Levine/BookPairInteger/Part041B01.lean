import Levine.BookPairNumbers.Part041
import Levine.BookPairPriceData.Part041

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

private theorem w0976_0000_piece0 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 0=true := by decide +kernel
private theorem w0976_0000_piece1 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 1=true := by decide +kernel
private theorem w0976_0000 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 0=true :=
  (join_windows (step := 48) (j := 0) w0976_0000_piece0 w0976_0000_piece1)

private theorem w0976_0001_piece2 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 2=true := by decide +kernel
private theorem w0976_0001_piece3 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 3=true := by decide +kernel
private theorem w0976_0001 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 1=true :=
  (join_windows (step := 48) (j := 1) w0976_0001_piece2 w0976_0001_piece3)

private theorem w0976_0002_piece4 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 4=true := by decide +kernel
private theorem w0976_0002_piece5 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 5=true := by decide +kernel
private theorem w0976_0002 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 2=true :=
  (join_windows (step := 48) (j := 2) w0976_0002_piece4 w0976_0002_piece5)

private theorem w0976_0003_piece6 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 6=true := by decide +kernel
private theorem w0976_0003_piece7 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 7=true := by decide +kernel
private theorem w0976_0003 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 3=true :=
  (join_windows (step := 48) (j := 3) w0976_0003_piece6 w0976_0003_piece7)

private theorem w0976_0004_piece8 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 8=true := by decide +kernel
private theorem w0976_0004_piece9 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 9=true := by decide +kernel
private theorem w0976_0004 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 4=true :=
  (join_windows (step := 48) (j := 4) w0976_0004_piece8 w0976_0004_piece9)

private theorem w0976_0005_piece10 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 10=true := by decide +kernel
private theorem w0976_0005_piece11 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 11=true := by decide +kernel
private theorem w0976_0005 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 5=true :=
  (join_windows (step := 48) (j := 5) w0976_0005_piece10 w0976_0005_piece11)

private theorem w0976_0006_piece12 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 12=true := by decide +kernel
private theorem w0976_0006_piece13 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 13=true := by decide +kernel
private theorem w0976_0006 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 6=true :=
  (join_windows (step := 48) (j := 6) w0976_0006_piece12 w0976_0006_piece13)

private theorem w0976_0007_piece14 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 14=true := by decide +kernel
private theorem w0976_0007_piece15 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 15=true := by decide +kernel
private theorem w0976_0007 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 7=true :=
  (join_windows (step := 48) (j := 7) w0976_0007_piece14 w0976_0007_piece15)

private theorem w0976_0008_piece16 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 16=true := by decide +kernel
private theorem w0976_0008_piece17 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 17=true := by decide +kernel
private theorem w0976_0008 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 8=true :=
  (join_windows (step := 48) (j := 8) w0976_0008_piece16 w0976_0008_piece17)

private theorem w0976_0009_piece18 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 18=true := by decide +kernel
private theorem w0976_0009_piece19 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 19=true := by decide +kernel
private theorem w0976_0009 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 9=true :=
  (join_windows (step := 48) (j := 9) w0976_0009_piece18 w0976_0009_piece19)

private theorem w0976_0010_piece20 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 20=true := by decide +kernel
private theorem w0976_0010_piece21 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 21=true := by decide +kernel
private theorem w0976_0010 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 10=true :=
  (join_windows (step := 48) (j := 10) w0976_0010_piece20 w0976_0010_piece21)

private theorem w0976_0011_piece22 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 22=true := by decide +kernel
private theorem w0976_0011_piece23 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 23=true := by decide +kernel
private theorem w0976_0011 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 11=true :=
  (join_windows (step := 48) (j := 11) w0976_0011_piece22 w0976_0011_piece23)

private theorem w0976_0012_piece24 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 24=true := by decide +kernel
private theorem w0976_0012_piece25 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 25=true := by decide +kernel
private theorem w0976_0012 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 12=true :=
  (join_windows (step := 48) (j := 12) w0976_0012_piece24 w0976_0012_piece25)

private theorem w0976_0013_piece26 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 26=true := by decide +kernel
private theorem w0976_0013_piece27 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 27=true := by decide +kernel
private theorem w0976_0013 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 13=true :=
  (join_windows (step := 48) (j := 13) w0976_0013_piece26 w0976_0013_piece27)

private theorem w0976_0014_piece28 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 28=true := by decide +kernel
private theorem w0976_0014_piece29 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 29=true := by decide +kernel
private theorem w0976_0014 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 14=true :=
  (join_windows (step := 48) (j := 14) w0976_0014_piece28 w0976_0014_piece29)

private theorem w0976_0015_piece30 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 30=true := by decide +kernel
private theorem w0976_0015_piece31 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 48 31=true := by decide +kernel
private theorem w0976_0015 : Machine.window 9 0 Numbers.base0976 PriceData.ledger0976 96 15=true :=
  (join_windows (step := 48) (j := 15) w0976_0015_piece30 w0976_0015_piece31)

theorem batch0976_0000 : Machine.batch 9 0 Numbers.base0976 PriceData.ledger0976 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0976_0000) w0976_0001) w0976_0002) w0976_0003) w0976_0004) w0976_0005) w0976_0006) w0976_0007) w0976_0008) w0976_0009) w0976_0010) w0976_0011) w0976_0012) w0976_0013) w0976_0014) w0976_0015)

private theorem w0973_0000_piece0 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 0=true := by decide +kernel
private theorem w0973_0000_piece1 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 1=true := by decide +kernel
private theorem w0973_0000 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 0=true :=
  (join_windows (step := 48) (j := 0) w0973_0000_piece0 w0973_0000_piece1)

private theorem w0973_0001_piece2 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 2=true := by decide +kernel
private theorem w0973_0001_piece3 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 3=true := by decide +kernel
private theorem w0973_0001 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 1=true :=
  (join_windows (step := 48) (j := 1) w0973_0001_piece2 w0973_0001_piece3)

private theorem w0973_0002_piece4 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 4=true := by decide +kernel
private theorem w0973_0002_piece5 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 5=true := by decide +kernel
private theorem w0973_0002 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 2=true :=
  (join_windows (step := 48) (j := 2) w0973_0002_piece4 w0973_0002_piece5)

private theorem w0973_0003_piece6 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 6=true := by decide +kernel
private theorem w0973_0003_piece7 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 7=true := by decide +kernel
private theorem w0973_0003 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 3=true :=
  (join_windows (step := 48) (j := 3) w0973_0003_piece6 w0973_0003_piece7)

private theorem w0973_0004_piece8 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 8=true := by decide +kernel
private theorem w0973_0004_piece9 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 9=true := by decide +kernel
private theorem w0973_0004 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 4=true :=
  (join_windows (step := 48) (j := 4) w0973_0004_piece8 w0973_0004_piece9)

private theorem w0973_0005_piece10 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 10=true := by decide +kernel
private theorem w0973_0005_piece11 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 11=true := by decide +kernel
private theorem w0973_0005 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 5=true :=
  (join_windows (step := 48) (j := 5) w0973_0005_piece10 w0973_0005_piece11)

private theorem w0973_0006_piece12 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 12=true := by decide +kernel
private theorem w0973_0006_piece13 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 13=true := by decide +kernel
private theorem w0973_0006 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 6=true :=
  (join_windows (step := 48) (j := 6) w0973_0006_piece12 w0973_0006_piece13)

private theorem w0973_0007_piece14 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 14=true := by decide +kernel
private theorem w0973_0007_piece15 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 15=true := by decide +kernel
private theorem w0973_0007 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 7=true :=
  (join_windows (step := 48) (j := 7) w0973_0007_piece14 w0973_0007_piece15)

private theorem w0973_0008_piece16 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 16=true := by decide +kernel
private theorem w0973_0008_piece17 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 17=true := by decide +kernel
private theorem w0973_0008 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 8=true :=
  (join_windows (step := 48) (j := 8) w0973_0008_piece16 w0973_0008_piece17)

private theorem w0973_0009_piece18 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 18=true := by decide +kernel
private theorem w0973_0009_piece19 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 19=true := by decide +kernel
private theorem w0973_0009 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 9=true :=
  (join_windows (step := 48) (j := 9) w0973_0009_piece18 w0973_0009_piece19)

private theorem w0973_0010_piece20 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 20=true := by decide +kernel
private theorem w0973_0010_piece21 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 21=true := by decide +kernel
private theorem w0973_0010 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 10=true :=
  (join_windows (step := 48) (j := 10) w0973_0010_piece20 w0973_0010_piece21)

private theorem w0973_0011_piece22 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 22=true := by decide +kernel
private theorem w0973_0011_piece23 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 23=true := by decide +kernel
private theorem w0973_0011 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 11=true :=
  (join_windows (step := 48) (j := 11) w0973_0011_piece22 w0973_0011_piece23)

private theorem w0973_0012_piece24 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 24=true := by decide +kernel
private theorem w0973_0012_piece25 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 25=true := by decide +kernel
private theorem w0973_0012 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 12=true :=
  (join_windows (step := 48) (j := 12) w0973_0012_piece24 w0973_0012_piece25)

private theorem w0973_0013_piece26 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 26=true := by decide +kernel
private theorem w0973_0013_piece27 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 27=true := by decide +kernel
private theorem w0973_0013 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 13=true :=
  (join_windows (step := 48) (j := 13) w0973_0013_piece26 w0973_0013_piece27)

private theorem w0973_0014_piece28 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 28=true := by decide +kernel
private theorem w0973_0014_piece29 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 29=true := by decide +kernel
private theorem w0973_0014 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 14=true :=
  (join_windows (step := 48) (j := 14) w0973_0014_piece28 w0973_0014_piece29)

private theorem w0973_0015_piece30 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 30=true := by decide +kernel
private theorem w0973_0015_piece31 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 48 31=true := by decide +kernel
private theorem w0973_0015 : Machine.window 9 0 Numbers.base0973 PriceData.ledger0973 96 15=true :=
  (join_windows (step := 48) (j := 15) w0973_0015_piece30 w0973_0015_piece31)

theorem batch0973_0000 : Machine.batch 9 0 Numbers.base0973 PriceData.ledger0973 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0973_0000) w0973_0001) w0973_0002) w0973_0003) w0973_0004) w0973_0005) w0973_0006) w0973_0007) w0973_0008) w0973_0009) w0973_0010) w0973_0011) w0973_0012) w0973_0013) w0973_0014) w0973_0015)

private theorem w0982_0000_piece0 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 0=true := by decide +kernel
private theorem w0982_0000_piece1 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 1=true := by decide +kernel
private theorem w0982_0000 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 0=true :=
  (join_windows (step := 48) (j := 0) w0982_0000_piece0 w0982_0000_piece1)

private theorem w0982_0001_piece2 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 2=true := by decide +kernel
private theorem w0982_0001_piece3 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 3=true := by decide +kernel
private theorem w0982_0001 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 1=true :=
  (join_windows (step := 48) (j := 1) w0982_0001_piece2 w0982_0001_piece3)

private theorem w0982_0002_piece4 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 4=true := by decide +kernel
private theorem w0982_0002_piece5 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 5=true := by decide +kernel
private theorem w0982_0002 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 2=true :=
  (join_windows (step := 48) (j := 2) w0982_0002_piece4 w0982_0002_piece5)

private theorem w0982_0003_piece6 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 6=true := by decide +kernel
private theorem w0982_0003_piece7 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 7=true := by decide +kernel
private theorem w0982_0003 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 3=true :=
  (join_windows (step := 48) (j := 3) w0982_0003_piece6 w0982_0003_piece7)

private theorem w0982_0004_piece8 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 8=true := by decide +kernel
private theorem w0982_0004_piece9 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 9=true := by decide +kernel
private theorem w0982_0004 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 4=true :=
  (join_windows (step := 48) (j := 4) w0982_0004_piece8 w0982_0004_piece9)

private theorem w0982_0005_piece10 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 10=true := by decide +kernel
private theorem w0982_0005_piece11 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 11=true := by decide +kernel
private theorem w0982_0005 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 5=true :=
  (join_windows (step := 48) (j := 5) w0982_0005_piece10 w0982_0005_piece11)

private theorem w0982_0006_piece12 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 12=true := by decide +kernel
private theorem w0982_0006_piece13 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 13=true := by decide +kernel
private theorem w0982_0006 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 6=true :=
  (join_windows (step := 48) (j := 6) w0982_0006_piece12 w0982_0006_piece13)

private theorem w0982_0007_piece14 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 14=true := by decide +kernel
private theorem w0982_0007_piece15 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 15=true := by decide +kernel
private theorem w0982_0007 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 7=true :=
  (join_windows (step := 48) (j := 7) w0982_0007_piece14 w0982_0007_piece15)

private theorem w0982_0008_piece16 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 16=true := by decide +kernel
private theorem w0982_0008_piece17 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 17=true := by decide +kernel
private theorem w0982_0008 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 8=true :=
  (join_windows (step := 48) (j := 8) w0982_0008_piece16 w0982_0008_piece17)

private theorem w0982_0009_piece18 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 18=true := by decide +kernel
private theorem w0982_0009_piece19 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 19=true := by decide +kernel
private theorem w0982_0009 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 9=true :=
  (join_windows (step := 48) (j := 9) w0982_0009_piece18 w0982_0009_piece19)

private theorem w0982_0010_piece20 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 20=true := by decide +kernel
private theorem w0982_0010_piece21 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 21=true := by decide +kernel
private theorem w0982_0010 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 10=true :=
  (join_windows (step := 48) (j := 10) w0982_0010_piece20 w0982_0010_piece21)

private theorem w0982_0011_piece22 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 22=true := by decide +kernel
private theorem w0982_0011_piece23 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 23=true := by decide +kernel
private theorem w0982_0011 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 11=true :=
  (join_windows (step := 48) (j := 11) w0982_0011_piece22 w0982_0011_piece23)

private theorem w0982_0012_piece24 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 24=true := by decide +kernel
private theorem w0982_0012_piece25 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 25=true := by decide +kernel
private theorem w0982_0012 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 12=true :=
  (join_windows (step := 48) (j := 12) w0982_0012_piece24 w0982_0012_piece25)

private theorem w0982_0013_piece26 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 26=true := by decide +kernel
private theorem w0982_0013_piece27 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 27=true := by decide +kernel
private theorem w0982_0013 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 13=true :=
  (join_windows (step := 48) (j := 13) w0982_0013_piece26 w0982_0013_piece27)

private theorem w0982_0014_piece28 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 28=true := by decide +kernel
private theorem w0982_0014_piece29 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 29=true := by decide +kernel
private theorem w0982_0014 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 14=true :=
  (join_windows (step := 48) (j := 14) w0982_0014_piece28 w0982_0014_piece29)

private theorem w0982_0015_piece30 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 30=true := by decide +kernel
private theorem w0982_0015_piece31 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 31=true := by decide +kernel
private theorem w0982_0015 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 15=true :=
  (join_windows (step := 48) (j := 15) w0982_0015_piece30 w0982_0015_piece31)

private theorem w0982_0016_piece32 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 32=true := by decide +kernel
private theorem w0982_0016_piece33 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 33=true := by decide +kernel
private theorem w0982_0016 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 16=true :=
  (join_windows (step := 48) (j := 16) w0982_0016_piece32 w0982_0016_piece33)

private theorem w0982_0017_piece34 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 34=true := by decide +kernel
private theorem w0982_0017_piece35 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 35=true := by decide +kernel
private theorem w0982_0017 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 17=true :=
  (join_windows (step := 48) (j := 17) w0982_0017_piece34 w0982_0017_piece35)

private theorem w0982_0018_piece36 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 36=true := by decide +kernel
private theorem w0982_0018_piece37 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 37=true := by decide +kernel
private theorem w0982_0018 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 18=true :=
  (join_windows (step := 48) (j := 18) w0982_0018_piece36 w0982_0018_piece37)

private theorem w0982_0019_piece38 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 38=true := by decide +kernel
private theorem w0982_0019_piece39 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 39=true := by decide +kernel
private theorem w0982_0019 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 19=true :=
  (join_windows (step := 48) (j := 19) w0982_0019_piece38 w0982_0019_piece39)

private theorem w0982_0020_piece40 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 40=true := by decide +kernel
private theorem w0982_0020_piece41 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 41=true := by decide +kernel
private theorem w0982_0020 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 20=true :=
  (join_windows (step := 48) (j := 20) w0982_0020_piece40 w0982_0020_piece41)

private theorem w0982_0021_piece42 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 42=true := by decide +kernel
private theorem w0982_0021_piece43 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 43=true := by decide +kernel
private theorem w0982_0021 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 21=true :=
  (join_windows (step := 48) (j := 21) w0982_0021_piece42 w0982_0021_piece43)

private theorem w0982_0022_piece44 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 44=true := by decide +kernel
private theorem w0982_0022_piece45 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 45=true := by decide +kernel
private theorem w0982_0022 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 22=true :=
  (join_windows (step := 48) (j := 22) w0982_0022_piece44 w0982_0022_piece45)

private theorem w0982_0023_piece46 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 46=true := by decide +kernel
private theorem w0982_0023_piece47 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 47=true := by decide +kernel
private theorem w0982_0023 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 23=true :=
  (join_windows (step := 48) (j := 23) w0982_0023_piece46 w0982_0023_piece47)

private theorem w0982_0024_piece48 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 48=true := by decide +kernel
private theorem w0982_0024_piece49 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 49=true := by decide +kernel
private theorem w0982_0024 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 24=true :=
  (join_windows (step := 48) (j := 24) w0982_0024_piece48 w0982_0024_piece49)

private theorem w0982_0025_piece50 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 50=true := by decide +kernel
private theorem w0982_0025_piece51 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 51=true := by decide +kernel
private theorem w0982_0025 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 25=true :=
  (join_windows (step := 48) (j := 25) w0982_0025_piece50 w0982_0025_piece51)

private theorem w0982_0026_piece52 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 52=true := by decide +kernel
private theorem w0982_0026_piece53 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 53=true := by decide +kernel
private theorem w0982_0026 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 26=true :=
  (join_windows (step := 48) (j := 26) w0982_0026_piece52 w0982_0026_piece53)

private theorem w0982_0027_piece54 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 54=true := by decide +kernel
private theorem w0982_0027_piece55 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 48 55=true := by decide +kernel
private theorem w0982_0027 : Machine.window 9 0 Numbers.base0982 PriceData.ledger0982 96 27=true :=
  (join_windows (step := 48) (j := 27) w0982_0027_piece54 w0982_0027_piece55)

theorem batch0982_0000 : Machine.batch 9 0 Numbers.base0982 PriceData.ledger0982 96 0 28=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0982_0000) w0982_0001) w0982_0002) w0982_0003) w0982_0004) w0982_0005) w0982_0006) w0982_0007) w0982_0008) w0982_0009) w0982_0010) w0982_0011) w0982_0012) w0982_0013) w0982_0014) w0982_0015) w0982_0016) w0982_0017) w0982_0018) w0982_0019) w0982_0020) w0982_0021) w0982_0022) w0982_0023) w0982_0024) w0982_0025) w0982_0026) w0982_0027)

end Levine.BookPair.IntegerChecks
