import Levine.BookPairNumbers.Part019
import Levine.BookPairPriceData.Part019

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

private theorem w0087_0000_piece0 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 0=true := by decide +kernel
private theorem w0087_0000_piece1 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 1=true := by decide +kernel
private theorem w0087_0000 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 0=true :=
  (join_windows (step := 48) (j := 0) w0087_0000_piece0 w0087_0000_piece1)

private theorem w0087_0001_piece2 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 2=true := by decide +kernel
private theorem w0087_0001_piece3 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 3=true := by decide +kernel
private theorem w0087_0001 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 1=true :=
  (join_windows (step := 48) (j := 1) w0087_0001_piece2 w0087_0001_piece3)

private theorem w0087_0002_piece4 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 4=true := by decide +kernel
private theorem w0087_0002_piece5 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 5=true := by decide +kernel
private theorem w0087_0002 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 2=true :=
  (join_windows (step := 48) (j := 2) w0087_0002_piece4 w0087_0002_piece5)

private theorem w0087_0003_piece6 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 6=true := by decide +kernel
private theorem w0087_0003_piece7 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 7=true := by decide +kernel
private theorem w0087_0003 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 3=true :=
  (join_windows (step := 48) (j := 3) w0087_0003_piece6 w0087_0003_piece7)

private theorem w0087_0004_piece8 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 8=true := by decide +kernel
private theorem w0087_0004_piece9 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 9=true := by decide +kernel
private theorem w0087_0004 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 4=true :=
  (join_windows (step := 48) (j := 4) w0087_0004_piece8 w0087_0004_piece9)

private theorem w0087_0005_piece10 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 10=true := by decide +kernel
private theorem w0087_0005_piece11 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 11=true := by decide +kernel
private theorem w0087_0005 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 5=true :=
  (join_windows (step := 48) (j := 5) w0087_0005_piece10 w0087_0005_piece11)

private theorem w0087_0006_piece12 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 12=true := by decide +kernel
private theorem w0087_0006_piece13 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 13=true := by decide +kernel
private theorem w0087_0006 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 6=true :=
  (join_windows (step := 48) (j := 6) w0087_0006_piece12 w0087_0006_piece13)

private theorem w0087_0007_piece14 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 14=true := by decide +kernel
private theorem w0087_0007_piece15 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 15=true := by decide +kernel
private theorem w0087_0007 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 7=true :=
  (join_windows (step := 48) (j := 7) w0087_0007_piece14 w0087_0007_piece15)

private theorem w0087_0008_piece16 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 16=true := by decide +kernel
private theorem w0087_0008_piece17 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 17=true := by decide +kernel
private theorem w0087_0008 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 8=true :=
  (join_windows (step := 48) (j := 8) w0087_0008_piece16 w0087_0008_piece17)

private theorem w0087_0009_piece18 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 18=true := by decide +kernel
private theorem w0087_0009_piece19 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 48 19=true := by decide +kernel
private theorem w0087_0009 : Machine.window 10 0 Numbers.base0087 PriceData.ledger0087 96 9=true :=
  (join_windows (step := 48) (j := 9) w0087_0009_piece18 w0087_0009_piece19)

theorem batch0087_0000 : Machine.batch 10 0 Numbers.base0087 PriceData.ledger0087 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0087_0000) w0087_0001) w0087_0002) w0087_0003) w0087_0004) w0087_0005) w0087_0006) w0087_0007) w0087_0008) w0087_0009)

private theorem w0089_0000_piece0 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 0=true := by decide +kernel
private theorem w0089_0000_piece1 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 1=true := by decide +kernel
private theorem w0089_0000 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 0=true :=
  (join_windows (step := 48) (j := 0) w0089_0000_piece0 w0089_0000_piece1)

private theorem w0089_0001_piece2 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 2=true := by decide +kernel
private theorem w0089_0001_piece3 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 3=true := by decide +kernel
private theorem w0089_0001 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 1=true :=
  (join_windows (step := 48) (j := 1) w0089_0001_piece2 w0089_0001_piece3)

private theorem w0089_0002_piece4 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 4=true := by decide +kernel
private theorem w0089_0002_piece5 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 5=true := by decide +kernel
private theorem w0089_0002 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 2=true :=
  (join_windows (step := 48) (j := 2) w0089_0002_piece4 w0089_0002_piece5)

private theorem w0089_0003_piece6 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 6=true := by decide +kernel
private theorem w0089_0003_piece7 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 7=true := by decide +kernel
private theorem w0089_0003 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 3=true :=
  (join_windows (step := 48) (j := 3) w0089_0003_piece6 w0089_0003_piece7)

private theorem w0089_0004_piece8 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 8=true := by decide +kernel
private theorem w0089_0004_piece9 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 9=true := by decide +kernel
private theorem w0089_0004 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 4=true :=
  (join_windows (step := 48) (j := 4) w0089_0004_piece8 w0089_0004_piece9)

private theorem w0089_0005_piece10 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 10=true := by decide +kernel
private theorem w0089_0005_piece11 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 11=true := by decide +kernel
private theorem w0089_0005 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 5=true :=
  (join_windows (step := 48) (j := 5) w0089_0005_piece10 w0089_0005_piece11)

private theorem w0089_0006_piece12 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 12=true := by decide +kernel
private theorem w0089_0006_piece13 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 13=true := by decide +kernel
private theorem w0089_0006 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 6=true :=
  (join_windows (step := 48) (j := 6) w0089_0006_piece12 w0089_0006_piece13)

private theorem w0089_0007_piece14 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 14=true := by decide +kernel
private theorem w0089_0007_piece15 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 15=true := by decide +kernel
private theorem w0089_0007 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 7=true :=
  (join_windows (step := 48) (j := 7) w0089_0007_piece14 w0089_0007_piece15)

private theorem w0089_0008_piece16 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 16=true := by decide +kernel
private theorem w0089_0008_piece17 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 17=true := by decide +kernel
private theorem w0089_0008 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 8=true :=
  (join_windows (step := 48) (j := 8) w0089_0008_piece16 w0089_0008_piece17)

private theorem w0089_0009_piece18 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 18=true := by decide +kernel
private theorem w0089_0009_piece19 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 19=true := by decide +kernel
private theorem w0089_0009 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 9=true :=
  (join_windows (step := 48) (j := 9) w0089_0009_piece18 w0089_0009_piece19)

private theorem w0089_0010_piece20 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 20=true := by decide +kernel
private theorem w0089_0010_piece21 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 48 21=true := by decide +kernel
private theorem w0089_0010 : Machine.window 10 0 Numbers.base0089 PriceData.ledger0089 96 10=true :=
  (join_windows (step := 48) (j := 10) w0089_0010_piece20 w0089_0010_piece21)

theorem batch0089_0000 : Machine.batch 10 0 Numbers.base0089 PriceData.ledger0089 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0089_0000) w0089_0001) w0089_0002) w0089_0003) w0089_0004) w0089_0005) w0089_0006) w0089_0007) w0089_0008) w0089_0009) w0089_0010)

private theorem w0088_0000_piece0 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 0=true := by decide +kernel
private theorem w0088_0000_piece1 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 1=true := by decide +kernel
private theorem w0088_0000_piece2 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 2=true := by decide +kernel
private theorem w0088_0000_piece3 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 3=true := by decide +kernel
private theorem w0088_0000 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0088_0000_piece0 w0088_0000_piece1) (join_windows (step := 24) (j := 1) w0088_0000_piece2 w0088_0000_piece3))

private theorem w0088_0001_piece4 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 4=true := by decide +kernel
private theorem w0088_0001_piece5 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 5=true := by decide +kernel
private theorem w0088_0001_piece6 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 6=true := by decide +kernel
private theorem w0088_0001_piece7 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 7=true := by decide +kernel
private theorem w0088_0001 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0088_0001_piece4 w0088_0001_piece5) (join_windows (step := 24) (j := 3) w0088_0001_piece6 w0088_0001_piece7))

private theorem w0088_0002_piece8 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 8=true := by decide +kernel
private theorem w0088_0002_piece9 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 9=true := by decide +kernel
private theorem w0088_0002_piece10 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 10=true := by decide +kernel
private theorem w0088_0002_piece11 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 11=true := by decide +kernel
private theorem w0088_0002 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0088_0002_piece8 w0088_0002_piece9) (join_windows (step := 24) (j := 5) w0088_0002_piece10 w0088_0002_piece11))

private theorem w0088_0003_piece12 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 12=true := by decide +kernel
private theorem w0088_0003_piece13 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 13=true := by decide +kernel
private theorem w0088_0003_piece14 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 14=true := by decide +kernel
private theorem w0088_0003_piece15 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 15=true := by decide +kernel
private theorem w0088_0003 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0088_0003_piece12 w0088_0003_piece13) (join_windows (step := 24) (j := 7) w0088_0003_piece14 w0088_0003_piece15))

private theorem w0088_0004_piece16 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 16=true := by decide +kernel
private theorem w0088_0004_piece17 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 17=true := by decide +kernel
private theorem w0088_0004_piece18 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 18=true := by decide +kernel
private theorem w0088_0004_piece19 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 19=true := by decide +kernel
private theorem w0088_0004 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0088_0004_piece16 w0088_0004_piece17) (join_windows (step := 24) (j := 9) w0088_0004_piece18 w0088_0004_piece19))

private theorem w0088_0005_piece20 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 20=true := by decide +kernel
private theorem w0088_0005_piece21 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 21=true := by decide +kernel
private theorem w0088_0005_piece22 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 22=true := by decide +kernel
private theorem w0088_0005_piece23 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 23=true := by decide +kernel
private theorem w0088_0005 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0088_0005_piece20 w0088_0005_piece21) (join_windows (step := 24) (j := 11) w0088_0005_piece22 w0088_0005_piece23))

private theorem w0088_0006_piece24 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 24=true := by decide +kernel
private theorem w0088_0006_piece25 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 25=true := by decide +kernel
private theorem w0088_0006_piece26 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 26=true := by decide +kernel
private theorem w0088_0006_piece27 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 27=true := by decide +kernel
private theorem w0088_0006 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0088_0006_piece24 w0088_0006_piece25) (join_windows (step := 24) (j := 13) w0088_0006_piece26 w0088_0006_piece27))

private theorem w0088_0007_piece28 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 28=true := by decide +kernel
private theorem w0088_0007_piece29 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 29=true := by decide +kernel
private theorem w0088_0007_piece30 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 30=true := by decide +kernel
private theorem w0088_0007_piece31 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 31=true := by decide +kernel
private theorem w0088_0007 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0088_0007_piece28 w0088_0007_piece29) (join_windows (step := 24) (j := 15) w0088_0007_piece30 w0088_0007_piece31))

private theorem w0088_0008_piece32 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 32=true := by decide +kernel
private theorem w0088_0008_piece33 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 33=true := by decide +kernel
private theorem w0088_0008_piece34 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 34=true := by decide +kernel
private theorem w0088_0008_piece35 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 35=true := by decide +kernel
private theorem w0088_0008 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0088_0008_piece32 w0088_0008_piece33) (join_windows (step := 24) (j := 17) w0088_0008_piece34 w0088_0008_piece35))

private theorem w0088_0009_piece36 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 36=true := by decide +kernel
private theorem w0088_0009_piece37 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 37=true := by decide +kernel
private theorem w0088_0009_piece38 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 38=true := by decide +kernel
private theorem w0088_0009_piece39 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 39=true := by decide +kernel
private theorem w0088_0009 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0088_0009_piece36 w0088_0009_piece37) (join_windows (step := 24) (j := 19) w0088_0009_piece38 w0088_0009_piece39))

private theorem w0088_0010_piece40 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 40=true := by decide +kernel
private theorem w0088_0010_piece41 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 41=true := by decide +kernel
private theorem w0088_0010_piece42 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 42=true := by decide +kernel
private theorem w0088_0010_piece43 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 43=true := by decide +kernel
private theorem w0088_0010 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0088_0010_piece40 w0088_0010_piece41) (join_windows (step := 24) (j := 21) w0088_0010_piece42 w0088_0010_piece43))

private theorem w0088_0011_piece44 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 44=true := by decide +kernel
private theorem w0088_0011_piece45 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 45=true := by decide +kernel
private theorem w0088_0011_piece46 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 46=true := by decide +kernel
private theorem w0088_0011_piece47 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 24 47=true := by decide +kernel
private theorem w0088_0011 : Machine.window 11 0 Numbers.base0088 PriceData.ledger0088 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0088_0011_piece44 w0088_0011_piece45) (join_windows (step := 24) (j := 23) w0088_0011_piece46 w0088_0011_piece47))

theorem batch0088_0000 : Machine.batch 11 0 Numbers.base0088 PriceData.ledger0088 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0088_0000) w0088_0001) w0088_0002) w0088_0003) w0088_0004) w0088_0005) w0088_0006) w0088_0007) w0088_0008) w0088_0009) w0088_0010) w0088_0011)

private theorem w0090_0000_piece0 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 0=true := by decide +kernel
private theorem w0090_0000_piece1 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 1=true := by decide +kernel
private theorem w0090_0000_piece2 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 2=true := by decide +kernel
private theorem w0090_0000_piece3 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 3=true := by decide +kernel
private theorem w0090_0000 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0090_0000_piece0 w0090_0000_piece1) (join_windows (step := 24) (j := 1) w0090_0000_piece2 w0090_0000_piece3))

private theorem w0090_0001_piece4 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 4=true := by decide +kernel
private theorem w0090_0001_piece5 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 5=true := by decide +kernel
private theorem w0090_0001_piece6 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 6=true := by decide +kernel
private theorem w0090_0001_piece7 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 7=true := by decide +kernel
private theorem w0090_0001 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0090_0001_piece4 w0090_0001_piece5) (join_windows (step := 24) (j := 3) w0090_0001_piece6 w0090_0001_piece7))

private theorem w0090_0002_piece8 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 8=true := by decide +kernel
private theorem w0090_0002_piece9 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 9=true := by decide +kernel
private theorem w0090_0002_piece10 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 10=true := by decide +kernel
private theorem w0090_0002_piece11 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 11=true := by decide +kernel
private theorem w0090_0002 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0090_0002_piece8 w0090_0002_piece9) (join_windows (step := 24) (j := 5) w0090_0002_piece10 w0090_0002_piece11))

private theorem w0090_0003_piece12 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 12=true := by decide +kernel
private theorem w0090_0003_piece13 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 13=true := by decide +kernel
private theorem w0090_0003_piece14 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 14=true := by decide +kernel
private theorem w0090_0003_piece15 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 15=true := by decide +kernel
private theorem w0090_0003 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0090_0003_piece12 w0090_0003_piece13) (join_windows (step := 24) (j := 7) w0090_0003_piece14 w0090_0003_piece15))

private theorem w0090_0004_piece16 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 16=true := by decide +kernel
private theorem w0090_0004_piece17 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 17=true := by decide +kernel
private theorem w0090_0004_piece18 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 18=true := by decide +kernel
private theorem w0090_0004_piece19 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 19=true := by decide +kernel
private theorem w0090_0004 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0090_0004_piece16 w0090_0004_piece17) (join_windows (step := 24) (j := 9) w0090_0004_piece18 w0090_0004_piece19))

private theorem w0090_0005_piece20 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 20=true := by decide +kernel
private theorem w0090_0005_piece21 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 21=true := by decide +kernel
private theorem w0090_0005_piece22 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 22=true := by decide +kernel
private theorem w0090_0005_piece23 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 23=true := by decide +kernel
private theorem w0090_0005 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0090_0005_piece20 w0090_0005_piece21) (join_windows (step := 24) (j := 11) w0090_0005_piece22 w0090_0005_piece23))

private theorem w0090_0006_piece24 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 24=true := by decide +kernel
private theorem w0090_0006_piece25 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 25=true := by decide +kernel
private theorem w0090_0006_piece26 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 26=true := by decide +kernel
private theorem w0090_0006_piece27 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 27=true := by decide +kernel
private theorem w0090_0006 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0090_0006_piece24 w0090_0006_piece25) (join_windows (step := 24) (j := 13) w0090_0006_piece26 w0090_0006_piece27))

private theorem w0090_0007_piece28 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 28=true := by decide +kernel
private theorem w0090_0007_piece29 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 29=true := by decide +kernel
private theorem w0090_0007_piece30 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 30=true := by decide +kernel
private theorem w0090_0007_piece31 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 31=true := by decide +kernel
private theorem w0090_0007 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0090_0007_piece28 w0090_0007_piece29) (join_windows (step := 24) (j := 15) w0090_0007_piece30 w0090_0007_piece31))

private theorem w0090_0008_piece32 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 32=true := by decide +kernel
private theorem w0090_0008_piece33 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 33=true := by decide +kernel
private theorem w0090_0008_piece34 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 34=true := by decide +kernel
private theorem w0090_0008_piece35 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 35=true := by decide +kernel
private theorem w0090_0008 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0090_0008_piece32 w0090_0008_piece33) (join_windows (step := 24) (j := 17) w0090_0008_piece34 w0090_0008_piece35))

private theorem w0090_0009_piece36 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 36=true := by decide +kernel
private theorem w0090_0009_piece37 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 37=true := by decide +kernel
private theorem w0090_0009_piece38 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 38=true := by decide +kernel
private theorem w0090_0009_piece39 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 39=true := by decide +kernel
private theorem w0090_0009 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0090_0009_piece36 w0090_0009_piece37) (join_windows (step := 24) (j := 19) w0090_0009_piece38 w0090_0009_piece39))

private theorem w0090_0010_piece40 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 40=true := by decide +kernel
private theorem w0090_0010_piece41 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 41=true := by decide +kernel
private theorem w0090_0010_piece42 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 42=true := by decide +kernel
private theorem w0090_0010_piece43 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 43=true := by decide +kernel
private theorem w0090_0010 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0090_0010_piece40 w0090_0010_piece41) (join_windows (step := 24) (j := 21) w0090_0010_piece42 w0090_0010_piece43))

private theorem w0090_0011_piece44 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 44=true := by decide +kernel
private theorem w0090_0011_piece45 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 45=true := by decide +kernel
private theorem w0090_0011_piece46 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 46=true := by decide +kernel
private theorem w0090_0011_piece47 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 24 47=true := by decide +kernel
private theorem w0090_0011 : Machine.window 11 0 Numbers.base0090 PriceData.ledger0090 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0090_0011_piece44 w0090_0011_piece45) (join_windows (step := 24) (j := 23) w0090_0011_piece46 w0090_0011_piece47))

theorem batch0090_0000 : Machine.batch 11 0 Numbers.base0090 PriceData.ledger0090 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0090_0000) w0090_0001) w0090_0002) w0090_0003) w0090_0004) w0090_0005) w0090_0006) w0090_0007) w0090_0008) w0090_0009) w0090_0010) w0090_0011)

private theorem w0095_0000_piece0 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 0=true := by decide +kernel
private theorem w0095_0000_piece1 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 1=true := by decide +kernel
private theorem w0095_0000_piece2 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 2=true := by decide +kernel
private theorem w0095_0000_piece3 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 3=true := by decide +kernel
private theorem w0095_0000 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0095_0000_piece0 w0095_0000_piece1) (join_windows (step := 24) (j := 1) w0095_0000_piece2 w0095_0000_piece3))

private theorem w0095_0001_piece4 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 4=true := by decide +kernel
private theorem w0095_0001_piece5 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 5=true := by decide +kernel
private theorem w0095_0001_piece6 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 6=true := by decide +kernel
private theorem w0095_0001_piece7 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 7=true := by decide +kernel
private theorem w0095_0001 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0095_0001_piece4 w0095_0001_piece5) (join_windows (step := 24) (j := 3) w0095_0001_piece6 w0095_0001_piece7))

private theorem w0095_0002_piece8 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 8=true := by decide +kernel
private theorem w0095_0002_piece9 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 9=true := by decide +kernel
private theorem w0095_0002_piece10 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 10=true := by decide +kernel
private theorem w0095_0002_piece11 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 11=true := by decide +kernel
private theorem w0095_0002 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0095_0002_piece8 w0095_0002_piece9) (join_windows (step := 24) (j := 5) w0095_0002_piece10 w0095_0002_piece11))

private theorem w0095_0003_piece12 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 12=true := by decide +kernel
private theorem w0095_0003_piece13 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 13=true := by decide +kernel
private theorem w0095_0003_piece14 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 14=true := by decide +kernel
private theorem w0095_0003_piece15 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 15=true := by decide +kernel
private theorem w0095_0003 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0095_0003_piece12 w0095_0003_piece13) (join_windows (step := 24) (j := 7) w0095_0003_piece14 w0095_0003_piece15))

private theorem w0095_0004_piece16 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 16=true := by decide +kernel
private theorem w0095_0004_piece17 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 17=true := by decide +kernel
private theorem w0095_0004_piece18 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 18=true := by decide +kernel
private theorem w0095_0004_piece19 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 19=true := by decide +kernel
private theorem w0095_0004 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0095_0004_piece16 w0095_0004_piece17) (join_windows (step := 24) (j := 9) w0095_0004_piece18 w0095_0004_piece19))

private theorem w0095_0005_piece20 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 20=true := by decide +kernel
private theorem w0095_0005_piece21 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 21=true := by decide +kernel
private theorem w0095_0005_piece22 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 22=true := by decide +kernel
private theorem w0095_0005_piece23 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 23=true := by decide +kernel
private theorem w0095_0005 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0095_0005_piece20 w0095_0005_piece21) (join_windows (step := 24) (j := 11) w0095_0005_piece22 w0095_0005_piece23))

private theorem w0095_0006_piece24 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 24=true := by decide +kernel
private theorem w0095_0006_piece25 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 25=true := by decide +kernel
private theorem w0095_0006_piece26 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 26=true := by decide +kernel
private theorem w0095_0006_piece27 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 27=true := by decide +kernel
private theorem w0095_0006 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0095_0006_piece24 w0095_0006_piece25) (join_windows (step := 24) (j := 13) w0095_0006_piece26 w0095_0006_piece27))

private theorem w0095_0007_piece28 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 28=true := by decide +kernel
private theorem w0095_0007_piece29 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 29=true := by decide +kernel
private theorem w0095_0007_piece30 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 30=true := by decide +kernel
private theorem w0095_0007_piece31 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 31=true := by decide +kernel
private theorem w0095_0007 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0095_0007_piece28 w0095_0007_piece29) (join_windows (step := 24) (j := 15) w0095_0007_piece30 w0095_0007_piece31))

private theorem w0095_0008_piece32 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 32=true := by decide +kernel
private theorem w0095_0008_piece33 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 33=true := by decide +kernel
private theorem w0095_0008_piece34 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 34=true := by decide +kernel
private theorem w0095_0008_piece35 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 35=true := by decide +kernel
private theorem w0095_0008 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0095_0008_piece32 w0095_0008_piece33) (join_windows (step := 24) (j := 17) w0095_0008_piece34 w0095_0008_piece35))

private theorem w0095_0009_piece36 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 36=true := by decide +kernel
private theorem w0095_0009_piece37 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 37=true := by decide +kernel
private theorem w0095_0009_piece38 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 38=true := by decide +kernel
private theorem w0095_0009_piece39 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 39=true := by decide +kernel
private theorem w0095_0009 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0095_0009_piece36 w0095_0009_piece37) (join_windows (step := 24) (j := 19) w0095_0009_piece38 w0095_0009_piece39))

private theorem w0095_0010_piece40 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 40=true := by decide +kernel
private theorem w0095_0010_piece41 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 41=true := by decide +kernel
private theorem w0095_0010_piece42 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 42=true := by decide +kernel
private theorem w0095_0010_piece43 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 43=true := by decide +kernel
private theorem w0095_0010 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0095_0010_piece40 w0095_0010_piece41) (join_windows (step := 24) (j := 21) w0095_0010_piece42 w0095_0010_piece43))

private theorem w0095_0011_piece44 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 44=true := by decide +kernel
private theorem w0095_0011_piece45 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 45=true := by decide +kernel
private theorem w0095_0011_piece46 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 46=true := by decide +kernel
private theorem w0095_0011_piece47 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 24 47=true := by decide +kernel
private theorem w0095_0011 : Machine.window 11 0 Numbers.base0095 PriceData.ledger0095 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0095_0011_piece44 w0095_0011_piece45) (join_windows (step := 24) (j := 23) w0095_0011_piece46 w0095_0011_piece47))

theorem batch0095_0000 : Machine.batch 11 0 Numbers.base0095 PriceData.ledger0095 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0095_0000) w0095_0001) w0095_0002) w0095_0003) w0095_0004) w0095_0005) w0095_0006) w0095_0007) w0095_0008) w0095_0009) w0095_0010) w0095_0011)

private theorem w0093_0000_piece0 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 0=true := by decide +kernel
private theorem w0093_0000_piece1 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 1=true := by decide +kernel
private theorem w0093_0000_piece2 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 2=true := by decide +kernel
private theorem w0093_0000_piece3 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 3=true := by decide +kernel
private theorem w0093_0000_piece4 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 4=true := by decide +kernel
private theorem w0093_0000_piece5 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 5=true := by decide +kernel
private theorem w0093_0000_piece6 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 6=true := by decide +kernel
private theorem w0093_0000_piece7 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 7=true := by decide +kernel
private theorem w0093_0000 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0093_0000_piece0 w0093_0000_piece1) (join_windows (step := 12) (j := 1) w0093_0000_piece2 w0093_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0093_0000_piece4 w0093_0000_piece5) (join_windows (step := 12) (j := 3) w0093_0000_piece6 w0093_0000_piece7)))

private theorem w0093_0001_piece8 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 8=true := by decide +kernel
private theorem w0093_0001_piece9 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 9=true := by decide +kernel
private theorem w0093_0001_piece10 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 10=true := by decide +kernel
private theorem w0093_0001_piece11 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 11=true := by decide +kernel
private theorem w0093_0001_piece12 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 12=true := by decide +kernel
private theorem w0093_0001_piece13 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 13=true := by decide +kernel
private theorem w0093_0001_piece14 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 14=true := by decide +kernel
private theorem w0093_0001_piece15 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 15=true := by decide +kernel
private theorem w0093_0001 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0093_0001_piece8 w0093_0001_piece9) (join_windows (step := 12) (j := 5) w0093_0001_piece10 w0093_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0093_0001_piece12 w0093_0001_piece13) (join_windows (step := 12) (j := 7) w0093_0001_piece14 w0093_0001_piece15)))

private theorem w0093_0002_piece16 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 16=true := by decide +kernel
private theorem w0093_0002_piece17 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 17=true := by decide +kernel
private theorem w0093_0002_piece18 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 18=true := by decide +kernel
private theorem w0093_0002_piece19 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 19=true := by decide +kernel
private theorem w0093_0002_piece20 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 20=true := by decide +kernel
private theorem w0093_0002_piece21 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 21=true := by decide +kernel
private theorem w0093_0002_piece22 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 22=true := by decide +kernel
private theorem w0093_0002_piece23 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 23=true := by decide +kernel
private theorem w0093_0002 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0093_0002_piece16 w0093_0002_piece17) (join_windows (step := 12) (j := 9) w0093_0002_piece18 w0093_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0093_0002_piece20 w0093_0002_piece21) (join_windows (step := 12) (j := 11) w0093_0002_piece22 w0093_0002_piece23)))

private theorem w0093_0003_piece24 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 24=true := by decide +kernel
private theorem w0093_0003_piece25 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 25=true := by decide +kernel
private theorem w0093_0003_piece26 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 26=true := by decide +kernel
private theorem w0093_0003_piece27 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 27=true := by decide +kernel
private theorem w0093_0003_piece28 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 28=true := by decide +kernel
private theorem w0093_0003_piece29 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 29=true := by decide +kernel
private theorem w0093_0003_piece30 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 30=true := by decide +kernel
private theorem w0093_0003_piece31 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 31=true := by decide +kernel
private theorem w0093_0003 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0093_0003_piece24 w0093_0003_piece25) (join_windows (step := 12) (j := 13) w0093_0003_piece26 w0093_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0093_0003_piece28 w0093_0003_piece29) (join_windows (step := 12) (j := 15) w0093_0003_piece30 w0093_0003_piece31)))

private theorem w0093_0004_piece32 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 32=true := by decide +kernel
private theorem w0093_0004_piece33 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 33=true := by decide +kernel
private theorem w0093_0004_piece34 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 34=true := by decide +kernel
private theorem w0093_0004_piece35 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 35=true := by decide +kernel
private theorem w0093_0004_piece36 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 36=true := by decide +kernel
private theorem w0093_0004_piece37 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 37=true := by decide +kernel
private theorem w0093_0004_piece38 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 38=true := by decide +kernel
private theorem w0093_0004_piece39 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 39=true := by decide +kernel
private theorem w0093_0004 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0093_0004_piece32 w0093_0004_piece33) (join_windows (step := 12) (j := 17) w0093_0004_piece34 w0093_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0093_0004_piece36 w0093_0004_piece37) (join_windows (step := 12) (j := 19) w0093_0004_piece38 w0093_0004_piece39)))

private theorem w0093_0005_piece40 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 40=true := by decide +kernel
private theorem w0093_0005_piece41 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 41=true := by decide +kernel
private theorem w0093_0005_piece42 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 42=true := by decide +kernel
private theorem w0093_0005_piece43 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 43=true := by decide +kernel
private theorem w0093_0005_piece44 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 44=true := by decide +kernel
private theorem w0093_0005_piece45 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 45=true := by decide +kernel
private theorem w0093_0005_piece46 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 46=true := by decide +kernel
private theorem w0093_0005_piece47 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 47=true := by decide +kernel
private theorem w0093_0005 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0093_0005_piece40 w0093_0005_piece41) (join_windows (step := 12) (j := 21) w0093_0005_piece42 w0093_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0093_0005_piece44 w0093_0005_piece45) (join_windows (step := 12) (j := 23) w0093_0005_piece46 w0093_0005_piece47)))

private theorem w0093_0006_piece48 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 48=true := by decide +kernel
private theorem w0093_0006_piece49 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 49=true := by decide +kernel
private theorem w0093_0006_piece50 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 50=true := by decide +kernel
private theorem w0093_0006_piece51 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 51=true := by decide +kernel
private theorem w0093_0006_piece52 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 52=true := by decide +kernel
private theorem w0093_0006_piece53 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 53=true := by decide +kernel
private theorem w0093_0006_piece54 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 54=true := by decide +kernel
private theorem w0093_0006_piece55 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 55=true := by decide +kernel
private theorem w0093_0006 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0093_0006_piece48 w0093_0006_piece49) (join_windows (step := 12) (j := 25) w0093_0006_piece50 w0093_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0093_0006_piece52 w0093_0006_piece53) (join_windows (step := 12) (j := 27) w0093_0006_piece54 w0093_0006_piece55)))

private theorem w0093_0007_piece56 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 56=true := by decide +kernel
private theorem w0093_0007_piece57 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 57=true := by decide +kernel
private theorem w0093_0007_piece58 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 58=true := by decide +kernel
private theorem w0093_0007_piece59 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 59=true := by decide +kernel
private theorem w0093_0007_piece60 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 60=true := by decide +kernel
private theorem w0093_0007_piece61 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 61=true := by decide +kernel
private theorem w0093_0007_piece62 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 62=true := by decide +kernel
private theorem w0093_0007_piece63 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 63=true := by decide +kernel
private theorem w0093_0007 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0093_0007_piece56 w0093_0007_piece57) (join_windows (step := 12) (j := 29) w0093_0007_piece58 w0093_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0093_0007_piece60 w0093_0007_piece61) (join_windows (step := 12) (j := 31) w0093_0007_piece62 w0093_0007_piece63)))

private theorem w0093_0008_piece64 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 64=true := by decide +kernel
private theorem w0093_0008_piece65 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 65=true := by decide +kernel
private theorem w0093_0008_piece66 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 66=true := by decide +kernel
private theorem w0093_0008_piece67 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 67=true := by decide +kernel
private theorem w0093_0008_piece68 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 68=true := by decide +kernel
private theorem w0093_0008_piece69 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 69=true := by decide +kernel
private theorem w0093_0008_piece70 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 70=true := by decide +kernel
private theorem w0093_0008_piece71 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 71=true := by decide +kernel
private theorem w0093_0008 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0093_0008_piece64 w0093_0008_piece65) (join_windows (step := 12) (j := 33) w0093_0008_piece66 w0093_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0093_0008_piece68 w0093_0008_piece69) (join_windows (step := 12) (j := 35) w0093_0008_piece70 w0093_0008_piece71)))

private theorem w0093_0009_piece72 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 72=true := by decide +kernel
private theorem w0093_0009_piece73 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 73=true := by decide +kernel
private theorem w0093_0009_piece74 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 74=true := by decide +kernel
private theorem w0093_0009_piece75 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 75=true := by decide +kernel
private theorem w0093_0009_piece76 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 76=true := by decide +kernel
private theorem w0093_0009_piece77 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 77=true := by decide +kernel
private theorem w0093_0009_piece78 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 78=true := by decide +kernel
private theorem w0093_0009_piece79 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 79=true := by decide +kernel
private theorem w0093_0009 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0093_0009_piece72 w0093_0009_piece73) (join_windows (step := 12) (j := 37) w0093_0009_piece74 w0093_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0093_0009_piece76 w0093_0009_piece77) (join_windows (step := 12) (j := 39) w0093_0009_piece78 w0093_0009_piece79)))

private theorem w0093_0010_piece80 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 80=true := by decide +kernel
private theorem w0093_0010_piece81 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 81=true := by decide +kernel
private theorem w0093_0010_piece82 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 82=true := by decide +kernel
private theorem w0093_0010_piece83 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 83=true := by decide +kernel
private theorem w0093_0010_piece84 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 84=true := by decide +kernel
private theorem w0093_0010_piece85 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 85=true := by decide +kernel
private theorem w0093_0010_piece86 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 86=true := by decide +kernel
private theorem w0093_0010_piece87 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 87=true := by decide +kernel
private theorem w0093_0010 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0093_0010_piece80 w0093_0010_piece81) (join_windows (step := 12) (j := 41) w0093_0010_piece82 w0093_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0093_0010_piece84 w0093_0010_piece85) (join_windows (step := 12) (j := 43) w0093_0010_piece86 w0093_0010_piece87)))

private theorem w0093_0011_piece88 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 88=true := by decide +kernel
private theorem w0093_0011_piece89 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 89=true := by decide +kernel
private theorem w0093_0011_piece90 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 90=true := by decide +kernel
private theorem w0093_0011_piece91 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 91=true := by decide +kernel
private theorem w0093_0011_piece92 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 92=true := by decide +kernel
private theorem w0093_0011_piece93 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 93=true := by decide +kernel
private theorem w0093_0011_piece94 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 94=true := by decide +kernel
private theorem w0093_0011_piece95 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 95=true := by decide +kernel
private theorem w0093_0011 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0093_0011_piece88 w0093_0011_piece89) (join_windows (step := 12) (j := 45) w0093_0011_piece90 w0093_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0093_0011_piece92 w0093_0011_piece93) (join_windows (step := 12) (j := 47) w0093_0011_piece94 w0093_0011_piece95)))

private theorem w0093_0012_piece96 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 96=true := by decide +kernel
private theorem w0093_0012_piece97 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 97=true := by decide +kernel
private theorem w0093_0012_piece98 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 98=true := by decide +kernel
private theorem w0093_0012_piece99 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 99=true := by decide +kernel
private theorem w0093_0012_piece100 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 100=true := by decide +kernel
private theorem w0093_0012_piece101 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 101=true := by decide +kernel
private theorem w0093_0012_piece102 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 102=true := by decide +kernel
private theorem w0093_0012_piece103 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 103=true := by decide +kernel
private theorem w0093_0012 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0093_0012_piece96 w0093_0012_piece97) (join_windows (step := 12) (j := 49) w0093_0012_piece98 w0093_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0093_0012_piece100 w0093_0012_piece101) (join_windows (step := 12) (j := 51) w0093_0012_piece102 w0093_0012_piece103)))

private theorem w0093_0013_piece104 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 104=true := by decide +kernel
private theorem w0093_0013_piece105 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 105=true := by decide +kernel
private theorem w0093_0013_piece106 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 106=true := by decide +kernel
private theorem w0093_0013_piece107 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 107=true := by decide +kernel
private theorem w0093_0013_piece108 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 108=true := by decide +kernel
private theorem w0093_0013_piece109 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 109=true := by decide +kernel
private theorem w0093_0013_piece110 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 110=true := by decide +kernel
private theorem w0093_0013_piece111 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 12 111=true := by decide +kernel
private theorem w0093_0013 : Machine.window 12 0 Numbers.base0093 PriceData.ledger0093 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0093_0013_piece104 w0093_0013_piece105) (join_windows (step := 12) (j := 53) w0093_0013_piece106 w0093_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0093_0013_piece108 w0093_0013_piece109) (join_windows (step := 12) (j := 55) w0093_0013_piece110 w0093_0013_piece111)))

theorem batch0093_0000 : Machine.batch 12 0 Numbers.base0093 PriceData.ledger0093 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0093_0000) w0093_0001) w0093_0002) w0093_0003) w0093_0004) w0093_0005) w0093_0006) w0093_0007) w0093_0008) w0093_0009) w0093_0010) w0093_0011) w0093_0012) w0093_0013)

end Levine.BookPair.IntegerChecks
