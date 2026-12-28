import Levine.BookPairNumbers.Part027
import Levine.BookPairPriceData.Part027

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

private theorem w0203_0000_piece0 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 0=true := by decide +kernel
private theorem w0203_0000_piece1 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 1=true := by decide +kernel
private theorem w0203_0000 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 0=true :=
  (join_windows (step := 48) (j := 0) w0203_0000_piece0 w0203_0000_piece1)

private theorem w0203_0001_piece2 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 2=true := by decide +kernel
private theorem w0203_0001_piece3 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 3=true := by decide +kernel
private theorem w0203_0001 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 1=true :=
  (join_windows (step := 48) (j := 1) w0203_0001_piece2 w0203_0001_piece3)

private theorem w0203_0002_piece4 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 4=true := by decide +kernel
private theorem w0203_0002_piece5 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 5=true := by decide +kernel
private theorem w0203_0002 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 2=true :=
  (join_windows (step := 48) (j := 2) w0203_0002_piece4 w0203_0002_piece5)

private theorem w0203_0003_piece6 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 6=true := by decide +kernel
private theorem w0203_0003_piece7 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 7=true := by decide +kernel
private theorem w0203_0003 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 3=true :=
  (join_windows (step := 48) (j := 3) w0203_0003_piece6 w0203_0003_piece7)

private theorem w0203_0004_piece8 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 8=true := by decide +kernel
private theorem w0203_0004_piece9 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 9=true := by decide +kernel
private theorem w0203_0004 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 4=true :=
  (join_windows (step := 48) (j := 4) w0203_0004_piece8 w0203_0004_piece9)

private theorem w0203_0005_piece10 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 10=true := by decide +kernel
private theorem w0203_0005_piece11 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 11=true := by decide +kernel
private theorem w0203_0005 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 5=true :=
  (join_windows (step := 48) (j := 5) w0203_0005_piece10 w0203_0005_piece11)

private theorem w0203_0006_piece12 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 12=true := by decide +kernel
private theorem w0203_0006_piece13 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 13=true := by decide +kernel
private theorem w0203_0006 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 6=true :=
  (join_windows (step := 48) (j := 6) w0203_0006_piece12 w0203_0006_piece13)

private theorem w0203_0007_piece14 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 14=true := by decide +kernel
private theorem w0203_0007_piece15 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 15=true := by decide +kernel
private theorem w0203_0007 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 7=true :=
  (join_windows (step := 48) (j := 7) w0203_0007_piece14 w0203_0007_piece15)

private theorem w0203_0008_piece16 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 16=true := by decide +kernel
private theorem w0203_0008_piece17 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 17=true := by decide +kernel
private theorem w0203_0008 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 8=true :=
  (join_windows (step := 48) (j := 8) w0203_0008_piece16 w0203_0008_piece17)

private theorem w0203_0009_piece18 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 18=true := by decide +kernel
private theorem w0203_0009_piece19 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 48 19=true := by decide +kernel
private theorem w0203_0009 : Machine.window 10 0 Numbers.base0203 PriceData.ledger0203 96 9=true :=
  (join_windows (step := 48) (j := 9) w0203_0009_piece18 w0203_0009_piece19)

theorem batch0203_0000 : Machine.batch 10 0 Numbers.base0203 PriceData.ledger0203 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0203_0000) w0203_0001) w0203_0002) w0203_0003) w0203_0004) w0203_0005) w0203_0006) w0203_0007) w0203_0008) w0203_0009)

private theorem w0204_0000_piece0 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 0=true := by decide +kernel
private theorem w0204_0000_piece1 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 1=true := by decide +kernel
private theorem w0204_0000_piece2 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 2=true := by decide +kernel
private theorem w0204_0000_piece3 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 3=true := by decide +kernel
private theorem w0204_0000 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0204_0000_piece0 w0204_0000_piece1) (join_windows (step := 24) (j := 1) w0204_0000_piece2 w0204_0000_piece3))

private theorem w0204_0001_piece4 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 4=true := by decide +kernel
private theorem w0204_0001_piece5 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 5=true := by decide +kernel
private theorem w0204_0001_piece6 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 6=true := by decide +kernel
private theorem w0204_0001_piece7 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 7=true := by decide +kernel
private theorem w0204_0001 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0204_0001_piece4 w0204_0001_piece5) (join_windows (step := 24) (j := 3) w0204_0001_piece6 w0204_0001_piece7))

private theorem w0204_0002_piece8 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 8=true := by decide +kernel
private theorem w0204_0002_piece9 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 9=true := by decide +kernel
private theorem w0204_0002_piece10 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 10=true := by decide +kernel
private theorem w0204_0002_piece11 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 11=true := by decide +kernel
private theorem w0204_0002 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0204_0002_piece8 w0204_0002_piece9) (join_windows (step := 24) (j := 5) w0204_0002_piece10 w0204_0002_piece11))

private theorem w0204_0003_piece12 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 12=true := by decide +kernel
private theorem w0204_0003_piece13 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 13=true := by decide +kernel
private theorem w0204_0003_piece14 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 14=true := by decide +kernel
private theorem w0204_0003_piece15 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 15=true := by decide +kernel
private theorem w0204_0003 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0204_0003_piece12 w0204_0003_piece13) (join_windows (step := 24) (j := 7) w0204_0003_piece14 w0204_0003_piece15))

private theorem w0204_0004_piece16 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 16=true := by decide +kernel
private theorem w0204_0004_piece17 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 17=true := by decide +kernel
private theorem w0204_0004_piece18 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 18=true := by decide +kernel
private theorem w0204_0004_piece19 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 19=true := by decide +kernel
private theorem w0204_0004 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0204_0004_piece16 w0204_0004_piece17) (join_windows (step := 24) (j := 9) w0204_0004_piece18 w0204_0004_piece19))

private theorem w0204_0005_piece20 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 20=true := by decide +kernel
private theorem w0204_0005_piece21 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 21=true := by decide +kernel
private theorem w0204_0005_piece22 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 22=true := by decide +kernel
private theorem w0204_0005_piece23 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 23=true := by decide +kernel
private theorem w0204_0005 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0204_0005_piece20 w0204_0005_piece21) (join_windows (step := 24) (j := 11) w0204_0005_piece22 w0204_0005_piece23))

private theorem w0204_0006_piece24 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 24=true := by decide +kernel
private theorem w0204_0006_piece25 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 25=true := by decide +kernel
private theorem w0204_0006_piece26 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 26=true := by decide +kernel
private theorem w0204_0006_piece27 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 27=true := by decide +kernel
private theorem w0204_0006 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0204_0006_piece24 w0204_0006_piece25) (join_windows (step := 24) (j := 13) w0204_0006_piece26 w0204_0006_piece27))

private theorem w0204_0007_piece28 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 28=true := by decide +kernel
private theorem w0204_0007_piece29 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 29=true := by decide +kernel
private theorem w0204_0007_piece30 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 30=true := by decide +kernel
private theorem w0204_0007_piece31 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 31=true := by decide +kernel
private theorem w0204_0007 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0204_0007_piece28 w0204_0007_piece29) (join_windows (step := 24) (j := 15) w0204_0007_piece30 w0204_0007_piece31))

private theorem w0204_0008_piece32 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 32=true := by decide +kernel
private theorem w0204_0008_piece33 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 33=true := by decide +kernel
private theorem w0204_0008_piece34 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 34=true := by decide +kernel
private theorem w0204_0008_piece35 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 35=true := by decide +kernel
private theorem w0204_0008 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0204_0008_piece32 w0204_0008_piece33) (join_windows (step := 24) (j := 17) w0204_0008_piece34 w0204_0008_piece35))

private theorem w0204_0009_piece36 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 36=true := by decide +kernel
private theorem w0204_0009_piece37 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 37=true := by decide +kernel
private theorem w0204_0009_piece38 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 38=true := by decide +kernel
private theorem w0204_0009_piece39 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 39=true := by decide +kernel
private theorem w0204_0009 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0204_0009_piece36 w0204_0009_piece37) (join_windows (step := 24) (j := 19) w0204_0009_piece38 w0204_0009_piece39))

private theorem w0204_0010_piece40 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 40=true := by decide +kernel
private theorem w0204_0010_piece41 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 41=true := by decide +kernel
private theorem w0204_0010_piece42 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 42=true := by decide +kernel
private theorem w0204_0010_piece43 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 43=true := by decide +kernel
private theorem w0204_0010 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0204_0010_piece40 w0204_0010_piece41) (join_windows (step := 24) (j := 21) w0204_0010_piece42 w0204_0010_piece43))

private theorem w0204_0011_piece44 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 44=true := by decide +kernel
private theorem w0204_0011_piece45 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 45=true := by decide +kernel
private theorem w0204_0011_piece46 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 46=true := by decide +kernel
private theorem w0204_0011_piece47 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 24 47=true := by decide +kernel
private theorem w0204_0011 : Machine.window 11 0 Numbers.base0204 PriceData.ledger0204 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0204_0011_piece44 w0204_0011_piece45) (join_windows (step := 24) (j := 23) w0204_0011_piece46 w0204_0011_piece47))

theorem batch0204_0000 : Machine.batch 11 0 Numbers.base0204 PriceData.ledger0204 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0204_0000) w0204_0001) w0204_0002) w0204_0003) w0204_0004) w0204_0005) w0204_0006) w0204_0007) w0204_0008) w0204_0009) w0204_0010) w0204_0011)

private theorem w0201_0000_piece0 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 0=true := by decide +kernel
private theorem w0201_0000_piece1 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 1=true := by decide +kernel
private theorem w0201_0000_piece2 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 2=true := by decide +kernel
private theorem w0201_0000_piece3 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 3=true := by decide +kernel
private theorem w0201_0000 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0201_0000_piece0 w0201_0000_piece1) (join_windows (step := 24) (j := 1) w0201_0000_piece2 w0201_0000_piece3))

private theorem w0201_0001_piece4 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 4=true := by decide +kernel
private theorem w0201_0001_piece5 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 5=true := by decide +kernel
private theorem w0201_0001_piece6 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 6=true := by decide +kernel
private theorem w0201_0001_piece7 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 7=true := by decide +kernel
private theorem w0201_0001 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0201_0001_piece4 w0201_0001_piece5) (join_windows (step := 24) (j := 3) w0201_0001_piece6 w0201_0001_piece7))

private theorem w0201_0002_piece8 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 8=true := by decide +kernel
private theorem w0201_0002_piece9 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 9=true := by decide +kernel
private theorem w0201_0002_piece10 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 10=true := by decide +kernel
private theorem w0201_0002_piece11 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 11=true := by decide +kernel
private theorem w0201_0002 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0201_0002_piece8 w0201_0002_piece9) (join_windows (step := 24) (j := 5) w0201_0002_piece10 w0201_0002_piece11))

private theorem w0201_0003_piece12 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 12=true := by decide +kernel
private theorem w0201_0003_piece13 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 13=true := by decide +kernel
private theorem w0201_0003_piece14 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 14=true := by decide +kernel
private theorem w0201_0003_piece15 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 15=true := by decide +kernel
private theorem w0201_0003 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0201_0003_piece12 w0201_0003_piece13) (join_windows (step := 24) (j := 7) w0201_0003_piece14 w0201_0003_piece15))

private theorem w0201_0004_piece16 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 16=true := by decide +kernel
private theorem w0201_0004_piece17 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 17=true := by decide +kernel
private theorem w0201_0004_piece18 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 18=true := by decide +kernel
private theorem w0201_0004_piece19 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 19=true := by decide +kernel
private theorem w0201_0004 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0201_0004_piece16 w0201_0004_piece17) (join_windows (step := 24) (j := 9) w0201_0004_piece18 w0201_0004_piece19))

private theorem w0201_0005_piece20 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 20=true := by decide +kernel
private theorem w0201_0005_piece21 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 21=true := by decide +kernel
private theorem w0201_0005_piece22 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 22=true := by decide +kernel
private theorem w0201_0005_piece23 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 23=true := by decide +kernel
private theorem w0201_0005 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0201_0005_piece20 w0201_0005_piece21) (join_windows (step := 24) (j := 11) w0201_0005_piece22 w0201_0005_piece23))

private theorem w0201_0006_piece24 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 24=true := by decide +kernel
private theorem w0201_0006_piece25 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 25=true := by decide +kernel
private theorem w0201_0006_piece26 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 26=true := by decide +kernel
private theorem w0201_0006_piece27 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 27=true := by decide +kernel
private theorem w0201_0006 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0201_0006_piece24 w0201_0006_piece25) (join_windows (step := 24) (j := 13) w0201_0006_piece26 w0201_0006_piece27))

private theorem w0201_0007_piece28 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 28=true := by decide +kernel
private theorem w0201_0007_piece29 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 29=true := by decide +kernel
private theorem w0201_0007_piece30 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 30=true := by decide +kernel
private theorem w0201_0007_piece31 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 31=true := by decide +kernel
private theorem w0201_0007 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0201_0007_piece28 w0201_0007_piece29) (join_windows (step := 24) (j := 15) w0201_0007_piece30 w0201_0007_piece31))

private theorem w0201_0008_piece32 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 32=true := by decide +kernel
private theorem w0201_0008_piece33 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 33=true := by decide +kernel
private theorem w0201_0008_piece34 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 34=true := by decide +kernel
private theorem w0201_0008_piece35 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 35=true := by decide +kernel
private theorem w0201_0008 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0201_0008_piece32 w0201_0008_piece33) (join_windows (step := 24) (j := 17) w0201_0008_piece34 w0201_0008_piece35))

private theorem w0201_0009_piece36 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 36=true := by decide +kernel
private theorem w0201_0009_piece37 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 37=true := by decide +kernel
private theorem w0201_0009_piece38 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 38=true := by decide +kernel
private theorem w0201_0009_piece39 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 39=true := by decide +kernel
private theorem w0201_0009 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0201_0009_piece36 w0201_0009_piece37) (join_windows (step := 24) (j := 19) w0201_0009_piece38 w0201_0009_piece39))

private theorem w0201_0010_piece40 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 40=true := by decide +kernel
private theorem w0201_0010_piece41 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 41=true := by decide +kernel
private theorem w0201_0010_piece42 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 42=true := by decide +kernel
private theorem w0201_0010_piece43 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 43=true := by decide +kernel
private theorem w0201_0010 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0201_0010_piece40 w0201_0010_piece41) (join_windows (step := 24) (j := 21) w0201_0010_piece42 w0201_0010_piece43))

private theorem w0201_0011_piece44 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 44=true := by decide +kernel
private theorem w0201_0011_piece45 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 45=true := by decide +kernel
private theorem w0201_0011_piece46 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 46=true := by decide +kernel
private theorem w0201_0011_piece47 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 24 47=true := by decide +kernel
private theorem w0201_0011 : Machine.window 11 0 Numbers.base0201 PriceData.ledger0201 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0201_0011_piece44 w0201_0011_piece45) (join_windows (step := 24) (j := 23) w0201_0011_piece46 w0201_0011_piece47))

theorem batch0201_0000 : Machine.batch 11 0 Numbers.base0201 PriceData.ledger0201 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0201_0000) w0201_0001) w0201_0002) w0201_0003) w0201_0004) w0201_0005) w0201_0006) w0201_0007) w0201_0008) w0201_0009) w0201_0010) w0201_0011)

private theorem w0205_0000_piece0 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 0=true := by decide +kernel
private theorem w0205_0000_piece1 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 1=true := by decide +kernel
private theorem w0205_0000_piece2 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 2=true := by decide +kernel
private theorem w0205_0000_piece3 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 3=true := by decide +kernel
private theorem w0205_0000_piece4 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 4=true := by decide +kernel
private theorem w0205_0000_piece5 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 5=true := by decide +kernel
private theorem w0205_0000_piece6 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 6=true := by decide +kernel
private theorem w0205_0000_piece7 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 7=true := by decide +kernel
private theorem w0205_0000 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0205_0000_piece0 w0205_0000_piece1) (join_windows (step := 12) (j := 1) w0205_0000_piece2 w0205_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0205_0000_piece4 w0205_0000_piece5) (join_windows (step := 12) (j := 3) w0205_0000_piece6 w0205_0000_piece7)))

private theorem w0205_0001_piece8 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 8=true := by decide +kernel
private theorem w0205_0001_piece9 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 9=true := by decide +kernel
private theorem w0205_0001_piece10 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 10=true := by decide +kernel
private theorem w0205_0001_piece11 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 11=true := by decide +kernel
private theorem w0205_0001_piece12 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 12=true := by decide +kernel
private theorem w0205_0001_piece13 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 13=true := by decide +kernel
private theorem w0205_0001_piece14 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 14=true := by decide +kernel
private theorem w0205_0001_piece15 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 15=true := by decide +kernel
private theorem w0205_0001 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0205_0001_piece8 w0205_0001_piece9) (join_windows (step := 12) (j := 5) w0205_0001_piece10 w0205_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0205_0001_piece12 w0205_0001_piece13) (join_windows (step := 12) (j := 7) w0205_0001_piece14 w0205_0001_piece15)))

private theorem w0205_0002_piece16 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 16=true := by decide +kernel
private theorem w0205_0002_piece17 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 17=true := by decide +kernel
private theorem w0205_0002_piece18 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 18=true := by decide +kernel
private theorem w0205_0002_piece19 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 19=true := by decide +kernel
private theorem w0205_0002_piece20 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 20=true := by decide +kernel
private theorem w0205_0002_piece21 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 21=true := by decide +kernel
private theorem w0205_0002_piece22 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 22=true := by decide +kernel
private theorem w0205_0002_piece23 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 23=true := by decide +kernel
private theorem w0205_0002 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0205_0002_piece16 w0205_0002_piece17) (join_windows (step := 12) (j := 9) w0205_0002_piece18 w0205_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0205_0002_piece20 w0205_0002_piece21) (join_windows (step := 12) (j := 11) w0205_0002_piece22 w0205_0002_piece23)))

private theorem w0205_0003_piece24 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 24=true := by decide +kernel
private theorem w0205_0003_piece25 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 25=true := by decide +kernel
private theorem w0205_0003_piece26 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 26=true := by decide +kernel
private theorem w0205_0003_piece27 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 27=true := by decide +kernel
private theorem w0205_0003_piece28 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 28=true := by decide +kernel
private theorem w0205_0003_piece29 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 29=true := by decide +kernel
private theorem w0205_0003_piece30 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 30=true := by decide +kernel
private theorem w0205_0003_piece31 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 31=true := by decide +kernel
private theorem w0205_0003 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0205_0003_piece24 w0205_0003_piece25) (join_windows (step := 12) (j := 13) w0205_0003_piece26 w0205_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0205_0003_piece28 w0205_0003_piece29) (join_windows (step := 12) (j := 15) w0205_0003_piece30 w0205_0003_piece31)))

private theorem w0205_0004_piece32 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 32=true := by decide +kernel
private theorem w0205_0004_piece33 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 33=true := by decide +kernel
private theorem w0205_0004_piece34 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 34=true := by decide +kernel
private theorem w0205_0004_piece35 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 35=true := by decide +kernel
private theorem w0205_0004_piece36 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 36=true := by decide +kernel
private theorem w0205_0004_piece37 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 37=true := by decide +kernel
private theorem w0205_0004_piece38 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 38=true := by decide +kernel
private theorem w0205_0004_piece39 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 39=true := by decide +kernel
private theorem w0205_0004 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0205_0004_piece32 w0205_0004_piece33) (join_windows (step := 12) (j := 17) w0205_0004_piece34 w0205_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0205_0004_piece36 w0205_0004_piece37) (join_windows (step := 12) (j := 19) w0205_0004_piece38 w0205_0004_piece39)))

private theorem w0205_0005_piece40 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 40=true := by decide +kernel
private theorem w0205_0005_piece41 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 41=true := by decide +kernel
private theorem w0205_0005_piece42 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 42=true := by decide +kernel
private theorem w0205_0005_piece43 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 43=true := by decide +kernel
private theorem w0205_0005_piece44 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 44=true := by decide +kernel
private theorem w0205_0005_piece45 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 45=true := by decide +kernel
private theorem w0205_0005_piece46 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 46=true := by decide +kernel
private theorem w0205_0005_piece47 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 47=true := by decide +kernel
private theorem w0205_0005 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0205_0005_piece40 w0205_0005_piece41) (join_windows (step := 12) (j := 21) w0205_0005_piece42 w0205_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0205_0005_piece44 w0205_0005_piece45) (join_windows (step := 12) (j := 23) w0205_0005_piece46 w0205_0005_piece47)))

private theorem w0205_0006_piece48 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 48=true := by decide +kernel
private theorem w0205_0006_piece49 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 49=true := by decide +kernel
private theorem w0205_0006_piece50 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 50=true := by decide +kernel
private theorem w0205_0006_piece51 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 51=true := by decide +kernel
private theorem w0205_0006_piece52 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 52=true := by decide +kernel
private theorem w0205_0006_piece53 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 53=true := by decide +kernel
private theorem w0205_0006_piece54 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 54=true := by decide +kernel
private theorem w0205_0006_piece55 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 55=true := by decide +kernel
private theorem w0205_0006 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0205_0006_piece48 w0205_0006_piece49) (join_windows (step := 12) (j := 25) w0205_0006_piece50 w0205_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0205_0006_piece52 w0205_0006_piece53) (join_windows (step := 12) (j := 27) w0205_0006_piece54 w0205_0006_piece55)))

private theorem w0205_0007_piece56 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 56=true := by decide +kernel
private theorem w0205_0007_piece57 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 57=true := by decide +kernel
private theorem w0205_0007_piece58 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 58=true := by decide +kernel
private theorem w0205_0007_piece59 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 59=true := by decide +kernel
private theorem w0205_0007_piece60 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 60=true := by decide +kernel
private theorem w0205_0007_piece61 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 61=true := by decide +kernel
private theorem w0205_0007_piece62 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 62=true := by decide +kernel
private theorem w0205_0007_piece63 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 63=true := by decide +kernel
private theorem w0205_0007 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0205_0007_piece56 w0205_0007_piece57) (join_windows (step := 12) (j := 29) w0205_0007_piece58 w0205_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0205_0007_piece60 w0205_0007_piece61) (join_windows (step := 12) (j := 31) w0205_0007_piece62 w0205_0007_piece63)))

private theorem w0205_0008_piece64 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 64=true := by decide +kernel
private theorem w0205_0008_piece65 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 65=true := by decide +kernel
private theorem w0205_0008_piece66 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 66=true := by decide +kernel
private theorem w0205_0008_piece67 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 67=true := by decide +kernel
private theorem w0205_0008_piece68 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 68=true := by decide +kernel
private theorem w0205_0008_piece69 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 69=true := by decide +kernel
private theorem w0205_0008_piece70 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 70=true := by decide +kernel
private theorem w0205_0008_piece71 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 71=true := by decide +kernel
private theorem w0205_0008 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0205_0008_piece64 w0205_0008_piece65) (join_windows (step := 12) (j := 33) w0205_0008_piece66 w0205_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0205_0008_piece68 w0205_0008_piece69) (join_windows (step := 12) (j := 35) w0205_0008_piece70 w0205_0008_piece71)))

private theorem w0205_0009_piece72 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 72=true := by decide +kernel
private theorem w0205_0009_piece73 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 73=true := by decide +kernel
private theorem w0205_0009_piece74 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 74=true := by decide +kernel
private theorem w0205_0009_piece75 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 75=true := by decide +kernel
private theorem w0205_0009_piece76 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 76=true := by decide +kernel
private theorem w0205_0009_piece77 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 77=true := by decide +kernel
private theorem w0205_0009_piece78 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 78=true := by decide +kernel
private theorem w0205_0009_piece79 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 79=true := by decide +kernel
private theorem w0205_0009 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0205_0009_piece72 w0205_0009_piece73) (join_windows (step := 12) (j := 37) w0205_0009_piece74 w0205_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0205_0009_piece76 w0205_0009_piece77) (join_windows (step := 12) (j := 39) w0205_0009_piece78 w0205_0009_piece79)))

private theorem w0205_0010_piece80 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 80=true := by decide +kernel
private theorem w0205_0010_piece81 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 81=true := by decide +kernel
private theorem w0205_0010_piece82 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 82=true := by decide +kernel
private theorem w0205_0010_piece83 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 83=true := by decide +kernel
private theorem w0205_0010_piece84 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 84=true := by decide +kernel
private theorem w0205_0010_piece85 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 85=true := by decide +kernel
private theorem w0205_0010_piece86 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 86=true := by decide +kernel
private theorem w0205_0010_piece87 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 87=true := by decide +kernel
private theorem w0205_0010 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0205_0010_piece80 w0205_0010_piece81) (join_windows (step := 12) (j := 41) w0205_0010_piece82 w0205_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0205_0010_piece84 w0205_0010_piece85) (join_windows (step := 12) (j := 43) w0205_0010_piece86 w0205_0010_piece87)))

private theorem w0205_0011_piece88 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 88=true := by decide +kernel
private theorem w0205_0011_piece89 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 89=true := by decide +kernel
private theorem w0205_0011_piece90 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 90=true := by decide +kernel
private theorem w0205_0011_piece91 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 91=true := by decide +kernel
private theorem w0205_0011_piece92 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 92=true := by decide +kernel
private theorem w0205_0011_piece93 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 93=true := by decide +kernel
private theorem w0205_0011_piece94 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 94=true := by decide +kernel
private theorem w0205_0011_piece95 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 95=true := by decide +kernel
private theorem w0205_0011 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0205_0011_piece88 w0205_0011_piece89) (join_windows (step := 12) (j := 45) w0205_0011_piece90 w0205_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0205_0011_piece92 w0205_0011_piece93) (join_windows (step := 12) (j := 47) w0205_0011_piece94 w0205_0011_piece95)))

private theorem w0205_0012_piece96 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 96=true := by decide +kernel
private theorem w0205_0012_piece97 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 97=true := by decide +kernel
private theorem w0205_0012_piece98 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 98=true := by decide +kernel
private theorem w0205_0012_piece99 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 99=true := by decide +kernel
private theorem w0205_0012_piece100 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 100=true := by decide +kernel
private theorem w0205_0012_piece101 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 101=true := by decide +kernel
private theorem w0205_0012_piece102 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 102=true := by decide +kernel
private theorem w0205_0012_piece103 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 103=true := by decide +kernel
private theorem w0205_0012 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0205_0012_piece96 w0205_0012_piece97) (join_windows (step := 12) (j := 49) w0205_0012_piece98 w0205_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0205_0012_piece100 w0205_0012_piece101) (join_windows (step := 12) (j := 51) w0205_0012_piece102 w0205_0012_piece103)))

private theorem w0205_0013_piece104 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 104=true := by decide +kernel
private theorem w0205_0013_piece105 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 105=true := by decide +kernel
private theorem w0205_0013_piece106 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 106=true := by decide +kernel
private theorem w0205_0013_piece107 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 107=true := by decide +kernel
private theorem w0205_0013_piece108 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 108=true := by decide +kernel
private theorem w0205_0013_piece109 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 109=true := by decide +kernel
private theorem w0205_0013_piece110 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 110=true := by decide +kernel
private theorem w0205_0013_piece111 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 12 111=true := by decide +kernel
private theorem w0205_0013 : Machine.window 12 0 Numbers.base0205 PriceData.ledger0205 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0205_0013_piece104 w0205_0013_piece105) (join_windows (step := 12) (j := 53) w0205_0013_piece106 w0205_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0205_0013_piece108 w0205_0013_piece109) (join_windows (step := 12) (j := 55) w0205_0013_piece110 w0205_0013_piece111)))

theorem batch0205_0000 : Machine.batch 12 0 Numbers.base0205 PriceData.ledger0205 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0205_0000) w0205_0001) w0205_0002) w0205_0003) w0205_0004) w0205_0005) w0205_0006) w0205_0007) w0205_0008) w0205_0009) w0205_0010) w0205_0011) w0205_0012) w0205_0013)

private theorem w0202_0000_piece0 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 0=true := by decide +kernel
private theorem w0202_0000_piece1 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 1=true := by decide +kernel
private theorem w0202_0000 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 0=true :=
  (join_windows (step := 48) (j := 0) w0202_0000_piece0 w0202_0000_piece1)

private theorem w0202_0001_piece2 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 2=true := by decide +kernel
private theorem w0202_0001_piece3 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 3=true := by decide +kernel
private theorem w0202_0001 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 1=true :=
  (join_windows (step := 48) (j := 1) w0202_0001_piece2 w0202_0001_piece3)

private theorem w0202_0002_piece4 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 4=true := by decide +kernel
private theorem w0202_0002_piece5 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 5=true := by decide +kernel
private theorem w0202_0002 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 2=true :=
  (join_windows (step := 48) (j := 2) w0202_0002_piece4 w0202_0002_piece5)

private theorem w0202_0003_piece6 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 6=true := by decide +kernel
private theorem w0202_0003_piece7 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 7=true := by decide +kernel
private theorem w0202_0003 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 3=true :=
  (join_windows (step := 48) (j := 3) w0202_0003_piece6 w0202_0003_piece7)

private theorem w0202_0004_piece8 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 8=true := by decide +kernel
private theorem w0202_0004_piece9 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 9=true := by decide +kernel
private theorem w0202_0004 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 4=true :=
  (join_windows (step := 48) (j := 4) w0202_0004_piece8 w0202_0004_piece9)

private theorem w0202_0005_piece10 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 10=true := by decide +kernel
private theorem w0202_0005_piece11 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 11=true := by decide +kernel
private theorem w0202_0005 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 5=true :=
  (join_windows (step := 48) (j := 5) w0202_0005_piece10 w0202_0005_piece11)

private theorem w0202_0006_piece12 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 12=true := by decide +kernel
private theorem w0202_0006_piece13 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 13=true := by decide +kernel
private theorem w0202_0006 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 6=true :=
  (join_windows (step := 48) (j := 6) w0202_0006_piece12 w0202_0006_piece13)

private theorem w0202_0007_piece14 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 14=true := by decide +kernel
private theorem w0202_0007_piece15 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 15=true := by decide +kernel
private theorem w0202_0007 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 7=true :=
  (join_windows (step := 48) (j := 7) w0202_0007_piece14 w0202_0007_piece15)

private theorem w0202_0008_piece16 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 16=true := by decide +kernel
private theorem w0202_0008_piece17 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 17=true := by decide +kernel
private theorem w0202_0008 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 8=true :=
  (join_windows (step := 48) (j := 8) w0202_0008_piece16 w0202_0008_piece17)

private theorem w0202_0009_piece18 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 18=true := by decide +kernel
private theorem w0202_0009_piece19 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 19=true := by decide +kernel
private theorem w0202_0009 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 9=true :=
  (join_windows (step := 48) (j := 9) w0202_0009_piece18 w0202_0009_piece19)

private theorem w0202_0010_piece20 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 20=true := by decide +kernel
private theorem w0202_0010_piece21 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 21=true := by decide +kernel
private theorem w0202_0010 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 10=true :=
  (join_windows (step := 48) (j := 10) w0202_0010_piece20 w0202_0010_piece21)

private theorem w0202_0011_piece22 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 22=true := by decide +kernel
private theorem w0202_0011_piece23 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 23=true := by decide +kernel
private theorem w0202_0011 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 11=true :=
  (join_windows (step := 48) (j := 11) w0202_0011_piece22 w0202_0011_piece23)

private theorem w0202_0012_piece24 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 24=true := by decide +kernel
private theorem w0202_0012_piece25 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 25=true := by decide +kernel
private theorem w0202_0012 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 12=true :=
  (join_windows (step := 48) (j := 12) w0202_0012_piece24 w0202_0012_piece25)

private theorem w0202_0013_piece26 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 26=true := by decide +kernel
private theorem w0202_0013_piece27 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 27=true := by decide +kernel
private theorem w0202_0013 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 13=true :=
  (join_windows (step := 48) (j := 13) w0202_0013_piece26 w0202_0013_piece27)

private theorem w0202_0014_piece28 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 28=true := by decide +kernel
private theorem w0202_0014_piece29 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 48 29=true := by decide +kernel
private theorem w0202_0014 : Machine.window 10 0 Numbers.base0202 PriceData.ledger0202 96 14=true :=
  (join_windows (step := 48) (j := 14) w0202_0014_piece28 w0202_0014_piece29)

theorem batch0202_0000 : Machine.batch 10 0 Numbers.base0202 PriceData.ledger0202 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0202_0000) w0202_0001) w0202_0002) w0202_0003) w0202_0004) w0202_0005) w0202_0006) w0202_0007) w0202_0008) w0202_0009) w0202_0010) w0202_0011) w0202_0012) w0202_0013) w0202_0014)

end Levine.BookPair.IntegerChecks
