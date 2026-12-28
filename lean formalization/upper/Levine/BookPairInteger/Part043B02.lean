import Levine.BookPairNumbers.Part043
import Levine.BookPairPriceData.Part043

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

private theorem w1003_0000_piece0 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 0=true := by decide +kernel
private theorem w1003_0000_piece1 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 1=true := by decide +kernel
private theorem w1003_0000 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 0=true :=
  (join_windows (step := 48) (j := 0) w1003_0000_piece0 w1003_0000_piece1)

private theorem w1003_0001_piece2 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 2=true := by decide +kernel
private theorem w1003_0001_piece3 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 3=true := by decide +kernel
private theorem w1003_0001 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 1=true :=
  (join_windows (step := 48) (j := 1) w1003_0001_piece2 w1003_0001_piece3)

private theorem w1003_0002_piece4 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 4=true := by decide +kernel
private theorem w1003_0002_piece5 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 5=true := by decide +kernel
private theorem w1003_0002 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 2=true :=
  (join_windows (step := 48) (j := 2) w1003_0002_piece4 w1003_0002_piece5)

private theorem w1003_0003_piece6 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 6=true := by decide +kernel
private theorem w1003_0003_piece7 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 7=true := by decide +kernel
private theorem w1003_0003 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 3=true :=
  (join_windows (step := 48) (j := 3) w1003_0003_piece6 w1003_0003_piece7)

private theorem w1003_0004_piece8 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 8=true := by decide +kernel
private theorem w1003_0004_piece9 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 9=true := by decide +kernel
private theorem w1003_0004 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 4=true :=
  (join_windows (step := 48) (j := 4) w1003_0004_piece8 w1003_0004_piece9)

private theorem w1003_0005_piece10 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 10=true := by decide +kernel
private theorem w1003_0005_piece11 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 11=true := by decide +kernel
private theorem w1003_0005 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 5=true :=
  (join_windows (step := 48) (j := 5) w1003_0005_piece10 w1003_0005_piece11)

private theorem w1003_0006_piece12 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 12=true := by decide +kernel
private theorem w1003_0006_piece13 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 13=true := by decide +kernel
private theorem w1003_0006 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 6=true :=
  (join_windows (step := 48) (j := 6) w1003_0006_piece12 w1003_0006_piece13)

private theorem w1003_0007_piece14 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 14=true := by decide +kernel
private theorem w1003_0007_piece15 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 15=true := by decide +kernel
private theorem w1003_0007 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 7=true :=
  (join_windows (step := 48) (j := 7) w1003_0007_piece14 w1003_0007_piece15)

private theorem w1003_0008_piece16 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 16=true := by decide +kernel
private theorem w1003_0008_piece17 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 17=true := by decide +kernel
private theorem w1003_0008 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 8=true :=
  (join_windows (step := 48) (j := 8) w1003_0008_piece16 w1003_0008_piece17)

private theorem w1003_0009_piece18 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 18=true := by decide +kernel
private theorem w1003_0009_piece19 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 19=true := by decide +kernel
private theorem w1003_0009 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 9=true :=
  (join_windows (step := 48) (j := 9) w1003_0009_piece18 w1003_0009_piece19)

private theorem w1003_0010_piece20 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 20=true := by decide +kernel
private theorem w1003_0010_piece21 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 21=true := by decide +kernel
private theorem w1003_0010 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 10=true :=
  (join_windows (step := 48) (j := 10) w1003_0010_piece20 w1003_0010_piece21)

private theorem w1003_0011_piece22 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 22=true := by decide +kernel
private theorem w1003_0011_piece23 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 23=true := by decide +kernel
private theorem w1003_0011 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 11=true :=
  (join_windows (step := 48) (j := 11) w1003_0011_piece22 w1003_0011_piece23)

private theorem w1003_0012_piece24 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 24=true := by decide +kernel
private theorem w1003_0012_piece25 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 25=true := by decide +kernel
private theorem w1003_0012 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 12=true :=
  (join_windows (step := 48) (j := 12) w1003_0012_piece24 w1003_0012_piece25)

private theorem w1003_0013_piece26 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 26=true := by decide +kernel
private theorem w1003_0013_piece27 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 27=true := by decide +kernel
private theorem w1003_0013 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 13=true :=
  (join_windows (step := 48) (j := 13) w1003_0013_piece26 w1003_0013_piece27)

private theorem w1003_0014_piece28 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 28=true := by decide +kernel
private theorem w1003_0014_piece29 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 29=true := by decide +kernel
private theorem w1003_0014 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 14=true :=
  (join_windows (step := 48) (j := 14) w1003_0014_piece28 w1003_0014_piece29)

private theorem w1003_0015_piece30 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 30=true := by decide +kernel
private theorem w1003_0015_piece31 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 31=true := by decide +kernel
private theorem w1003_0015 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 15=true :=
  (join_windows (step := 48) (j := 15) w1003_0015_piece30 w1003_0015_piece31)

private theorem w1003_0016_piece32 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 32=true := by decide +kernel
private theorem w1003_0016_piece33 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 33=true := by decide +kernel
private theorem w1003_0016 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 16=true :=
  (join_windows (step := 48) (j := 16) w1003_0016_piece32 w1003_0016_piece33)

private theorem w1003_0017_piece34 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 34=true := by decide +kernel
private theorem w1003_0017_piece35 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 35=true := by decide +kernel
private theorem w1003_0017 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 17=true :=
  (join_windows (step := 48) (j := 17) w1003_0017_piece34 w1003_0017_piece35)

private theorem w1003_0018_piece36 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 36=true := by decide +kernel
private theorem w1003_0018_piece37 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 48 37=true := by decide +kernel
private theorem w1003_0018 : Machine.window 9 0 Numbers.base1003 PriceData.ledger1003 96 18=true :=
  (join_windows (step := 48) (j := 18) w1003_0018_piece36 w1003_0018_piece37)

theorem batch1003_0000 : Machine.batch 9 0 Numbers.base1003 PriceData.ledger1003 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1003_0000) w1003_0001) w1003_0002) w1003_0003) w1003_0004) w1003_0005) w1003_0006) w1003_0007) w1003_0008) w1003_0009) w1003_0010) w1003_0011) w1003_0012) w1003_0013) w1003_0014) w1003_0015) w1003_0016) w1003_0017) w1003_0018)

private theorem w0998_0000_piece0 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 0=true := by decide +kernel
private theorem w0998_0000_piece1 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 1=true := by decide +kernel
private theorem w0998_0000 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 0=true :=
  (join_windows (step := 48) (j := 0) w0998_0000_piece0 w0998_0000_piece1)

private theorem w0998_0001_piece2 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 2=true := by decide +kernel
private theorem w0998_0001_piece3 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 3=true := by decide +kernel
private theorem w0998_0001 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 1=true :=
  (join_windows (step := 48) (j := 1) w0998_0001_piece2 w0998_0001_piece3)

private theorem w0998_0002_piece4 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 4=true := by decide +kernel
private theorem w0998_0002_piece5 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 5=true := by decide +kernel
private theorem w0998_0002 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 2=true :=
  (join_windows (step := 48) (j := 2) w0998_0002_piece4 w0998_0002_piece5)

private theorem w0998_0003_piece6 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 6=true := by decide +kernel
private theorem w0998_0003_piece7 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 7=true := by decide +kernel
private theorem w0998_0003 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 3=true :=
  (join_windows (step := 48) (j := 3) w0998_0003_piece6 w0998_0003_piece7)

private theorem w0998_0004_piece8 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 8=true := by decide +kernel
private theorem w0998_0004_piece9 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 9=true := by decide +kernel
private theorem w0998_0004 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 4=true :=
  (join_windows (step := 48) (j := 4) w0998_0004_piece8 w0998_0004_piece9)

private theorem w0998_0005_piece10 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 10=true := by decide +kernel
private theorem w0998_0005_piece11 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 11=true := by decide +kernel
private theorem w0998_0005 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 5=true :=
  (join_windows (step := 48) (j := 5) w0998_0005_piece10 w0998_0005_piece11)

private theorem w0998_0006_piece12 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 12=true := by decide +kernel
private theorem w0998_0006_piece13 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 13=true := by decide +kernel
private theorem w0998_0006 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 6=true :=
  (join_windows (step := 48) (j := 6) w0998_0006_piece12 w0998_0006_piece13)

private theorem w0998_0007_piece14 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 14=true := by decide +kernel
private theorem w0998_0007_piece15 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 15=true := by decide +kernel
private theorem w0998_0007 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 7=true :=
  (join_windows (step := 48) (j := 7) w0998_0007_piece14 w0998_0007_piece15)

private theorem w0998_0008_piece16 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 16=true := by decide +kernel
private theorem w0998_0008_piece17 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 17=true := by decide +kernel
private theorem w0998_0008 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 8=true :=
  (join_windows (step := 48) (j := 8) w0998_0008_piece16 w0998_0008_piece17)

private theorem w0998_0009_piece18 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 18=true := by decide +kernel
private theorem w0998_0009_piece19 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 19=true := by decide +kernel
private theorem w0998_0009 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 9=true :=
  (join_windows (step := 48) (j := 9) w0998_0009_piece18 w0998_0009_piece19)

private theorem w0998_0010_piece20 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 20=true := by decide +kernel
private theorem w0998_0010_piece21 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 21=true := by decide +kernel
private theorem w0998_0010 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 10=true :=
  (join_windows (step := 48) (j := 10) w0998_0010_piece20 w0998_0010_piece21)

private theorem w0998_0011_piece22 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 22=true := by decide +kernel
private theorem w0998_0011_piece23 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 23=true := by decide +kernel
private theorem w0998_0011 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 11=true :=
  (join_windows (step := 48) (j := 11) w0998_0011_piece22 w0998_0011_piece23)

private theorem w0998_0012_piece24 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 24=true := by decide +kernel
private theorem w0998_0012_piece25 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 25=true := by decide +kernel
private theorem w0998_0012 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 12=true :=
  (join_windows (step := 48) (j := 12) w0998_0012_piece24 w0998_0012_piece25)

private theorem w0998_0013_piece26 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 26=true := by decide +kernel
private theorem w0998_0013_piece27 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 27=true := by decide +kernel
private theorem w0998_0013 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 13=true :=
  (join_windows (step := 48) (j := 13) w0998_0013_piece26 w0998_0013_piece27)

private theorem w0998_0014_piece28 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 28=true := by decide +kernel
private theorem w0998_0014_piece29 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 29=true := by decide +kernel
private theorem w0998_0014 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 14=true :=
  (join_windows (step := 48) (j := 14) w0998_0014_piece28 w0998_0014_piece29)

private theorem w0998_0015_piece30 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 30=true := by decide +kernel
private theorem w0998_0015_piece31 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 31=true := by decide +kernel
private theorem w0998_0015 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 15=true :=
  (join_windows (step := 48) (j := 15) w0998_0015_piece30 w0998_0015_piece31)

private theorem w0998_0016_piece32 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 32=true := by decide +kernel
private theorem w0998_0016_piece33 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 33=true := by decide +kernel
private theorem w0998_0016 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 16=true :=
  (join_windows (step := 48) (j := 16) w0998_0016_piece32 w0998_0016_piece33)

private theorem w0998_0017_piece34 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 34=true := by decide +kernel
private theorem w0998_0017_piece35 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 35=true := by decide +kernel
private theorem w0998_0017 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 17=true :=
  (join_windows (step := 48) (j := 17) w0998_0017_piece34 w0998_0017_piece35)

private theorem w0998_0018_piece36 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 36=true := by decide +kernel
private theorem w0998_0018_piece37 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 48 37=true := by decide +kernel
private theorem w0998_0018 : Machine.window 9 0 Numbers.base0998 PriceData.ledger0998 96 18=true :=
  (join_windows (step := 48) (j := 18) w0998_0018_piece36 w0998_0018_piece37)

theorem batch0998_0000 : Machine.batch 9 0 Numbers.base0998 PriceData.ledger0998 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0998_0000) w0998_0001) w0998_0002) w0998_0003) w0998_0004) w0998_0005) w0998_0006) w0998_0007) w0998_0008) w0998_0009) w0998_0010) w0998_0011) w0998_0012) w0998_0013) w0998_0014) w0998_0015) w0998_0016) w0998_0017) w0998_0018)

private theorem w0993_0000_piece0 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 0=true := by decide +kernel
private theorem w0993_0000_piece1 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 1=true := by decide +kernel
private theorem w0993_0000 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 0=true :=
  (join_windows (step := 48) (j := 0) w0993_0000_piece0 w0993_0000_piece1)

private theorem w0993_0001_piece2 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 2=true := by decide +kernel
private theorem w0993_0001_piece3 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 3=true := by decide +kernel
private theorem w0993_0001 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 1=true :=
  (join_windows (step := 48) (j := 1) w0993_0001_piece2 w0993_0001_piece3)

private theorem w0993_0002_piece4 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 4=true := by decide +kernel
private theorem w0993_0002_piece5 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 5=true := by decide +kernel
private theorem w0993_0002 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 2=true :=
  (join_windows (step := 48) (j := 2) w0993_0002_piece4 w0993_0002_piece5)

private theorem w0993_0003_piece6 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 6=true := by decide +kernel
private theorem w0993_0003_piece7 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 7=true := by decide +kernel
private theorem w0993_0003 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 3=true :=
  (join_windows (step := 48) (j := 3) w0993_0003_piece6 w0993_0003_piece7)

private theorem w0993_0004_piece8 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 8=true := by decide +kernel
private theorem w0993_0004_piece9 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 9=true := by decide +kernel
private theorem w0993_0004 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 4=true :=
  (join_windows (step := 48) (j := 4) w0993_0004_piece8 w0993_0004_piece9)

private theorem w0993_0005_piece10 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 10=true := by decide +kernel
private theorem w0993_0005_piece11 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 11=true := by decide +kernel
private theorem w0993_0005 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 5=true :=
  (join_windows (step := 48) (j := 5) w0993_0005_piece10 w0993_0005_piece11)

private theorem w0993_0006_piece12 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 12=true := by decide +kernel
private theorem w0993_0006_piece13 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 13=true := by decide +kernel
private theorem w0993_0006 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 6=true :=
  (join_windows (step := 48) (j := 6) w0993_0006_piece12 w0993_0006_piece13)

private theorem w0993_0007_piece14 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 14=true := by decide +kernel
private theorem w0993_0007_piece15 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 15=true := by decide +kernel
private theorem w0993_0007 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 7=true :=
  (join_windows (step := 48) (j := 7) w0993_0007_piece14 w0993_0007_piece15)

private theorem w0993_0008_piece16 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 16=true := by decide +kernel
private theorem w0993_0008_piece17 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 17=true := by decide +kernel
private theorem w0993_0008 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 8=true :=
  (join_windows (step := 48) (j := 8) w0993_0008_piece16 w0993_0008_piece17)

private theorem w0993_0009_piece18 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 18=true := by decide +kernel
private theorem w0993_0009_piece19 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 19=true := by decide +kernel
private theorem w0993_0009 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 9=true :=
  (join_windows (step := 48) (j := 9) w0993_0009_piece18 w0993_0009_piece19)

private theorem w0993_0010_piece20 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 20=true := by decide +kernel
private theorem w0993_0010_piece21 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 21=true := by decide +kernel
private theorem w0993_0010 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 10=true :=
  (join_windows (step := 48) (j := 10) w0993_0010_piece20 w0993_0010_piece21)

private theorem w0993_0011_piece22 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 22=true := by decide +kernel
private theorem w0993_0011_piece23 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 23=true := by decide +kernel
private theorem w0993_0011 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 11=true :=
  (join_windows (step := 48) (j := 11) w0993_0011_piece22 w0993_0011_piece23)

private theorem w0993_0012_piece24 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 24=true := by decide +kernel
private theorem w0993_0012_piece25 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 25=true := by decide +kernel
private theorem w0993_0012 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 12=true :=
  (join_windows (step := 48) (j := 12) w0993_0012_piece24 w0993_0012_piece25)

private theorem w0993_0013_piece26 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 26=true := by decide +kernel
private theorem w0993_0013_piece27 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 27=true := by decide +kernel
private theorem w0993_0013 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 13=true :=
  (join_windows (step := 48) (j := 13) w0993_0013_piece26 w0993_0013_piece27)

private theorem w0993_0014_piece28 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 28=true := by decide +kernel
private theorem w0993_0014_piece29 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 29=true := by decide +kernel
private theorem w0993_0014 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 14=true :=
  (join_windows (step := 48) (j := 14) w0993_0014_piece28 w0993_0014_piece29)

private theorem w0993_0015_piece30 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 30=true := by decide +kernel
private theorem w0993_0015_piece31 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 31=true := by decide +kernel
private theorem w0993_0015 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 15=true :=
  (join_windows (step := 48) (j := 15) w0993_0015_piece30 w0993_0015_piece31)

private theorem w0993_0016_piece32 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 32=true := by decide +kernel
private theorem w0993_0016_piece33 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 33=true := by decide +kernel
private theorem w0993_0016 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 16=true :=
  (join_windows (step := 48) (j := 16) w0993_0016_piece32 w0993_0016_piece33)

private theorem w0993_0017_piece34 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 34=true := by decide +kernel
private theorem w0993_0017_piece35 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 35=true := by decide +kernel
private theorem w0993_0017 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 17=true :=
  (join_windows (step := 48) (j := 17) w0993_0017_piece34 w0993_0017_piece35)

private theorem w0993_0018_piece36 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 36=true := by decide +kernel
private theorem w0993_0018_piece37 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 37=true := by decide +kernel
private theorem w0993_0018 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 18=true :=
  (join_windows (step := 48) (j := 18) w0993_0018_piece36 w0993_0018_piece37)

private theorem w0993_0019_piece38 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 38=true := by decide +kernel
private theorem w0993_0019_piece39 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 39=true := by decide +kernel
private theorem w0993_0019 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 19=true :=
  (join_windows (step := 48) (j := 19) w0993_0019_piece38 w0993_0019_piece39)

private theorem w0993_0020_piece40 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 40=true := by decide +kernel
private theorem w0993_0020_piece41 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 41=true := by decide +kernel
private theorem w0993_0020 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 20=true :=
  (join_windows (step := 48) (j := 20) w0993_0020_piece40 w0993_0020_piece41)

private theorem w0993_0021_piece42 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 42=true := by decide +kernel
private theorem w0993_0021_piece43 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 43=true := by decide +kernel
private theorem w0993_0021 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 21=true :=
  (join_windows (step := 48) (j := 21) w0993_0021_piece42 w0993_0021_piece43)

private theorem w0993_0022_piece44 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 44=true := by decide +kernel
private theorem w0993_0022_piece45 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 45=true := by decide +kernel
private theorem w0993_0022 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 22=true :=
  (join_windows (step := 48) (j := 22) w0993_0022_piece44 w0993_0022_piece45)

private theorem w0993_0023_piece46 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 46=true := by decide +kernel
private theorem w0993_0023_piece47 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 47=true := by decide +kernel
private theorem w0993_0023 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 23=true :=
  (join_windows (step := 48) (j := 23) w0993_0023_piece46 w0993_0023_piece47)

private theorem w0993_0024_piece48 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 48=true := by decide +kernel
private theorem w0993_0024_piece49 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 49=true := by decide +kernel
private theorem w0993_0024 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 24=true :=
  (join_windows (step := 48) (j := 24) w0993_0024_piece48 w0993_0024_piece49)

private theorem w0993_0025_piece50 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 50=true := by decide +kernel
private theorem w0993_0025_piece51 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 51=true := by decide +kernel
private theorem w0993_0025 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 25=true :=
  (join_windows (step := 48) (j := 25) w0993_0025_piece50 w0993_0025_piece51)

private theorem w0993_0026_piece52 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 52=true := by decide +kernel
private theorem w0993_0026_piece53 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 53=true := by decide +kernel
private theorem w0993_0026 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 26=true :=
  (join_windows (step := 48) (j := 26) w0993_0026_piece52 w0993_0026_piece53)

private theorem w0993_0027_piece54 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 54=true := by decide +kernel
private theorem w0993_0027_piece55 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 55=true := by decide +kernel
private theorem w0993_0027 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 27=true :=
  (join_windows (step := 48) (j := 27) w0993_0027_piece54 w0993_0027_piece55)

private theorem w0993_0028_piece56 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 56=true := by decide +kernel
private theorem w0993_0028_piece57 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 57=true := by decide +kernel
private theorem w0993_0028 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 28=true :=
  (join_windows (step := 48) (j := 28) w0993_0028_piece56 w0993_0028_piece57)

private theorem w0993_0029_piece58 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 58=true := by decide +kernel
private theorem w0993_0029_piece59 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 59=true := by decide +kernel
private theorem w0993_0029 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 29=true :=
  (join_windows (step := 48) (j := 29) w0993_0029_piece58 w0993_0029_piece59)

private theorem w0993_0030_piece60 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 60=true := by decide +kernel
private theorem w0993_0030_piece61 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 48 61=true := by decide +kernel
private theorem w0993_0030 : Machine.window 9 0 Numbers.base0993 PriceData.ledger0993 96 30=true :=
  (join_windows (step := 48) (j := 30) w0993_0030_piece60 w0993_0030_piece61)

theorem batch0993_0000 : Machine.batch 9 0 Numbers.base0993 PriceData.ledger0993 96 0 31=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0993_0000) w0993_0001) w0993_0002) w0993_0003) w0993_0004) w0993_0005) w0993_0006) w0993_0007) w0993_0008) w0993_0009) w0993_0010) w0993_0011) w0993_0012) w0993_0013) w0993_0014) w0993_0015) w0993_0016) w0993_0017) w0993_0018) w0993_0019) w0993_0020) w0993_0021) w0993_0022) w0993_0023) w0993_0024) w0993_0025) w0993_0026) w0993_0027) w0993_0028) w0993_0029) w0993_0030)

end Levine.BookPair.IntegerChecks
