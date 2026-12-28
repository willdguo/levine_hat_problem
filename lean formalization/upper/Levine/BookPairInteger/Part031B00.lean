import Levine.BookPairNumbers.Part031
import Levine.BookPairPriceData.Part031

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

private theorem w0235_0000_piece0 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 0=true := by decide +kernel
private theorem w0235_0000_piece1 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 1=true := by decide +kernel
private theorem w0235_0000 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 0=true :=
  (join_windows (step := 48) (j := 0) w0235_0000_piece0 w0235_0000_piece1)

private theorem w0235_0001_piece2 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 2=true := by decide +kernel
private theorem w0235_0001_piece3 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 3=true := by decide +kernel
private theorem w0235_0001 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 1=true :=
  (join_windows (step := 48) (j := 1) w0235_0001_piece2 w0235_0001_piece3)

private theorem w0235_0002_piece4 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 4=true := by decide +kernel
private theorem w0235_0002_piece5 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 5=true := by decide +kernel
private theorem w0235_0002 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 2=true :=
  (join_windows (step := 48) (j := 2) w0235_0002_piece4 w0235_0002_piece5)

private theorem w0235_0003_piece6 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 6=true := by decide +kernel
private theorem w0235_0003_piece7 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 7=true := by decide +kernel
private theorem w0235_0003 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 3=true :=
  (join_windows (step := 48) (j := 3) w0235_0003_piece6 w0235_0003_piece7)

private theorem w0235_0004_piece8 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 8=true := by decide +kernel
private theorem w0235_0004_piece9 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 9=true := by decide +kernel
private theorem w0235_0004 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 4=true :=
  (join_windows (step := 48) (j := 4) w0235_0004_piece8 w0235_0004_piece9)

private theorem w0235_0005_piece10 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 10=true := by decide +kernel
private theorem w0235_0005_piece11 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 11=true := by decide +kernel
private theorem w0235_0005 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 5=true :=
  (join_windows (step := 48) (j := 5) w0235_0005_piece10 w0235_0005_piece11)

private theorem w0235_0006_piece12 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 12=true := by decide +kernel
private theorem w0235_0006_piece13 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 13=true := by decide +kernel
private theorem w0235_0006 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 6=true :=
  (join_windows (step := 48) (j := 6) w0235_0006_piece12 w0235_0006_piece13)

private theorem w0235_0007_piece14 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 14=true := by decide +kernel
private theorem w0235_0007_piece15 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 15=true := by decide +kernel
private theorem w0235_0007 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 7=true :=
  (join_windows (step := 48) (j := 7) w0235_0007_piece14 w0235_0007_piece15)

private theorem w0235_0008_piece16 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 16=true := by decide +kernel
private theorem w0235_0008_piece17 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 17=true := by decide +kernel
private theorem w0235_0008 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 8=true :=
  (join_windows (step := 48) (j := 8) w0235_0008_piece16 w0235_0008_piece17)

private theorem w0235_0009_piece18 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 18=true := by decide +kernel
private theorem w0235_0009_piece19 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 19=true := by decide +kernel
private theorem w0235_0009 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 9=true :=
  (join_windows (step := 48) (j := 9) w0235_0009_piece18 w0235_0009_piece19)

private theorem w0235_0010_piece20 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 20=true := by decide +kernel
private theorem w0235_0010_piece21 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 21=true := by decide +kernel
private theorem w0235_0010 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 10=true :=
  (join_windows (step := 48) (j := 10) w0235_0010_piece20 w0235_0010_piece21)

private theorem w0235_0011_piece22 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 22=true := by decide +kernel
private theorem w0235_0011_piece23 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 23=true := by decide +kernel
private theorem w0235_0011 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 11=true :=
  (join_windows (step := 48) (j := 11) w0235_0011_piece22 w0235_0011_piece23)

private theorem w0235_0012_piece24 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 24=true := by decide +kernel
private theorem w0235_0012_piece25 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 25=true := by decide +kernel
private theorem w0235_0012 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 12=true :=
  (join_windows (step := 48) (j := 12) w0235_0012_piece24 w0235_0012_piece25)

private theorem w0235_0013_piece26 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 26=true := by decide +kernel
private theorem w0235_0013_piece27 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 27=true := by decide +kernel
private theorem w0235_0013 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 13=true :=
  (join_windows (step := 48) (j := 13) w0235_0013_piece26 w0235_0013_piece27)

private theorem w0235_0014_piece28 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 28=true := by decide +kernel
private theorem w0235_0014_piece29 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 29=true := by decide +kernel
private theorem w0235_0014 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 14=true :=
  (join_windows (step := 48) (j := 14) w0235_0014_piece28 w0235_0014_piece29)

private theorem w0235_0015_piece30 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 30=true := by decide +kernel
private theorem w0235_0015_piece31 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 31=true := by decide +kernel
private theorem w0235_0015 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 15=true :=
  (join_windows (step := 48) (j := 15) w0235_0015_piece30 w0235_0015_piece31)

private theorem w0235_0016_piece32 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 32=true := by decide +kernel
private theorem w0235_0016_piece33 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 33=true := by decide +kernel
private theorem w0235_0016 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 16=true :=
  (join_windows (step := 48) (j := 16) w0235_0016_piece32 w0235_0016_piece33)

private theorem w0235_0017_piece34 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 34=true := by decide +kernel
private theorem w0235_0017_piece35 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 48 35=true := by decide +kernel
private theorem w0235_0017 : Machine.window 9 0 Numbers.base0235 PriceData.ledger0235 96 17=true :=
  (join_windows (step := 48) (j := 17) w0235_0017_piece34 w0235_0017_piece35)

theorem batch0235_0000 : Machine.batch 9 0 Numbers.base0235 PriceData.ledger0235 96 0 18=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0235_0000) w0235_0001) w0235_0002) w0235_0003) w0235_0004) w0235_0005) w0235_0006) w0235_0007) w0235_0008) w0235_0009) w0235_0010) w0235_0011) w0235_0012) w0235_0013) w0235_0014) w0235_0015) w0235_0016) w0235_0017)

private theorem w0228_0000_piece0 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 0=true := by decide +kernel
private theorem w0228_0000_piece1 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 1=true := by decide +kernel
private theorem w0228_0000 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 0=true :=
  (join_windows (step := 48) (j := 0) w0228_0000_piece0 w0228_0000_piece1)

private theorem w0228_0001_piece2 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 2=true := by decide +kernel
private theorem w0228_0001_piece3 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 3=true := by decide +kernel
private theorem w0228_0001 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 1=true :=
  (join_windows (step := 48) (j := 1) w0228_0001_piece2 w0228_0001_piece3)

private theorem w0228_0002_piece4 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 4=true := by decide +kernel
private theorem w0228_0002_piece5 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 5=true := by decide +kernel
private theorem w0228_0002 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 2=true :=
  (join_windows (step := 48) (j := 2) w0228_0002_piece4 w0228_0002_piece5)

private theorem w0228_0003_piece6 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 6=true := by decide +kernel
private theorem w0228_0003_piece7 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 7=true := by decide +kernel
private theorem w0228_0003 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 3=true :=
  (join_windows (step := 48) (j := 3) w0228_0003_piece6 w0228_0003_piece7)

private theorem w0228_0004_piece8 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 8=true := by decide +kernel
private theorem w0228_0004_piece9 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 9=true := by decide +kernel
private theorem w0228_0004 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 4=true :=
  (join_windows (step := 48) (j := 4) w0228_0004_piece8 w0228_0004_piece9)

private theorem w0228_0005_piece10 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 10=true := by decide +kernel
private theorem w0228_0005_piece11 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 11=true := by decide +kernel
private theorem w0228_0005 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 5=true :=
  (join_windows (step := 48) (j := 5) w0228_0005_piece10 w0228_0005_piece11)

private theorem w0228_0006_piece12 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 12=true := by decide +kernel
private theorem w0228_0006_piece13 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 13=true := by decide +kernel
private theorem w0228_0006 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 6=true :=
  (join_windows (step := 48) (j := 6) w0228_0006_piece12 w0228_0006_piece13)

private theorem w0228_0007_piece14 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 14=true := by decide +kernel
private theorem w0228_0007_piece15 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 15=true := by decide +kernel
private theorem w0228_0007 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 7=true :=
  (join_windows (step := 48) (j := 7) w0228_0007_piece14 w0228_0007_piece15)

private theorem w0228_0008_piece16 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 16=true := by decide +kernel
private theorem w0228_0008_piece17 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 17=true := by decide +kernel
private theorem w0228_0008 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 8=true :=
  (join_windows (step := 48) (j := 8) w0228_0008_piece16 w0228_0008_piece17)

private theorem w0228_0009_piece18 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 18=true := by decide +kernel
private theorem w0228_0009_piece19 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 19=true := by decide +kernel
private theorem w0228_0009 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 9=true :=
  (join_windows (step := 48) (j := 9) w0228_0009_piece18 w0228_0009_piece19)

private theorem w0228_0010_piece20 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 20=true := by decide +kernel
private theorem w0228_0010_piece21 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 21=true := by decide +kernel
private theorem w0228_0010 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 10=true :=
  (join_windows (step := 48) (j := 10) w0228_0010_piece20 w0228_0010_piece21)

private theorem w0228_0011_piece22 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 22=true := by decide +kernel
private theorem w0228_0011_piece23 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 23=true := by decide +kernel
private theorem w0228_0011 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 11=true :=
  (join_windows (step := 48) (j := 11) w0228_0011_piece22 w0228_0011_piece23)

private theorem w0228_0012_piece24 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 24=true := by decide +kernel
private theorem w0228_0012_piece25 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 25=true := by decide +kernel
private theorem w0228_0012 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 12=true :=
  (join_windows (step := 48) (j := 12) w0228_0012_piece24 w0228_0012_piece25)

private theorem w0228_0013_piece26 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 26=true := by decide +kernel
private theorem w0228_0013_piece27 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 27=true := by decide +kernel
private theorem w0228_0013 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 13=true :=
  (join_windows (step := 48) (j := 13) w0228_0013_piece26 w0228_0013_piece27)

private theorem w0228_0014_piece28 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 28=true := by decide +kernel
private theorem w0228_0014_piece29 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 29=true := by decide +kernel
private theorem w0228_0014 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 14=true :=
  (join_windows (step := 48) (j := 14) w0228_0014_piece28 w0228_0014_piece29)

private theorem w0228_0015_piece30 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 30=true := by decide +kernel
private theorem w0228_0015_piece31 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 31=true := by decide +kernel
private theorem w0228_0015 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 15=true :=
  (join_windows (step := 48) (j := 15) w0228_0015_piece30 w0228_0015_piece31)

private theorem w0228_0016_piece32 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 32=true := by decide +kernel
private theorem w0228_0016_piece33 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 33=true := by decide +kernel
private theorem w0228_0016 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 16=true :=
  (join_windows (step := 48) (j := 16) w0228_0016_piece32 w0228_0016_piece33)

private theorem w0228_0017_piece34 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 34=true := by decide +kernel
private theorem w0228_0017_piece35 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 35=true := by decide +kernel
private theorem w0228_0017 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 17=true :=
  (join_windows (step := 48) (j := 17) w0228_0017_piece34 w0228_0017_piece35)

private theorem w0228_0018_piece36 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 36=true := by decide +kernel
private theorem w0228_0018_piece37 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 48 37=true := by decide +kernel
private theorem w0228_0018 : Machine.window 9 0 Numbers.base0228 PriceData.ledger0228 96 18=true :=
  (join_windows (step := 48) (j := 18) w0228_0018_piece36 w0228_0018_piece37)

theorem batch0228_0000 : Machine.batch 9 0 Numbers.base0228 PriceData.ledger0228 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0228_0000) w0228_0001) w0228_0002) w0228_0003) w0228_0004) w0228_0005) w0228_0006) w0228_0007) w0228_0008) w0228_0009) w0228_0010) w0228_0011) w0228_0012) w0228_0013) w0228_0014) w0228_0015) w0228_0016) w0228_0017) w0228_0018)

private theorem w0231_0000_piece0 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 0=true := by decide +kernel
private theorem w0231_0000_piece1 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 1=true := by decide +kernel
private theorem w0231_0000 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 0=true :=
  (join_windows (step := 48) (j := 0) w0231_0000_piece0 w0231_0000_piece1)

private theorem w0231_0001_piece2 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 2=true := by decide +kernel
private theorem w0231_0001_piece3 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 3=true := by decide +kernel
private theorem w0231_0001 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 1=true :=
  (join_windows (step := 48) (j := 1) w0231_0001_piece2 w0231_0001_piece3)

private theorem w0231_0002_piece4 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 4=true := by decide +kernel
private theorem w0231_0002_piece5 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 5=true := by decide +kernel
private theorem w0231_0002 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 2=true :=
  (join_windows (step := 48) (j := 2) w0231_0002_piece4 w0231_0002_piece5)

private theorem w0231_0003_piece6 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 6=true := by decide +kernel
private theorem w0231_0003_piece7 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 7=true := by decide +kernel
private theorem w0231_0003 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 3=true :=
  (join_windows (step := 48) (j := 3) w0231_0003_piece6 w0231_0003_piece7)

private theorem w0231_0004_piece8 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 8=true := by decide +kernel
private theorem w0231_0004_piece9 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 9=true := by decide +kernel
private theorem w0231_0004 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 4=true :=
  (join_windows (step := 48) (j := 4) w0231_0004_piece8 w0231_0004_piece9)

private theorem w0231_0005_piece10 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 10=true := by decide +kernel
private theorem w0231_0005_piece11 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 11=true := by decide +kernel
private theorem w0231_0005 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 5=true :=
  (join_windows (step := 48) (j := 5) w0231_0005_piece10 w0231_0005_piece11)

private theorem w0231_0006_piece12 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 12=true := by decide +kernel
private theorem w0231_0006_piece13 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 13=true := by decide +kernel
private theorem w0231_0006 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 6=true :=
  (join_windows (step := 48) (j := 6) w0231_0006_piece12 w0231_0006_piece13)

private theorem w0231_0007_piece14 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 14=true := by decide +kernel
private theorem w0231_0007_piece15 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 15=true := by decide +kernel
private theorem w0231_0007 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 7=true :=
  (join_windows (step := 48) (j := 7) w0231_0007_piece14 w0231_0007_piece15)

private theorem w0231_0008_piece16 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 16=true := by decide +kernel
private theorem w0231_0008_piece17 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 17=true := by decide +kernel
private theorem w0231_0008 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 8=true :=
  (join_windows (step := 48) (j := 8) w0231_0008_piece16 w0231_0008_piece17)

private theorem w0231_0009_piece18 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 18=true := by decide +kernel
private theorem w0231_0009_piece19 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 19=true := by decide +kernel
private theorem w0231_0009 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 9=true :=
  (join_windows (step := 48) (j := 9) w0231_0009_piece18 w0231_0009_piece19)

private theorem w0231_0010_piece20 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 20=true := by decide +kernel
private theorem w0231_0010_piece21 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 21=true := by decide +kernel
private theorem w0231_0010 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 10=true :=
  (join_windows (step := 48) (j := 10) w0231_0010_piece20 w0231_0010_piece21)

private theorem w0231_0011_piece22 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 22=true := by decide +kernel
private theorem w0231_0011_piece23 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 23=true := by decide +kernel
private theorem w0231_0011 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 11=true :=
  (join_windows (step := 48) (j := 11) w0231_0011_piece22 w0231_0011_piece23)

private theorem w0231_0012_piece24 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 24=true := by decide +kernel
private theorem w0231_0012_piece25 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 25=true := by decide +kernel
private theorem w0231_0012 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 12=true :=
  (join_windows (step := 48) (j := 12) w0231_0012_piece24 w0231_0012_piece25)

private theorem w0231_0013_piece26 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 26=true := by decide +kernel
private theorem w0231_0013_piece27 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 27=true := by decide +kernel
private theorem w0231_0013 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 13=true :=
  (join_windows (step := 48) (j := 13) w0231_0013_piece26 w0231_0013_piece27)

private theorem w0231_0014_piece28 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 28=true := by decide +kernel
private theorem w0231_0014_piece29 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 29=true := by decide +kernel
private theorem w0231_0014 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 14=true :=
  (join_windows (step := 48) (j := 14) w0231_0014_piece28 w0231_0014_piece29)

private theorem w0231_0015_piece30 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 30=true := by decide +kernel
private theorem w0231_0015_piece31 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 31=true := by decide +kernel
private theorem w0231_0015 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 15=true :=
  (join_windows (step := 48) (j := 15) w0231_0015_piece30 w0231_0015_piece31)

private theorem w0231_0016_piece32 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 32=true := by decide +kernel
private theorem w0231_0016_piece33 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 33=true := by decide +kernel
private theorem w0231_0016 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 16=true :=
  (join_windows (step := 48) (j := 16) w0231_0016_piece32 w0231_0016_piece33)

private theorem w0231_0017_piece34 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 34=true := by decide +kernel
private theorem w0231_0017_piece35 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 35=true := by decide +kernel
private theorem w0231_0017 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 17=true :=
  (join_windows (step := 48) (j := 17) w0231_0017_piece34 w0231_0017_piece35)

private theorem w0231_0018_piece36 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 36=true := by decide +kernel
private theorem w0231_0018_piece37 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 48 37=true := by decide +kernel
private theorem w0231_0018 : Machine.window 9 0 Numbers.base0231 PriceData.ledger0231 96 18=true :=
  (join_windows (step := 48) (j := 18) w0231_0018_piece36 w0231_0018_piece37)

theorem batch0231_0000 : Machine.batch 9 0 Numbers.base0231 PriceData.ledger0231 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0231_0000) w0231_0001) w0231_0002) w0231_0003) w0231_0004) w0231_0005) w0231_0006) w0231_0007) w0231_0008) w0231_0009) w0231_0010) w0231_0011) w0231_0012) w0231_0013) w0231_0014) w0231_0015) w0231_0016) w0231_0017) w0231_0018)

end Levine.BookPair.IntegerChecks
