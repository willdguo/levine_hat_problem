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

private theorem w2010_0000_piece0 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 0=true := by decide +kernel
private theorem w2010_0000_piece1 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 1=true := by decide +kernel
private theorem w2010_0000 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 0=true :=
  (join_windows (step := 48) (j := 0) w2010_0000_piece0 w2010_0000_piece1)

private theorem w2010_0001_piece2 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 2=true := by decide +kernel
private theorem w2010_0001_piece3 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 3=true := by decide +kernel
private theorem w2010_0001 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 1=true :=
  (join_windows (step := 48) (j := 1) w2010_0001_piece2 w2010_0001_piece3)

private theorem w2010_0002_piece4 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 4=true := by decide +kernel
private theorem w2010_0002_piece5 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 5=true := by decide +kernel
private theorem w2010_0002 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 2=true :=
  (join_windows (step := 48) (j := 2) w2010_0002_piece4 w2010_0002_piece5)

private theorem w2010_0003_piece6 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 6=true := by decide +kernel
private theorem w2010_0003_piece7 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 7=true := by decide +kernel
private theorem w2010_0003 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 3=true :=
  (join_windows (step := 48) (j := 3) w2010_0003_piece6 w2010_0003_piece7)

private theorem w2010_0004_piece8 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 8=true := by decide +kernel
private theorem w2010_0004_piece9 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 9=true := by decide +kernel
private theorem w2010_0004 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 4=true :=
  (join_windows (step := 48) (j := 4) w2010_0004_piece8 w2010_0004_piece9)

private theorem w2010_0005_piece10 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 10=true := by decide +kernel
private theorem w2010_0005_piece11 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 11=true := by decide +kernel
private theorem w2010_0005 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 5=true :=
  (join_windows (step := 48) (j := 5) w2010_0005_piece10 w2010_0005_piece11)

private theorem w2010_0006_piece12 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 12=true := by decide +kernel
private theorem w2010_0006_piece13 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 13=true := by decide +kernel
private theorem w2010_0006 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 6=true :=
  (join_windows (step := 48) (j := 6) w2010_0006_piece12 w2010_0006_piece13)

private theorem w2010_0007_piece14 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 14=true := by decide +kernel
private theorem w2010_0007_piece15 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 15=true := by decide +kernel
private theorem w2010_0007 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 7=true :=
  (join_windows (step := 48) (j := 7) w2010_0007_piece14 w2010_0007_piece15)

private theorem w2010_0008_piece16 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 16=true := by decide +kernel
private theorem w2010_0008_piece17 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 17=true := by decide +kernel
private theorem w2010_0008 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 8=true :=
  (join_windows (step := 48) (j := 8) w2010_0008_piece16 w2010_0008_piece17)

private theorem w2010_0009_piece18 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 18=true := by decide +kernel
private theorem w2010_0009_piece19 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 48 19=true := by decide +kernel
private theorem w2010_0009 : Machine.window 10 0 Numbers.base2010 PriceData.ledger2010 96 9=true :=
  (join_windows (step := 48) (j := 9) w2010_0009_piece18 w2010_0009_piece19)

theorem batch2010_0000 : Machine.batch 10 0 Numbers.base2010 PriceData.ledger2010 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2010_0000) w2010_0001) w2010_0002) w2010_0003) w2010_0004) w2010_0005) w2010_0006) w2010_0007) w2010_0008) w2010_0009)

private theorem w2103_0000_piece0 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 0=true := by decide +kernel
private theorem w2103_0000_piece1 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 1=true := by decide +kernel
private theorem w2103_0000 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 0=true :=
  (join_windows (step := 48) (j := 0) w2103_0000_piece0 w2103_0000_piece1)

private theorem w2103_0001_piece2 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 2=true := by decide +kernel
private theorem w2103_0001_piece3 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 3=true := by decide +kernel
private theorem w2103_0001 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 1=true :=
  (join_windows (step := 48) (j := 1) w2103_0001_piece2 w2103_0001_piece3)

private theorem w2103_0002_piece4 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 4=true := by decide +kernel
private theorem w2103_0002_piece5 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 5=true := by decide +kernel
private theorem w2103_0002 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 2=true :=
  (join_windows (step := 48) (j := 2) w2103_0002_piece4 w2103_0002_piece5)

private theorem w2103_0003_piece6 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 6=true := by decide +kernel
private theorem w2103_0003_piece7 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 7=true := by decide +kernel
private theorem w2103_0003 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 3=true :=
  (join_windows (step := 48) (j := 3) w2103_0003_piece6 w2103_0003_piece7)

private theorem w2103_0004_piece8 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 8=true := by decide +kernel
private theorem w2103_0004_piece9 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 9=true := by decide +kernel
private theorem w2103_0004 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 4=true :=
  (join_windows (step := 48) (j := 4) w2103_0004_piece8 w2103_0004_piece9)

private theorem w2103_0005_piece10 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 10=true := by decide +kernel
private theorem w2103_0005_piece11 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 11=true := by decide +kernel
private theorem w2103_0005 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 5=true :=
  (join_windows (step := 48) (j := 5) w2103_0005_piece10 w2103_0005_piece11)

private theorem w2103_0006_piece12 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 12=true := by decide +kernel
private theorem w2103_0006_piece13 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 13=true := by decide +kernel
private theorem w2103_0006 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 6=true :=
  (join_windows (step := 48) (j := 6) w2103_0006_piece12 w2103_0006_piece13)

private theorem w2103_0007_piece14 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 14=true := by decide +kernel
private theorem w2103_0007_piece15 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 15=true := by decide +kernel
private theorem w2103_0007 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 7=true :=
  (join_windows (step := 48) (j := 7) w2103_0007_piece14 w2103_0007_piece15)

private theorem w2103_0008_piece16 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 16=true := by decide +kernel
private theorem w2103_0008_piece17 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 17=true := by decide +kernel
private theorem w2103_0008 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 8=true :=
  (join_windows (step := 48) (j := 8) w2103_0008_piece16 w2103_0008_piece17)

private theorem w2103_0009_piece18 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 18=true := by decide +kernel
private theorem w2103_0009_piece19 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 48 19=true := by decide +kernel
private theorem w2103_0009 : Machine.window 10 0 Numbers.base2103 PriceData.ledger2103 96 9=true :=
  (join_windows (step := 48) (j := 9) w2103_0009_piece18 w2103_0009_piece19)

theorem batch2103_0000 : Machine.batch 10 0 Numbers.base2103 PriceData.ledger2103 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2103_0000) w2103_0001) w2103_0002) w2103_0003) w2103_0004) w2103_0005) w2103_0006) w2103_0007) w2103_0008) w2103_0009)

private theorem w2038_0000_piece0 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 0=true := by decide +kernel
private theorem w2038_0000_piece1 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 1=true := by decide +kernel
private theorem w2038_0000 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 0=true :=
  (join_windows (step := 48) (j := 0) w2038_0000_piece0 w2038_0000_piece1)

private theorem w2038_0001_piece2 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 2=true := by decide +kernel
private theorem w2038_0001_piece3 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 3=true := by decide +kernel
private theorem w2038_0001 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 1=true :=
  (join_windows (step := 48) (j := 1) w2038_0001_piece2 w2038_0001_piece3)

private theorem w2038_0002_piece4 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 4=true := by decide +kernel
private theorem w2038_0002_piece5 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 5=true := by decide +kernel
private theorem w2038_0002 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 2=true :=
  (join_windows (step := 48) (j := 2) w2038_0002_piece4 w2038_0002_piece5)

private theorem w2038_0003_piece6 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 6=true := by decide +kernel
private theorem w2038_0003_piece7 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 7=true := by decide +kernel
private theorem w2038_0003 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 3=true :=
  (join_windows (step := 48) (j := 3) w2038_0003_piece6 w2038_0003_piece7)

private theorem w2038_0004_piece8 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 8=true := by decide +kernel
private theorem w2038_0004_piece9 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 9=true := by decide +kernel
private theorem w2038_0004 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 4=true :=
  (join_windows (step := 48) (j := 4) w2038_0004_piece8 w2038_0004_piece9)

private theorem w2038_0005_piece10 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 10=true := by decide +kernel
private theorem w2038_0005_piece11 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 11=true := by decide +kernel
private theorem w2038_0005 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 5=true :=
  (join_windows (step := 48) (j := 5) w2038_0005_piece10 w2038_0005_piece11)

private theorem w2038_0006_piece12 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 12=true := by decide +kernel
private theorem w2038_0006_piece13 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 13=true := by decide +kernel
private theorem w2038_0006 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 6=true :=
  (join_windows (step := 48) (j := 6) w2038_0006_piece12 w2038_0006_piece13)

private theorem w2038_0007_piece14 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 14=true := by decide +kernel
private theorem w2038_0007_piece15 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 15=true := by decide +kernel
private theorem w2038_0007 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 7=true :=
  (join_windows (step := 48) (j := 7) w2038_0007_piece14 w2038_0007_piece15)

private theorem w2038_0008_piece16 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 16=true := by decide +kernel
private theorem w2038_0008_piece17 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 17=true := by decide +kernel
private theorem w2038_0008 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 8=true :=
  (join_windows (step := 48) (j := 8) w2038_0008_piece16 w2038_0008_piece17)

private theorem w2038_0009_piece18 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 18=true := by decide +kernel
private theorem w2038_0009_piece19 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 19=true := by decide +kernel
private theorem w2038_0009 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 9=true :=
  (join_windows (step := 48) (j := 9) w2038_0009_piece18 w2038_0009_piece19)

private theorem w2038_0010_piece20 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 20=true := by decide +kernel
private theorem w2038_0010_piece21 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 48 21=true := by decide +kernel
private theorem w2038_0010 : Machine.window 10 0 Numbers.base2038 PriceData.ledger2038 96 10=true :=
  (join_windows (step := 48) (j := 10) w2038_0010_piece20 w2038_0010_piece21)

theorem batch2038_0000 : Machine.batch 10 0 Numbers.base2038 PriceData.ledger2038 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2038_0000) w2038_0001) w2038_0002) w2038_0003) w2038_0004) w2038_0005) w2038_0006) w2038_0007) w2038_0008) w2038_0009) w2038_0010)

private theorem w2037_0000_piece0 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 0=true := by decide +kernel
private theorem w2037_0000_piece1 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 1=true := by decide +kernel
private theorem w2037_0000 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 0=true :=
  (join_windows (step := 48) (j := 0) w2037_0000_piece0 w2037_0000_piece1)

private theorem w2037_0001_piece2 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 2=true := by decide +kernel
private theorem w2037_0001_piece3 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 3=true := by decide +kernel
private theorem w2037_0001 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 1=true :=
  (join_windows (step := 48) (j := 1) w2037_0001_piece2 w2037_0001_piece3)

private theorem w2037_0002_piece4 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 4=true := by decide +kernel
private theorem w2037_0002_piece5 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 5=true := by decide +kernel
private theorem w2037_0002 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 2=true :=
  (join_windows (step := 48) (j := 2) w2037_0002_piece4 w2037_0002_piece5)

private theorem w2037_0003_piece6 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 6=true := by decide +kernel
private theorem w2037_0003_piece7 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 7=true := by decide +kernel
private theorem w2037_0003 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 3=true :=
  (join_windows (step := 48) (j := 3) w2037_0003_piece6 w2037_0003_piece7)

private theorem w2037_0004_piece8 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 8=true := by decide +kernel
private theorem w2037_0004_piece9 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 9=true := by decide +kernel
private theorem w2037_0004 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 4=true :=
  (join_windows (step := 48) (j := 4) w2037_0004_piece8 w2037_0004_piece9)

private theorem w2037_0005_piece10 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 10=true := by decide +kernel
private theorem w2037_0005_piece11 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 11=true := by decide +kernel
private theorem w2037_0005 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 5=true :=
  (join_windows (step := 48) (j := 5) w2037_0005_piece10 w2037_0005_piece11)

private theorem w2037_0006_piece12 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 12=true := by decide +kernel
private theorem w2037_0006_piece13 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 13=true := by decide +kernel
private theorem w2037_0006 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 6=true :=
  (join_windows (step := 48) (j := 6) w2037_0006_piece12 w2037_0006_piece13)

private theorem w2037_0007_piece14 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 14=true := by decide +kernel
private theorem w2037_0007_piece15 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 15=true := by decide +kernel
private theorem w2037_0007 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 7=true :=
  (join_windows (step := 48) (j := 7) w2037_0007_piece14 w2037_0007_piece15)

private theorem w2037_0008_piece16 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 16=true := by decide +kernel
private theorem w2037_0008_piece17 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 17=true := by decide +kernel
private theorem w2037_0008 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 8=true :=
  (join_windows (step := 48) (j := 8) w2037_0008_piece16 w2037_0008_piece17)

private theorem w2037_0009_piece18 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 18=true := by decide +kernel
private theorem w2037_0009_piece19 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 19=true := by decide +kernel
private theorem w2037_0009 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 9=true :=
  (join_windows (step := 48) (j := 9) w2037_0009_piece18 w2037_0009_piece19)

private theorem w2037_0010_piece20 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 20=true := by decide +kernel
private theorem w2037_0010_piece21 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 48 21=true := by decide +kernel
private theorem w2037_0010 : Machine.window 10 0 Numbers.base2037 PriceData.ledger2037 96 10=true :=
  (join_windows (step := 48) (j := 10) w2037_0010_piece20 w2037_0010_piece21)

theorem batch2037_0000 : Machine.batch 10 0 Numbers.base2037 PriceData.ledger2037 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2037_0000) w2037_0001) w2037_0002) w2037_0003) w2037_0004) w2037_0005) w2037_0006) w2037_0007) w2037_0008) w2037_0009) w2037_0010)

private theorem w1824_0000_piece0 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 0=true := by decide +kernel
private theorem w1824_0000_piece1 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 1=true := by decide +kernel
private theorem w1824_0000 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 0=true :=
  (join_windows (step := 48) (j := 0) w1824_0000_piece0 w1824_0000_piece1)

private theorem w1824_0001_piece2 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 2=true := by decide +kernel
private theorem w1824_0001_piece3 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 3=true := by decide +kernel
private theorem w1824_0001 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 1=true :=
  (join_windows (step := 48) (j := 1) w1824_0001_piece2 w1824_0001_piece3)

private theorem w1824_0002_piece4 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 4=true := by decide +kernel
private theorem w1824_0002_piece5 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 5=true := by decide +kernel
private theorem w1824_0002 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 2=true :=
  (join_windows (step := 48) (j := 2) w1824_0002_piece4 w1824_0002_piece5)

private theorem w1824_0003_piece6 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 6=true := by decide +kernel
private theorem w1824_0003_piece7 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 7=true := by decide +kernel
private theorem w1824_0003 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 3=true :=
  (join_windows (step := 48) (j := 3) w1824_0003_piece6 w1824_0003_piece7)

private theorem w1824_0004_piece8 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 8=true := by decide +kernel
private theorem w1824_0004_piece9 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 9=true := by decide +kernel
private theorem w1824_0004 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 4=true :=
  (join_windows (step := 48) (j := 4) w1824_0004_piece8 w1824_0004_piece9)

private theorem w1824_0005_piece10 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 10=true := by decide +kernel
private theorem w1824_0005_piece11 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 11=true := by decide +kernel
private theorem w1824_0005 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 5=true :=
  (join_windows (step := 48) (j := 5) w1824_0005_piece10 w1824_0005_piece11)

private theorem w1824_0006_piece12 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 12=true := by decide +kernel
private theorem w1824_0006_piece13 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 13=true := by decide +kernel
private theorem w1824_0006 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 6=true :=
  (join_windows (step := 48) (j := 6) w1824_0006_piece12 w1824_0006_piece13)

private theorem w1824_0007_piece14 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 14=true := by decide +kernel
private theorem w1824_0007_piece15 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 15=true := by decide +kernel
private theorem w1824_0007 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 7=true :=
  (join_windows (step := 48) (j := 7) w1824_0007_piece14 w1824_0007_piece15)

private theorem w1824_0008_piece16 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 16=true := by decide +kernel
private theorem w1824_0008_piece17 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 17=true := by decide +kernel
private theorem w1824_0008 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 8=true :=
  (join_windows (step := 48) (j := 8) w1824_0008_piece16 w1824_0008_piece17)

private theorem w1824_0009_piece18 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 18=true := by decide +kernel
private theorem w1824_0009_piece19 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 19=true := by decide +kernel
private theorem w1824_0009 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 9=true :=
  (join_windows (step := 48) (j := 9) w1824_0009_piece18 w1824_0009_piece19)

private theorem w1824_0010_piece20 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 20=true := by decide +kernel
private theorem w1824_0010_piece21 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 48 21=true := by decide +kernel
private theorem w1824_0010 : Machine.window 10 0 Numbers.base1824 PriceData.ledger1824 96 10=true :=
  (join_windows (step := 48) (j := 10) w1824_0010_piece20 w1824_0010_piece21)

theorem batch1824_0000 : Machine.batch 10 0 Numbers.base1824 PriceData.ledger1824 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1824_0000) w1824_0001) w1824_0002) w1824_0003) w1824_0004) w1824_0005) w1824_0006) w1824_0007) w1824_0008) w1824_0009) w1824_0010)

private theorem w1865_0000_piece0 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 0=true := by decide +kernel
private theorem w1865_0000_piece1 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 1=true := by decide +kernel
private theorem w1865_0000 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 0=true :=
  (join_windows (step := 48) (j := 0) w1865_0000_piece0 w1865_0000_piece1)

private theorem w1865_0001_piece2 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 2=true := by decide +kernel
private theorem w1865_0001_piece3 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 3=true := by decide +kernel
private theorem w1865_0001 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 1=true :=
  (join_windows (step := 48) (j := 1) w1865_0001_piece2 w1865_0001_piece3)

private theorem w1865_0002_piece4 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 4=true := by decide +kernel
private theorem w1865_0002_piece5 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 5=true := by decide +kernel
private theorem w1865_0002 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 2=true :=
  (join_windows (step := 48) (j := 2) w1865_0002_piece4 w1865_0002_piece5)

private theorem w1865_0003_piece6 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 6=true := by decide +kernel
private theorem w1865_0003_piece7 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 7=true := by decide +kernel
private theorem w1865_0003 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 3=true :=
  (join_windows (step := 48) (j := 3) w1865_0003_piece6 w1865_0003_piece7)

private theorem w1865_0004_piece8 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 8=true := by decide +kernel
private theorem w1865_0004_piece9 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 9=true := by decide +kernel
private theorem w1865_0004 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 4=true :=
  (join_windows (step := 48) (j := 4) w1865_0004_piece8 w1865_0004_piece9)

private theorem w1865_0005_piece10 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 10=true := by decide +kernel
private theorem w1865_0005_piece11 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 11=true := by decide +kernel
private theorem w1865_0005 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 5=true :=
  (join_windows (step := 48) (j := 5) w1865_0005_piece10 w1865_0005_piece11)

private theorem w1865_0006_piece12 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 12=true := by decide +kernel
private theorem w1865_0006_piece13 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 13=true := by decide +kernel
private theorem w1865_0006 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 6=true :=
  (join_windows (step := 48) (j := 6) w1865_0006_piece12 w1865_0006_piece13)

private theorem w1865_0007_piece14 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 14=true := by decide +kernel
private theorem w1865_0007_piece15 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 15=true := by decide +kernel
private theorem w1865_0007 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 7=true :=
  (join_windows (step := 48) (j := 7) w1865_0007_piece14 w1865_0007_piece15)

private theorem w1865_0008_piece16 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 16=true := by decide +kernel
private theorem w1865_0008_piece17 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 17=true := by decide +kernel
private theorem w1865_0008 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 8=true :=
  (join_windows (step := 48) (j := 8) w1865_0008_piece16 w1865_0008_piece17)

private theorem w1865_0009_piece18 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 18=true := by decide +kernel
private theorem w1865_0009_piece19 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 19=true := by decide +kernel
private theorem w1865_0009 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 9=true :=
  (join_windows (step := 48) (j := 9) w1865_0009_piece18 w1865_0009_piece19)

private theorem w1865_0010_piece20 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 20=true := by decide +kernel
private theorem w1865_0010_piece21 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 48 21=true := by decide +kernel
private theorem w1865_0010 : Machine.window 10 0 Numbers.base1865 PriceData.ledger1865 96 10=true :=
  (join_windows (step := 48) (j := 10) w1865_0010_piece20 w1865_0010_piece21)

theorem batch1865_0000 : Machine.batch 10 0 Numbers.base1865 PriceData.ledger1865 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1865_0000) w1865_0001) w1865_0002) w1865_0003) w1865_0004) w1865_0005) w1865_0006) w1865_0007) w1865_0008) w1865_0009) w1865_0010)

private theorem w1788_0000_piece0 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 0=true := by decide +kernel
private theorem w1788_0000_piece1 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 1=true := by decide +kernel
private theorem w1788_0000 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 0=true :=
  (join_windows (step := 48) (j := 0) w1788_0000_piece0 w1788_0000_piece1)

private theorem w1788_0001_piece2 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 2=true := by decide +kernel
private theorem w1788_0001_piece3 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 3=true := by decide +kernel
private theorem w1788_0001 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 1=true :=
  (join_windows (step := 48) (j := 1) w1788_0001_piece2 w1788_0001_piece3)

private theorem w1788_0002_piece4 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 4=true := by decide +kernel
private theorem w1788_0002_piece5 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 5=true := by decide +kernel
private theorem w1788_0002 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 2=true :=
  (join_windows (step := 48) (j := 2) w1788_0002_piece4 w1788_0002_piece5)

private theorem w1788_0003_piece6 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 6=true := by decide +kernel
private theorem w1788_0003_piece7 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 7=true := by decide +kernel
private theorem w1788_0003 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 3=true :=
  (join_windows (step := 48) (j := 3) w1788_0003_piece6 w1788_0003_piece7)

private theorem w1788_0004_piece8 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 8=true := by decide +kernel
private theorem w1788_0004_piece9 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 9=true := by decide +kernel
private theorem w1788_0004 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 4=true :=
  (join_windows (step := 48) (j := 4) w1788_0004_piece8 w1788_0004_piece9)

private theorem w1788_0005_piece10 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 10=true := by decide +kernel
private theorem w1788_0005_piece11 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 11=true := by decide +kernel
private theorem w1788_0005 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 5=true :=
  (join_windows (step := 48) (j := 5) w1788_0005_piece10 w1788_0005_piece11)

private theorem w1788_0006_piece12 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 12=true := by decide +kernel
private theorem w1788_0006_piece13 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 13=true := by decide +kernel
private theorem w1788_0006 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 6=true :=
  (join_windows (step := 48) (j := 6) w1788_0006_piece12 w1788_0006_piece13)

private theorem w1788_0007_piece14 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 14=true := by decide +kernel
private theorem w1788_0007_piece15 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 15=true := by decide +kernel
private theorem w1788_0007 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 7=true :=
  (join_windows (step := 48) (j := 7) w1788_0007_piece14 w1788_0007_piece15)

private theorem w1788_0008_piece16 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 16=true := by decide +kernel
private theorem w1788_0008_piece17 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 17=true := by decide +kernel
private theorem w1788_0008 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 8=true :=
  (join_windows (step := 48) (j := 8) w1788_0008_piece16 w1788_0008_piece17)

private theorem w1788_0009_piece18 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 18=true := by decide +kernel
private theorem w1788_0009_piece19 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 19=true := by decide +kernel
private theorem w1788_0009 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 9=true :=
  (join_windows (step := 48) (j := 9) w1788_0009_piece18 w1788_0009_piece19)

private theorem w1788_0010_piece20 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 20=true := by decide +kernel
private theorem w1788_0010_piece21 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 48 21=true := by decide +kernel
private theorem w1788_0010 : Machine.window 10 0 Numbers.base1788 PriceData.ledger1788 96 10=true :=
  (join_windows (step := 48) (j := 10) w1788_0010_piece20 w1788_0010_piece21)

theorem batch1788_0000 : Machine.batch 10 0 Numbers.base1788 PriceData.ledger1788 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1788_0000) w1788_0001) w1788_0002) w1788_0003) w1788_0004) w1788_0005) w1788_0006) w1788_0007) w1788_0008) w1788_0009) w1788_0010)

end Levine.BookPair.IntegerChecks
