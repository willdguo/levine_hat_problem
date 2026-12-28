import Levine.BookPairNumbers.Part022
import Levine.BookPairPriceData.Part022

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

private theorem w0135_0000_piece0 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 0=true := by decide +kernel
private theorem w0135_0000_piece1 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 1=true := by decide +kernel
private theorem w0135_0000 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 0=true :=
  (join_windows (step := 48) (j := 0) w0135_0000_piece0 w0135_0000_piece1)

private theorem w0135_0001_piece2 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 2=true := by decide +kernel
private theorem w0135_0001_piece3 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 3=true := by decide +kernel
private theorem w0135_0001 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 1=true :=
  (join_windows (step := 48) (j := 1) w0135_0001_piece2 w0135_0001_piece3)

private theorem w0135_0002_piece4 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 4=true := by decide +kernel
private theorem w0135_0002_piece5 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 5=true := by decide +kernel
private theorem w0135_0002 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 2=true :=
  (join_windows (step := 48) (j := 2) w0135_0002_piece4 w0135_0002_piece5)

private theorem w0135_0003_piece6 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 6=true := by decide +kernel
private theorem w0135_0003_piece7 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 7=true := by decide +kernel
private theorem w0135_0003 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 3=true :=
  (join_windows (step := 48) (j := 3) w0135_0003_piece6 w0135_0003_piece7)

private theorem w0135_0004_piece8 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 8=true := by decide +kernel
private theorem w0135_0004_piece9 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 9=true := by decide +kernel
private theorem w0135_0004 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 4=true :=
  (join_windows (step := 48) (j := 4) w0135_0004_piece8 w0135_0004_piece9)

private theorem w0135_0005_piece10 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 10=true := by decide +kernel
private theorem w0135_0005_piece11 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 11=true := by decide +kernel
private theorem w0135_0005 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 5=true :=
  (join_windows (step := 48) (j := 5) w0135_0005_piece10 w0135_0005_piece11)

private theorem w0135_0006_piece12 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 12=true := by decide +kernel
private theorem w0135_0006_piece13 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 13=true := by decide +kernel
private theorem w0135_0006 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 6=true :=
  (join_windows (step := 48) (j := 6) w0135_0006_piece12 w0135_0006_piece13)

private theorem w0135_0007_piece14 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 14=true := by decide +kernel
private theorem w0135_0007_piece15 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 48 15=true := by decide +kernel
private theorem w0135_0007 : Machine.window 9 0 Numbers.base0135 PriceData.ledger0135 96 7=true :=
  (join_windows (step := 48) (j := 7) w0135_0007_piece14 w0135_0007_piece15)

theorem batch0135_0000 : Machine.batch 9 0 Numbers.base0135 PriceData.ledger0135 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0135_0000) w0135_0001) w0135_0002) w0135_0003) w0135_0004) w0135_0005) w0135_0006) w0135_0007)

private theorem w0132_0000_piece0 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 0=true := by decide +kernel
private theorem w0132_0000_piece1 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 1=true := by decide +kernel
private theorem w0132_0000 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 0=true :=
  (join_windows (step := 48) (j := 0) w0132_0000_piece0 w0132_0000_piece1)

private theorem w0132_0001_piece2 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 2=true := by decide +kernel
private theorem w0132_0001_piece3 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 3=true := by decide +kernel
private theorem w0132_0001 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 1=true :=
  (join_windows (step := 48) (j := 1) w0132_0001_piece2 w0132_0001_piece3)

private theorem w0132_0002_piece4 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 4=true := by decide +kernel
private theorem w0132_0002_piece5 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 5=true := by decide +kernel
private theorem w0132_0002 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 2=true :=
  (join_windows (step := 48) (j := 2) w0132_0002_piece4 w0132_0002_piece5)

private theorem w0132_0003_piece6 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 6=true := by decide +kernel
private theorem w0132_0003_piece7 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 7=true := by decide +kernel
private theorem w0132_0003 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 3=true :=
  (join_windows (step := 48) (j := 3) w0132_0003_piece6 w0132_0003_piece7)

private theorem w0132_0004_piece8 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 8=true := by decide +kernel
private theorem w0132_0004_piece9 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 9=true := by decide +kernel
private theorem w0132_0004 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 4=true :=
  (join_windows (step := 48) (j := 4) w0132_0004_piece8 w0132_0004_piece9)

private theorem w0132_0005_piece10 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 10=true := by decide +kernel
private theorem w0132_0005_piece11 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 11=true := by decide +kernel
private theorem w0132_0005 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 5=true :=
  (join_windows (step := 48) (j := 5) w0132_0005_piece10 w0132_0005_piece11)

private theorem w0132_0006_piece12 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 12=true := by decide +kernel
private theorem w0132_0006_piece13 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 13=true := by decide +kernel
private theorem w0132_0006 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 6=true :=
  (join_windows (step := 48) (j := 6) w0132_0006_piece12 w0132_0006_piece13)

private theorem w0132_0007_piece14 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 14=true := by decide +kernel
private theorem w0132_0007_piece15 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 15=true := by decide +kernel
private theorem w0132_0007 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 7=true :=
  (join_windows (step := 48) (j := 7) w0132_0007_piece14 w0132_0007_piece15)

private theorem w0132_0008_piece16 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 16=true := by decide +kernel
private theorem w0132_0008_piece17 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 17=true := by decide +kernel
private theorem w0132_0008 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 8=true :=
  (join_windows (step := 48) (j := 8) w0132_0008_piece16 w0132_0008_piece17)

private theorem w0132_0009_piece18 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 18=true := by decide +kernel
private theorem w0132_0009_piece19 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 48 19=true := by decide +kernel
private theorem w0132_0009 : Machine.window 9 0 Numbers.base0132 PriceData.ledger0132 96 9=true :=
  (join_windows (step := 48) (j := 9) w0132_0009_piece18 w0132_0009_piece19)

theorem batch0132_0000 : Machine.batch 9 0 Numbers.base0132 PriceData.ledger0132 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0132_0000) w0132_0001) w0132_0002) w0132_0003) w0132_0004) w0132_0005) w0132_0006) w0132_0007) w0132_0008) w0132_0009)

private theorem w0133_0000_piece0 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 0=true := by decide +kernel
private theorem w0133_0000_piece1 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 1=true := by decide +kernel
private theorem w0133_0000 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 0=true :=
  (join_windows (step := 48) (j := 0) w0133_0000_piece0 w0133_0000_piece1)

private theorem w0133_0001_piece2 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 2=true := by decide +kernel
private theorem w0133_0001_piece3 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 3=true := by decide +kernel
private theorem w0133_0001 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 1=true :=
  (join_windows (step := 48) (j := 1) w0133_0001_piece2 w0133_0001_piece3)

private theorem w0133_0002_piece4 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 4=true := by decide +kernel
private theorem w0133_0002_piece5 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 5=true := by decide +kernel
private theorem w0133_0002 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 2=true :=
  (join_windows (step := 48) (j := 2) w0133_0002_piece4 w0133_0002_piece5)

private theorem w0133_0003_piece6 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 6=true := by decide +kernel
private theorem w0133_0003_piece7 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 7=true := by decide +kernel
private theorem w0133_0003 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 3=true :=
  (join_windows (step := 48) (j := 3) w0133_0003_piece6 w0133_0003_piece7)

private theorem w0133_0004_piece8 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 8=true := by decide +kernel
private theorem w0133_0004_piece9 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 9=true := by decide +kernel
private theorem w0133_0004 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 4=true :=
  (join_windows (step := 48) (j := 4) w0133_0004_piece8 w0133_0004_piece9)

private theorem w0133_0005_piece10 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 10=true := by decide +kernel
private theorem w0133_0005_piece11 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 11=true := by decide +kernel
private theorem w0133_0005 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 5=true :=
  (join_windows (step := 48) (j := 5) w0133_0005_piece10 w0133_0005_piece11)

private theorem w0133_0006_piece12 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 12=true := by decide +kernel
private theorem w0133_0006_piece13 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 13=true := by decide +kernel
private theorem w0133_0006 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 6=true :=
  (join_windows (step := 48) (j := 6) w0133_0006_piece12 w0133_0006_piece13)

private theorem w0133_0007_piece14 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 14=true := by decide +kernel
private theorem w0133_0007_piece15 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 15=true := by decide +kernel
private theorem w0133_0007 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 7=true :=
  (join_windows (step := 48) (j := 7) w0133_0007_piece14 w0133_0007_piece15)

private theorem w0133_0008_piece16 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 16=true := by decide +kernel
private theorem w0133_0008_piece17 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 17=true := by decide +kernel
private theorem w0133_0008 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 8=true :=
  (join_windows (step := 48) (j := 8) w0133_0008_piece16 w0133_0008_piece17)

private theorem w0133_0009_piece18 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 18=true := by decide +kernel
private theorem w0133_0009_piece19 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 19=true := by decide +kernel
private theorem w0133_0009 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 9=true :=
  (join_windows (step := 48) (j := 9) w0133_0009_piece18 w0133_0009_piece19)

private theorem w0133_0010_piece20 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 20=true := by decide +kernel
private theorem w0133_0010_piece21 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 21=true := by decide +kernel
private theorem w0133_0010 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 10=true :=
  (join_windows (step := 48) (j := 10) w0133_0010_piece20 w0133_0010_piece21)

private theorem w0133_0011_piece22 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 22=true := by decide +kernel
private theorem w0133_0011_piece23 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 48 23=true := by decide +kernel
private theorem w0133_0011 : Machine.window 10 0 Numbers.base0133 PriceData.ledger0133 96 11=true :=
  (join_windows (step := 48) (j := 11) w0133_0011_piece22 w0133_0011_piece23)

theorem batch0133_0000 : Machine.batch 10 0 Numbers.base0133 PriceData.ledger0133 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0133_0000) w0133_0001) w0133_0002) w0133_0003) w0133_0004) w0133_0005) w0133_0006) w0133_0007) w0133_0008) w0133_0009) w0133_0010) w0133_0011)

private theorem w0134_0000_piece0 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 0=true := by decide +kernel
private theorem w0134_0000_piece1 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 1=true := by decide +kernel
private theorem w0134_0000_piece2 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 2=true := by decide +kernel
private theorem w0134_0000_piece3 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 3=true := by decide +kernel
private theorem w0134_0000 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0134_0000_piece0 w0134_0000_piece1) (join_windows (step := 24) (j := 1) w0134_0000_piece2 w0134_0000_piece3))

private theorem w0134_0001_piece4 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 4=true := by decide +kernel
private theorem w0134_0001_piece5 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 5=true := by decide +kernel
private theorem w0134_0001_piece6 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 6=true := by decide +kernel
private theorem w0134_0001_piece7 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 7=true := by decide +kernel
private theorem w0134_0001 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0134_0001_piece4 w0134_0001_piece5) (join_windows (step := 24) (j := 3) w0134_0001_piece6 w0134_0001_piece7))

private theorem w0134_0002_piece8 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 8=true := by decide +kernel
private theorem w0134_0002_piece9 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 9=true := by decide +kernel
private theorem w0134_0002_piece10 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 10=true := by decide +kernel
private theorem w0134_0002_piece11 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 11=true := by decide +kernel
private theorem w0134_0002 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0134_0002_piece8 w0134_0002_piece9) (join_windows (step := 24) (j := 5) w0134_0002_piece10 w0134_0002_piece11))

private theorem w0134_0003_piece12 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 12=true := by decide +kernel
private theorem w0134_0003_piece13 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 13=true := by decide +kernel
private theorem w0134_0003_piece14 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 14=true := by decide +kernel
private theorem w0134_0003_piece15 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 15=true := by decide +kernel
private theorem w0134_0003 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0134_0003_piece12 w0134_0003_piece13) (join_windows (step := 24) (j := 7) w0134_0003_piece14 w0134_0003_piece15))

private theorem w0134_0004_piece16 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 16=true := by decide +kernel
private theorem w0134_0004_piece17 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 17=true := by decide +kernel
private theorem w0134_0004_piece18 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 18=true := by decide +kernel
private theorem w0134_0004_piece19 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 19=true := by decide +kernel
private theorem w0134_0004 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0134_0004_piece16 w0134_0004_piece17) (join_windows (step := 24) (j := 9) w0134_0004_piece18 w0134_0004_piece19))

private theorem w0134_0005_piece20 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 20=true := by decide +kernel
private theorem w0134_0005_piece21 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 21=true := by decide +kernel
private theorem w0134_0005_piece22 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 22=true := by decide +kernel
private theorem w0134_0005_piece23 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 23=true := by decide +kernel
private theorem w0134_0005 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0134_0005_piece20 w0134_0005_piece21) (join_windows (step := 24) (j := 11) w0134_0005_piece22 w0134_0005_piece23))

private theorem w0134_0006_piece24 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 24=true := by decide +kernel
private theorem w0134_0006_piece25 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 25=true := by decide +kernel
private theorem w0134_0006_piece26 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 26=true := by decide +kernel
private theorem w0134_0006_piece27 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 27=true := by decide +kernel
private theorem w0134_0006 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0134_0006_piece24 w0134_0006_piece25) (join_windows (step := 24) (j := 13) w0134_0006_piece26 w0134_0006_piece27))

private theorem w0134_0007_piece28 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 28=true := by decide +kernel
private theorem w0134_0007_piece29 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 29=true := by decide +kernel
private theorem w0134_0007_piece30 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 30=true := by decide +kernel
private theorem w0134_0007_piece31 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 31=true := by decide +kernel
private theorem w0134_0007 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0134_0007_piece28 w0134_0007_piece29) (join_windows (step := 24) (j := 15) w0134_0007_piece30 w0134_0007_piece31))

private theorem w0134_0008_piece32 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 32=true := by decide +kernel
private theorem w0134_0008_piece33 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 33=true := by decide +kernel
private theorem w0134_0008_piece34 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 34=true := by decide +kernel
private theorem w0134_0008_piece35 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 35=true := by decide +kernel
private theorem w0134_0008 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0134_0008_piece32 w0134_0008_piece33) (join_windows (step := 24) (j := 17) w0134_0008_piece34 w0134_0008_piece35))

private theorem w0134_0009_piece36 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 36=true := by decide +kernel
private theorem w0134_0009_piece37 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 37=true := by decide +kernel
private theorem w0134_0009_piece38 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 38=true := by decide +kernel
private theorem w0134_0009_piece39 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 39=true := by decide +kernel
private theorem w0134_0009 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0134_0009_piece36 w0134_0009_piece37) (join_windows (step := 24) (j := 19) w0134_0009_piece38 w0134_0009_piece39))

private theorem w0134_0010_piece40 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 40=true := by decide +kernel
private theorem w0134_0010_piece41 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 41=true := by decide +kernel
private theorem w0134_0010_piece42 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 42=true := by decide +kernel
private theorem w0134_0010_piece43 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 43=true := by decide +kernel
private theorem w0134_0010 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0134_0010_piece40 w0134_0010_piece41) (join_windows (step := 24) (j := 21) w0134_0010_piece42 w0134_0010_piece43))

private theorem w0134_0011_piece44 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 44=true := by decide +kernel
private theorem w0134_0011_piece45 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 45=true := by decide +kernel
private theorem w0134_0011_piece46 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 46=true := by decide +kernel
private theorem w0134_0011_piece47 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 47=true := by decide +kernel
private theorem w0134_0011 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0134_0011_piece44 w0134_0011_piece45) (join_windows (step := 24) (j := 23) w0134_0011_piece46 w0134_0011_piece47))

private theorem w0134_0012_piece48 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 48=true := by decide +kernel
private theorem w0134_0012_piece49 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 49=true := by decide +kernel
private theorem w0134_0012_piece50 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 50=true := by decide +kernel
private theorem w0134_0012_piece51 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 51=true := by decide +kernel
private theorem w0134_0012 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0134_0012_piece48 w0134_0012_piece49) (join_windows (step := 24) (j := 25) w0134_0012_piece50 w0134_0012_piece51))

private theorem w0134_0013_piece52 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 52=true := by decide +kernel
private theorem w0134_0013_piece53 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 53=true := by decide +kernel
private theorem w0134_0013_piece54 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 54=true := by decide +kernel
private theorem w0134_0013_piece55 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 55=true := by decide +kernel
private theorem w0134_0013 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0134_0013_piece52 w0134_0013_piece53) (join_windows (step := 24) (j := 27) w0134_0013_piece54 w0134_0013_piece55))

private theorem w0134_0014_piece56 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 56=true := by decide +kernel
private theorem w0134_0014_piece57 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 57=true := by decide +kernel
private theorem w0134_0014_piece58 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 58=true := by decide +kernel
private theorem w0134_0014_piece59 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 59=true := by decide +kernel
private theorem w0134_0014 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0134_0014_piece56 w0134_0014_piece57) (join_windows (step := 24) (j := 29) w0134_0014_piece58 w0134_0014_piece59))

private theorem w0134_0015_piece60 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 60=true := by decide +kernel
private theorem w0134_0015_piece61 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 61=true := by decide +kernel
private theorem w0134_0015_piece62 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 62=true := by decide +kernel
private theorem w0134_0015_piece63 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 63=true := by decide +kernel
private theorem w0134_0015 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0134_0015_piece60 w0134_0015_piece61) (join_windows (step := 24) (j := 31) w0134_0015_piece62 w0134_0015_piece63))

private theorem w0134_0016_piece64 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 64=true := by decide +kernel
private theorem w0134_0016_piece65 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 65=true := by decide +kernel
private theorem w0134_0016_piece66 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 66=true := by decide +kernel
private theorem w0134_0016_piece67 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 24 67=true := by decide +kernel
private theorem w0134_0016 : Machine.window 11 0 Numbers.base0134 PriceData.ledger0134 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w0134_0016_piece64 w0134_0016_piece65) (join_windows (step := 24) (j := 33) w0134_0016_piece66 w0134_0016_piece67))

theorem batch0134_0000 : Machine.batch 11 0 Numbers.base0134 PriceData.ledger0134 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0134_0000) w0134_0001) w0134_0002) w0134_0003) w0134_0004) w0134_0005) w0134_0006) w0134_0007) w0134_0008) w0134_0009) w0134_0010) w0134_0011) w0134_0012) w0134_0013) w0134_0014) w0134_0015) w0134_0016)

end Levine.BookPair.IntegerChecks
