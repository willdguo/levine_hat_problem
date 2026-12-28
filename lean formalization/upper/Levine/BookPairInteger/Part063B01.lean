import Levine.BookPairNumbers.Part063
import Levine.BookPairPriceData.Part063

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

private theorem w7919_0000_piece0 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 0=true := by decide +kernel
private theorem w7919_0000_piece1 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 1=true := by decide +kernel
private theorem w7919_0000 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 0=true :=
  (join_windows (step := 48) (j := 0) w7919_0000_piece0 w7919_0000_piece1)

private theorem w7919_0001_piece2 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 2=true := by decide +kernel
private theorem w7919_0001_piece3 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 3=true := by decide +kernel
private theorem w7919_0001 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 1=true :=
  (join_windows (step := 48) (j := 1) w7919_0001_piece2 w7919_0001_piece3)

private theorem w7919_0002_piece4 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 4=true := by decide +kernel
private theorem w7919_0002_piece5 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 5=true := by decide +kernel
private theorem w7919_0002 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 2=true :=
  (join_windows (step := 48) (j := 2) w7919_0002_piece4 w7919_0002_piece5)

private theorem w7919_0003_piece6 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 6=true := by decide +kernel
private theorem w7919_0003_piece7 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 7=true := by decide +kernel
private theorem w7919_0003 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 3=true :=
  (join_windows (step := 48) (j := 3) w7919_0003_piece6 w7919_0003_piece7)

private theorem w7919_0004_piece8 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 8=true := by decide +kernel
private theorem w7919_0004_piece9 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 9=true := by decide +kernel
private theorem w7919_0004 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 4=true :=
  (join_windows (step := 48) (j := 4) w7919_0004_piece8 w7919_0004_piece9)

private theorem w7919_0005_piece10 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 10=true := by decide +kernel
private theorem w7919_0005_piece11 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 11=true := by decide +kernel
private theorem w7919_0005 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 5=true :=
  (join_windows (step := 48) (j := 5) w7919_0005_piece10 w7919_0005_piece11)

private theorem w7919_0006_piece12 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 12=true := by decide +kernel
private theorem w7919_0006_piece13 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 13=true := by decide +kernel
private theorem w7919_0006 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 6=true :=
  (join_windows (step := 48) (j := 6) w7919_0006_piece12 w7919_0006_piece13)

private theorem w7919_0007_piece14 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 14=true := by decide +kernel
private theorem w7919_0007_piece15 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 15=true := by decide +kernel
private theorem w7919_0007 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 7=true :=
  (join_windows (step := 48) (j := 7) w7919_0007_piece14 w7919_0007_piece15)

private theorem w7919_0008_piece16 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 16=true := by decide +kernel
private theorem w7919_0008_piece17 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 17=true := by decide +kernel
private theorem w7919_0008 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 8=true :=
  (join_windows (step := 48) (j := 8) w7919_0008_piece16 w7919_0008_piece17)

private theorem w7919_0009_piece18 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 18=true := by decide +kernel
private theorem w7919_0009_piece19 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 48 19=true := by decide +kernel
private theorem w7919_0009 : Machine.window 8 0 Numbers.base7919 PriceData.ledger7919 96 9=true :=
  (join_windows (step := 48) (j := 9) w7919_0009_piece18 w7919_0009_piece19)

theorem batch7919_0000 : Machine.batch 8 0 Numbers.base7919 PriceData.ledger7919 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7919_0000) w7919_0001) w7919_0002) w7919_0003) w7919_0004) w7919_0005) w7919_0006) w7919_0007) w7919_0008) w7919_0009)

private theorem w7893_0000_piece0 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 0=true := by decide +kernel
private theorem w7893_0000_piece1 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 1=true := by decide +kernel
private theorem w7893_0000 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 0=true :=
  (join_windows (step := 48) (j := 0) w7893_0000_piece0 w7893_0000_piece1)

private theorem w7893_0001_piece2 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 2=true := by decide +kernel
private theorem w7893_0001_piece3 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 3=true := by decide +kernel
private theorem w7893_0001 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 1=true :=
  (join_windows (step := 48) (j := 1) w7893_0001_piece2 w7893_0001_piece3)

private theorem w7893_0002_piece4 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 4=true := by decide +kernel
private theorem w7893_0002_piece5 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 5=true := by decide +kernel
private theorem w7893_0002 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 2=true :=
  (join_windows (step := 48) (j := 2) w7893_0002_piece4 w7893_0002_piece5)

private theorem w7893_0003_piece6 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 6=true := by decide +kernel
private theorem w7893_0003_piece7 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 7=true := by decide +kernel
private theorem w7893_0003 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 3=true :=
  (join_windows (step := 48) (j := 3) w7893_0003_piece6 w7893_0003_piece7)

private theorem w7893_0004_piece8 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 8=true := by decide +kernel
private theorem w7893_0004_piece9 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 9=true := by decide +kernel
private theorem w7893_0004 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 4=true :=
  (join_windows (step := 48) (j := 4) w7893_0004_piece8 w7893_0004_piece9)

private theorem w7893_0005_piece10 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 10=true := by decide +kernel
private theorem w7893_0005_piece11 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 11=true := by decide +kernel
private theorem w7893_0005 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 5=true :=
  (join_windows (step := 48) (j := 5) w7893_0005_piece10 w7893_0005_piece11)

private theorem w7893_0006_piece12 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 12=true := by decide +kernel
private theorem w7893_0006_piece13 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 13=true := by decide +kernel
private theorem w7893_0006 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 6=true :=
  (join_windows (step := 48) (j := 6) w7893_0006_piece12 w7893_0006_piece13)

private theorem w7893_0007_piece14 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 14=true := by decide +kernel
private theorem w7893_0007_piece15 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 15=true := by decide +kernel
private theorem w7893_0007 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 7=true :=
  (join_windows (step := 48) (j := 7) w7893_0007_piece14 w7893_0007_piece15)

private theorem w7893_0008_piece16 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 16=true := by decide +kernel
private theorem w7893_0008_piece17 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 17=true := by decide +kernel
private theorem w7893_0008 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 8=true :=
  (join_windows (step := 48) (j := 8) w7893_0008_piece16 w7893_0008_piece17)

private theorem w7893_0009_piece18 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 18=true := by decide +kernel
private theorem w7893_0009_piece19 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 48 19=true := by decide +kernel
private theorem w7893_0009 : Machine.window 9 0 Numbers.base7893 PriceData.ledger7893 96 9=true :=
  (join_windows (step := 48) (j := 9) w7893_0009_piece18 w7893_0009_piece19)

theorem batch7893_0000 : Machine.batch 9 0 Numbers.base7893 PriceData.ledger7893 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7893_0000) w7893_0001) w7893_0002) w7893_0003) w7893_0004) w7893_0005) w7893_0006) w7893_0007) w7893_0008) w7893_0009)

private theorem w7260_0000_piece0 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 0=true := by decide +kernel
private theorem w7260_0000_piece1 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 1=true := by decide +kernel
private theorem w7260_0000 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 0=true :=
  (join_windows (step := 48) (j := 0) w7260_0000_piece0 w7260_0000_piece1)

private theorem w7260_0001_piece2 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 2=true := by decide +kernel
private theorem w7260_0001_piece3 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 3=true := by decide +kernel
private theorem w7260_0001 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 1=true :=
  (join_windows (step := 48) (j := 1) w7260_0001_piece2 w7260_0001_piece3)

private theorem w7260_0002_piece4 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 4=true := by decide +kernel
private theorem w7260_0002_piece5 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 5=true := by decide +kernel
private theorem w7260_0002 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 2=true :=
  (join_windows (step := 48) (j := 2) w7260_0002_piece4 w7260_0002_piece5)

private theorem w7260_0003_piece6 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 6=true := by decide +kernel
private theorem w7260_0003_piece7 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 7=true := by decide +kernel
private theorem w7260_0003 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 3=true :=
  (join_windows (step := 48) (j := 3) w7260_0003_piece6 w7260_0003_piece7)

private theorem w7260_0004_piece8 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 8=true := by decide +kernel
private theorem w7260_0004_piece9 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 9=true := by decide +kernel
private theorem w7260_0004 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 4=true :=
  (join_windows (step := 48) (j := 4) w7260_0004_piece8 w7260_0004_piece9)

private theorem w7260_0005_piece10 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 10=true := by decide +kernel
private theorem w7260_0005_piece11 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 11=true := by decide +kernel
private theorem w7260_0005 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 5=true :=
  (join_windows (step := 48) (j := 5) w7260_0005_piece10 w7260_0005_piece11)

private theorem w7260_0006_piece12 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 12=true := by decide +kernel
private theorem w7260_0006_piece13 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 13=true := by decide +kernel
private theorem w7260_0006 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 6=true :=
  (join_windows (step := 48) (j := 6) w7260_0006_piece12 w7260_0006_piece13)

private theorem w7260_0007_piece14 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 14=true := by decide +kernel
private theorem w7260_0007_piece15 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 15=true := by decide +kernel
private theorem w7260_0007 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 7=true :=
  (join_windows (step := 48) (j := 7) w7260_0007_piece14 w7260_0007_piece15)

private theorem w7260_0008_piece16 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 16=true := by decide +kernel
private theorem w7260_0008_piece17 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 17=true := by decide +kernel
private theorem w7260_0008 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 8=true :=
  (join_windows (step := 48) (j := 8) w7260_0008_piece16 w7260_0008_piece17)

private theorem w7260_0009_piece18 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 18=true := by decide +kernel
private theorem w7260_0009_piece19 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 48 19=true := by decide +kernel
private theorem w7260_0009 : Machine.window 10 0 Numbers.base7260 PriceData.ledger7260 96 9=true :=
  (join_windows (step := 48) (j := 9) w7260_0009_piece18 w7260_0009_piece19)

theorem batch7260_0000 : Machine.batch 10 0 Numbers.base7260 PriceData.ledger7260 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7260_0000) w7260_0001) w7260_0002) w7260_0003) w7260_0004) w7260_0005) w7260_0006) w7260_0007) w7260_0008) w7260_0009)

private theorem w7887_0000_piece0 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 0=true := by decide +kernel
private theorem w7887_0000_piece1 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 1=true := by decide +kernel
private theorem w7887_0000 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 0=true :=
  (join_windows (step := 48) (j := 0) w7887_0000_piece0 w7887_0000_piece1)

private theorem w7887_0001_piece2 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 2=true := by decide +kernel
private theorem w7887_0001_piece3 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 3=true := by decide +kernel
private theorem w7887_0001 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 1=true :=
  (join_windows (step := 48) (j := 1) w7887_0001_piece2 w7887_0001_piece3)

private theorem w7887_0002_piece4 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 4=true := by decide +kernel
private theorem w7887_0002_piece5 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 5=true := by decide +kernel
private theorem w7887_0002 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 2=true :=
  (join_windows (step := 48) (j := 2) w7887_0002_piece4 w7887_0002_piece5)

private theorem w7887_0003_piece6 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 6=true := by decide +kernel
private theorem w7887_0003_piece7 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 7=true := by decide +kernel
private theorem w7887_0003 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 3=true :=
  (join_windows (step := 48) (j := 3) w7887_0003_piece6 w7887_0003_piece7)

private theorem w7887_0004_piece8 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 8=true := by decide +kernel
private theorem w7887_0004_piece9 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 9=true := by decide +kernel
private theorem w7887_0004 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 4=true :=
  (join_windows (step := 48) (j := 4) w7887_0004_piece8 w7887_0004_piece9)

private theorem w7887_0005_piece10 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 10=true := by decide +kernel
private theorem w7887_0005_piece11 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 11=true := by decide +kernel
private theorem w7887_0005 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 5=true :=
  (join_windows (step := 48) (j := 5) w7887_0005_piece10 w7887_0005_piece11)

private theorem w7887_0006_piece12 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 12=true := by decide +kernel
private theorem w7887_0006_piece13 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 13=true := by decide +kernel
private theorem w7887_0006 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 6=true :=
  (join_windows (step := 48) (j := 6) w7887_0006_piece12 w7887_0006_piece13)

private theorem w7887_0007_piece14 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 14=true := by decide +kernel
private theorem w7887_0007_piece15 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 15=true := by decide +kernel
private theorem w7887_0007 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 7=true :=
  (join_windows (step := 48) (j := 7) w7887_0007_piece14 w7887_0007_piece15)

private theorem w7887_0008_piece16 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 16=true := by decide +kernel
private theorem w7887_0008_piece17 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 17=true := by decide +kernel
private theorem w7887_0008 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 8=true :=
  (join_windows (step := 48) (j := 8) w7887_0008_piece16 w7887_0008_piece17)

private theorem w7887_0009_piece18 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 18=true := by decide +kernel
private theorem w7887_0009_piece19 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 19=true := by decide +kernel
private theorem w7887_0009 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 9=true :=
  (join_windows (step := 48) (j := 9) w7887_0009_piece18 w7887_0009_piece19)

private theorem w7887_0010_piece20 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 20=true := by decide +kernel
private theorem w7887_0010_piece21 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 48 21=true := by decide +kernel
private theorem w7887_0010 : Machine.window 8 0 Numbers.base7887 PriceData.ledger7887 96 10=true :=
  (join_windows (step := 48) (j := 10) w7887_0010_piece20 w7887_0010_piece21)

theorem batch7887_0000 : Machine.batch 8 0 Numbers.base7887 PriceData.ledger7887 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7887_0000) w7887_0001) w7887_0002) w7887_0003) w7887_0004) w7887_0005) w7887_0006) w7887_0007) w7887_0008) w7887_0009) w7887_0010)

private theorem w7892_0000_piece0 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 0=true := by decide +kernel
private theorem w7892_0000_piece1 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 1=true := by decide +kernel
private theorem w7892_0000 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 0=true :=
  (join_windows (step := 48) (j := 0) w7892_0000_piece0 w7892_0000_piece1)

private theorem w7892_0001_piece2 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 2=true := by decide +kernel
private theorem w7892_0001_piece3 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 3=true := by decide +kernel
private theorem w7892_0001 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 1=true :=
  (join_windows (step := 48) (j := 1) w7892_0001_piece2 w7892_0001_piece3)

private theorem w7892_0002_piece4 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 4=true := by decide +kernel
private theorem w7892_0002_piece5 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 5=true := by decide +kernel
private theorem w7892_0002 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 2=true :=
  (join_windows (step := 48) (j := 2) w7892_0002_piece4 w7892_0002_piece5)

private theorem w7892_0003_piece6 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 6=true := by decide +kernel
private theorem w7892_0003_piece7 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 7=true := by decide +kernel
private theorem w7892_0003 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 3=true :=
  (join_windows (step := 48) (j := 3) w7892_0003_piece6 w7892_0003_piece7)

private theorem w7892_0004_piece8 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 8=true := by decide +kernel
private theorem w7892_0004_piece9 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 9=true := by decide +kernel
private theorem w7892_0004 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 4=true :=
  (join_windows (step := 48) (j := 4) w7892_0004_piece8 w7892_0004_piece9)

private theorem w7892_0005_piece10 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 10=true := by decide +kernel
private theorem w7892_0005_piece11 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 11=true := by decide +kernel
private theorem w7892_0005 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 5=true :=
  (join_windows (step := 48) (j := 5) w7892_0005_piece10 w7892_0005_piece11)

private theorem w7892_0006_piece12 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 12=true := by decide +kernel
private theorem w7892_0006_piece13 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 13=true := by decide +kernel
private theorem w7892_0006 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 6=true :=
  (join_windows (step := 48) (j := 6) w7892_0006_piece12 w7892_0006_piece13)

private theorem w7892_0007_piece14 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 14=true := by decide +kernel
private theorem w7892_0007_piece15 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 15=true := by decide +kernel
private theorem w7892_0007 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 7=true :=
  (join_windows (step := 48) (j := 7) w7892_0007_piece14 w7892_0007_piece15)

private theorem w7892_0008_piece16 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 16=true := by decide +kernel
private theorem w7892_0008_piece17 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 17=true := by decide +kernel
private theorem w7892_0008 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 8=true :=
  (join_windows (step := 48) (j := 8) w7892_0008_piece16 w7892_0008_piece17)

private theorem w7892_0009_piece18 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 18=true := by decide +kernel
private theorem w7892_0009_piece19 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 19=true := by decide +kernel
private theorem w7892_0009 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 9=true :=
  (join_windows (step := 48) (j := 9) w7892_0009_piece18 w7892_0009_piece19)

private theorem w7892_0010_piece20 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 20=true := by decide +kernel
private theorem w7892_0010_piece21 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 21=true := by decide +kernel
private theorem w7892_0010 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 10=true :=
  (join_windows (step := 48) (j := 10) w7892_0010_piece20 w7892_0010_piece21)

private theorem w7892_0011_piece22 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 22=true := by decide +kernel
private theorem w7892_0011_piece23 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 23=true := by decide +kernel
private theorem w7892_0011 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 11=true :=
  (join_windows (step := 48) (j := 11) w7892_0011_piece22 w7892_0011_piece23)

private theorem w7892_0012_piece24 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 24=true := by decide +kernel
private theorem w7892_0012_piece25 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 48 25=true := by decide +kernel
private theorem w7892_0012 : Machine.window 8 0 Numbers.base7892 PriceData.ledger7892 96 12=true :=
  (join_windows (step := 48) (j := 12) w7892_0012_piece24 w7892_0012_piece25)

theorem batch7892_0000 : Machine.batch 8 0 Numbers.base7892 PriceData.ledger7892 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7892_0000) w7892_0001) w7892_0002) w7892_0003) w7892_0004) w7892_0005) w7892_0006) w7892_0007) w7892_0008) w7892_0009) w7892_0010) w7892_0011) w7892_0012)

private theorem w7946_0000_piece0 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 0=true := by decide +kernel
private theorem w7946_0000_piece1 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 1=true := by decide +kernel
private theorem w7946_0000 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 0=true :=
  (join_windows (step := 48) (j := 0) w7946_0000_piece0 w7946_0000_piece1)

private theorem w7946_0001_piece2 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 2=true := by decide +kernel
private theorem w7946_0001_piece3 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 3=true := by decide +kernel
private theorem w7946_0001 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 1=true :=
  (join_windows (step := 48) (j := 1) w7946_0001_piece2 w7946_0001_piece3)

private theorem w7946_0002_piece4 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 4=true := by decide +kernel
private theorem w7946_0002_piece5 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 5=true := by decide +kernel
private theorem w7946_0002 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 2=true :=
  (join_windows (step := 48) (j := 2) w7946_0002_piece4 w7946_0002_piece5)

private theorem w7946_0003_piece6 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 6=true := by decide +kernel
private theorem w7946_0003_piece7 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 7=true := by decide +kernel
private theorem w7946_0003 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 3=true :=
  (join_windows (step := 48) (j := 3) w7946_0003_piece6 w7946_0003_piece7)

private theorem w7946_0004_piece8 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 8=true := by decide +kernel
private theorem w7946_0004_piece9 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 9=true := by decide +kernel
private theorem w7946_0004 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 4=true :=
  (join_windows (step := 48) (j := 4) w7946_0004_piece8 w7946_0004_piece9)

private theorem w7946_0005_piece10 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 10=true := by decide +kernel
private theorem w7946_0005_piece11 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 11=true := by decide +kernel
private theorem w7946_0005 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 5=true :=
  (join_windows (step := 48) (j := 5) w7946_0005_piece10 w7946_0005_piece11)

private theorem w7946_0006_piece12 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 12=true := by decide +kernel
private theorem w7946_0006_piece13 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 13=true := by decide +kernel
private theorem w7946_0006 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 6=true :=
  (join_windows (step := 48) (j := 6) w7946_0006_piece12 w7946_0006_piece13)

private theorem w7946_0007_piece14 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 14=true := by decide +kernel
private theorem w7946_0007_piece15 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 15=true := by decide +kernel
private theorem w7946_0007 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 7=true :=
  (join_windows (step := 48) (j := 7) w7946_0007_piece14 w7946_0007_piece15)

private theorem w7946_0008_piece16 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 16=true := by decide +kernel
private theorem w7946_0008_piece17 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 17=true := by decide +kernel
private theorem w7946_0008 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 8=true :=
  (join_windows (step := 48) (j := 8) w7946_0008_piece16 w7946_0008_piece17)

private theorem w7946_0009_piece18 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 18=true := by decide +kernel
private theorem w7946_0009_piece19 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 19=true := by decide +kernel
private theorem w7946_0009 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 9=true :=
  (join_windows (step := 48) (j := 9) w7946_0009_piece18 w7946_0009_piece19)

private theorem w7946_0010_piece20 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 20=true := by decide +kernel
private theorem w7946_0010_piece21 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 21=true := by decide +kernel
private theorem w7946_0010 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 10=true :=
  (join_windows (step := 48) (j := 10) w7946_0010_piece20 w7946_0010_piece21)

private theorem w7946_0011_piece22 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 22=true := by decide +kernel
private theorem w7946_0011_piece23 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 23=true := by decide +kernel
private theorem w7946_0011 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 11=true :=
  (join_windows (step := 48) (j := 11) w7946_0011_piece22 w7946_0011_piece23)

private theorem w7946_0012_piece24 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 24=true := by decide +kernel
private theorem w7946_0012_piece25 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 25=true := by decide +kernel
private theorem w7946_0012 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 12=true :=
  (join_windows (step := 48) (j := 12) w7946_0012_piece24 w7946_0012_piece25)

private theorem w7946_0013_piece26 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 26=true := by decide +kernel
private theorem w7946_0013_piece27 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 27=true := by decide +kernel
private theorem w7946_0013 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 13=true :=
  (join_windows (step := 48) (j := 13) w7946_0013_piece26 w7946_0013_piece27)

private theorem w7946_0014_piece28 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 28=true := by decide +kernel
private theorem w7946_0014_piece29 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 48 29=true := by decide +kernel
private theorem w7946_0014 : Machine.window 8 0 Numbers.base7946 PriceData.ledger7946 96 14=true :=
  (join_windows (step := 48) (j := 14) w7946_0014_piece28 w7946_0014_piece29)

theorem batch7946_0000 : Machine.batch 8 0 Numbers.base7946 PriceData.ledger7946 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7946_0000) w7946_0001) w7946_0002) w7946_0003) w7946_0004) w7946_0005) w7946_0006) w7946_0007) w7946_0008) w7946_0009) w7946_0010) w7946_0011) w7946_0012) w7946_0013) w7946_0014)

end Levine.BookPair.IntegerChecks
