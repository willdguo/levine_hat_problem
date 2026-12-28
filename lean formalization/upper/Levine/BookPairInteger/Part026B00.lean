import Levine.BookPairNumbers.Part026
import Levine.BookPairPriceData.Part026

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

private theorem w0195_0000_piece0 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 0=true := by decide +kernel
private theorem w0195_0000_piece1 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 1=true := by decide +kernel
private theorem w0195_0000 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 0=true :=
  (join_windows (step := 48) (j := 0) w0195_0000_piece0 w0195_0000_piece1)

private theorem w0195_0001_piece2 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 2=true := by decide +kernel
private theorem w0195_0001_piece3 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 3=true := by decide +kernel
private theorem w0195_0001 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 1=true :=
  (join_windows (step := 48) (j := 1) w0195_0001_piece2 w0195_0001_piece3)

private theorem w0195_0002_piece4 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 4=true := by decide +kernel
private theorem w0195_0002_piece5 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 5=true := by decide +kernel
private theorem w0195_0002 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 2=true :=
  (join_windows (step := 48) (j := 2) w0195_0002_piece4 w0195_0002_piece5)

private theorem w0195_0003_piece6 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 6=true := by decide +kernel
private theorem w0195_0003_piece7 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 7=true := by decide +kernel
private theorem w0195_0003 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 3=true :=
  (join_windows (step := 48) (j := 3) w0195_0003_piece6 w0195_0003_piece7)

private theorem w0195_0004_piece8 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 8=true := by decide +kernel
private theorem w0195_0004_piece9 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 9=true := by decide +kernel
private theorem w0195_0004 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 4=true :=
  (join_windows (step := 48) (j := 4) w0195_0004_piece8 w0195_0004_piece9)

private theorem w0195_0005_piece10 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 10=true := by decide +kernel
private theorem w0195_0005_piece11 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 11=true := by decide +kernel
private theorem w0195_0005 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 5=true :=
  (join_windows (step := 48) (j := 5) w0195_0005_piece10 w0195_0005_piece11)

private theorem w0195_0006_piece12 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 12=true := by decide +kernel
private theorem w0195_0006_piece13 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 13=true := by decide +kernel
private theorem w0195_0006 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 6=true :=
  (join_windows (step := 48) (j := 6) w0195_0006_piece12 w0195_0006_piece13)

private theorem w0195_0007_piece14 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 14=true := by decide +kernel
private theorem w0195_0007_piece15 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 15=true := by decide +kernel
private theorem w0195_0007 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 7=true :=
  (join_windows (step := 48) (j := 7) w0195_0007_piece14 w0195_0007_piece15)

private theorem w0195_0008_piece16 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 16=true := by decide +kernel
private theorem w0195_0008_piece17 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 48 17=true := by decide +kernel
private theorem w0195_0008 : Machine.window 9 0 Numbers.base0195 PriceData.ledger0195 96 8=true :=
  (join_windows (step := 48) (j := 8) w0195_0008_piece16 w0195_0008_piece17)

theorem batch0195_0000 : Machine.batch 9 0 Numbers.base0195 PriceData.ledger0195 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0195_0000) w0195_0001) w0195_0002) w0195_0003) w0195_0004) w0195_0005) w0195_0006) w0195_0007) w0195_0008)

private theorem w0196_0000_piece0 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 0=true := by decide +kernel
private theorem w0196_0000_piece1 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 1=true := by decide +kernel
private theorem w0196_0000 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 0=true :=
  (join_windows (step := 48) (j := 0) w0196_0000_piece0 w0196_0000_piece1)

private theorem w0196_0001_piece2 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 2=true := by decide +kernel
private theorem w0196_0001_piece3 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 3=true := by decide +kernel
private theorem w0196_0001 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 1=true :=
  (join_windows (step := 48) (j := 1) w0196_0001_piece2 w0196_0001_piece3)

private theorem w0196_0002_piece4 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 4=true := by decide +kernel
private theorem w0196_0002_piece5 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 5=true := by decide +kernel
private theorem w0196_0002 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 2=true :=
  (join_windows (step := 48) (j := 2) w0196_0002_piece4 w0196_0002_piece5)

private theorem w0196_0003_piece6 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 6=true := by decide +kernel
private theorem w0196_0003_piece7 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 7=true := by decide +kernel
private theorem w0196_0003 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 3=true :=
  (join_windows (step := 48) (j := 3) w0196_0003_piece6 w0196_0003_piece7)

private theorem w0196_0004_piece8 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 8=true := by decide +kernel
private theorem w0196_0004_piece9 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 9=true := by decide +kernel
private theorem w0196_0004 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 4=true :=
  (join_windows (step := 48) (j := 4) w0196_0004_piece8 w0196_0004_piece9)

private theorem w0196_0005_piece10 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 10=true := by decide +kernel
private theorem w0196_0005_piece11 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 11=true := by decide +kernel
private theorem w0196_0005 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 5=true :=
  (join_windows (step := 48) (j := 5) w0196_0005_piece10 w0196_0005_piece11)

private theorem w0196_0006_piece12 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 12=true := by decide +kernel
private theorem w0196_0006_piece13 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 13=true := by decide +kernel
private theorem w0196_0006 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 6=true :=
  (join_windows (step := 48) (j := 6) w0196_0006_piece12 w0196_0006_piece13)

private theorem w0196_0007_piece14 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 14=true := by decide +kernel
private theorem w0196_0007_piece15 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 15=true := by decide +kernel
private theorem w0196_0007 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 7=true :=
  (join_windows (step := 48) (j := 7) w0196_0007_piece14 w0196_0007_piece15)

private theorem w0196_0008_piece16 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 16=true := by decide +kernel
private theorem w0196_0008_piece17 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 17=true := by decide +kernel
private theorem w0196_0008 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 8=true :=
  (join_windows (step := 48) (j := 8) w0196_0008_piece16 w0196_0008_piece17)

private theorem w0196_0009_piece18 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 18=true := by decide +kernel
private theorem w0196_0009_piece19 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 19=true := by decide +kernel
private theorem w0196_0009 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 9=true :=
  (join_windows (step := 48) (j := 9) w0196_0009_piece18 w0196_0009_piece19)

private theorem w0196_0010_piece20 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 20=true := by decide +kernel
private theorem w0196_0010_piece21 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 48 21=true := by decide +kernel
private theorem w0196_0010 : Machine.window 10 0 Numbers.base0196 PriceData.ledger0196 96 10=true :=
  (join_windows (step := 48) (j := 10) w0196_0010_piece20 w0196_0010_piece21)

theorem batch0196_0000 : Machine.batch 10 0 Numbers.base0196 PriceData.ledger0196 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0196_0000) w0196_0001) w0196_0002) w0196_0003) w0196_0004) w0196_0005) w0196_0006) w0196_0007) w0196_0008) w0196_0009) w0196_0010)

private theorem w0177_0000_piece0 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 0=true := by decide +kernel
private theorem w0177_0000_piece1 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 1=true := by decide +kernel
private theorem w0177_0000 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 0=true :=
  (join_windows (step := 48) (j := 0) w0177_0000_piece0 w0177_0000_piece1)

private theorem w0177_0001_piece2 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 2=true := by decide +kernel
private theorem w0177_0001_piece3 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 3=true := by decide +kernel
private theorem w0177_0001 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 1=true :=
  (join_windows (step := 48) (j := 1) w0177_0001_piece2 w0177_0001_piece3)

private theorem w0177_0002_piece4 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 4=true := by decide +kernel
private theorem w0177_0002_piece5 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 5=true := by decide +kernel
private theorem w0177_0002 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 2=true :=
  (join_windows (step := 48) (j := 2) w0177_0002_piece4 w0177_0002_piece5)

private theorem w0177_0003_piece6 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 6=true := by decide +kernel
private theorem w0177_0003_piece7 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 7=true := by decide +kernel
private theorem w0177_0003 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 3=true :=
  (join_windows (step := 48) (j := 3) w0177_0003_piece6 w0177_0003_piece7)

private theorem w0177_0004_piece8 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 8=true := by decide +kernel
private theorem w0177_0004_piece9 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 9=true := by decide +kernel
private theorem w0177_0004 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 4=true :=
  (join_windows (step := 48) (j := 4) w0177_0004_piece8 w0177_0004_piece9)

private theorem w0177_0005_piece10 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 10=true := by decide +kernel
private theorem w0177_0005_piece11 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 11=true := by decide +kernel
private theorem w0177_0005 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 5=true :=
  (join_windows (step := 48) (j := 5) w0177_0005_piece10 w0177_0005_piece11)

private theorem w0177_0006_piece12 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 12=true := by decide +kernel
private theorem w0177_0006_piece13 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 13=true := by decide +kernel
private theorem w0177_0006 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 6=true :=
  (join_windows (step := 48) (j := 6) w0177_0006_piece12 w0177_0006_piece13)

private theorem w0177_0007_piece14 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 14=true := by decide +kernel
private theorem w0177_0007_piece15 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 15=true := by decide +kernel
private theorem w0177_0007 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 7=true :=
  (join_windows (step := 48) (j := 7) w0177_0007_piece14 w0177_0007_piece15)

private theorem w0177_0008_piece16 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 16=true := by decide +kernel
private theorem w0177_0008_piece17 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 17=true := by decide +kernel
private theorem w0177_0008 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 8=true :=
  (join_windows (step := 48) (j := 8) w0177_0008_piece16 w0177_0008_piece17)

private theorem w0177_0009_piece18 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 18=true := by decide +kernel
private theorem w0177_0009_piece19 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 19=true := by decide +kernel
private theorem w0177_0009 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 9=true :=
  (join_windows (step := 48) (j := 9) w0177_0009_piece18 w0177_0009_piece19)

private theorem w0177_0010_piece20 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 20=true := by decide +kernel
private theorem w0177_0010_piece21 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 48 21=true := by decide +kernel
private theorem w0177_0010 : Machine.window 10 0 Numbers.base0177 PriceData.ledger0177 96 10=true :=
  (join_windows (step := 48) (j := 10) w0177_0010_piece20 w0177_0010_piece21)

theorem batch0177_0000 : Machine.batch 10 0 Numbers.base0177 PriceData.ledger0177 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0177_0000) w0177_0001) w0177_0002) w0177_0003) w0177_0004) w0177_0005) w0177_0006) w0177_0007) w0177_0008) w0177_0009) w0177_0010)

private theorem w0173_0000_piece0 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 0=true := by decide +kernel
private theorem w0173_0000_piece1 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 1=true := by decide +kernel
private theorem w0173_0000 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 0=true :=
  (join_windows (step := 48) (j := 0) w0173_0000_piece0 w0173_0000_piece1)

private theorem w0173_0001_piece2 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 2=true := by decide +kernel
private theorem w0173_0001_piece3 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 3=true := by decide +kernel
private theorem w0173_0001 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 1=true :=
  (join_windows (step := 48) (j := 1) w0173_0001_piece2 w0173_0001_piece3)

private theorem w0173_0002_piece4 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 4=true := by decide +kernel
private theorem w0173_0002_piece5 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 5=true := by decide +kernel
private theorem w0173_0002 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 2=true :=
  (join_windows (step := 48) (j := 2) w0173_0002_piece4 w0173_0002_piece5)

private theorem w0173_0003_piece6 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 6=true := by decide +kernel
private theorem w0173_0003_piece7 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 7=true := by decide +kernel
private theorem w0173_0003 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 3=true :=
  (join_windows (step := 48) (j := 3) w0173_0003_piece6 w0173_0003_piece7)

private theorem w0173_0004_piece8 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 8=true := by decide +kernel
private theorem w0173_0004_piece9 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 9=true := by decide +kernel
private theorem w0173_0004 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 4=true :=
  (join_windows (step := 48) (j := 4) w0173_0004_piece8 w0173_0004_piece9)

private theorem w0173_0005_piece10 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 10=true := by decide +kernel
private theorem w0173_0005_piece11 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 11=true := by decide +kernel
private theorem w0173_0005 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 5=true :=
  (join_windows (step := 48) (j := 5) w0173_0005_piece10 w0173_0005_piece11)

private theorem w0173_0006_piece12 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 12=true := by decide +kernel
private theorem w0173_0006_piece13 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 13=true := by decide +kernel
private theorem w0173_0006 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 6=true :=
  (join_windows (step := 48) (j := 6) w0173_0006_piece12 w0173_0006_piece13)

private theorem w0173_0007_piece14 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 14=true := by decide +kernel
private theorem w0173_0007_piece15 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 15=true := by decide +kernel
private theorem w0173_0007 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 7=true :=
  (join_windows (step := 48) (j := 7) w0173_0007_piece14 w0173_0007_piece15)

private theorem w0173_0008_piece16 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 16=true := by decide +kernel
private theorem w0173_0008_piece17 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 17=true := by decide +kernel
private theorem w0173_0008 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 8=true :=
  (join_windows (step := 48) (j := 8) w0173_0008_piece16 w0173_0008_piece17)

private theorem w0173_0009_piece18 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 18=true := by decide +kernel
private theorem w0173_0009_piece19 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 19=true := by decide +kernel
private theorem w0173_0009 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 9=true :=
  (join_windows (step := 48) (j := 9) w0173_0009_piece18 w0173_0009_piece19)

private theorem w0173_0010_piece20 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 20=true := by decide +kernel
private theorem w0173_0010_piece21 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 48 21=true := by decide +kernel
private theorem w0173_0010 : Machine.window 10 0 Numbers.base0173 PriceData.ledger0173 96 10=true :=
  (join_windows (step := 48) (j := 10) w0173_0010_piece20 w0173_0010_piece21)

theorem batch0173_0000 : Machine.batch 10 0 Numbers.base0173 PriceData.ledger0173 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0173_0000) w0173_0001) w0173_0002) w0173_0003) w0173_0004) w0173_0005) w0173_0006) w0173_0007) w0173_0008) w0173_0009) w0173_0010)

private theorem w0179_0000_piece0 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 0=true := by decide +kernel
private theorem w0179_0000_piece1 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 1=true := by decide +kernel
private theorem w0179_0000_piece2 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 2=true := by decide +kernel
private theorem w0179_0000_piece3 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 3=true := by decide +kernel
private theorem w0179_0000 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0179_0000_piece0 w0179_0000_piece1) (join_windows (step := 24) (j := 1) w0179_0000_piece2 w0179_0000_piece3))

private theorem w0179_0001_piece4 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 4=true := by decide +kernel
private theorem w0179_0001_piece5 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 5=true := by decide +kernel
private theorem w0179_0001_piece6 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 6=true := by decide +kernel
private theorem w0179_0001_piece7 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 7=true := by decide +kernel
private theorem w0179_0001 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0179_0001_piece4 w0179_0001_piece5) (join_windows (step := 24) (j := 3) w0179_0001_piece6 w0179_0001_piece7))

private theorem w0179_0002_piece8 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 8=true := by decide +kernel
private theorem w0179_0002_piece9 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 9=true := by decide +kernel
private theorem w0179_0002_piece10 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 10=true := by decide +kernel
private theorem w0179_0002_piece11 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 11=true := by decide +kernel
private theorem w0179_0002 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0179_0002_piece8 w0179_0002_piece9) (join_windows (step := 24) (j := 5) w0179_0002_piece10 w0179_0002_piece11))

private theorem w0179_0003_piece12 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 12=true := by decide +kernel
private theorem w0179_0003_piece13 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 13=true := by decide +kernel
private theorem w0179_0003_piece14 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 14=true := by decide +kernel
private theorem w0179_0003_piece15 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 15=true := by decide +kernel
private theorem w0179_0003 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0179_0003_piece12 w0179_0003_piece13) (join_windows (step := 24) (j := 7) w0179_0003_piece14 w0179_0003_piece15))

private theorem w0179_0004_piece16 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 16=true := by decide +kernel
private theorem w0179_0004_piece17 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 17=true := by decide +kernel
private theorem w0179_0004_piece18 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 18=true := by decide +kernel
private theorem w0179_0004_piece19 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 19=true := by decide +kernel
private theorem w0179_0004 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0179_0004_piece16 w0179_0004_piece17) (join_windows (step := 24) (j := 9) w0179_0004_piece18 w0179_0004_piece19))

private theorem w0179_0005_piece20 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 20=true := by decide +kernel
private theorem w0179_0005_piece21 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 21=true := by decide +kernel
private theorem w0179_0005_piece22 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 22=true := by decide +kernel
private theorem w0179_0005_piece23 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 23=true := by decide +kernel
private theorem w0179_0005 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0179_0005_piece20 w0179_0005_piece21) (join_windows (step := 24) (j := 11) w0179_0005_piece22 w0179_0005_piece23))

private theorem w0179_0006_piece24 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 24=true := by decide +kernel
private theorem w0179_0006_piece25 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 25=true := by decide +kernel
private theorem w0179_0006_piece26 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 26=true := by decide +kernel
private theorem w0179_0006_piece27 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 27=true := by decide +kernel
private theorem w0179_0006 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0179_0006_piece24 w0179_0006_piece25) (join_windows (step := 24) (j := 13) w0179_0006_piece26 w0179_0006_piece27))

private theorem w0179_0007_piece28 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 28=true := by decide +kernel
private theorem w0179_0007_piece29 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 29=true := by decide +kernel
private theorem w0179_0007_piece30 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 30=true := by decide +kernel
private theorem w0179_0007_piece31 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 31=true := by decide +kernel
private theorem w0179_0007 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0179_0007_piece28 w0179_0007_piece29) (join_windows (step := 24) (j := 15) w0179_0007_piece30 w0179_0007_piece31))

private theorem w0179_0008_piece32 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 32=true := by decide +kernel
private theorem w0179_0008_piece33 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 33=true := by decide +kernel
private theorem w0179_0008_piece34 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 34=true := by decide +kernel
private theorem w0179_0008_piece35 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 35=true := by decide +kernel
private theorem w0179_0008 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0179_0008_piece32 w0179_0008_piece33) (join_windows (step := 24) (j := 17) w0179_0008_piece34 w0179_0008_piece35))

private theorem w0179_0009_piece36 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 36=true := by decide +kernel
private theorem w0179_0009_piece37 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 37=true := by decide +kernel
private theorem w0179_0009_piece38 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 38=true := by decide +kernel
private theorem w0179_0009_piece39 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 39=true := by decide +kernel
private theorem w0179_0009 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0179_0009_piece36 w0179_0009_piece37) (join_windows (step := 24) (j := 19) w0179_0009_piece38 w0179_0009_piece39))

private theorem w0179_0010_piece40 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 40=true := by decide +kernel
private theorem w0179_0010_piece41 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 41=true := by decide +kernel
private theorem w0179_0010_piece42 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 42=true := by decide +kernel
private theorem w0179_0010_piece43 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 43=true := by decide +kernel
private theorem w0179_0010 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0179_0010_piece40 w0179_0010_piece41) (join_windows (step := 24) (j := 21) w0179_0010_piece42 w0179_0010_piece43))

private theorem w0179_0011_piece44 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 44=true := by decide +kernel
private theorem w0179_0011_piece45 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 45=true := by decide +kernel
private theorem w0179_0011_piece46 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 46=true := by decide +kernel
private theorem w0179_0011_piece47 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 24 47=true := by decide +kernel
private theorem w0179_0011 : Machine.window 11 0 Numbers.base0179 PriceData.ledger0179 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0179_0011_piece44 w0179_0011_piece45) (join_windows (step := 24) (j := 23) w0179_0011_piece46 w0179_0011_piece47))

theorem batch0179_0000 : Machine.batch 11 0 Numbers.base0179 PriceData.ledger0179 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0179_0000) w0179_0001) w0179_0002) w0179_0003) w0179_0004) w0179_0005) w0179_0006) w0179_0007) w0179_0008) w0179_0009) w0179_0010) w0179_0011)

private theorem w0180_0000_piece0 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 0=true := by decide +kernel
private theorem w0180_0000_piece1 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 1=true := by decide +kernel
private theorem w0180_0000_piece2 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 2=true := by decide +kernel
private theorem w0180_0000_piece3 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 3=true := by decide +kernel
private theorem w0180_0000 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0180_0000_piece0 w0180_0000_piece1) (join_windows (step := 24) (j := 1) w0180_0000_piece2 w0180_0000_piece3))

private theorem w0180_0001_piece4 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 4=true := by decide +kernel
private theorem w0180_0001_piece5 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 5=true := by decide +kernel
private theorem w0180_0001_piece6 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 6=true := by decide +kernel
private theorem w0180_0001_piece7 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 7=true := by decide +kernel
private theorem w0180_0001 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0180_0001_piece4 w0180_0001_piece5) (join_windows (step := 24) (j := 3) w0180_0001_piece6 w0180_0001_piece7))

private theorem w0180_0002_piece8 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 8=true := by decide +kernel
private theorem w0180_0002_piece9 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 9=true := by decide +kernel
private theorem w0180_0002_piece10 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 10=true := by decide +kernel
private theorem w0180_0002_piece11 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 11=true := by decide +kernel
private theorem w0180_0002 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0180_0002_piece8 w0180_0002_piece9) (join_windows (step := 24) (j := 5) w0180_0002_piece10 w0180_0002_piece11))

private theorem w0180_0003_piece12 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 12=true := by decide +kernel
private theorem w0180_0003_piece13 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 13=true := by decide +kernel
private theorem w0180_0003_piece14 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 14=true := by decide +kernel
private theorem w0180_0003_piece15 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 15=true := by decide +kernel
private theorem w0180_0003 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0180_0003_piece12 w0180_0003_piece13) (join_windows (step := 24) (j := 7) w0180_0003_piece14 w0180_0003_piece15))

private theorem w0180_0004_piece16 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 16=true := by decide +kernel
private theorem w0180_0004_piece17 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 17=true := by decide +kernel
private theorem w0180_0004_piece18 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 18=true := by decide +kernel
private theorem w0180_0004_piece19 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 19=true := by decide +kernel
private theorem w0180_0004 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0180_0004_piece16 w0180_0004_piece17) (join_windows (step := 24) (j := 9) w0180_0004_piece18 w0180_0004_piece19))

private theorem w0180_0005_piece20 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 20=true := by decide +kernel
private theorem w0180_0005_piece21 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 21=true := by decide +kernel
private theorem w0180_0005_piece22 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 22=true := by decide +kernel
private theorem w0180_0005_piece23 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 23=true := by decide +kernel
private theorem w0180_0005 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0180_0005_piece20 w0180_0005_piece21) (join_windows (step := 24) (j := 11) w0180_0005_piece22 w0180_0005_piece23))

private theorem w0180_0006_piece24 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 24=true := by decide +kernel
private theorem w0180_0006_piece25 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 25=true := by decide +kernel
private theorem w0180_0006_piece26 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 26=true := by decide +kernel
private theorem w0180_0006_piece27 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 27=true := by decide +kernel
private theorem w0180_0006 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0180_0006_piece24 w0180_0006_piece25) (join_windows (step := 24) (j := 13) w0180_0006_piece26 w0180_0006_piece27))

private theorem w0180_0007_piece28 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 28=true := by decide +kernel
private theorem w0180_0007_piece29 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 29=true := by decide +kernel
private theorem w0180_0007_piece30 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 30=true := by decide +kernel
private theorem w0180_0007_piece31 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 31=true := by decide +kernel
private theorem w0180_0007 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0180_0007_piece28 w0180_0007_piece29) (join_windows (step := 24) (j := 15) w0180_0007_piece30 w0180_0007_piece31))

private theorem w0180_0008_piece32 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 32=true := by decide +kernel
private theorem w0180_0008_piece33 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 33=true := by decide +kernel
private theorem w0180_0008_piece34 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 34=true := by decide +kernel
private theorem w0180_0008_piece35 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 35=true := by decide +kernel
private theorem w0180_0008 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0180_0008_piece32 w0180_0008_piece33) (join_windows (step := 24) (j := 17) w0180_0008_piece34 w0180_0008_piece35))

private theorem w0180_0009_piece36 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 36=true := by decide +kernel
private theorem w0180_0009_piece37 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 37=true := by decide +kernel
private theorem w0180_0009_piece38 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 38=true := by decide +kernel
private theorem w0180_0009_piece39 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 39=true := by decide +kernel
private theorem w0180_0009 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0180_0009_piece36 w0180_0009_piece37) (join_windows (step := 24) (j := 19) w0180_0009_piece38 w0180_0009_piece39))

private theorem w0180_0010_piece40 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 40=true := by decide +kernel
private theorem w0180_0010_piece41 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 41=true := by decide +kernel
private theorem w0180_0010_piece42 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 42=true := by decide +kernel
private theorem w0180_0010_piece43 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 43=true := by decide +kernel
private theorem w0180_0010 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0180_0010_piece40 w0180_0010_piece41) (join_windows (step := 24) (j := 21) w0180_0010_piece42 w0180_0010_piece43))

private theorem w0180_0011_piece44 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 44=true := by decide +kernel
private theorem w0180_0011_piece45 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 45=true := by decide +kernel
private theorem w0180_0011_piece46 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 46=true := by decide +kernel
private theorem w0180_0011_piece47 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 24 47=true := by decide +kernel
private theorem w0180_0011 : Machine.window 11 0 Numbers.base0180 PriceData.ledger0180 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0180_0011_piece44 w0180_0011_piece45) (join_windows (step := 24) (j := 23) w0180_0011_piece46 w0180_0011_piece47))

theorem batch0180_0000 : Machine.batch 11 0 Numbers.base0180 PriceData.ledger0180 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0180_0000) w0180_0001) w0180_0002) w0180_0003) w0180_0004) w0180_0005) w0180_0006) w0180_0007) w0180_0008) w0180_0009) w0180_0010) w0180_0011)

end Levine.BookPair.IntegerChecks
