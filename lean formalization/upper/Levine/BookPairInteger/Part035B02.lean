import Levine.BookPairNumbers.Part035
import Levine.BookPairPriceData.Part035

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

private theorem w0345_0000_piece0 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 0=true := by decide +kernel
private theorem w0345_0000_piece1 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 1=true := by decide +kernel
private theorem w0345_0000 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 0=true :=
  (join_windows (step := 48) (j := 0) w0345_0000_piece0 w0345_0000_piece1)

private theorem w0345_0001_piece2 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 2=true := by decide +kernel
private theorem w0345_0001_piece3 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 3=true := by decide +kernel
private theorem w0345_0001 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 1=true :=
  (join_windows (step := 48) (j := 1) w0345_0001_piece2 w0345_0001_piece3)

private theorem w0345_0002_piece4 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 4=true := by decide +kernel
private theorem w0345_0002_piece5 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 5=true := by decide +kernel
private theorem w0345_0002 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 2=true :=
  (join_windows (step := 48) (j := 2) w0345_0002_piece4 w0345_0002_piece5)

private theorem w0345_0003_piece6 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 6=true := by decide +kernel
private theorem w0345_0003_piece7 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 7=true := by decide +kernel
private theorem w0345_0003 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 3=true :=
  (join_windows (step := 48) (j := 3) w0345_0003_piece6 w0345_0003_piece7)

private theorem w0345_0004_piece8 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 8=true := by decide +kernel
private theorem w0345_0004_piece9 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 9=true := by decide +kernel
private theorem w0345_0004 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 4=true :=
  (join_windows (step := 48) (j := 4) w0345_0004_piece8 w0345_0004_piece9)

private theorem w0345_0005_piece10 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 10=true := by decide +kernel
private theorem w0345_0005_piece11 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 11=true := by decide +kernel
private theorem w0345_0005 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 5=true :=
  (join_windows (step := 48) (j := 5) w0345_0005_piece10 w0345_0005_piece11)

private theorem w0345_0006_piece12 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 12=true := by decide +kernel
private theorem w0345_0006_piece13 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 13=true := by decide +kernel
private theorem w0345_0006 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 6=true :=
  (join_windows (step := 48) (j := 6) w0345_0006_piece12 w0345_0006_piece13)

private theorem w0345_0007_piece14 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 14=true := by decide +kernel
private theorem w0345_0007_piece15 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 15=true := by decide +kernel
private theorem w0345_0007 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 7=true :=
  (join_windows (step := 48) (j := 7) w0345_0007_piece14 w0345_0007_piece15)

private theorem w0345_0008_piece16 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 16=true := by decide +kernel
private theorem w0345_0008_piece17 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 17=true := by decide +kernel
private theorem w0345_0008 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 8=true :=
  (join_windows (step := 48) (j := 8) w0345_0008_piece16 w0345_0008_piece17)

private theorem w0345_0009_piece18 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 18=true := by decide +kernel
private theorem w0345_0009_piece19 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 19=true := by decide +kernel
private theorem w0345_0009 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 9=true :=
  (join_windows (step := 48) (j := 9) w0345_0009_piece18 w0345_0009_piece19)

private theorem w0345_0010_piece20 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 20=true := by decide +kernel
private theorem w0345_0010_piece21 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 21=true := by decide +kernel
private theorem w0345_0010 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 10=true :=
  (join_windows (step := 48) (j := 10) w0345_0010_piece20 w0345_0010_piece21)

private theorem w0345_0011_piece22 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 22=true := by decide +kernel
private theorem w0345_0011_piece23 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 23=true := by decide +kernel
private theorem w0345_0011 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 11=true :=
  (join_windows (step := 48) (j := 11) w0345_0011_piece22 w0345_0011_piece23)

private theorem w0345_0012_piece24 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 24=true := by decide +kernel
private theorem w0345_0012_piece25 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 25=true := by decide +kernel
private theorem w0345_0012 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 12=true :=
  (join_windows (step := 48) (j := 12) w0345_0012_piece24 w0345_0012_piece25)

private theorem w0345_0013_piece26 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 26=true := by decide +kernel
private theorem w0345_0013_piece27 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 27=true := by decide +kernel
private theorem w0345_0013 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 13=true :=
  (join_windows (step := 48) (j := 13) w0345_0013_piece26 w0345_0013_piece27)

private theorem w0345_0014_piece28 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 28=true := by decide +kernel
private theorem w0345_0014_piece29 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 29=true := by decide +kernel
private theorem w0345_0014 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 14=true :=
  (join_windows (step := 48) (j := 14) w0345_0014_piece28 w0345_0014_piece29)

private theorem w0345_0015_piece30 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 30=true := by decide +kernel
private theorem w0345_0015_piece31 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 31=true := by decide +kernel
private theorem w0345_0015 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 15=true :=
  (join_windows (step := 48) (j := 15) w0345_0015_piece30 w0345_0015_piece31)

private theorem w0345_0016_piece32 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 32=true := by decide +kernel
private theorem w0345_0016_piece33 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 33=true := by decide +kernel
private theorem w0345_0016 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 16=true :=
  (join_windows (step := 48) (j := 16) w0345_0016_piece32 w0345_0016_piece33)

private theorem w0345_0017_piece34 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 34=true := by decide +kernel
private theorem w0345_0017_piece35 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 48 35=true := by decide +kernel
private theorem w0345_0017 : Machine.window 10 0 Numbers.base0345 PriceData.ledger0345 96 17=true :=
  (join_windows (step := 48) (j := 17) w0345_0017_piece34 w0345_0017_piece35)

theorem batch0345_0000 : Machine.batch 10 0 Numbers.base0345 PriceData.ledger0345 96 0 18=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0345_0000) w0345_0001) w0345_0002) w0345_0003) w0345_0004) w0345_0005) w0345_0006) w0345_0007) w0345_0008) w0345_0009) w0345_0010) w0345_0011) w0345_0012) w0345_0013) w0345_0014) w0345_0015) w0345_0016) w0345_0017)

private theorem w0333_0000_piece0 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 0=true := by decide +kernel
private theorem w0333_0000_piece1 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 1=true := by decide +kernel
private theorem w0333_0000 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 0=true :=
  (join_windows (step := 48) (j := 0) w0333_0000_piece0 w0333_0000_piece1)

private theorem w0333_0001_piece2 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 2=true := by decide +kernel
private theorem w0333_0001_piece3 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 3=true := by decide +kernel
private theorem w0333_0001 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 1=true :=
  (join_windows (step := 48) (j := 1) w0333_0001_piece2 w0333_0001_piece3)

private theorem w0333_0002_piece4 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 4=true := by decide +kernel
private theorem w0333_0002_piece5 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 5=true := by decide +kernel
private theorem w0333_0002 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 2=true :=
  (join_windows (step := 48) (j := 2) w0333_0002_piece4 w0333_0002_piece5)

private theorem w0333_0003_piece6 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 6=true := by decide +kernel
private theorem w0333_0003_piece7 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 7=true := by decide +kernel
private theorem w0333_0003 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 3=true :=
  (join_windows (step := 48) (j := 3) w0333_0003_piece6 w0333_0003_piece7)

private theorem w0333_0004_piece8 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 8=true := by decide +kernel
private theorem w0333_0004_piece9 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 9=true := by decide +kernel
private theorem w0333_0004 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 4=true :=
  (join_windows (step := 48) (j := 4) w0333_0004_piece8 w0333_0004_piece9)

private theorem w0333_0005_piece10 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 10=true := by decide +kernel
private theorem w0333_0005_piece11 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 11=true := by decide +kernel
private theorem w0333_0005 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 5=true :=
  (join_windows (step := 48) (j := 5) w0333_0005_piece10 w0333_0005_piece11)

private theorem w0333_0006_piece12 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 12=true := by decide +kernel
private theorem w0333_0006_piece13 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 13=true := by decide +kernel
private theorem w0333_0006 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 6=true :=
  (join_windows (step := 48) (j := 6) w0333_0006_piece12 w0333_0006_piece13)

private theorem w0333_0007_piece14 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 14=true := by decide +kernel
private theorem w0333_0007_piece15 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 15=true := by decide +kernel
private theorem w0333_0007 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 7=true :=
  (join_windows (step := 48) (j := 7) w0333_0007_piece14 w0333_0007_piece15)

private theorem w0333_0008_piece16 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 16=true := by decide +kernel
private theorem w0333_0008_piece17 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 17=true := by decide +kernel
private theorem w0333_0008 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 8=true :=
  (join_windows (step := 48) (j := 8) w0333_0008_piece16 w0333_0008_piece17)

private theorem w0333_0009_piece18 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 18=true := by decide +kernel
private theorem w0333_0009_piece19 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 19=true := by decide +kernel
private theorem w0333_0009 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 9=true :=
  (join_windows (step := 48) (j := 9) w0333_0009_piece18 w0333_0009_piece19)

private theorem w0333_0010_piece20 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 20=true := by decide +kernel
private theorem w0333_0010_piece21 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 21=true := by decide +kernel
private theorem w0333_0010 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 10=true :=
  (join_windows (step := 48) (j := 10) w0333_0010_piece20 w0333_0010_piece21)

private theorem w0333_0011_piece22 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 22=true := by decide +kernel
private theorem w0333_0011_piece23 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 23=true := by decide +kernel
private theorem w0333_0011 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 11=true :=
  (join_windows (step := 48) (j := 11) w0333_0011_piece22 w0333_0011_piece23)

private theorem w0333_0012_piece24 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 24=true := by decide +kernel
private theorem w0333_0012_piece25 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 25=true := by decide +kernel
private theorem w0333_0012 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 12=true :=
  (join_windows (step := 48) (j := 12) w0333_0012_piece24 w0333_0012_piece25)

private theorem w0333_0013_piece26 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 26=true := by decide +kernel
private theorem w0333_0013_piece27 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 27=true := by decide +kernel
private theorem w0333_0013 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 13=true :=
  (join_windows (step := 48) (j := 13) w0333_0013_piece26 w0333_0013_piece27)

private theorem w0333_0014_piece28 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 28=true := by decide +kernel
private theorem w0333_0014_piece29 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 29=true := by decide +kernel
private theorem w0333_0014 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 14=true :=
  (join_windows (step := 48) (j := 14) w0333_0014_piece28 w0333_0014_piece29)

private theorem w0333_0015_piece30 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 30=true := by decide +kernel
private theorem w0333_0015_piece31 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 31=true := by decide +kernel
private theorem w0333_0015 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 15=true :=
  (join_windows (step := 48) (j := 15) w0333_0015_piece30 w0333_0015_piece31)

private theorem w0333_0016_piece32 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 32=true := by decide +kernel
private theorem w0333_0016_piece33 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 33=true := by decide +kernel
private theorem w0333_0016 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 16=true :=
  (join_windows (step := 48) (j := 16) w0333_0016_piece32 w0333_0016_piece33)

private theorem w0333_0017_piece34 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 34=true := by decide +kernel
private theorem w0333_0017_piece35 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 35=true := by decide +kernel
private theorem w0333_0017 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 17=true :=
  (join_windows (step := 48) (j := 17) w0333_0017_piece34 w0333_0017_piece35)

private theorem w0333_0018_piece36 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 36=true := by decide +kernel
private theorem w0333_0018_piece37 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 37=true := by decide +kernel
private theorem w0333_0018 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 18=true :=
  (join_windows (step := 48) (j := 18) w0333_0018_piece36 w0333_0018_piece37)

private theorem w0333_0019_piece38 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 38=true := by decide +kernel
private theorem w0333_0019_piece39 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 39=true := by decide +kernel
private theorem w0333_0019 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 19=true :=
  (join_windows (step := 48) (j := 19) w0333_0019_piece38 w0333_0019_piece39)

private theorem w0333_0020_piece40 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 40=true := by decide +kernel
private theorem w0333_0020_piece41 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 48 41=true := by decide +kernel
private theorem w0333_0020 : Machine.window 10 0 Numbers.base0333 PriceData.ledger0333 96 20=true :=
  (join_windows (step := 48) (j := 20) w0333_0020_piece40 w0333_0020_piece41)

theorem batch0333_0000 : Machine.batch 10 0 Numbers.base0333 PriceData.ledger0333 96 0 21=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0333_0000) w0333_0001) w0333_0002) w0333_0003) w0333_0004) w0333_0005) w0333_0006) w0333_0007) w0333_0008) w0333_0009) w0333_0010) w0333_0011) w0333_0012) w0333_0013) w0333_0014) w0333_0015) w0333_0016) w0333_0017) w0333_0018) w0333_0019) w0333_0020)

private theorem w0324_0000_piece0 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 0=true := by decide +kernel
private theorem w0324_0000_piece1 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 1=true := by decide +kernel
private theorem w0324_0000 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 0=true :=
  (join_windows (step := 48) (j := 0) w0324_0000_piece0 w0324_0000_piece1)

private theorem w0324_0001_piece2 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 2=true := by decide +kernel
private theorem w0324_0001_piece3 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 3=true := by decide +kernel
private theorem w0324_0001 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 1=true :=
  (join_windows (step := 48) (j := 1) w0324_0001_piece2 w0324_0001_piece3)

private theorem w0324_0002_piece4 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 4=true := by decide +kernel
private theorem w0324_0002_piece5 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 5=true := by decide +kernel
private theorem w0324_0002 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 2=true :=
  (join_windows (step := 48) (j := 2) w0324_0002_piece4 w0324_0002_piece5)

private theorem w0324_0003_piece6 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 6=true := by decide +kernel
private theorem w0324_0003_piece7 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 7=true := by decide +kernel
private theorem w0324_0003 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 3=true :=
  (join_windows (step := 48) (j := 3) w0324_0003_piece6 w0324_0003_piece7)

private theorem w0324_0004_piece8 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 8=true := by decide +kernel
private theorem w0324_0004_piece9 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 9=true := by decide +kernel
private theorem w0324_0004 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 4=true :=
  (join_windows (step := 48) (j := 4) w0324_0004_piece8 w0324_0004_piece9)

private theorem w0324_0005_piece10 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 10=true := by decide +kernel
private theorem w0324_0005_piece11 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 11=true := by decide +kernel
private theorem w0324_0005 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 5=true :=
  (join_windows (step := 48) (j := 5) w0324_0005_piece10 w0324_0005_piece11)

private theorem w0324_0006_piece12 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 12=true := by decide +kernel
private theorem w0324_0006_piece13 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 13=true := by decide +kernel
private theorem w0324_0006 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 6=true :=
  (join_windows (step := 48) (j := 6) w0324_0006_piece12 w0324_0006_piece13)

private theorem w0324_0007_piece14 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 14=true := by decide +kernel
private theorem w0324_0007_piece15 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 15=true := by decide +kernel
private theorem w0324_0007 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 7=true :=
  (join_windows (step := 48) (j := 7) w0324_0007_piece14 w0324_0007_piece15)

private theorem w0324_0008_piece16 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 16=true := by decide +kernel
private theorem w0324_0008_piece17 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 17=true := by decide +kernel
private theorem w0324_0008 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 8=true :=
  (join_windows (step := 48) (j := 8) w0324_0008_piece16 w0324_0008_piece17)

private theorem w0324_0009_piece18 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 18=true := by decide +kernel
private theorem w0324_0009_piece19 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 19=true := by decide +kernel
private theorem w0324_0009 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 9=true :=
  (join_windows (step := 48) (j := 9) w0324_0009_piece18 w0324_0009_piece19)

private theorem w0324_0010_piece20 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 20=true := by decide +kernel
private theorem w0324_0010_piece21 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 21=true := by decide +kernel
private theorem w0324_0010 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 10=true :=
  (join_windows (step := 48) (j := 10) w0324_0010_piece20 w0324_0010_piece21)

private theorem w0324_0011_piece22 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 22=true := by decide +kernel
private theorem w0324_0011_piece23 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 23=true := by decide +kernel
private theorem w0324_0011 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 11=true :=
  (join_windows (step := 48) (j := 11) w0324_0011_piece22 w0324_0011_piece23)

private theorem w0324_0012_piece24 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 24=true := by decide +kernel
private theorem w0324_0012_piece25 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 25=true := by decide +kernel
private theorem w0324_0012 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 12=true :=
  (join_windows (step := 48) (j := 12) w0324_0012_piece24 w0324_0012_piece25)

private theorem w0324_0013_piece26 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 26=true := by decide +kernel
private theorem w0324_0013_piece27 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 27=true := by decide +kernel
private theorem w0324_0013 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 13=true :=
  (join_windows (step := 48) (j := 13) w0324_0013_piece26 w0324_0013_piece27)

private theorem w0324_0014_piece28 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 28=true := by decide +kernel
private theorem w0324_0014_piece29 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 29=true := by decide +kernel
private theorem w0324_0014 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 14=true :=
  (join_windows (step := 48) (j := 14) w0324_0014_piece28 w0324_0014_piece29)

private theorem w0324_0015_piece30 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 30=true := by decide +kernel
private theorem w0324_0015_piece31 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 31=true := by decide +kernel
private theorem w0324_0015 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 15=true :=
  (join_windows (step := 48) (j := 15) w0324_0015_piece30 w0324_0015_piece31)

private theorem w0324_0016_piece32 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 32=true := by decide +kernel
private theorem w0324_0016_piece33 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 33=true := by decide +kernel
private theorem w0324_0016 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 16=true :=
  (join_windows (step := 48) (j := 16) w0324_0016_piece32 w0324_0016_piece33)

private theorem w0324_0017_piece34 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 34=true := by decide +kernel
private theorem w0324_0017_piece35 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 35=true := by decide +kernel
private theorem w0324_0017 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 17=true :=
  (join_windows (step := 48) (j := 17) w0324_0017_piece34 w0324_0017_piece35)

private theorem w0324_0018_piece36 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 36=true := by decide +kernel
private theorem w0324_0018_piece37 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 37=true := by decide +kernel
private theorem w0324_0018 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 18=true :=
  (join_windows (step := 48) (j := 18) w0324_0018_piece36 w0324_0018_piece37)

private theorem w0324_0019_piece38 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 38=true := by decide +kernel
private theorem w0324_0019_piece39 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 39=true := by decide +kernel
private theorem w0324_0019 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 19=true :=
  (join_windows (step := 48) (j := 19) w0324_0019_piece38 w0324_0019_piece39)

private theorem w0324_0020_piece40 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 40=true := by decide +kernel
private theorem w0324_0020_piece41 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 41=true := by decide +kernel
private theorem w0324_0020 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 20=true :=
  (join_windows (step := 48) (j := 20) w0324_0020_piece40 w0324_0020_piece41)

private theorem w0324_0021_piece42 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 42=true := by decide +kernel
private theorem w0324_0021_piece43 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 43=true := by decide +kernel
private theorem w0324_0021 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 21=true :=
  (join_windows (step := 48) (j := 21) w0324_0021_piece42 w0324_0021_piece43)

private theorem w0324_0022_piece44 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 44=true := by decide +kernel
private theorem w0324_0022_piece45 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 45=true := by decide +kernel
private theorem w0324_0022 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 22=true :=
  (join_windows (step := 48) (j := 22) w0324_0022_piece44 w0324_0022_piece45)

private theorem w0324_0023_piece46 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 46=true := by decide +kernel
private theorem w0324_0023_piece47 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 47=true := by decide +kernel
private theorem w0324_0023 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 23=true :=
  (join_windows (step := 48) (j := 23) w0324_0023_piece46 w0324_0023_piece47)

private theorem w0324_0024_piece48 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 48=true := by decide +kernel
private theorem w0324_0024_piece49 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 49=true := by decide +kernel
private theorem w0324_0024 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 24=true :=
  (join_windows (step := 48) (j := 24) w0324_0024_piece48 w0324_0024_piece49)

private theorem w0324_0025_piece50 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 50=true := by decide +kernel
private theorem w0324_0025_piece51 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 51=true := by decide +kernel
private theorem w0324_0025 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 25=true :=
  (join_windows (step := 48) (j := 25) w0324_0025_piece50 w0324_0025_piece51)

private theorem w0324_0026_piece52 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 52=true := by decide +kernel
private theorem w0324_0026_piece53 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 53=true := by decide +kernel
private theorem w0324_0026 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 26=true :=
  (join_windows (step := 48) (j := 26) w0324_0026_piece52 w0324_0026_piece53)

private theorem w0324_0027_piece54 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 54=true := by decide +kernel
private theorem w0324_0027_piece55 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 48 55=true := by decide +kernel
private theorem w0324_0027 : Machine.window 10 0 Numbers.base0324 PriceData.ledger0324 96 27=true :=
  (join_windows (step := 48) (j := 27) w0324_0027_piece54 w0324_0027_piece55)

theorem batch0324_0000 : Machine.batch 10 0 Numbers.base0324 PriceData.ledger0324 96 0 28=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0324_0000) w0324_0001) w0324_0002) w0324_0003) w0324_0004) w0324_0005) w0324_0006) w0324_0007) w0324_0008) w0324_0009) w0324_0010) w0324_0011) w0324_0012) w0324_0013) w0324_0014) w0324_0015) w0324_0016) w0324_0017) w0324_0018) w0324_0019) w0324_0020) w0324_0021) w0324_0022) w0324_0023) w0324_0024) w0324_0025) w0324_0026) w0324_0027)

end Levine.BookPair.IntegerChecks
