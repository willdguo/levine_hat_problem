import Levine.BookPairNumbers.Part068
import Levine.BookPairPriceData.Part068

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

private theorem w8134_0000_piece0 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 0=true := by decide +kernel
private theorem w8134_0000_piece1 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 1=true := by decide +kernel
private theorem w8134_0000 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 0=true :=
  (join_windows (step := 48) (j := 0) w8134_0000_piece0 w8134_0000_piece1)

private theorem w8134_0001_piece2 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 2=true := by decide +kernel
private theorem w8134_0001_piece3 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 3=true := by decide +kernel
private theorem w8134_0001 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 1=true :=
  (join_windows (step := 48) (j := 1) w8134_0001_piece2 w8134_0001_piece3)

private theorem w8134_0002_piece4 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 4=true := by decide +kernel
private theorem w8134_0002_piece5 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 5=true := by decide +kernel
private theorem w8134_0002 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 2=true :=
  (join_windows (step := 48) (j := 2) w8134_0002_piece4 w8134_0002_piece5)

private theorem w8134_0003_piece6 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 6=true := by decide +kernel
private theorem w8134_0003_piece7 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 7=true := by decide +kernel
private theorem w8134_0003 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 3=true :=
  (join_windows (step := 48) (j := 3) w8134_0003_piece6 w8134_0003_piece7)

private theorem w8134_0004_piece8 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 8=true := by decide +kernel
private theorem w8134_0004_piece9 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 9=true := by decide +kernel
private theorem w8134_0004 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 4=true :=
  (join_windows (step := 48) (j := 4) w8134_0004_piece8 w8134_0004_piece9)

private theorem w8134_0005_piece10 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 10=true := by decide +kernel
private theorem w8134_0005_piece11 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 11=true := by decide +kernel
private theorem w8134_0005 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 5=true :=
  (join_windows (step := 48) (j := 5) w8134_0005_piece10 w8134_0005_piece11)

private theorem w8134_0006_piece12 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 12=true := by decide +kernel
private theorem w8134_0006_piece13 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 13=true := by decide +kernel
private theorem w8134_0006 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 6=true :=
  (join_windows (step := 48) (j := 6) w8134_0006_piece12 w8134_0006_piece13)

private theorem w8134_0007_piece14 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 14=true := by decide +kernel
private theorem w8134_0007_piece15 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 15=true := by decide +kernel
private theorem w8134_0007 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 7=true :=
  (join_windows (step := 48) (j := 7) w8134_0007_piece14 w8134_0007_piece15)

private theorem w8134_0008_piece16 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 16=true := by decide +kernel
private theorem w8134_0008_piece17 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 17=true := by decide +kernel
private theorem w8134_0008 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 8=true :=
  (join_windows (step := 48) (j := 8) w8134_0008_piece16 w8134_0008_piece17)

private theorem w8134_0009_piece18 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 18=true := by decide +kernel
private theorem w8134_0009_piece19 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 48 19=true := by decide +kernel
private theorem w8134_0009 : Machine.window 10 1 Numbers.base8134 PriceData.ledger8134 96 9=true :=
  (join_windows (step := 48) (j := 9) w8134_0009_piece18 w8134_0009_piece19)

theorem batch8134_0000 : Machine.batch 10 1 Numbers.base8134 PriceData.ledger8134 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8134_0000) w8134_0001) w8134_0002) w8134_0003) w8134_0004) w8134_0005) w8134_0006) w8134_0007) w8134_0008) w8134_0009)

private theorem w8135_0000_piece0 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 0=true := by decide +kernel
private theorem w8135_0000_piece1 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 1=true := by decide +kernel
private theorem w8135_0000_piece2 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 2=true := by decide +kernel
private theorem w8135_0000_piece3 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 3=true := by decide +kernel
private theorem w8135_0000 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8135_0000_piece0 w8135_0000_piece1) (join_windows (step := 24) (j := 1) w8135_0000_piece2 w8135_0000_piece3))

private theorem w8135_0001_piece4 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 4=true := by decide +kernel
private theorem w8135_0001_piece5 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 5=true := by decide +kernel
private theorem w8135_0001_piece6 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 6=true := by decide +kernel
private theorem w8135_0001_piece7 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 7=true := by decide +kernel
private theorem w8135_0001 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8135_0001_piece4 w8135_0001_piece5) (join_windows (step := 24) (j := 3) w8135_0001_piece6 w8135_0001_piece7))

private theorem w8135_0002_piece8 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 8=true := by decide +kernel
private theorem w8135_0002_piece9 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 9=true := by decide +kernel
private theorem w8135_0002_piece10 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 10=true := by decide +kernel
private theorem w8135_0002_piece11 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 11=true := by decide +kernel
private theorem w8135_0002 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8135_0002_piece8 w8135_0002_piece9) (join_windows (step := 24) (j := 5) w8135_0002_piece10 w8135_0002_piece11))

private theorem w8135_0003_piece12 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 12=true := by decide +kernel
private theorem w8135_0003_piece13 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 13=true := by decide +kernel
private theorem w8135_0003_piece14 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 14=true := by decide +kernel
private theorem w8135_0003_piece15 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 15=true := by decide +kernel
private theorem w8135_0003 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8135_0003_piece12 w8135_0003_piece13) (join_windows (step := 24) (j := 7) w8135_0003_piece14 w8135_0003_piece15))

private theorem w8135_0004_piece16 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 16=true := by decide +kernel
private theorem w8135_0004_piece17 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 17=true := by decide +kernel
private theorem w8135_0004_piece18 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 18=true := by decide +kernel
private theorem w8135_0004_piece19 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 19=true := by decide +kernel
private theorem w8135_0004 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8135_0004_piece16 w8135_0004_piece17) (join_windows (step := 24) (j := 9) w8135_0004_piece18 w8135_0004_piece19))

private theorem w8135_0005_piece20 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 20=true := by decide +kernel
private theorem w8135_0005_piece21 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 21=true := by decide +kernel
private theorem w8135_0005_piece22 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 22=true := by decide +kernel
private theorem w8135_0005_piece23 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 23=true := by decide +kernel
private theorem w8135_0005 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8135_0005_piece20 w8135_0005_piece21) (join_windows (step := 24) (j := 11) w8135_0005_piece22 w8135_0005_piece23))

private theorem w8135_0006_piece24 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 24=true := by decide +kernel
private theorem w8135_0006_piece25 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 25=true := by decide +kernel
private theorem w8135_0006_piece26 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 26=true := by decide +kernel
private theorem w8135_0006_piece27 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 27=true := by decide +kernel
private theorem w8135_0006 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8135_0006_piece24 w8135_0006_piece25) (join_windows (step := 24) (j := 13) w8135_0006_piece26 w8135_0006_piece27))

private theorem w8135_0007_piece28 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 28=true := by decide +kernel
private theorem w8135_0007_piece29 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 29=true := by decide +kernel
private theorem w8135_0007_piece30 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 30=true := by decide +kernel
private theorem w8135_0007_piece31 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 31=true := by decide +kernel
private theorem w8135_0007 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8135_0007_piece28 w8135_0007_piece29) (join_windows (step := 24) (j := 15) w8135_0007_piece30 w8135_0007_piece31))

private theorem w8135_0008_piece32 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 32=true := by decide +kernel
private theorem w8135_0008_piece33 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 33=true := by decide +kernel
private theorem w8135_0008_piece34 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 34=true := by decide +kernel
private theorem w8135_0008_piece35 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 35=true := by decide +kernel
private theorem w8135_0008 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8135_0008_piece32 w8135_0008_piece33) (join_windows (step := 24) (j := 17) w8135_0008_piece34 w8135_0008_piece35))

private theorem w8135_0009_piece36 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 36=true := by decide +kernel
private theorem w8135_0009_piece37 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 37=true := by decide +kernel
private theorem w8135_0009_piece38 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 38=true := by decide +kernel
private theorem w8135_0009_piece39 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 39=true := by decide +kernel
private theorem w8135_0009 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8135_0009_piece36 w8135_0009_piece37) (join_windows (step := 24) (j := 19) w8135_0009_piece38 w8135_0009_piece39))

private theorem w8135_0010_piece40 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 40=true := by decide +kernel
private theorem w8135_0010_piece41 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 41=true := by decide +kernel
private theorem w8135_0010_piece42 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 42=true := by decide +kernel
private theorem w8135_0010_piece43 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 43=true := by decide +kernel
private theorem w8135_0010 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8135_0010_piece40 w8135_0010_piece41) (join_windows (step := 24) (j := 21) w8135_0010_piece42 w8135_0010_piece43))

private theorem w8135_0011_piece44 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 44=true := by decide +kernel
private theorem w8135_0011_piece45 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 45=true := by decide +kernel
private theorem w8135_0011_piece46 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 46=true := by decide +kernel
private theorem w8135_0011_piece47 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 24 47=true := by decide +kernel
private theorem w8135_0011 : Machine.window 11 1 Numbers.base8135 PriceData.ledger8135 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8135_0011_piece44 w8135_0011_piece45) (join_windows (step := 24) (j := 23) w8135_0011_piece46 w8135_0011_piece47))

theorem batch8135_0000 : Machine.batch 11 1 Numbers.base8135 PriceData.ledger8135 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8135_0000) w8135_0001) w8135_0002) w8135_0003) w8135_0004) w8135_0005) w8135_0006) w8135_0007) w8135_0008) w8135_0009) w8135_0010) w8135_0011)

end Levine.BookPair.IntegerChecks
