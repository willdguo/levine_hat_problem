import Levine.BookPairNumbers.Part033
import Levine.BookPairPriceData.Part033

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

private theorem w0265_0000_piece0 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 0=true := by decide +kernel
private theorem w0265_0000_piece1 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 1=true := by decide +kernel
private theorem w0265_0000 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 0=true :=
  (join_windows (step := 48) (j := 0) w0265_0000_piece0 w0265_0000_piece1)

private theorem w0265_0001_piece2 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 2=true := by decide +kernel
private theorem w0265_0001_piece3 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 3=true := by decide +kernel
private theorem w0265_0001 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 1=true :=
  (join_windows (step := 48) (j := 1) w0265_0001_piece2 w0265_0001_piece3)

private theorem w0265_0002_piece4 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 4=true := by decide +kernel
private theorem w0265_0002_piece5 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 5=true := by decide +kernel
private theorem w0265_0002 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 2=true :=
  (join_windows (step := 48) (j := 2) w0265_0002_piece4 w0265_0002_piece5)

private theorem w0265_0003_piece6 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 6=true := by decide +kernel
private theorem w0265_0003_piece7 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 7=true := by decide +kernel
private theorem w0265_0003 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 3=true :=
  (join_windows (step := 48) (j := 3) w0265_0003_piece6 w0265_0003_piece7)

private theorem w0265_0004_piece8 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 8=true := by decide +kernel
private theorem w0265_0004_piece9 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 9=true := by decide +kernel
private theorem w0265_0004 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 4=true :=
  (join_windows (step := 48) (j := 4) w0265_0004_piece8 w0265_0004_piece9)

private theorem w0265_0005_piece10 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 10=true := by decide +kernel
private theorem w0265_0005_piece11 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 11=true := by decide +kernel
private theorem w0265_0005 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 5=true :=
  (join_windows (step := 48) (j := 5) w0265_0005_piece10 w0265_0005_piece11)

private theorem w0265_0006_piece12 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 12=true := by decide +kernel
private theorem w0265_0006_piece13 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 13=true := by decide +kernel
private theorem w0265_0006 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 6=true :=
  (join_windows (step := 48) (j := 6) w0265_0006_piece12 w0265_0006_piece13)

private theorem w0265_0007_piece14 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 14=true := by decide +kernel
private theorem w0265_0007_piece15 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 15=true := by decide +kernel
private theorem w0265_0007 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 7=true :=
  (join_windows (step := 48) (j := 7) w0265_0007_piece14 w0265_0007_piece15)

private theorem w0265_0008_piece16 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 16=true := by decide +kernel
private theorem w0265_0008_piece17 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 17=true := by decide +kernel
private theorem w0265_0008 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 8=true :=
  (join_windows (step := 48) (j := 8) w0265_0008_piece16 w0265_0008_piece17)

private theorem w0265_0009_piece18 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 18=true := by decide +kernel
private theorem w0265_0009_piece19 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 48 19=true := by decide +kernel
private theorem w0265_0009 : Machine.window 9 0 Numbers.base0265 PriceData.ledger0265 96 9=true :=
  (join_windows (step := 48) (j := 9) w0265_0009_piece18 w0265_0009_piece19)

theorem batch0265_0000 : Machine.batch 9 0 Numbers.base0265 PriceData.ledger0265 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0265_0000) w0265_0001) w0265_0002) w0265_0003) w0265_0004) w0265_0005) w0265_0006) w0265_0007) w0265_0008) w0265_0009)

private theorem w0274_0000_piece0 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 0=true := by decide +kernel
private theorem w0274_0000_piece1 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 1=true := by decide +kernel
private theorem w0274_0000 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 0=true :=
  (join_windows (step := 48) (j := 0) w0274_0000_piece0 w0274_0000_piece1)

private theorem w0274_0001_piece2 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 2=true := by decide +kernel
private theorem w0274_0001_piece3 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 3=true := by decide +kernel
private theorem w0274_0001 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 1=true :=
  (join_windows (step := 48) (j := 1) w0274_0001_piece2 w0274_0001_piece3)

private theorem w0274_0002_piece4 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 4=true := by decide +kernel
private theorem w0274_0002_piece5 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 5=true := by decide +kernel
private theorem w0274_0002 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 2=true :=
  (join_windows (step := 48) (j := 2) w0274_0002_piece4 w0274_0002_piece5)

private theorem w0274_0003_piece6 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 6=true := by decide +kernel
private theorem w0274_0003_piece7 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 7=true := by decide +kernel
private theorem w0274_0003 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 3=true :=
  (join_windows (step := 48) (j := 3) w0274_0003_piece6 w0274_0003_piece7)

private theorem w0274_0004_piece8 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 8=true := by decide +kernel
private theorem w0274_0004_piece9 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 9=true := by decide +kernel
private theorem w0274_0004 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 4=true :=
  (join_windows (step := 48) (j := 4) w0274_0004_piece8 w0274_0004_piece9)

private theorem w0274_0005_piece10 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 10=true := by decide +kernel
private theorem w0274_0005_piece11 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 11=true := by decide +kernel
private theorem w0274_0005 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 5=true :=
  (join_windows (step := 48) (j := 5) w0274_0005_piece10 w0274_0005_piece11)

private theorem w0274_0006_piece12 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 12=true := by decide +kernel
private theorem w0274_0006_piece13 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 13=true := by decide +kernel
private theorem w0274_0006 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 6=true :=
  (join_windows (step := 48) (j := 6) w0274_0006_piece12 w0274_0006_piece13)

private theorem w0274_0007_piece14 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 14=true := by decide +kernel
private theorem w0274_0007_piece15 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 15=true := by decide +kernel
private theorem w0274_0007 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 7=true :=
  (join_windows (step := 48) (j := 7) w0274_0007_piece14 w0274_0007_piece15)

private theorem w0274_0008_piece16 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 16=true := by decide +kernel
private theorem w0274_0008_piece17 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 17=true := by decide +kernel
private theorem w0274_0008 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 8=true :=
  (join_windows (step := 48) (j := 8) w0274_0008_piece16 w0274_0008_piece17)

private theorem w0274_0009_piece18 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 18=true := by decide +kernel
private theorem w0274_0009_piece19 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 19=true := by decide +kernel
private theorem w0274_0009 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 9=true :=
  (join_windows (step := 48) (j := 9) w0274_0009_piece18 w0274_0009_piece19)

private theorem w0274_0010_piece20 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 20=true := by decide +kernel
private theorem w0274_0010_piece21 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 48 21=true := by decide +kernel
private theorem w0274_0010 : Machine.window 10 0 Numbers.base0274 PriceData.ledger0274 96 10=true :=
  (join_windows (step := 48) (j := 10) w0274_0010_piece20 w0274_0010_piece21)

theorem batch0274_0000 : Machine.batch 10 0 Numbers.base0274 PriceData.ledger0274 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0274_0000) w0274_0001) w0274_0002) w0274_0003) w0274_0004) w0274_0005) w0274_0006) w0274_0007) w0274_0008) w0274_0009) w0274_0010)

private theorem w0275_0000_piece0 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 0=true := by decide +kernel
private theorem w0275_0000_piece1 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 1=true := by decide +kernel
private theorem w0275_0000 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 0=true :=
  (join_windows (step := 48) (j := 0) w0275_0000_piece0 w0275_0000_piece1)

private theorem w0275_0001_piece2 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 2=true := by decide +kernel
private theorem w0275_0001_piece3 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 3=true := by decide +kernel
private theorem w0275_0001 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 1=true :=
  (join_windows (step := 48) (j := 1) w0275_0001_piece2 w0275_0001_piece3)

private theorem w0275_0002_piece4 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 4=true := by decide +kernel
private theorem w0275_0002_piece5 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 5=true := by decide +kernel
private theorem w0275_0002 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 2=true :=
  (join_windows (step := 48) (j := 2) w0275_0002_piece4 w0275_0002_piece5)

private theorem w0275_0003_piece6 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 6=true := by decide +kernel
private theorem w0275_0003_piece7 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 7=true := by decide +kernel
private theorem w0275_0003 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 3=true :=
  (join_windows (step := 48) (j := 3) w0275_0003_piece6 w0275_0003_piece7)

private theorem w0275_0004_piece8 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 8=true := by decide +kernel
private theorem w0275_0004_piece9 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 9=true := by decide +kernel
private theorem w0275_0004 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 4=true :=
  (join_windows (step := 48) (j := 4) w0275_0004_piece8 w0275_0004_piece9)

private theorem w0275_0005_piece10 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 10=true := by decide +kernel
private theorem w0275_0005_piece11 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 11=true := by decide +kernel
private theorem w0275_0005 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 5=true :=
  (join_windows (step := 48) (j := 5) w0275_0005_piece10 w0275_0005_piece11)

private theorem w0275_0006_piece12 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 12=true := by decide +kernel
private theorem w0275_0006_piece13 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 13=true := by decide +kernel
private theorem w0275_0006 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 6=true :=
  (join_windows (step := 48) (j := 6) w0275_0006_piece12 w0275_0006_piece13)

private theorem w0275_0007_piece14 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 14=true := by decide +kernel
private theorem w0275_0007_piece15 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 15=true := by decide +kernel
private theorem w0275_0007 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 7=true :=
  (join_windows (step := 48) (j := 7) w0275_0007_piece14 w0275_0007_piece15)

private theorem w0275_0008_piece16 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 16=true := by decide +kernel
private theorem w0275_0008_piece17 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 17=true := by decide +kernel
private theorem w0275_0008 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 8=true :=
  (join_windows (step := 48) (j := 8) w0275_0008_piece16 w0275_0008_piece17)

private theorem w0275_0009_piece18 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 18=true := by decide +kernel
private theorem w0275_0009_piece19 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 19=true := by decide +kernel
private theorem w0275_0009 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 9=true :=
  (join_windows (step := 48) (j := 9) w0275_0009_piece18 w0275_0009_piece19)

private theorem w0275_0010_piece20 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 20=true := by decide +kernel
private theorem w0275_0010_piece21 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 21=true := by decide +kernel
private theorem w0275_0010 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 10=true :=
  (join_windows (step := 48) (j := 10) w0275_0010_piece20 w0275_0010_piece21)

private theorem w0275_0011_piece22 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 22=true := by decide +kernel
private theorem w0275_0011_piece23 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 23=true := by decide +kernel
private theorem w0275_0011 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 11=true :=
  (join_windows (step := 48) (j := 11) w0275_0011_piece22 w0275_0011_piece23)

private theorem w0275_0012_piece24 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 24=true := by decide +kernel
private theorem w0275_0012_piece25 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 48 25=true := by decide +kernel
private theorem w0275_0012 : Machine.window 8 0 Numbers.base0275 PriceData.ledger0275 96 12=true :=
  (join_windows (step := 48) (j := 12) w0275_0012_piece24 w0275_0012_piece25)

theorem batch0275_0000 : Machine.batch 8 0 Numbers.base0275 PriceData.ledger0275 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0275_0000) w0275_0001) w0275_0002) w0275_0003) w0275_0004) w0275_0005) w0275_0006) w0275_0007) w0275_0008) w0275_0009) w0275_0010) w0275_0011) w0275_0012)

private theorem w0277_0000_piece0 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 0=true := by decide +kernel
private theorem w0277_0000_piece1 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 1=true := by decide +kernel
private theorem w0277_0000 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 0=true :=
  (join_windows (step := 48) (j := 0) w0277_0000_piece0 w0277_0000_piece1)

private theorem w0277_0001_piece2 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 2=true := by decide +kernel
private theorem w0277_0001_piece3 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 3=true := by decide +kernel
private theorem w0277_0001 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 1=true :=
  (join_windows (step := 48) (j := 1) w0277_0001_piece2 w0277_0001_piece3)

private theorem w0277_0002_piece4 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 4=true := by decide +kernel
private theorem w0277_0002_piece5 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 5=true := by decide +kernel
private theorem w0277_0002 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 2=true :=
  (join_windows (step := 48) (j := 2) w0277_0002_piece4 w0277_0002_piece5)

private theorem w0277_0003_piece6 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 6=true := by decide +kernel
private theorem w0277_0003_piece7 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 7=true := by decide +kernel
private theorem w0277_0003 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 3=true :=
  (join_windows (step := 48) (j := 3) w0277_0003_piece6 w0277_0003_piece7)

private theorem w0277_0004_piece8 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 8=true := by decide +kernel
private theorem w0277_0004_piece9 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 9=true := by decide +kernel
private theorem w0277_0004 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 4=true :=
  (join_windows (step := 48) (j := 4) w0277_0004_piece8 w0277_0004_piece9)

private theorem w0277_0005_piece10 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 10=true := by decide +kernel
private theorem w0277_0005_piece11 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 11=true := by decide +kernel
private theorem w0277_0005 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 5=true :=
  (join_windows (step := 48) (j := 5) w0277_0005_piece10 w0277_0005_piece11)

private theorem w0277_0006_piece12 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 12=true := by decide +kernel
private theorem w0277_0006_piece13 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 13=true := by decide +kernel
private theorem w0277_0006 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 6=true :=
  (join_windows (step := 48) (j := 6) w0277_0006_piece12 w0277_0006_piece13)

private theorem w0277_0007_piece14 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 14=true := by decide +kernel
private theorem w0277_0007_piece15 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 15=true := by decide +kernel
private theorem w0277_0007 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 7=true :=
  (join_windows (step := 48) (j := 7) w0277_0007_piece14 w0277_0007_piece15)

private theorem w0277_0008_piece16 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 16=true := by decide +kernel
private theorem w0277_0008_piece17 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 17=true := by decide +kernel
private theorem w0277_0008 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 8=true :=
  (join_windows (step := 48) (j := 8) w0277_0008_piece16 w0277_0008_piece17)

private theorem w0277_0009_piece18 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 18=true := by decide +kernel
private theorem w0277_0009_piece19 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 19=true := by decide +kernel
private theorem w0277_0009 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 9=true :=
  (join_windows (step := 48) (j := 9) w0277_0009_piece18 w0277_0009_piece19)

private theorem w0277_0010_piece20 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 20=true := by decide +kernel
private theorem w0277_0010_piece21 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 21=true := by decide +kernel
private theorem w0277_0010 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 10=true :=
  (join_windows (step := 48) (j := 10) w0277_0010_piece20 w0277_0010_piece21)

private theorem w0277_0011_piece22 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 22=true := by decide +kernel
private theorem w0277_0011_piece23 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 23=true := by decide +kernel
private theorem w0277_0011 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 11=true :=
  (join_windows (step := 48) (j := 11) w0277_0011_piece22 w0277_0011_piece23)

private theorem w0277_0012_piece24 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 24=true := by decide +kernel
private theorem w0277_0012_piece25 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 48 25=true := by decide +kernel
private theorem w0277_0012 : Machine.window 8 0 Numbers.base0277 PriceData.ledger0277 96 12=true :=
  (join_windows (step := 48) (j := 12) w0277_0012_piece24 w0277_0012_piece25)

theorem batch0277_0000 : Machine.batch 8 0 Numbers.base0277 PriceData.ledger0277 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0277_0000) w0277_0001) w0277_0002) w0277_0003) w0277_0004) w0277_0005) w0277_0006) w0277_0007) w0277_0008) w0277_0009) w0277_0010) w0277_0011) w0277_0012)

private theorem w0276_0000_piece0 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 0=true := by decide +kernel
private theorem w0276_0000_piece1 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 1=true := by decide +kernel
private theorem w0276_0000 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 0=true :=
  (join_windows (step := 48) (j := 0) w0276_0000_piece0 w0276_0000_piece1)

private theorem w0276_0001_piece2 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 2=true := by decide +kernel
private theorem w0276_0001_piece3 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 3=true := by decide +kernel
private theorem w0276_0001 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 1=true :=
  (join_windows (step := 48) (j := 1) w0276_0001_piece2 w0276_0001_piece3)

private theorem w0276_0002_piece4 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 4=true := by decide +kernel
private theorem w0276_0002_piece5 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 5=true := by decide +kernel
private theorem w0276_0002 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 2=true :=
  (join_windows (step := 48) (j := 2) w0276_0002_piece4 w0276_0002_piece5)

private theorem w0276_0003_piece6 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 6=true := by decide +kernel
private theorem w0276_0003_piece7 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 7=true := by decide +kernel
private theorem w0276_0003 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 3=true :=
  (join_windows (step := 48) (j := 3) w0276_0003_piece6 w0276_0003_piece7)

private theorem w0276_0004_piece8 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 8=true := by decide +kernel
private theorem w0276_0004_piece9 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 9=true := by decide +kernel
private theorem w0276_0004 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 4=true :=
  (join_windows (step := 48) (j := 4) w0276_0004_piece8 w0276_0004_piece9)

private theorem w0276_0005_piece10 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 10=true := by decide +kernel
private theorem w0276_0005_piece11 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 11=true := by decide +kernel
private theorem w0276_0005 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 5=true :=
  (join_windows (step := 48) (j := 5) w0276_0005_piece10 w0276_0005_piece11)

private theorem w0276_0006_piece12 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 12=true := by decide +kernel
private theorem w0276_0006_piece13 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 13=true := by decide +kernel
private theorem w0276_0006 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 6=true :=
  (join_windows (step := 48) (j := 6) w0276_0006_piece12 w0276_0006_piece13)

private theorem w0276_0007_piece14 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 14=true := by decide +kernel
private theorem w0276_0007_piece15 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 15=true := by decide +kernel
private theorem w0276_0007 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 7=true :=
  (join_windows (step := 48) (j := 7) w0276_0007_piece14 w0276_0007_piece15)

private theorem w0276_0008_piece16 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 16=true := by decide +kernel
private theorem w0276_0008_piece17 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 17=true := by decide +kernel
private theorem w0276_0008 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 8=true :=
  (join_windows (step := 48) (j := 8) w0276_0008_piece16 w0276_0008_piece17)

private theorem w0276_0009_piece18 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 18=true := by decide +kernel
private theorem w0276_0009_piece19 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 19=true := by decide +kernel
private theorem w0276_0009 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 9=true :=
  (join_windows (step := 48) (j := 9) w0276_0009_piece18 w0276_0009_piece19)

private theorem w0276_0010_piece20 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 20=true := by decide +kernel
private theorem w0276_0010_piece21 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 21=true := by decide +kernel
private theorem w0276_0010 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 10=true :=
  (join_windows (step := 48) (j := 10) w0276_0010_piece20 w0276_0010_piece21)

private theorem w0276_0011_piece22 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 22=true := by decide +kernel
private theorem w0276_0011_piece23 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 23=true := by decide +kernel
private theorem w0276_0011 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 11=true :=
  (join_windows (step := 48) (j := 11) w0276_0011_piece22 w0276_0011_piece23)

private theorem w0276_0012_piece24 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 24=true := by decide +kernel
private theorem w0276_0012_piece25 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 25=true := by decide +kernel
private theorem w0276_0012 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 12=true :=
  (join_windows (step := 48) (j := 12) w0276_0012_piece24 w0276_0012_piece25)

private theorem w0276_0013_piece26 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 26=true := by decide +kernel
private theorem w0276_0013_piece27 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 27=true := by decide +kernel
private theorem w0276_0013 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 13=true :=
  (join_windows (step := 48) (j := 13) w0276_0013_piece26 w0276_0013_piece27)

private theorem w0276_0014_piece28 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 28=true := by decide +kernel
private theorem w0276_0014_piece29 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 29=true := by decide +kernel
private theorem w0276_0014 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 14=true :=
  (join_windows (step := 48) (j := 14) w0276_0014_piece28 w0276_0014_piece29)

private theorem w0276_0015_piece30 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 30=true := by decide +kernel
private theorem w0276_0015_piece31 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 48 31=true := by decide +kernel
private theorem w0276_0015 : Machine.window 9 0 Numbers.base0276 PriceData.ledger0276 96 15=true :=
  (join_windows (step := 48) (j := 15) w0276_0015_piece30 w0276_0015_piece31)

theorem batch0276_0000 : Machine.batch 9 0 Numbers.base0276 PriceData.ledger0276 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0276_0000) w0276_0001) w0276_0002) w0276_0003) w0276_0004) w0276_0005) w0276_0006) w0276_0007) w0276_0008) w0276_0009) w0276_0010) w0276_0011) w0276_0012) w0276_0013) w0276_0014) w0276_0015)

end Levine.BookPair.IntegerChecks
