import Levine.BookPairNumbers.Part058
import Levine.BookPairPriceData.Part058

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

private theorem w3028_0000_piece0 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 0=true := by decide +kernel
private theorem w3028_0000_piece1 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 1=true := by decide +kernel
private theorem w3028_0000 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 0=true :=
  (join_windows (step := 48) (j := 0) w3028_0000_piece0 w3028_0000_piece1)

private theorem w3028_0001_piece2 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 2=true := by decide +kernel
private theorem w3028_0001_piece3 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 3=true := by decide +kernel
private theorem w3028_0001 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 1=true :=
  (join_windows (step := 48) (j := 1) w3028_0001_piece2 w3028_0001_piece3)

private theorem w3028_0002_piece4 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 4=true := by decide +kernel
private theorem w3028_0002_piece5 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 5=true := by decide +kernel
private theorem w3028_0002 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 2=true :=
  (join_windows (step := 48) (j := 2) w3028_0002_piece4 w3028_0002_piece5)

private theorem w3028_0003_piece6 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 6=true := by decide +kernel
private theorem w3028_0003_piece7 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 7=true := by decide +kernel
private theorem w3028_0003 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 3=true :=
  (join_windows (step := 48) (j := 3) w3028_0003_piece6 w3028_0003_piece7)

private theorem w3028_0004_piece8 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 8=true := by decide +kernel
private theorem w3028_0004_piece9 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 9=true := by decide +kernel
private theorem w3028_0004 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 4=true :=
  (join_windows (step := 48) (j := 4) w3028_0004_piece8 w3028_0004_piece9)

private theorem w3028_0005_piece10 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 10=true := by decide +kernel
private theorem w3028_0005_piece11 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 11=true := by decide +kernel
private theorem w3028_0005 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 5=true :=
  (join_windows (step := 48) (j := 5) w3028_0005_piece10 w3028_0005_piece11)

private theorem w3028_0006_piece12 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 12=true := by decide +kernel
private theorem w3028_0006_piece13 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 13=true := by decide +kernel
private theorem w3028_0006 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 6=true :=
  (join_windows (step := 48) (j := 6) w3028_0006_piece12 w3028_0006_piece13)

private theorem w3028_0007_piece14 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 14=true := by decide +kernel
private theorem w3028_0007_piece15 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 15=true := by decide +kernel
private theorem w3028_0007 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 7=true :=
  (join_windows (step := 48) (j := 7) w3028_0007_piece14 w3028_0007_piece15)

private theorem w3028_0008_piece16 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 16=true := by decide +kernel
private theorem w3028_0008_piece17 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 17=true := by decide +kernel
private theorem w3028_0008 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 8=true :=
  (join_windows (step := 48) (j := 8) w3028_0008_piece16 w3028_0008_piece17)

private theorem w3028_0009_piece18 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 18=true := by decide +kernel
private theorem w3028_0009_piece19 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 19=true := by decide +kernel
private theorem w3028_0009 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 9=true :=
  (join_windows (step := 48) (j := 9) w3028_0009_piece18 w3028_0009_piece19)

private theorem w3028_0010_piece20 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 20=true := by decide +kernel
private theorem w3028_0010_piece21 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 21=true := by decide +kernel
private theorem w3028_0010 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 10=true :=
  (join_windows (step := 48) (j := 10) w3028_0010_piece20 w3028_0010_piece21)

private theorem w3028_0011_piece22 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 22=true := by decide +kernel
private theorem w3028_0011_piece23 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 48 23=true := by decide +kernel
private theorem w3028_0011 : Machine.window 10 0 Numbers.base3028 PriceData.ledger3028 96 11=true :=
  (join_windows (step := 48) (j := 11) w3028_0011_piece22 w3028_0011_piece23)

theorem batch3028_0000 : Machine.batch 10 0 Numbers.base3028 PriceData.ledger3028 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3028_0000) w3028_0001) w3028_0002) w3028_0003) w3028_0004) w3028_0005) w3028_0006) w3028_0007) w3028_0008) w3028_0009) w3028_0010) w3028_0011)

private theorem w3014_0000_piece0 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 0=true := by decide +kernel
private theorem w3014_0000_piece1 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 1=true := by decide +kernel
private theorem w3014_0000 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 0=true :=
  (join_windows (step := 48) (j := 0) w3014_0000_piece0 w3014_0000_piece1)

private theorem w3014_0001_piece2 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 2=true := by decide +kernel
private theorem w3014_0001_piece3 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 3=true := by decide +kernel
private theorem w3014_0001 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 1=true :=
  (join_windows (step := 48) (j := 1) w3014_0001_piece2 w3014_0001_piece3)

private theorem w3014_0002_piece4 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 4=true := by decide +kernel
private theorem w3014_0002_piece5 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 5=true := by decide +kernel
private theorem w3014_0002 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 2=true :=
  (join_windows (step := 48) (j := 2) w3014_0002_piece4 w3014_0002_piece5)

private theorem w3014_0003_piece6 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 6=true := by decide +kernel
private theorem w3014_0003_piece7 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 7=true := by decide +kernel
private theorem w3014_0003 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 3=true :=
  (join_windows (step := 48) (j := 3) w3014_0003_piece6 w3014_0003_piece7)

private theorem w3014_0004_piece8 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 8=true := by decide +kernel
private theorem w3014_0004_piece9 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 9=true := by decide +kernel
private theorem w3014_0004 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 4=true :=
  (join_windows (step := 48) (j := 4) w3014_0004_piece8 w3014_0004_piece9)

private theorem w3014_0005_piece10 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 10=true := by decide +kernel
private theorem w3014_0005_piece11 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 11=true := by decide +kernel
private theorem w3014_0005 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 5=true :=
  (join_windows (step := 48) (j := 5) w3014_0005_piece10 w3014_0005_piece11)

private theorem w3014_0006_piece12 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 12=true := by decide +kernel
private theorem w3014_0006_piece13 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 13=true := by decide +kernel
private theorem w3014_0006 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 6=true :=
  (join_windows (step := 48) (j := 6) w3014_0006_piece12 w3014_0006_piece13)

private theorem w3014_0007_piece14 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 14=true := by decide +kernel
private theorem w3014_0007_piece15 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 15=true := by decide +kernel
private theorem w3014_0007 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 7=true :=
  (join_windows (step := 48) (j := 7) w3014_0007_piece14 w3014_0007_piece15)

private theorem w3014_0008_piece16 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 16=true := by decide +kernel
private theorem w3014_0008_piece17 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 17=true := by decide +kernel
private theorem w3014_0008 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 8=true :=
  (join_windows (step := 48) (j := 8) w3014_0008_piece16 w3014_0008_piece17)

private theorem w3014_0009_piece18 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 18=true := by decide +kernel
private theorem w3014_0009_piece19 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 19=true := by decide +kernel
private theorem w3014_0009 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 9=true :=
  (join_windows (step := 48) (j := 9) w3014_0009_piece18 w3014_0009_piece19)

private theorem w3014_0010_piece20 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 20=true := by decide +kernel
private theorem w3014_0010_piece21 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 21=true := by decide +kernel
private theorem w3014_0010 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 10=true :=
  (join_windows (step := 48) (j := 10) w3014_0010_piece20 w3014_0010_piece21)

private theorem w3014_0011_piece22 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 22=true := by decide +kernel
private theorem w3014_0011_piece23 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 48 23=true := by decide +kernel
private theorem w3014_0011 : Machine.window 10 0 Numbers.base3014 PriceData.ledger3014 96 11=true :=
  (join_windows (step := 48) (j := 11) w3014_0011_piece22 w3014_0011_piece23)

theorem batch3014_0000 : Machine.batch 10 0 Numbers.base3014 PriceData.ledger3014 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3014_0000) w3014_0001) w3014_0002) w3014_0003) w3014_0004) w3014_0005) w3014_0006) w3014_0007) w3014_0008) w3014_0009) w3014_0010) w3014_0011)

private theorem w3661_0000_piece0 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 0=true := by decide +kernel
private theorem w3661_0000_piece1 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 1=true := by decide +kernel
private theorem w3661_0000 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 0=true :=
  (join_windows (step := 48) (j := 0) w3661_0000_piece0 w3661_0000_piece1)

private theorem w3661_0001_piece2 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 2=true := by decide +kernel
private theorem w3661_0001_piece3 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 3=true := by decide +kernel
private theorem w3661_0001 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 1=true :=
  (join_windows (step := 48) (j := 1) w3661_0001_piece2 w3661_0001_piece3)

private theorem w3661_0002_piece4 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 4=true := by decide +kernel
private theorem w3661_0002_piece5 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 5=true := by decide +kernel
private theorem w3661_0002 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 2=true :=
  (join_windows (step := 48) (j := 2) w3661_0002_piece4 w3661_0002_piece5)

private theorem w3661_0003_piece6 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 6=true := by decide +kernel
private theorem w3661_0003_piece7 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 7=true := by decide +kernel
private theorem w3661_0003 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 3=true :=
  (join_windows (step := 48) (j := 3) w3661_0003_piece6 w3661_0003_piece7)

private theorem w3661_0004_piece8 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 8=true := by decide +kernel
private theorem w3661_0004_piece9 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 9=true := by decide +kernel
private theorem w3661_0004 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 4=true :=
  (join_windows (step := 48) (j := 4) w3661_0004_piece8 w3661_0004_piece9)

private theorem w3661_0005_piece10 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 10=true := by decide +kernel
private theorem w3661_0005_piece11 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 11=true := by decide +kernel
private theorem w3661_0005 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 5=true :=
  (join_windows (step := 48) (j := 5) w3661_0005_piece10 w3661_0005_piece11)

private theorem w3661_0006_piece12 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 12=true := by decide +kernel
private theorem w3661_0006_piece13 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 13=true := by decide +kernel
private theorem w3661_0006 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 6=true :=
  (join_windows (step := 48) (j := 6) w3661_0006_piece12 w3661_0006_piece13)

private theorem w3661_0007_piece14 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 14=true := by decide +kernel
private theorem w3661_0007_piece15 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 15=true := by decide +kernel
private theorem w3661_0007 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 7=true :=
  (join_windows (step := 48) (j := 7) w3661_0007_piece14 w3661_0007_piece15)

private theorem w3661_0008_piece16 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 16=true := by decide +kernel
private theorem w3661_0008_piece17 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 17=true := by decide +kernel
private theorem w3661_0008 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 8=true :=
  (join_windows (step := 48) (j := 8) w3661_0008_piece16 w3661_0008_piece17)

private theorem w3661_0009_piece18 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 18=true := by decide +kernel
private theorem w3661_0009_piece19 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 19=true := by decide +kernel
private theorem w3661_0009 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 9=true :=
  (join_windows (step := 48) (j := 9) w3661_0009_piece18 w3661_0009_piece19)

private theorem w3661_0010_piece20 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 20=true := by decide +kernel
private theorem w3661_0010_piece21 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 21=true := by decide +kernel
private theorem w3661_0010 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 10=true :=
  (join_windows (step := 48) (j := 10) w3661_0010_piece20 w3661_0010_piece21)

private theorem w3661_0011_piece22 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 22=true := by decide +kernel
private theorem w3661_0011_piece23 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 23=true := by decide +kernel
private theorem w3661_0011 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 11=true :=
  (join_windows (step := 48) (j := 11) w3661_0011_piece22 w3661_0011_piece23)

private theorem w3661_0012_piece24 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 24=true := by decide +kernel
private theorem w3661_0012_piece25 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 25=true := by decide +kernel
private theorem w3661_0012 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 12=true :=
  (join_windows (step := 48) (j := 12) w3661_0012_piece24 w3661_0012_piece25)

private theorem w3661_0013_piece26 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 26=true := by decide +kernel
private theorem w3661_0013_piece27 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 27=true := by decide +kernel
private theorem w3661_0013 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 13=true :=
  (join_windows (step := 48) (j := 13) w3661_0013_piece26 w3661_0013_piece27)

private theorem w3661_0014_piece28 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 28=true := by decide +kernel
private theorem w3661_0014_piece29 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 29=true := by decide +kernel
private theorem w3661_0014 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 14=true :=
  (join_windows (step := 48) (j := 14) w3661_0014_piece28 w3661_0014_piece29)

private theorem w3661_0015_piece30 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 30=true := by decide +kernel
private theorem w3661_0015_piece31 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 48 31=true := by decide +kernel
private theorem w3661_0015 : Machine.window 9 0 Numbers.base3661 PriceData.ledger3661 96 15=true :=
  (join_windows (step := 48) (j := 15) w3661_0015_piece30 w3661_0015_piece31)

theorem batch3661_0000 : Machine.batch 9 0 Numbers.base3661 PriceData.ledger3661 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3661_0000) w3661_0001) w3661_0002) w3661_0003) w3661_0004) w3661_0005) w3661_0006) w3661_0007) w3661_0008) w3661_0009) w3661_0010) w3661_0011) w3661_0012) w3661_0013) w3661_0014) w3661_0015)

private theorem w3013_0000_piece0 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 0=true := by decide +kernel
private theorem w3013_0000_piece1 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 1=true := by decide +kernel
private theorem w3013_0000 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 0=true :=
  (join_windows (step := 48) (j := 0) w3013_0000_piece0 w3013_0000_piece1)

private theorem w3013_0001_piece2 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 2=true := by decide +kernel
private theorem w3013_0001_piece3 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 3=true := by decide +kernel
private theorem w3013_0001 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 1=true :=
  (join_windows (step := 48) (j := 1) w3013_0001_piece2 w3013_0001_piece3)

private theorem w3013_0002_piece4 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 4=true := by decide +kernel
private theorem w3013_0002_piece5 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 5=true := by decide +kernel
private theorem w3013_0002 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 2=true :=
  (join_windows (step := 48) (j := 2) w3013_0002_piece4 w3013_0002_piece5)

private theorem w3013_0003_piece6 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 6=true := by decide +kernel
private theorem w3013_0003_piece7 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 7=true := by decide +kernel
private theorem w3013_0003 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 3=true :=
  (join_windows (step := 48) (j := 3) w3013_0003_piece6 w3013_0003_piece7)

private theorem w3013_0004_piece8 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 8=true := by decide +kernel
private theorem w3013_0004_piece9 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 9=true := by decide +kernel
private theorem w3013_0004 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 4=true :=
  (join_windows (step := 48) (j := 4) w3013_0004_piece8 w3013_0004_piece9)

private theorem w3013_0005_piece10 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 10=true := by decide +kernel
private theorem w3013_0005_piece11 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 11=true := by decide +kernel
private theorem w3013_0005 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 5=true :=
  (join_windows (step := 48) (j := 5) w3013_0005_piece10 w3013_0005_piece11)

private theorem w3013_0006_piece12 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 12=true := by decide +kernel
private theorem w3013_0006_piece13 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 13=true := by decide +kernel
private theorem w3013_0006 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 6=true :=
  (join_windows (step := 48) (j := 6) w3013_0006_piece12 w3013_0006_piece13)

private theorem w3013_0007_piece14 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 14=true := by decide +kernel
private theorem w3013_0007_piece15 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 15=true := by decide +kernel
private theorem w3013_0007 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 7=true :=
  (join_windows (step := 48) (j := 7) w3013_0007_piece14 w3013_0007_piece15)

private theorem w3013_0008_piece16 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 16=true := by decide +kernel
private theorem w3013_0008_piece17 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 17=true := by decide +kernel
private theorem w3013_0008 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 8=true :=
  (join_windows (step := 48) (j := 8) w3013_0008_piece16 w3013_0008_piece17)

private theorem w3013_0009_piece18 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 18=true := by decide +kernel
private theorem w3013_0009_piece19 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 19=true := by decide +kernel
private theorem w3013_0009 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 9=true :=
  (join_windows (step := 48) (j := 9) w3013_0009_piece18 w3013_0009_piece19)

private theorem w3013_0010_piece20 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 20=true := by decide +kernel
private theorem w3013_0010_piece21 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 21=true := by decide +kernel
private theorem w3013_0010 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 10=true :=
  (join_windows (step := 48) (j := 10) w3013_0010_piece20 w3013_0010_piece21)

private theorem w3013_0011_piece22 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 22=true := by decide +kernel
private theorem w3013_0011_piece23 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 23=true := by decide +kernel
private theorem w3013_0011 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 11=true :=
  (join_windows (step := 48) (j := 11) w3013_0011_piece22 w3013_0011_piece23)

private theorem w3013_0012_piece24 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 24=true := by decide +kernel
private theorem w3013_0012_piece25 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 25=true := by decide +kernel
private theorem w3013_0012 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 12=true :=
  (join_windows (step := 48) (j := 12) w3013_0012_piece24 w3013_0012_piece25)

private theorem w3013_0013_piece26 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 26=true := by decide +kernel
private theorem w3013_0013_piece27 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 27=true := by decide +kernel
private theorem w3013_0013 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 13=true :=
  (join_windows (step := 48) (j := 13) w3013_0013_piece26 w3013_0013_piece27)

private theorem w3013_0014_piece28 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 28=true := by decide +kernel
private theorem w3013_0014_piece29 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 29=true := by decide +kernel
private theorem w3013_0014 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 14=true :=
  (join_windows (step := 48) (j := 14) w3013_0014_piece28 w3013_0014_piece29)

private theorem w3013_0015_piece30 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 30=true := by decide +kernel
private theorem w3013_0015_piece31 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 48 31=true := by decide +kernel
private theorem w3013_0015 : Machine.window 9 0 Numbers.base3013 PriceData.ledger3013 96 15=true :=
  (join_windows (step := 48) (j := 15) w3013_0015_piece30 w3013_0015_piece31)

theorem batch3013_0000 : Machine.batch 9 0 Numbers.base3013 PriceData.ledger3013 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3013_0000) w3013_0001) w3013_0002) w3013_0003) w3013_0004) w3013_0005) w3013_0006) w3013_0007) w3013_0008) w3013_0009) w3013_0010) w3013_0011) w3013_0012) w3013_0013) w3013_0014) w3013_0015)

end Levine.BookPair.IntegerChecks
