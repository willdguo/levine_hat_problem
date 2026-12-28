import Levine.BookPairNumbers.Part053
import Levine.BookPairPriceData.Part053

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

private theorem w2135_0000_piece0 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 0=true := by decide +kernel
private theorem w2135_0000_piece1 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 1=true := by decide +kernel
private theorem w2135_0000_piece2 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 2=true := by decide +kernel
private theorem w2135_0000_piece3 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 3=true := by decide +kernel
private theorem w2135_0000 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w2135_0000_piece0 w2135_0000_piece1) (join_windows (step := 24) (j := 1) w2135_0000_piece2 w2135_0000_piece3))

private theorem w2135_0001_piece4 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 4=true := by decide +kernel
private theorem w2135_0001_piece5 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 5=true := by decide +kernel
private theorem w2135_0001_piece6 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 6=true := by decide +kernel
private theorem w2135_0001_piece7 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 7=true := by decide +kernel
private theorem w2135_0001 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w2135_0001_piece4 w2135_0001_piece5) (join_windows (step := 24) (j := 3) w2135_0001_piece6 w2135_0001_piece7))

private theorem w2135_0002_piece8 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 8=true := by decide +kernel
private theorem w2135_0002_piece9 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 9=true := by decide +kernel
private theorem w2135_0002_piece10 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 10=true := by decide +kernel
private theorem w2135_0002_piece11 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 11=true := by decide +kernel
private theorem w2135_0002 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w2135_0002_piece8 w2135_0002_piece9) (join_windows (step := 24) (j := 5) w2135_0002_piece10 w2135_0002_piece11))

private theorem w2135_0003_piece12 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 12=true := by decide +kernel
private theorem w2135_0003_piece13 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 13=true := by decide +kernel
private theorem w2135_0003_piece14 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 14=true := by decide +kernel
private theorem w2135_0003_piece15 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 15=true := by decide +kernel
private theorem w2135_0003 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w2135_0003_piece12 w2135_0003_piece13) (join_windows (step := 24) (j := 7) w2135_0003_piece14 w2135_0003_piece15))

private theorem w2135_0004_piece16 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 16=true := by decide +kernel
private theorem w2135_0004_piece17 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 17=true := by decide +kernel
private theorem w2135_0004_piece18 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 18=true := by decide +kernel
private theorem w2135_0004_piece19 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 19=true := by decide +kernel
private theorem w2135_0004 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w2135_0004_piece16 w2135_0004_piece17) (join_windows (step := 24) (j := 9) w2135_0004_piece18 w2135_0004_piece19))

private theorem w2135_0005_piece20 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 20=true := by decide +kernel
private theorem w2135_0005_piece21 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 21=true := by decide +kernel
private theorem w2135_0005_piece22 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 22=true := by decide +kernel
private theorem w2135_0005_piece23 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 23=true := by decide +kernel
private theorem w2135_0005 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w2135_0005_piece20 w2135_0005_piece21) (join_windows (step := 24) (j := 11) w2135_0005_piece22 w2135_0005_piece23))

private theorem w2135_0006_piece24 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 24=true := by decide +kernel
private theorem w2135_0006_piece25 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 25=true := by decide +kernel
private theorem w2135_0006_piece26 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 26=true := by decide +kernel
private theorem w2135_0006_piece27 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 27=true := by decide +kernel
private theorem w2135_0006 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w2135_0006_piece24 w2135_0006_piece25) (join_windows (step := 24) (j := 13) w2135_0006_piece26 w2135_0006_piece27))

private theorem w2135_0007_piece28 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 28=true := by decide +kernel
private theorem w2135_0007_piece29 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 29=true := by decide +kernel
private theorem w2135_0007_piece30 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 30=true := by decide +kernel
private theorem w2135_0007_piece31 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 31=true := by decide +kernel
private theorem w2135_0007 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w2135_0007_piece28 w2135_0007_piece29) (join_windows (step := 24) (j := 15) w2135_0007_piece30 w2135_0007_piece31))

private theorem w2135_0008_piece32 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 32=true := by decide +kernel
private theorem w2135_0008_piece33 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 33=true := by decide +kernel
private theorem w2135_0008_piece34 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 34=true := by decide +kernel
private theorem w2135_0008_piece35 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 35=true := by decide +kernel
private theorem w2135_0008 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w2135_0008_piece32 w2135_0008_piece33) (join_windows (step := 24) (j := 17) w2135_0008_piece34 w2135_0008_piece35))

private theorem w2135_0009_piece36 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 36=true := by decide +kernel
private theorem w2135_0009_piece37 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 37=true := by decide +kernel
private theorem w2135_0009_piece38 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 38=true := by decide +kernel
private theorem w2135_0009_piece39 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 39=true := by decide +kernel
private theorem w2135_0009 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w2135_0009_piece36 w2135_0009_piece37) (join_windows (step := 24) (j := 19) w2135_0009_piece38 w2135_0009_piece39))

private theorem w2135_0010_piece40 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 40=true := by decide +kernel
private theorem w2135_0010_piece41 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 41=true := by decide +kernel
private theorem w2135_0010_piece42 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 42=true := by decide +kernel
private theorem w2135_0010_piece43 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 43=true := by decide +kernel
private theorem w2135_0010 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w2135_0010_piece40 w2135_0010_piece41) (join_windows (step := 24) (j := 21) w2135_0010_piece42 w2135_0010_piece43))

private theorem w2135_0011_piece44 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 44=true := by decide +kernel
private theorem w2135_0011_piece45 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 45=true := by decide +kernel
private theorem w2135_0011_piece46 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 46=true := by decide +kernel
private theorem w2135_0011_piece47 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 24 47=true := by decide +kernel
private theorem w2135_0011 : Machine.window 11 0 Numbers.base2135 PriceData.ledger2135 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w2135_0011_piece44 w2135_0011_piece45) (join_windows (step := 24) (j := 23) w2135_0011_piece46 w2135_0011_piece47))

theorem batch2135_0000 : Machine.batch 11 0 Numbers.base2135 PriceData.ledger2135 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2135_0000) w2135_0001) w2135_0002) w2135_0003) w2135_0004) w2135_0005) w2135_0006) w2135_0007) w2135_0008) w2135_0009) w2135_0010) w2135_0011)

private theorem w2043_0000_piece0 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 0=true := by decide +kernel
private theorem w2043_0000_piece1 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 1=true := by decide +kernel
private theorem w2043_0000 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 0=true :=
  (join_windows (step := 48) (j := 0) w2043_0000_piece0 w2043_0000_piece1)

private theorem w2043_0001_piece2 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 2=true := by decide +kernel
private theorem w2043_0001_piece3 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 3=true := by decide +kernel
private theorem w2043_0001 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 1=true :=
  (join_windows (step := 48) (j := 1) w2043_0001_piece2 w2043_0001_piece3)

private theorem w2043_0002_piece4 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 4=true := by decide +kernel
private theorem w2043_0002_piece5 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 5=true := by decide +kernel
private theorem w2043_0002 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 2=true :=
  (join_windows (step := 48) (j := 2) w2043_0002_piece4 w2043_0002_piece5)

private theorem w2043_0003_piece6 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 6=true := by decide +kernel
private theorem w2043_0003_piece7 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 7=true := by decide +kernel
private theorem w2043_0003 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 3=true :=
  (join_windows (step := 48) (j := 3) w2043_0003_piece6 w2043_0003_piece7)

private theorem w2043_0004_piece8 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 8=true := by decide +kernel
private theorem w2043_0004_piece9 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 9=true := by decide +kernel
private theorem w2043_0004 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 4=true :=
  (join_windows (step := 48) (j := 4) w2043_0004_piece8 w2043_0004_piece9)

private theorem w2043_0005_piece10 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 10=true := by decide +kernel
private theorem w2043_0005_piece11 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 11=true := by decide +kernel
private theorem w2043_0005 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 5=true :=
  (join_windows (step := 48) (j := 5) w2043_0005_piece10 w2043_0005_piece11)

private theorem w2043_0006_piece12 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 12=true := by decide +kernel
private theorem w2043_0006_piece13 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 13=true := by decide +kernel
private theorem w2043_0006 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 6=true :=
  (join_windows (step := 48) (j := 6) w2043_0006_piece12 w2043_0006_piece13)

private theorem w2043_0007_piece14 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 14=true := by decide +kernel
private theorem w2043_0007_piece15 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 15=true := by decide +kernel
private theorem w2043_0007 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 7=true :=
  (join_windows (step := 48) (j := 7) w2043_0007_piece14 w2043_0007_piece15)

private theorem w2043_0008_piece16 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 16=true := by decide +kernel
private theorem w2043_0008_piece17 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 17=true := by decide +kernel
private theorem w2043_0008 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 8=true :=
  (join_windows (step := 48) (j := 8) w2043_0008_piece16 w2043_0008_piece17)

private theorem w2043_0009_piece18 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 18=true := by decide +kernel
private theorem w2043_0009_piece19 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 19=true := by decide +kernel
private theorem w2043_0009 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 9=true :=
  (join_windows (step := 48) (j := 9) w2043_0009_piece18 w2043_0009_piece19)

private theorem w2043_0010_piece20 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 20=true := by decide +kernel
private theorem w2043_0010_piece21 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 21=true := by decide +kernel
private theorem w2043_0010 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 10=true :=
  (join_windows (step := 48) (j := 10) w2043_0010_piece20 w2043_0010_piece21)

private theorem w2043_0011_piece22 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 22=true := by decide +kernel
private theorem w2043_0011_piece23 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 23=true := by decide +kernel
private theorem w2043_0011 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 11=true :=
  (join_windows (step := 48) (j := 11) w2043_0011_piece22 w2043_0011_piece23)

private theorem w2043_0012_piece24 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 24=true := by decide +kernel
private theorem w2043_0012_piece25 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 48 25=true := by decide +kernel
private theorem w2043_0012 : Machine.window 10 0 Numbers.base2043 PriceData.ledger2043 96 12=true :=
  (join_windows (step := 48) (j := 12) w2043_0012_piece24 w2043_0012_piece25)

theorem batch2043_0000 : Machine.batch 10 0 Numbers.base2043 PriceData.ledger2043 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2043_0000) w2043_0001) w2043_0002) w2043_0003) w2043_0004) w2043_0005) w2043_0006) w2043_0007) w2043_0008) w2043_0009) w2043_0010) w2043_0011) w2043_0012)

private theorem w2048_0000_piece0 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 0=true := by decide +kernel
private theorem w2048_0000_piece1 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 1=true := by decide +kernel
private theorem w2048_0000 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 0=true :=
  (join_windows (step := 48) (j := 0) w2048_0000_piece0 w2048_0000_piece1)

private theorem w2048_0001_piece2 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 2=true := by decide +kernel
private theorem w2048_0001_piece3 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 3=true := by decide +kernel
private theorem w2048_0001 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 1=true :=
  (join_windows (step := 48) (j := 1) w2048_0001_piece2 w2048_0001_piece3)

private theorem w2048_0002_piece4 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 4=true := by decide +kernel
private theorem w2048_0002_piece5 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 5=true := by decide +kernel
private theorem w2048_0002 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 2=true :=
  (join_windows (step := 48) (j := 2) w2048_0002_piece4 w2048_0002_piece5)

private theorem w2048_0003_piece6 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 6=true := by decide +kernel
private theorem w2048_0003_piece7 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 7=true := by decide +kernel
private theorem w2048_0003 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 3=true :=
  (join_windows (step := 48) (j := 3) w2048_0003_piece6 w2048_0003_piece7)

private theorem w2048_0004_piece8 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 8=true := by decide +kernel
private theorem w2048_0004_piece9 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 9=true := by decide +kernel
private theorem w2048_0004 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 4=true :=
  (join_windows (step := 48) (j := 4) w2048_0004_piece8 w2048_0004_piece9)

private theorem w2048_0005_piece10 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 10=true := by decide +kernel
private theorem w2048_0005_piece11 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 11=true := by decide +kernel
private theorem w2048_0005 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 5=true :=
  (join_windows (step := 48) (j := 5) w2048_0005_piece10 w2048_0005_piece11)

private theorem w2048_0006_piece12 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 12=true := by decide +kernel
private theorem w2048_0006_piece13 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 13=true := by decide +kernel
private theorem w2048_0006 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 6=true :=
  (join_windows (step := 48) (j := 6) w2048_0006_piece12 w2048_0006_piece13)

private theorem w2048_0007_piece14 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 14=true := by decide +kernel
private theorem w2048_0007_piece15 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 15=true := by decide +kernel
private theorem w2048_0007 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 7=true :=
  (join_windows (step := 48) (j := 7) w2048_0007_piece14 w2048_0007_piece15)

private theorem w2048_0008_piece16 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 16=true := by decide +kernel
private theorem w2048_0008_piece17 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 17=true := by decide +kernel
private theorem w2048_0008 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 8=true :=
  (join_windows (step := 48) (j := 8) w2048_0008_piece16 w2048_0008_piece17)

private theorem w2048_0009_piece18 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 18=true := by decide +kernel
private theorem w2048_0009_piece19 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 19=true := by decide +kernel
private theorem w2048_0009 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 9=true :=
  (join_windows (step := 48) (j := 9) w2048_0009_piece18 w2048_0009_piece19)

private theorem w2048_0010_piece20 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 20=true := by decide +kernel
private theorem w2048_0010_piece21 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 21=true := by decide +kernel
private theorem w2048_0010 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 10=true :=
  (join_windows (step := 48) (j := 10) w2048_0010_piece20 w2048_0010_piece21)

private theorem w2048_0011_piece22 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 22=true := by decide +kernel
private theorem w2048_0011_piece23 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 23=true := by decide +kernel
private theorem w2048_0011 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 11=true :=
  (join_windows (step := 48) (j := 11) w2048_0011_piece22 w2048_0011_piece23)

private theorem w2048_0012_piece24 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 24=true := by decide +kernel
private theorem w2048_0012_piece25 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 25=true := by decide +kernel
private theorem w2048_0012 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 12=true :=
  (join_windows (step := 48) (j := 12) w2048_0012_piece24 w2048_0012_piece25)

private theorem w2048_0013_piece26 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 26=true := by decide +kernel
private theorem w2048_0013_piece27 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 27=true := by decide +kernel
private theorem w2048_0013 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 13=true :=
  (join_windows (step := 48) (j := 13) w2048_0013_piece26 w2048_0013_piece27)

private theorem w2048_0014_piece28 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 28=true := by decide +kernel
private theorem w2048_0014_piece29 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 48 29=true := by decide +kernel
private theorem w2048_0014 : Machine.window 10 0 Numbers.base2048 PriceData.ledger2048 96 14=true :=
  (join_windows (step := 48) (j := 14) w2048_0014_piece28 w2048_0014_piece29)

theorem batch2048_0000 : Machine.batch 10 0 Numbers.base2048 PriceData.ledger2048 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2048_0000) w2048_0001) w2048_0002) w2048_0003) w2048_0004) w2048_0005) w2048_0006) w2048_0007) w2048_0008) w2048_0009) w2048_0010) w2048_0011) w2048_0012) w2048_0013) w2048_0014)

end Levine.BookPair.IntegerChecks
