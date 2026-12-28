import Levine.BookPairNumbers.Part038
import Levine.BookPairPriceData.Part038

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

private theorem w0848_0000_piece0 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 0=true := by decide +kernel
private theorem w0848_0000_piece1 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 1=true := by decide +kernel
private theorem w0848_0000 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 0=true :=
  (join_windows (step := 48) (j := 0) w0848_0000_piece0 w0848_0000_piece1)

private theorem w0848_0001_piece2 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 2=true := by decide +kernel
private theorem w0848_0001_piece3 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 3=true := by decide +kernel
private theorem w0848_0001 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 1=true :=
  (join_windows (step := 48) (j := 1) w0848_0001_piece2 w0848_0001_piece3)

private theorem w0848_0002_piece4 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 4=true := by decide +kernel
private theorem w0848_0002_piece5 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 5=true := by decide +kernel
private theorem w0848_0002 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 2=true :=
  (join_windows (step := 48) (j := 2) w0848_0002_piece4 w0848_0002_piece5)

private theorem w0848_0003_piece6 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 6=true := by decide +kernel
private theorem w0848_0003_piece7 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 7=true := by decide +kernel
private theorem w0848_0003 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 3=true :=
  (join_windows (step := 48) (j := 3) w0848_0003_piece6 w0848_0003_piece7)

private theorem w0848_0004_piece8 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 8=true := by decide +kernel
private theorem w0848_0004_piece9 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 9=true := by decide +kernel
private theorem w0848_0004 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 4=true :=
  (join_windows (step := 48) (j := 4) w0848_0004_piece8 w0848_0004_piece9)

private theorem w0848_0005_piece10 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 10=true := by decide +kernel
private theorem w0848_0005_piece11 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 11=true := by decide +kernel
private theorem w0848_0005 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 5=true :=
  (join_windows (step := 48) (j := 5) w0848_0005_piece10 w0848_0005_piece11)

private theorem w0848_0006_piece12 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 12=true := by decide +kernel
private theorem w0848_0006_piece13 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 13=true := by decide +kernel
private theorem w0848_0006 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 6=true :=
  (join_windows (step := 48) (j := 6) w0848_0006_piece12 w0848_0006_piece13)

private theorem w0848_0007_piece14 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 14=true := by decide +kernel
private theorem w0848_0007_piece15 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 15=true := by decide +kernel
private theorem w0848_0007 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 7=true :=
  (join_windows (step := 48) (j := 7) w0848_0007_piece14 w0848_0007_piece15)

private theorem w0848_0008_piece16 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 16=true := by decide +kernel
private theorem w0848_0008_piece17 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 17=true := by decide +kernel
private theorem w0848_0008 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 8=true :=
  (join_windows (step := 48) (j := 8) w0848_0008_piece16 w0848_0008_piece17)

private theorem w0848_0009_piece18 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 18=true := by decide +kernel
private theorem w0848_0009_piece19 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 19=true := by decide +kernel
private theorem w0848_0009 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 9=true :=
  (join_windows (step := 48) (j := 9) w0848_0009_piece18 w0848_0009_piece19)

private theorem w0848_0010_piece20 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 20=true := by decide +kernel
private theorem w0848_0010_piece21 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 48 21=true := by decide +kernel
private theorem w0848_0010 : Machine.window 9 0 Numbers.base0848 PriceData.ledger0848 96 10=true :=
  (join_windows (step := 48) (j := 10) w0848_0010_piece20 w0848_0010_piece21)

theorem batch0848_0000 : Machine.batch 9 0 Numbers.base0848 PriceData.ledger0848 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0848_0000) w0848_0001) w0848_0002) w0848_0003) w0848_0004) w0848_0005) w0848_0006) w0848_0007) w0848_0008) w0848_0009) w0848_0010)

private theorem w0861_0000_piece0 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 0=true := by decide +kernel
private theorem w0861_0000_piece1 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 1=true := by decide +kernel
private theorem w0861_0000 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 0=true :=
  (join_windows (step := 48) (j := 0) w0861_0000_piece0 w0861_0000_piece1)

private theorem w0861_0001_piece2 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 2=true := by decide +kernel
private theorem w0861_0001_piece3 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 3=true := by decide +kernel
private theorem w0861_0001 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 1=true :=
  (join_windows (step := 48) (j := 1) w0861_0001_piece2 w0861_0001_piece3)

private theorem w0861_0002_piece4 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 4=true := by decide +kernel
private theorem w0861_0002_piece5 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 5=true := by decide +kernel
private theorem w0861_0002 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 2=true :=
  (join_windows (step := 48) (j := 2) w0861_0002_piece4 w0861_0002_piece5)

private theorem w0861_0003_piece6 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 6=true := by decide +kernel
private theorem w0861_0003_piece7 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 7=true := by decide +kernel
private theorem w0861_0003 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 3=true :=
  (join_windows (step := 48) (j := 3) w0861_0003_piece6 w0861_0003_piece7)

private theorem w0861_0004_piece8 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 8=true := by decide +kernel
private theorem w0861_0004_piece9 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 9=true := by decide +kernel
private theorem w0861_0004 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 4=true :=
  (join_windows (step := 48) (j := 4) w0861_0004_piece8 w0861_0004_piece9)

private theorem w0861_0005_piece10 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 10=true := by decide +kernel
private theorem w0861_0005_piece11 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 11=true := by decide +kernel
private theorem w0861_0005 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 5=true :=
  (join_windows (step := 48) (j := 5) w0861_0005_piece10 w0861_0005_piece11)

private theorem w0861_0006_piece12 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 12=true := by decide +kernel
private theorem w0861_0006_piece13 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 13=true := by decide +kernel
private theorem w0861_0006 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 6=true :=
  (join_windows (step := 48) (j := 6) w0861_0006_piece12 w0861_0006_piece13)

private theorem w0861_0007_piece14 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 14=true := by decide +kernel
private theorem w0861_0007_piece15 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 15=true := by decide +kernel
private theorem w0861_0007 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 7=true :=
  (join_windows (step := 48) (j := 7) w0861_0007_piece14 w0861_0007_piece15)

private theorem w0861_0008_piece16 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 16=true := by decide +kernel
private theorem w0861_0008_piece17 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 17=true := by decide +kernel
private theorem w0861_0008 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 8=true :=
  (join_windows (step := 48) (j := 8) w0861_0008_piece16 w0861_0008_piece17)

private theorem w0861_0009_piece18 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 18=true := by decide +kernel
private theorem w0861_0009_piece19 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 19=true := by decide +kernel
private theorem w0861_0009 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 9=true :=
  (join_windows (step := 48) (j := 9) w0861_0009_piece18 w0861_0009_piece19)

private theorem w0861_0010_piece20 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 20=true := by decide +kernel
private theorem w0861_0010_piece21 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 48 21=true := by decide +kernel
private theorem w0861_0010 : Machine.window 9 0 Numbers.base0861 PriceData.ledger0861 96 10=true :=
  (join_windows (step := 48) (j := 10) w0861_0010_piece20 w0861_0010_piece21)

theorem batch0861_0000 : Machine.batch 9 0 Numbers.base0861 PriceData.ledger0861 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0861_0000) w0861_0001) w0861_0002) w0861_0003) w0861_0004) w0861_0005) w0861_0006) w0861_0007) w0861_0008) w0861_0009) w0861_0010)

private theorem w0725_0000_piece0 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 0=true := by decide +kernel
private theorem w0725_0000_piece1 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 1=true := by decide +kernel
private theorem w0725_0000 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 0=true :=
  (join_windows (step := 48) (j := 0) w0725_0000_piece0 w0725_0000_piece1)

private theorem w0725_0001_piece2 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 2=true := by decide +kernel
private theorem w0725_0001_piece3 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 3=true := by decide +kernel
private theorem w0725_0001 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 1=true :=
  (join_windows (step := 48) (j := 1) w0725_0001_piece2 w0725_0001_piece3)

private theorem w0725_0002_piece4 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 4=true := by decide +kernel
private theorem w0725_0002_piece5 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 5=true := by decide +kernel
private theorem w0725_0002 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 2=true :=
  (join_windows (step := 48) (j := 2) w0725_0002_piece4 w0725_0002_piece5)

private theorem w0725_0003_piece6 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 6=true := by decide +kernel
private theorem w0725_0003_piece7 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 7=true := by decide +kernel
private theorem w0725_0003 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 3=true :=
  (join_windows (step := 48) (j := 3) w0725_0003_piece6 w0725_0003_piece7)

private theorem w0725_0004_piece8 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 8=true := by decide +kernel
private theorem w0725_0004_piece9 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 9=true := by decide +kernel
private theorem w0725_0004 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 4=true :=
  (join_windows (step := 48) (j := 4) w0725_0004_piece8 w0725_0004_piece9)

private theorem w0725_0005_piece10 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 10=true := by decide +kernel
private theorem w0725_0005_piece11 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 11=true := by decide +kernel
private theorem w0725_0005 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 5=true :=
  (join_windows (step := 48) (j := 5) w0725_0005_piece10 w0725_0005_piece11)

private theorem w0725_0006_piece12 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 12=true := by decide +kernel
private theorem w0725_0006_piece13 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 13=true := by decide +kernel
private theorem w0725_0006 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 6=true :=
  (join_windows (step := 48) (j := 6) w0725_0006_piece12 w0725_0006_piece13)

private theorem w0725_0007_piece14 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 14=true := by decide +kernel
private theorem w0725_0007_piece15 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 15=true := by decide +kernel
private theorem w0725_0007 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 7=true :=
  (join_windows (step := 48) (j := 7) w0725_0007_piece14 w0725_0007_piece15)

private theorem w0725_0008_piece16 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 16=true := by decide +kernel
private theorem w0725_0008_piece17 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 17=true := by decide +kernel
private theorem w0725_0008 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 8=true :=
  (join_windows (step := 48) (j := 8) w0725_0008_piece16 w0725_0008_piece17)

private theorem w0725_0009_piece18 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 18=true := by decide +kernel
private theorem w0725_0009_piece19 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 19=true := by decide +kernel
private theorem w0725_0009 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 9=true :=
  (join_windows (step := 48) (j := 9) w0725_0009_piece18 w0725_0009_piece19)

private theorem w0725_0010_piece20 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 20=true := by decide +kernel
private theorem w0725_0010_piece21 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 48 21=true := by decide +kernel
private theorem w0725_0010 : Machine.window 9 0 Numbers.base0725 PriceData.ledger0725 96 10=true :=
  (join_windows (step := 48) (j := 10) w0725_0010_piece20 w0725_0010_piece21)

theorem batch0725_0000 : Machine.batch 9 0 Numbers.base0725 PriceData.ledger0725 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0725_0000) w0725_0001) w0725_0002) w0725_0003) w0725_0004) w0725_0005) w0725_0006) w0725_0007) w0725_0008) w0725_0009) w0725_0010)

private theorem w0761_0000_piece0 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 0=true := by decide +kernel
private theorem w0761_0000_piece1 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 1=true := by decide +kernel
private theorem w0761_0000 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 0=true :=
  (join_windows (step := 48) (j := 0) w0761_0000_piece0 w0761_0000_piece1)

private theorem w0761_0001_piece2 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 2=true := by decide +kernel
private theorem w0761_0001_piece3 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 3=true := by decide +kernel
private theorem w0761_0001 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 1=true :=
  (join_windows (step := 48) (j := 1) w0761_0001_piece2 w0761_0001_piece3)

private theorem w0761_0002_piece4 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 4=true := by decide +kernel
private theorem w0761_0002_piece5 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 5=true := by decide +kernel
private theorem w0761_0002 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 2=true :=
  (join_windows (step := 48) (j := 2) w0761_0002_piece4 w0761_0002_piece5)

private theorem w0761_0003_piece6 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 6=true := by decide +kernel
private theorem w0761_0003_piece7 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 7=true := by decide +kernel
private theorem w0761_0003 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 3=true :=
  (join_windows (step := 48) (j := 3) w0761_0003_piece6 w0761_0003_piece7)

private theorem w0761_0004_piece8 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 8=true := by decide +kernel
private theorem w0761_0004_piece9 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 9=true := by decide +kernel
private theorem w0761_0004 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 4=true :=
  (join_windows (step := 48) (j := 4) w0761_0004_piece8 w0761_0004_piece9)

private theorem w0761_0005_piece10 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 10=true := by decide +kernel
private theorem w0761_0005_piece11 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 11=true := by decide +kernel
private theorem w0761_0005 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 5=true :=
  (join_windows (step := 48) (j := 5) w0761_0005_piece10 w0761_0005_piece11)

private theorem w0761_0006_piece12 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 12=true := by decide +kernel
private theorem w0761_0006_piece13 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 13=true := by decide +kernel
private theorem w0761_0006 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 6=true :=
  (join_windows (step := 48) (j := 6) w0761_0006_piece12 w0761_0006_piece13)

private theorem w0761_0007_piece14 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 14=true := by decide +kernel
private theorem w0761_0007_piece15 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 15=true := by decide +kernel
private theorem w0761_0007 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 7=true :=
  (join_windows (step := 48) (j := 7) w0761_0007_piece14 w0761_0007_piece15)

private theorem w0761_0008_piece16 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 16=true := by decide +kernel
private theorem w0761_0008_piece17 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 17=true := by decide +kernel
private theorem w0761_0008 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 8=true :=
  (join_windows (step := 48) (j := 8) w0761_0008_piece16 w0761_0008_piece17)

private theorem w0761_0009_piece18 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 18=true := by decide +kernel
private theorem w0761_0009_piece19 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 19=true := by decide +kernel
private theorem w0761_0009 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 9=true :=
  (join_windows (step := 48) (j := 9) w0761_0009_piece18 w0761_0009_piece19)

private theorem w0761_0010_piece20 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 20=true := by decide +kernel
private theorem w0761_0010_piece21 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 48 21=true := by decide +kernel
private theorem w0761_0010 : Machine.window 9 0 Numbers.base0761 PriceData.ledger0761 96 10=true :=
  (join_windows (step := 48) (j := 10) w0761_0010_piece20 w0761_0010_piece21)

theorem batch0761_0000 : Machine.batch 9 0 Numbers.base0761 PriceData.ledger0761 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0761_0000) w0761_0001) w0761_0002) w0761_0003) w0761_0004) w0761_0005) w0761_0006) w0761_0007) w0761_0008) w0761_0009) w0761_0010)

private theorem w0728_0000_piece0 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 0=true := by decide +kernel
private theorem w0728_0000_piece1 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 1=true := by decide +kernel
private theorem w0728_0000 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 0=true :=
  (join_windows (step := 48) (j := 0) w0728_0000_piece0 w0728_0000_piece1)

private theorem w0728_0001_piece2 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 2=true := by decide +kernel
private theorem w0728_0001_piece3 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 3=true := by decide +kernel
private theorem w0728_0001 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 1=true :=
  (join_windows (step := 48) (j := 1) w0728_0001_piece2 w0728_0001_piece3)

private theorem w0728_0002_piece4 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 4=true := by decide +kernel
private theorem w0728_0002_piece5 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 5=true := by decide +kernel
private theorem w0728_0002 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 2=true :=
  (join_windows (step := 48) (j := 2) w0728_0002_piece4 w0728_0002_piece5)

private theorem w0728_0003_piece6 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 6=true := by decide +kernel
private theorem w0728_0003_piece7 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 7=true := by decide +kernel
private theorem w0728_0003 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 3=true :=
  (join_windows (step := 48) (j := 3) w0728_0003_piece6 w0728_0003_piece7)

private theorem w0728_0004_piece8 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 8=true := by decide +kernel
private theorem w0728_0004_piece9 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 9=true := by decide +kernel
private theorem w0728_0004 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 4=true :=
  (join_windows (step := 48) (j := 4) w0728_0004_piece8 w0728_0004_piece9)

private theorem w0728_0005_piece10 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 10=true := by decide +kernel
private theorem w0728_0005_piece11 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 11=true := by decide +kernel
private theorem w0728_0005 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 5=true :=
  (join_windows (step := 48) (j := 5) w0728_0005_piece10 w0728_0005_piece11)

private theorem w0728_0006_piece12 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 12=true := by decide +kernel
private theorem w0728_0006_piece13 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 13=true := by decide +kernel
private theorem w0728_0006 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 6=true :=
  (join_windows (step := 48) (j := 6) w0728_0006_piece12 w0728_0006_piece13)

private theorem w0728_0007_piece14 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 14=true := by decide +kernel
private theorem w0728_0007_piece15 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 15=true := by decide +kernel
private theorem w0728_0007 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 7=true :=
  (join_windows (step := 48) (j := 7) w0728_0007_piece14 w0728_0007_piece15)

private theorem w0728_0008_piece16 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 16=true := by decide +kernel
private theorem w0728_0008_piece17 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 17=true := by decide +kernel
private theorem w0728_0008 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 8=true :=
  (join_windows (step := 48) (j := 8) w0728_0008_piece16 w0728_0008_piece17)

private theorem w0728_0009_piece18 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 18=true := by decide +kernel
private theorem w0728_0009_piece19 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 19=true := by decide +kernel
private theorem w0728_0009 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 9=true :=
  (join_windows (step := 48) (j := 9) w0728_0009_piece18 w0728_0009_piece19)

private theorem w0728_0010_piece20 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 20=true := by decide +kernel
private theorem w0728_0010_piece21 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 21=true := by decide +kernel
private theorem w0728_0010 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 10=true :=
  (join_windows (step := 48) (j := 10) w0728_0010_piece20 w0728_0010_piece21)

private theorem w0728_0011_piece22 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 22=true := by decide +kernel
private theorem w0728_0011_piece23 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 48 23=true := by decide +kernel
private theorem w0728_0011 : Machine.window 9 0 Numbers.base0728 PriceData.ledger0728 96 11=true :=
  (join_windows (step := 48) (j := 11) w0728_0011_piece22 w0728_0011_piece23)

theorem batch0728_0000 : Machine.batch 9 0 Numbers.base0728 PriceData.ledger0728 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0728_0000) w0728_0001) w0728_0002) w0728_0003) w0728_0004) w0728_0005) w0728_0006) w0728_0007) w0728_0008) w0728_0009) w0728_0010) w0728_0011)

private theorem w0780_0000_piece0 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 0=true := by decide +kernel
private theorem w0780_0000_piece1 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 1=true := by decide +kernel
private theorem w0780_0000 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 0=true :=
  (join_windows (step := 48) (j := 0) w0780_0000_piece0 w0780_0000_piece1)

private theorem w0780_0001_piece2 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 2=true := by decide +kernel
private theorem w0780_0001_piece3 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 3=true := by decide +kernel
private theorem w0780_0001 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 1=true :=
  (join_windows (step := 48) (j := 1) w0780_0001_piece2 w0780_0001_piece3)

private theorem w0780_0002_piece4 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 4=true := by decide +kernel
private theorem w0780_0002_piece5 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 5=true := by decide +kernel
private theorem w0780_0002 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 2=true :=
  (join_windows (step := 48) (j := 2) w0780_0002_piece4 w0780_0002_piece5)

private theorem w0780_0003_piece6 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 6=true := by decide +kernel
private theorem w0780_0003_piece7 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 7=true := by decide +kernel
private theorem w0780_0003 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 3=true :=
  (join_windows (step := 48) (j := 3) w0780_0003_piece6 w0780_0003_piece7)

private theorem w0780_0004_piece8 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 8=true := by decide +kernel
private theorem w0780_0004_piece9 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 9=true := by decide +kernel
private theorem w0780_0004 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 4=true :=
  (join_windows (step := 48) (j := 4) w0780_0004_piece8 w0780_0004_piece9)

private theorem w0780_0005_piece10 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 10=true := by decide +kernel
private theorem w0780_0005_piece11 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 11=true := by decide +kernel
private theorem w0780_0005 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 5=true :=
  (join_windows (step := 48) (j := 5) w0780_0005_piece10 w0780_0005_piece11)

private theorem w0780_0006_piece12 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 12=true := by decide +kernel
private theorem w0780_0006_piece13 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 13=true := by decide +kernel
private theorem w0780_0006 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 6=true :=
  (join_windows (step := 48) (j := 6) w0780_0006_piece12 w0780_0006_piece13)

private theorem w0780_0007_piece14 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 14=true := by decide +kernel
private theorem w0780_0007_piece15 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 15=true := by decide +kernel
private theorem w0780_0007 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 7=true :=
  (join_windows (step := 48) (j := 7) w0780_0007_piece14 w0780_0007_piece15)

private theorem w0780_0008_piece16 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 16=true := by decide +kernel
private theorem w0780_0008_piece17 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 17=true := by decide +kernel
private theorem w0780_0008 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 8=true :=
  (join_windows (step := 48) (j := 8) w0780_0008_piece16 w0780_0008_piece17)

private theorem w0780_0009_piece18 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 18=true := by decide +kernel
private theorem w0780_0009_piece19 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 19=true := by decide +kernel
private theorem w0780_0009 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 9=true :=
  (join_windows (step := 48) (j := 9) w0780_0009_piece18 w0780_0009_piece19)

private theorem w0780_0010_piece20 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 20=true := by decide +kernel
private theorem w0780_0010_piece21 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 21=true := by decide +kernel
private theorem w0780_0010 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 10=true :=
  (join_windows (step := 48) (j := 10) w0780_0010_piece20 w0780_0010_piece21)

private theorem w0780_0011_piece22 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 22=true := by decide +kernel
private theorem w0780_0011_piece23 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 23=true := by decide +kernel
private theorem w0780_0011 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 11=true :=
  (join_windows (step := 48) (j := 11) w0780_0011_piece22 w0780_0011_piece23)

private theorem w0780_0012_piece24 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 24=true := by decide +kernel
private theorem w0780_0012_piece25 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 25=true := by decide +kernel
private theorem w0780_0012 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 12=true :=
  (join_windows (step := 48) (j := 12) w0780_0012_piece24 w0780_0012_piece25)

private theorem w0780_0013_piece26 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 26=true := by decide +kernel
private theorem w0780_0013_piece27 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 27=true := by decide +kernel
private theorem w0780_0013 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 13=true :=
  (join_windows (step := 48) (j := 13) w0780_0013_piece26 w0780_0013_piece27)

private theorem w0780_0014_piece28 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 28=true := by decide +kernel
private theorem w0780_0014_piece29 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 29=true := by decide +kernel
private theorem w0780_0014 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 14=true :=
  (join_windows (step := 48) (j := 14) w0780_0014_piece28 w0780_0014_piece29)

private theorem w0780_0015_piece30 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 30=true := by decide +kernel
private theorem w0780_0015_piece31 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 48 31=true := by decide +kernel
private theorem w0780_0015 : Machine.window 10 0 Numbers.base0780 PriceData.ledger0780 96 15=true :=
  (join_windows (step := 48) (j := 15) w0780_0015_piece30 w0780_0015_piece31)

theorem batch0780_0000 : Machine.batch 10 0 Numbers.base0780 PriceData.ledger0780 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0780_0000) w0780_0001) w0780_0002) w0780_0003) w0780_0004) w0780_0005) w0780_0006) w0780_0007) w0780_0008) w0780_0009) w0780_0010) w0780_0011) w0780_0012) w0780_0013) w0780_0014) w0780_0015)

end Levine.BookPair.IntegerChecks
