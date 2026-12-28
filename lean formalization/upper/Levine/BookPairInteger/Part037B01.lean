import Levine.BookPairNumbers.Part037
import Levine.BookPairPriceData.Part037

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

private theorem w0567_0000_piece0 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 0=true := by decide +kernel
private theorem w0567_0000_piece1 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 1=true := by decide +kernel
private theorem w0567_0000 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 0=true :=
  (join_windows (step := 48) (j := 0) w0567_0000_piece0 w0567_0000_piece1)

private theorem w0567_0001_piece2 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 2=true := by decide +kernel
private theorem w0567_0001_piece3 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 3=true := by decide +kernel
private theorem w0567_0001 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 1=true :=
  (join_windows (step := 48) (j := 1) w0567_0001_piece2 w0567_0001_piece3)

private theorem w0567_0002_piece4 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 4=true := by decide +kernel
private theorem w0567_0002_piece5 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 5=true := by decide +kernel
private theorem w0567_0002 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 2=true :=
  (join_windows (step := 48) (j := 2) w0567_0002_piece4 w0567_0002_piece5)

private theorem w0567_0003_piece6 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 6=true := by decide +kernel
private theorem w0567_0003_piece7 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 7=true := by decide +kernel
private theorem w0567_0003 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 3=true :=
  (join_windows (step := 48) (j := 3) w0567_0003_piece6 w0567_0003_piece7)

private theorem w0567_0004_piece8 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 8=true := by decide +kernel
private theorem w0567_0004_piece9 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 9=true := by decide +kernel
private theorem w0567_0004 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 4=true :=
  (join_windows (step := 48) (j := 4) w0567_0004_piece8 w0567_0004_piece9)

private theorem w0567_0005_piece10 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 10=true := by decide +kernel
private theorem w0567_0005_piece11 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 11=true := by decide +kernel
private theorem w0567_0005 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 5=true :=
  (join_windows (step := 48) (j := 5) w0567_0005_piece10 w0567_0005_piece11)

private theorem w0567_0006_piece12 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 12=true := by decide +kernel
private theorem w0567_0006_piece13 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 13=true := by decide +kernel
private theorem w0567_0006 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 6=true :=
  (join_windows (step := 48) (j := 6) w0567_0006_piece12 w0567_0006_piece13)

private theorem w0567_0007_piece14 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 14=true := by decide +kernel
private theorem w0567_0007_piece15 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 15=true := by decide +kernel
private theorem w0567_0007 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 7=true :=
  (join_windows (step := 48) (j := 7) w0567_0007_piece14 w0567_0007_piece15)

private theorem w0567_0008_piece16 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 16=true := by decide +kernel
private theorem w0567_0008_piece17 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 17=true := by decide +kernel
private theorem w0567_0008 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 8=true :=
  (join_windows (step := 48) (j := 8) w0567_0008_piece16 w0567_0008_piece17)

private theorem w0567_0009_piece18 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 18=true := by decide +kernel
private theorem w0567_0009_piece19 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 19=true := by decide +kernel
private theorem w0567_0009 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 9=true :=
  (join_windows (step := 48) (j := 9) w0567_0009_piece18 w0567_0009_piece19)

private theorem w0567_0010_piece20 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 20=true := by decide +kernel
private theorem w0567_0010_piece21 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 48 21=true := by decide +kernel
private theorem w0567_0010 : Machine.window 9 0 Numbers.base0567 PriceData.ledger0567 96 10=true :=
  (join_windows (step := 48) (j := 10) w0567_0010_piece20 w0567_0010_piece21)

theorem batch0567_0000 : Machine.batch 9 0 Numbers.base0567 PriceData.ledger0567 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0567_0000) w0567_0001) w0567_0002) w0567_0003) w0567_0004) w0567_0005) w0567_0006) w0567_0007) w0567_0008) w0567_0009) w0567_0010)

private theorem w0647_0000_piece0 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 0=true := by decide +kernel
private theorem w0647_0000_piece1 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 1=true := by decide +kernel
private theorem w0647_0000 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 0=true :=
  (join_windows (step := 48) (j := 0) w0647_0000_piece0 w0647_0000_piece1)

private theorem w0647_0001_piece2 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 2=true := by decide +kernel
private theorem w0647_0001_piece3 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 3=true := by decide +kernel
private theorem w0647_0001 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 1=true :=
  (join_windows (step := 48) (j := 1) w0647_0001_piece2 w0647_0001_piece3)

private theorem w0647_0002_piece4 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 4=true := by decide +kernel
private theorem w0647_0002_piece5 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 5=true := by decide +kernel
private theorem w0647_0002 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 2=true :=
  (join_windows (step := 48) (j := 2) w0647_0002_piece4 w0647_0002_piece5)

private theorem w0647_0003_piece6 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 6=true := by decide +kernel
private theorem w0647_0003_piece7 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 7=true := by decide +kernel
private theorem w0647_0003 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 3=true :=
  (join_windows (step := 48) (j := 3) w0647_0003_piece6 w0647_0003_piece7)

private theorem w0647_0004_piece8 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 8=true := by decide +kernel
private theorem w0647_0004_piece9 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 9=true := by decide +kernel
private theorem w0647_0004 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 4=true :=
  (join_windows (step := 48) (j := 4) w0647_0004_piece8 w0647_0004_piece9)

private theorem w0647_0005_piece10 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 10=true := by decide +kernel
private theorem w0647_0005_piece11 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 11=true := by decide +kernel
private theorem w0647_0005 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 5=true :=
  (join_windows (step := 48) (j := 5) w0647_0005_piece10 w0647_0005_piece11)

private theorem w0647_0006_piece12 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 12=true := by decide +kernel
private theorem w0647_0006_piece13 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 13=true := by decide +kernel
private theorem w0647_0006 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 6=true :=
  (join_windows (step := 48) (j := 6) w0647_0006_piece12 w0647_0006_piece13)

private theorem w0647_0007_piece14 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 14=true := by decide +kernel
private theorem w0647_0007_piece15 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 15=true := by decide +kernel
private theorem w0647_0007 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 7=true :=
  (join_windows (step := 48) (j := 7) w0647_0007_piece14 w0647_0007_piece15)

private theorem w0647_0008_piece16 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 16=true := by decide +kernel
private theorem w0647_0008_piece17 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 17=true := by decide +kernel
private theorem w0647_0008 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 8=true :=
  (join_windows (step := 48) (j := 8) w0647_0008_piece16 w0647_0008_piece17)

private theorem w0647_0009_piece18 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 18=true := by decide +kernel
private theorem w0647_0009_piece19 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 19=true := by decide +kernel
private theorem w0647_0009 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 9=true :=
  (join_windows (step := 48) (j := 9) w0647_0009_piece18 w0647_0009_piece19)

private theorem w0647_0010_piece20 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 20=true := by decide +kernel
private theorem w0647_0010_piece21 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 48 21=true := by decide +kernel
private theorem w0647_0010 : Machine.window 9 0 Numbers.base0647 PriceData.ledger0647 96 10=true :=
  (join_windows (step := 48) (j := 10) w0647_0010_piece20 w0647_0010_piece21)

theorem batch0647_0000 : Machine.batch 9 0 Numbers.base0647 PriceData.ledger0647 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0647_0000) w0647_0001) w0647_0002) w0647_0003) w0647_0004) w0647_0005) w0647_0006) w0647_0007) w0647_0008) w0647_0009) w0647_0010)

private theorem w0719_0000_piece0 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 0=true := by decide +kernel
private theorem w0719_0000_piece1 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 1=true := by decide +kernel
private theorem w0719_0000 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 0=true :=
  (join_windows (step := 48) (j := 0) w0719_0000_piece0 w0719_0000_piece1)

private theorem w0719_0001_piece2 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 2=true := by decide +kernel
private theorem w0719_0001_piece3 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 3=true := by decide +kernel
private theorem w0719_0001 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 1=true :=
  (join_windows (step := 48) (j := 1) w0719_0001_piece2 w0719_0001_piece3)

private theorem w0719_0002_piece4 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 4=true := by decide +kernel
private theorem w0719_0002_piece5 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 5=true := by decide +kernel
private theorem w0719_0002 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 2=true :=
  (join_windows (step := 48) (j := 2) w0719_0002_piece4 w0719_0002_piece5)

private theorem w0719_0003_piece6 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 6=true := by decide +kernel
private theorem w0719_0003_piece7 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 7=true := by decide +kernel
private theorem w0719_0003 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 3=true :=
  (join_windows (step := 48) (j := 3) w0719_0003_piece6 w0719_0003_piece7)

private theorem w0719_0004_piece8 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 8=true := by decide +kernel
private theorem w0719_0004_piece9 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 9=true := by decide +kernel
private theorem w0719_0004 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 4=true :=
  (join_windows (step := 48) (j := 4) w0719_0004_piece8 w0719_0004_piece9)

private theorem w0719_0005_piece10 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 10=true := by decide +kernel
private theorem w0719_0005_piece11 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 11=true := by decide +kernel
private theorem w0719_0005 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 5=true :=
  (join_windows (step := 48) (j := 5) w0719_0005_piece10 w0719_0005_piece11)

private theorem w0719_0006_piece12 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 12=true := by decide +kernel
private theorem w0719_0006_piece13 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 13=true := by decide +kernel
private theorem w0719_0006 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 6=true :=
  (join_windows (step := 48) (j := 6) w0719_0006_piece12 w0719_0006_piece13)

private theorem w0719_0007_piece14 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 14=true := by decide +kernel
private theorem w0719_0007_piece15 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 15=true := by decide +kernel
private theorem w0719_0007 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 7=true :=
  (join_windows (step := 48) (j := 7) w0719_0007_piece14 w0719_0007_piece15)

private theorem w0719_0008_piece16 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 16=true := by decide +kernel
private theorem w0719_0008_piece17 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 17=true := by decide +kernel
private theorem w0719_0008 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 8=true :=
  (join_windows (step := 48) (j := 8) w0719_0008_piece16 w0719_0008_piece17)

private theorem w0719_0009_piece18 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 18=true := by decide +kernel
private theorem w0719_0009_piece19 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 19=true := by decide +kernel
private theorem w0719_0009 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 9=true :=
  (join_windows (step := 48) (j := 9) w0719_0009_piece18 w0719_0009_piece19)

private theorem w0719_0010_piece20 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 20=true := by decide +kernel
private theorem w0719_0010_piece21 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 48 21=true := by decide +kernel
private theorem w0719_0010 : Machine.window 9 0 Numbers.base0719 PriceData.ledger0719 96 10=true :=
  (join_windows (step := 48) (j := 10) w0719_0010_piece20 w0719_0010_piece21)

theorem batch0719_0000 : Machine.batch 9 0 Numbers.base0719 PriceData.ledger0719 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0719_0000) w0719_0001) w0719_0002) w0719_0003) w0719_0004) w0719_0005) w0719_0006) w0719_0007) w0719_0008) w0719_0009) w0719_0010)

private theorem w0538_0000_piece0 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 0=true := by decide +kernel
private theorem w0538_0000_piece1 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 1=true := by decide +kernel
private theorem w0538_0000 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 0=true :=
  (join_windows (step := 48) (j := 0) w0538_0000_piece0 w0538_0000_piece1)

private theorem w0538_0001_piece2 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 2=true := by decide +kernel
private theorem w0538_0001_piece3 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 3=true := by decide +kernel
private theorem w0538_0001 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 1=true :=
  (join_windows (step := 48) (j := 1) w0538_0001_piece2 w0538_0001_piece3)

private theorem w0538_0002_piece4 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 4=true := by decide +kernel
private theorem w0538_0002_piece5 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 5=true := by decide +kernel
private theorem w0538_0002 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 2=true :=
  (join_windows (step := 48) (j := 2) w0538_0002_piece4 w0538_0002_piece5)

private theorem w0538_0003_piece6 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 6=true := by decide +kernel
private theorem w0538_0003_piece7 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 7=true := by decide +kernel
private theorem w0538_0003 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 3=true :=
  (join_windows (step := 48) (j := 3) w0538_0003_piece6 w0538_0003_piece7)

private theorem w0538_0004_piece8 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 8=true := by decide +kernel
private theorem w0538_0004_piece9 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 9=true := by decide +kernel
private theorem w0538_0004 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 4=true :=
  (join_windows (step := 48) (j := 4) w0538_0004_piece8 w0538_0004_piece9)

private theorem w0538_0005_piece10 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 10=true := by decide +kernel
private theorem w0538_0005_piece11 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 11=true := by decide +kernel
private theorem w0538_0005 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 5=true :=
  (join_windows (step := 48) (j := 5) w0538_0005_piece10 w0538_0005_piece11)

private theorem w0538_0006_piece12 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 12=true := by decide +kernel
private theorem w0538_0006_piece13 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 13=true := by decide +kernel
private theorem w0538_0006 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 6=true :=
  (join_windows (step := 48) (j := 6) w0538_0006_piece12 w0538_0006_piece13)

private theorem w0538_0007_piece14 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 14=true := by decide +kernel
private theorem w0538_0007_piece15 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 15=true := by decide +kernel
private theorem w0538_0007 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 7=true :=
  (join_windows (step := 48) (j := 7) w0538_0007_piece14 w0538_0007_piece15)

private theorem w0538_0008_piece16 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 16=true := by decide +kernel
private theorem w0538_0008_piece17 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 17=true := by decide +kernel
private theorem w0538_0008 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 8=true :=
  (join_windows (step := 48) (j := 8) w0538_0008_piece16 w0538_0008_piece17)

private theorem w0538_0009_piece18 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 18=true := by decide +kernel
private theorem w0538_0009_piece19 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 19=true := by decide +kernel
private theorem w0538_0009 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 9=true :=
  (join_windows (step := 48) (j := 9) w0538_0009_piece18 w0538_0009_piece19)

private theorem w0538_0010_piece20 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 20=true := by decide +kernel
private theorem w0538_0010_piece21 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 48 21=true := by decide +kernel
private theorem w0538_0010 : Machine.window 9 0 Numbers.base0538 PriceData.ledger0538 96 10=true :=
  (join_windows (step := 48) (j := 10) w0538_0010_piece20 w0538_0010_piece21)

theorem batch0538_0000 : Machine.batch 9 0 Numbers.base0538 PriceData.ledger0538 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0538_0000) w0538_0001) w0538_0002) w0538_0003) w0538_0004) w0538_0005) w0538_0006) w0538_0007) w0538_0008) w0538_0009) w0538_0010)

private theorem w0626_0000_piece0 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 0=true := by decide +kernel
private theorem w0626_0000_piece1 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 1=true := by decide +kernel
private theorem w0626_0000 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 0=true :=
  (join_windows (step := 48) (j := 0) w0626_0000_piece0 w0626_0000_piece1)

private theorem w0626_0001_piece2 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 2=true := by decide +kernel
private theorem w0626_0001_piece3 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 3=true := by decide +kernel
private theorem w0626_0001 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 1=true :=
  (join_windows (step := 48) (j := 1) w0626_0001_piece2 w0626_0001_piece3)

private theorem w0626_0002_piece4 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 4=true := by decide +kernel
private theorem w0626_0002_piece5 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 5=true := by decide +kernel
private theorem w0626_0002 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 2=true :=
  (join_windows (step := 48) (j := 2) w0626_0002_piece4 w0626_0002_piece5)

private theorem w0626_0003_piece6 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 6=true := by decide +kernel
private theorem w0626_0003_piece7 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 7=true := by decide +kernel
private theorem w0626_0003 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 3=true :=
  (join_windows (step := 48) (j := 3) w0626_0003_piece6 w0626_0003_piece7)

private theorem w0626_0004_piece8 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 8=true := by decide +kernel
private theorem w0626_0004_piece9 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 9=true := by decide +kernel
private theorem w0626_0004 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 4=true :=
  (join_windows (step := 48) (j := 4) w0626_0004_piece8 w0626_0004_piece9)

private theorem w0626_0005_piece10 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 10=true := by decide +kernel
private theorem w0626_0005_piece11 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 11=true := by decide +kernel
private theorem w0626_0005 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 5=true :=
  (join_windows (step := 48) (j := 5) w0626_0005_piece10 w0626_0005_piece11)

private theorem w0626_0006_piece12 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 12=true := by decide +kernel
private theorem w0626_0006_piece13 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 13=true := by decide +kernel
private theorem w0626_0006 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 6=true :=
  (join_windows (step := 48) (j := 6) w0626_0006_piece12 w0626_0006_piece13)

private theorem w0626_0007_piece14 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 14=true := by decide +kernel
private theorem w0626_0007_piece15 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 15=true := by decide +kernel
private theorem w0626_0007 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 7=true :=
  (join_windows (step := 48) (j := 7) w0626_0007_piece14 w0626_0007_piece15)

private theorem w0626_0008_piece16 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 16=true := by decide +kernel
private theorem w0626_0008_piece17 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 17=true := by decide +kernel
private theorem w0626_0008 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 8=true :=
  (join_windows (step := 48) (j := 8) w0626_0008_piece16 w0626_0008_piece17)

private theorem w0626_0009_piece18 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 18=true := by decide +kernel
private theorem w0626_0009_piece19 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 19=true := by decide +kernel
private theorem w0626_0009 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 9=true :=
  (join_windows (step := 48) (j := 9) w0626_0009_piece18 w0626_0009_piece19)

private theorem w0626_0010_piece20 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 20=true := by decide +kernel
private theorem w0626_0010_piece21 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 48 21=true := by decide +kernel
private theorem w0626_0010 : Machine.window 9 0 Numbers.base0626 PriceData.ledger0626 96 10=true :=
  (join_windows (step := 48) (j := 10) w0626_0010_piece20 w0626_0010_piece21)

theorem batch0626_0000 : Machine.batch 9 0 Numbers.base0626 PriceData.ledger0626 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0626_0000) w0626_0001) w0626_0002) w0626_0003) w0626_0004) w0626_0005) w0626_0006) w0626_0007) w0626_0008) w0626_0009) w0626_0010)

private theorem w0540_0000_piece0 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 0=true := by decide +kernel
private theorem w0540_0000_piece1 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 1=true := by decide +kernel
private theorem w0540_0000 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 0=true :=
  (join_windows (step := 48) (j := 0) w0540_0000_piece0 w0540_0000_piece1)

private theorem w0540_0001_piece2 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 2=true := by decide +kernel
private theorem w0540_0001_piece3 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 3=true := by decide +kernel
private theorem w0540_0001 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 1=true :=
  (join_windows (step := 48) (j := 1) w0540_0001_piece2 w0540_0001_piece3)

private theorem w0540_0002_piece4 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 4=true := by decide +kernel
private theorem w0540_0002_piece5 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 5=true := by decide +kernel
private theorem w0540_0002 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 2=true :=
  (join_windows (step := 48) (j := 2) w0540_0002_piece4 w0540_0002_piece5)

private theorem w0540_0003_piece6 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 6=true := by decide +kernel
private theorem w0540_0003_piece7 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 7=true := by decide +kernel
private theorem w0540_0003 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 3=true :=
  (join_windows (step := 48) (j := 3) w0540_0003_piece6 w0540_0003_piece7)

private theorem w0540_0004_piece8 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 8=true := by decide +kernel
private theorem w0540_0004_piece9 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 9=true := by decide +kernel
private theorem w0540_0004 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 4=true :=
  (join_windows (step := 48) (j := 4) w0540_0004_piece8 w0540_0004_piece9)

private theorem w0540_0005_piece10 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 10=true := by decide +kernel
private theorem w0540_0005_piece11 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 11=true := by decide +kernel
private theorem w0540_0005 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 5=true :=
  (join_windows (step := 48) (j := 5) w0540_0005_piece10 w0540_0005_piece11)

private theorem w0540_0006_piece12 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 12=true := by decide +kernel
private theorem w0540_0006_piece13 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 13=true := by decide +kernel
private theorem w0540_0006 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 6=true :=
  (join_windows (step := 48) (j := 6) w0540_0006_piece12 w0540_0006_piece13)

private theorem w0540_0007_piece14 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 14=true := by decide +kernel
private theorem w0540_0007_piece15 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 15=true := by decide +kernel
private theorem w0540_0007 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 7=true :=
  (join_windows (step := 48) (j := 7) w0540_0007_piece14 w0540_0007_piece15)

private theorem w0540_0008_piece16 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 16=true := by decide +kernel
private theorem w0540_0008_piece17 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 17=true := by decide +kernel
private theorem w0540_0008 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 8=true :=
  (join_windows (step := 48) (j := 8) w0540_0008_piece16 w0540_0008_piece17)

private theorem w0540_0009_piece18 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 18=true := by decide +kernel
private theorem w0540_0009_piece19 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 19=true := by decide +kernel
private theorem w0540_0009 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 9=true :=
  (join_windows (step := 48) (j := 9) w0540_0009_piece18 w0540_0009_piece19)

private theorem w0540_0010_piece20 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 20=true := by decide +kernel
private theorem w0540_0010_piece21 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 21=true := by decide +kernel
private theorem w0540_0010 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 10=true :=
  (join_windows (step := 48) (j := 10) w0540_0010_piece20 w0540_0010_piece21)

private theorem w0540_0011_piece22 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 22=true := by decide +kernel
private theorem w0540_0011_piece23 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 23=true := by decide +kernel
private theorem w0540_0011 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 11=true :=
  (join_windows (step := 48) (j := 11) w0540_0011_piece22 w0540_0011_piece23)

private theorem w0540_0012_piece24 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 24=true := by decide +kernel
private theorem w0540_0012_piece25 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 48 25=true := by decide +kernel
private theorem w0540_0012 : Machine.window 9 0 Numbers.base0540 PriceData.ledger0540 96 12=true :=
  (join_windows (step := 48) (j := 12) w0540_0012_piece24 w0540_0012_piece25)

theorem batch0540_0000 : Machine.batch 9 0 Numbers.base0540 PriceData.ledger0540 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0540_0000) w0540_0001) w0540_0002) w0540_0003) w0540_0004) w0540_0005) w0540_0006) w0540_0007) w0540_0008) w0540_0009) w0540_0010) w0540_0011) w0540_0012)

end Levine.BookPair.IntegerChecks
