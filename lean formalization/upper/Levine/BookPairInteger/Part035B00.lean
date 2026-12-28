import Levine.BookPairNumbers.Part035
import Levine.BookPairPriceData.Part035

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

private theorem w0352_0000_piece0 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 0=true := by decide +kernel
private theorem w0352_0000_piece1 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 1=true := by decide +kernel
private theorem w0352_0000 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 0=true :=
  (join_windows (step := 48) (j := 0) w0352_0000_piece0 w0352_0000_piece1)

private theorem w0352_0001_piece2 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 2=true := by decide +kernel
private theorem w0352_0001_piece3 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 3=true := by decide +kernel
private theorem w0352_0001 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 1=true :=
  (join_windows (step := 48) (j := 1) w0352_0001_piece2 w0352_0001_piece3)

private theorem w0352_0002_piece4 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 4=true := by decide +kernel
private theorem w0352_0002_piece5 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 5=true := by decide +kernel
private theorem w0352_0002 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 2=true :=
  (join_windows (step := 48) (j := 2) w0352_0002_piece4 w0352_0002_piece5)

private theorem w0352_0003_piece6 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 6=true := by decide +kernel
private theorem w0352_0003_piece7 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 7=true := by decide +kernel
private theorem w0352_0003 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 3=true :=
  (join_windows (step := 48) (j := 3) w0352_0003_piece6 w0352_0003_piece7)

private theorem w0352_0004_piece8 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 8=true := by decide +kernel
private theorem w0352_0004_piece9 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 9=true := by decide +kernel
private theorem w0352_0004 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 4=true :=
  (join_windows (step := 48) (j := 4) w0352_0004_piece8 w0352_0004_piece9)

private theorem w0352_0005_piece10 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 10=true := by decide +kernel
private theorem w0352_0005_piece11 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 11=true := by decide +kernel
private theorem w0352_0005 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 5=true :=
  (join_windows (step := 48) (j := 5) w0352_0005_piece10 w0352_0005_piece11)

private theorem w0352_0006_piece12 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 12=true := by decide +kernel
private theorem w0352_0006_piece13 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 13=true := by decide +kernel
private theorem w0352_0006 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 6=true :=
  (join_windows (step := 48) (j := 6) w0352_0006_piece12 w0352_0006_piece13)

private theorem w0352_0007_piece14 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 14=true := by decide +kernel
private theorem w0352_0007_piece15 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 15=true := by decide +kernel
private theorem w0352_0007 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 7=true :=
  (join_windows (step := 48) (j := 7) w0352_0007_piece14 w0352_0007_piece15)

private theorem w0352_0008_piece16 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 16=true := by decide +kernel
private theorem w0352_0008_piece17 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 17=true := by decide +kernel
private theorem w0352_0008 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 8=true :=
  (join_windows (step := 48) (j := 8) w0352_0008_piece16 w0352_0008_piece17)

private theorem w0352_0009_piece18 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 18=true := by decide +kernel
private theorem w0352_0009_piece19 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 48 19=true := by decide +kernel
private theorem w0352_0009 : Machine.window 10 0 Numbers.base0352 PriceData.ledger0352 96 9=true :=
  (join_windows (step := 48) (j := 9) w0352_0009_piece18 w0352_0009_piece19)

theorem batch0352_0000 : Machine.batch 10 0 Numbers.base0352 PriceData.ledger0352 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0352_0000) w0352_0001) w0352_0002) w0352_0003) w0352_0004) w0352_0005) w0352_0006) w0352_0007) w0352_0008) w0352_0009)

private theorem w0321_0000_piece0 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 0=true := by decide +kernel
private theorem w0321_0000_piece1 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 1=true := by decide +kernel
private theorem w0321_0000 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 0=true :=
  (join_windows (step := 48) (j := 0) w0321_0000_piece0 w0321_0000_piece1)

private theorem w0321_0001_piece2 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 2=true := by decide +kernel
private theorem w0321_0001_piece3 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 3=true := by decide +kernel
private theorem w0321_0001 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 1=true :=
  (join_windows (step := 48) (j := 1) w0321_0001_piece2 w0321_0001_piece3)

private theorem w0321_0002_piece4 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 4=true := by decide +kernel
private theorem w0321_0002_piece5 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 5=true := by decide +kernel
private theorem w0321_0002 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 2=true :=
  (join_windows (step := 48) (j := 2) w0321_0002_piece4 w0321_0002_piece5)

private theorem w0321_0003_piece6 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 6=true := by decide +kernel
private theorem w0321_0003_piece7 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 7=true := by decide +kernel
private theorem w0321_0003 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 3=true :=
  (join_windows (step := 48) (j := 3) w0321_0003_piece6 w0321_0003_piece7)

private theorem w0321_0004_piece8 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 8=true := by decide +kernel
private theorem w0321_0004_piece9 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 9=true := by decide +kernel
private theorem w0321_0004 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 4=true :=
  (join_windows (step := 48) (j := 4) w0321_0004_piece8 w0321_0004_piece9)

private theorem w0321_0005_piece10 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 10=true := by decide +kernel
private theorem w0321_0005_piece11 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 11=true := by decide +kernel
private theorem w0321_0005 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 5=true :=
  (join_windows (step := 48) (j := 5) w0321_0005_piece10 w0321_0005_piece11)

private theorem w0321_0006_piece12 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 12=true := by decide +kernel
private theorem w0321_0006_piece13 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 13=true := by decide +kernel
private theorem w0321_0006 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 6=true :=
  (join_windows (step := 48) (j := 6) w0321_0006_piece12 w0321_0006_piece13)

private theorem w0321_0007_piece14 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 14=true := by decide +kernel
private theorem w0321_0007_piece15 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 15=true := by decide +kernel
private theorem w0321_0007 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 7=true :=
  (join_windows (step := 48) (j := 7) w0321_0007_piece14 w0321_0007_piece15)

private theorem w0321_0008_piece16 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 16=true := by decide +kernel
private theorem w0321_0008_piece17 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 17=true := by decide +kernel
private theorem w0321_0008 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 8=true :=
  (join_windows (step := 48) (j := 8) w0321_0008_piece16 w0321_0008_piece17)

private theorem w0321_0009_piece18 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 18=true := by decide +kernel
private theorem w0321_0009_piece19 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 48 19=true := by decide +kernel
private theorem w0321_0009 : Machine.window 10 0 Numbers.base0321 PriceData.ledger0321 96 9=true :=
  (join_windows (step := 48) (j := 9) w0321_0009_piece18 w0321_0009_piece19)

theorem batch0321_0000 : Machine.batch 10 0 Numbers.base0321 PriceData.ledger0321 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0321_0000) w0321_0001) w0321_0002) w0321_0003) w0321_0004) w0321_0005) w0321_0006) w0321_0007) w0321_0008) w0321_0009)

private theorem w0323_0000_piece0 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 0=true := by decide +kernel
private theorem w0323_0000_piece1 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 1=true := by decide +kernel
private theorem w0323_0000 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 0=true :=
  (join_windows (step := 48) (j := 0) w0323_0000_piece0 w0323_0000_piece1)

private theorem w0323_0001_piece2 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 2=true := by decide +kernel
private theorem w0323_0001_piece3 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 3=true := by decide +kernel
private theorem w0323_0001 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 1=true :=
  (join_windows (step := 48) (j := 1) w0323_0001_piece2 w0323_0001_piece3)

private theorem w0323_0002_piece4 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 4=true := by decide +kernel
private theorem w0323_0002_piece5 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 5=true := by decide +kernel
private theorem w0323_0002 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 2=true :=
  (join_windows (step := 48) (j := 2) w0323_0002_piece4 w0323_0002_piece5)

private theorem w0323_0003_piece6 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 6=true := by decide +kernel
private theorem w0323_0003_piece7 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 7=true := by decide +kernel
private theorem w0323_0003 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 3=true :=
  (join_windows (step := 48) (j := 3) w0323_0003_piece6 w0323_0003_piece7)

private theorem w0323_0004_piece8 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 8=true := by decide +kernel
private theorem w0323_0004_piece9 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 9=true := by decide +kernel
private theorem w0323_0004 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 4=true :=
  (join_windows (step := 48) (j := 4) w0323_0004_piece8 w0323_0004_piece9)

private theorem w0323_0005_piece10 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 10=true := by decide +kernel
private theorem w0323_0005_piece11 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 11=true := by decide +kernel
private theorem w0323_0005 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 5=true :=
  (join_windows (step := 48) (j := 5) w0323_0005_piece10 w0323_0005_piece11)

private theorem w0323_0006_piece12 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 12=true := by decide +kernel
private theorem w0323_0006_piece13 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 13=true := by decide +kernel
private theorem w0323_0006 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 6=true :=
  (join_windows (step := 48) (j := 6) w0323_0006_piece12 w0323_0006_piece13)

private theorem w0323_0007_piece14 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 14=true := by decide +kernel
private theorem w0323_0007_piece15 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 15=true := by decide +kernel
private theorem w0323_0007 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 7=true :=
  (join_windows (step := 48) (j := 7) w0323_0007_piece14 w0323_0007_piece15)

private theorem w0323_0008_piece16 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 16=true := by decide +kernel
private theorem w0323_0008_piece17 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 17=true := by decide +kernel
private theorem w0323_0008 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 8=true :=
  (join_windows (step := 48) (j := 8) w0323_0008_piece16 w0323_0008_piece17)

private theorem w0323_0009_piece18 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 18=true := by decide +kernel
private theorem w0323_0009_piece19 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 48 19=true := by decide +kernel
private theorem w0323_0009 : Machine.window 10 0 Numbers.base0323 PriceData.ledger0323 96 9=true :=
  (join_windows (step := 48) (j := 9) w0323_0009_piece18 w0323_0009_piece19)

theorem batch0323_0000 : Machine.batch 10 0 Numbers.base0323 PriceData.ledger0323 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0323_0000) w0323_0001) w0323_0002) w0323_0003) w0323_0004) w0323_0005) w0323_0006) w0323_0007) w0323_0008) w0323_0009)

private theorem w0336_0000_piece0 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 0=true := by decide +kernel
private theorem w0336_0000_piece1 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 1=true := by decide +kernel
private theorem w0336_0000 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 0=true :=
  (join_windows (step := 48) (j := 0) w0336_0000_piece0 w0336_0000_piece1)

private theorem w0336_0001_piece2 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 2=true := by decide +kernel
private theorem w0336_0001_piece3 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 3=true := by decide +kernel
private theorem w0336_0001 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 1=true :=
  (join_windows (step := 48) (j := 1) w0336_0001_piece2 w0336_0001_piece3)

private theorem w0336_0002_piece4 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 4=true := by decide +kernel
private theorem w0336_0002_piece5 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 5=true := by decide +kernel
private theorem w0336_0002 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 2=true :=
  (join_windows (step := 48) (j := 2) w0336_0002_piece4 w0336_0002_piece5)

private theorem w0336_0003_piece6 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 6=true := by decide +kernel
private theorem w0336_0003_piece7 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 7=true := by decide +kernel
private theorem w0336_0003 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 3=true :=
  (join_windows (step := 48) (j := 3) w0336_0003_piece6 w0336_0003_piece7)

private theorem w0336_0004_piece8 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 8=true := by decide +kernel
private theorem w0336_0004_piece9 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 9=true := by decide +kernel
private theorem w0336_0004 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 4=true :=
  (join_windows (step := 48) (j := 4) w0336_0004_piece8 w0336_0004_piece9)

private theorem w0336_0005_piece10 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 10=true := by decide +kernel
private theorem w0336_0005_piece11 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 11=true := by decide +kernel
private theorem w0336_0005 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 5=true :=
  (join_windows (step := 48) (j := 5) w0336_0005_piece10 w0336_0005_piece11)

private theorem w0336_0006_piece12 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 12=true := by decide +kernel
private theorem w0336_0006_piece13 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 13=true := by decide +kernel
private theorem w0336_0006 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 6=true :=
  (join_windows (step := 48) (j := 6) w0336_0006_piece12 w0336_0006_piece13)

private theorem w0336_0007_piece14 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 14=true := by decide +kernel
private theorem w0336_0007_piece15 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 15=true := by decide +kernel
private theorem w0336_0007 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 7=true :=
  (join_windows (step := 48) (j := 7) w0336_0007_piece14 w0336_0007_piece15)

private theorem w0336_0008_piece16 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 16=true := by decide +kernel
private theorem w0336_0008_piece17 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 17=true := by decide +kernel
private theorem w0336_0008 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 8=true :=
  (join_windows (step := 48) (j := 8) w0336_0008_piece16 w0336_0008_piece17)

private theorem w0336_0009_piece18 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 18=true := by decide +kernel
private theorem w0336_0009_piece19 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 48 19=true := by decide +kernel
private theorem w0336_0009 : Machine.window 10 0 Numbers.base0336 PriceData.ledger0336 96 9=true :=
  (join_windows (step := 48) (j := 9) w0336_0009_piece18 w0336_0009_piece19)

theorem batch0336_0000 : Machine.batch 10 0 Numbers.base0336 PriceData.ledger0336 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0336_0000) w0336_0001) w0336_0002) w0336_0003) w0336_0004) w0336_0005) w0336_0006) w0336_0007) w0336_0008) w0336_0009)

private theorem w0343_0000_piece0 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 0=true := by decide +kernel
private theorem w0343_0000_piece1 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 1=true := by decide +kernel
private theorem w0343_0000 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 0=true :=
  (join_windows (step := 48) (j := 0) w0343_0000_piece0 w0343_0000_piece1)

private theorem w0343_0001_piece2 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 2=true := by decide +kernel
private theorem w0343_0001_piece3 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 3=true := by decide +kernel
private theorem w0343_0001 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 1=true :=
  (join_windows (step := 48) (j := 1) w0343_0001_piece2 w0343_0001_piece3)

private theorem w0343_0002_piece4 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 4=true := by decide +kernel
private theorem w0343_0002_piece5 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 5=true := by decide +kernel
private theorem w0343_0002 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 2=true :=
  (join_windows (step := 48) (j := 2) w0343_0002_piece4 w0343_0002_piece5)

private theorem w0343_0003_piece6 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 6=true := by decide +kernel
private theorem w0343_0003_piece7 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 7=true := by decide +kernel
private theorem w0343_0003 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 3=true :=
  (join_windows (step := 48) (j := 3) w0343_0003_piece6 w0343_0003_piece7)

private theorem w0343_0004_piece8 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 8=true := by decide +kernel
private theorem w0343_0004_piece9 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 9=true := by decide +kernel
private theorem w0343_0004 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 4=true :=
  (join_windows (step := 48) (j := 4) w0343_0004_piece8 w0343_0004_piece9)

private theorem w0343_0005_piece10 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 10=true := by decide +kernel
private theorem w0343_0005_piece11 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 11=true := by decide +kernel
private theorem w0343_0005 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 5=true :=
  (join_windows (step := 48) (j := 5) w0343_0005_piece10 w0343_0005_piece11)

private theorem w0343_0006_piece12 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 12=true := by decide +kernel
private theorem w0343_0006_piece13 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 13=true := by decide +kernel
private theorem w0343_0006 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 6=true :=
  (join_windows (step := 48) (j := 6) w0343_0006_piece12 w0343_0006_piece13)

private theorem w0343_0007_piece14 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 14=true := by decide +kernel
private theorem w0343_0007_piece15 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 15=true := by decide +kernel
private theorem w0343_0007 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 7=true :=
  (join_windows (step := 48) (j := 7) w0343_0007_piece14 w0343_0007_piece15)

private theorem w0343_0008_piece16 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 16=true := by decide +kernel
private theorem w0343_0008_piece17 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 17=true := by decide +kernel
private theorem w0343_0008 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 8=true :=
  (join_windows (step := 48) (j := 8) w0343_0008_piece16 w0343_0008_piece17)

private theorem w0343_0009_piece18 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 18=true := by decide +kernel
private theorem w0343_0009_piece19 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 48 19=true := by decide +kernel
private theorem w0343_0009 : Machine.window 10 0 Numbers.base0343 PriceData.ledger0343 96 9=true :=
  (join_windows (step := 48) (j := 9) w0343_0009_piece18 w0343_0009_piece19)

theorem batch0343_0000 : Machine.batch 10 0 Numbers.base0343 PriceData.ledger0343 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0343_0000) w0343_0001) w0343_0002) w0343_0003) w0343_0004) w0343_0005) w0343_0006) w0343_0007) w0343_0008) w0343_0009)

private theorem w0356_0000_piece0 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 0=true := by decide +kernel
private theorem w0356_0000_piece1 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 1=true := by decide +kernel
private theorem w0356_0000_piece2 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 2=true := by decide +kernel
private theorem w0356_0000_piece3 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 3=true := by decide +kernel
private theorem w0356_0000 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0356_0000_piece0 w0356_0000_piece1) (join_windows (step := 24) (j := 1) w0356_0000_piece2 w0356_0000_piece3))

private theorem w0356_0001_piece4 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 4=true := by decide +kernel
private theorem w0356_0001_piece5 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 5=true := by decide +kernel
private theorem w0356_0001_piece6 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 6=true := by decide +kernel
private theorem w0356_0001_piece7 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 7=true := by decide +kernel
private theorem w0356_0001 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0356_0001_piece4 w0356_0001_piece5) (join_windows (step := 24) (j := 3) w0356_0001_piece6 w0356_0001_piece7))

private theorem w0356_0002_piece8 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 8=true := by decide +kernel
private theorem w0356_0002_piece9 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 9=true := by decide +kernel
private theorem w0356_0002_piece10 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 10=true := by decide +kernel
private theorem w0356_0002_piece11 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 11=true := by decide +kernel
private theorem w0356_0002 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0356_0002_piece8 w0356_0002_piece9) (join_windows (step := 24) (j := 5) w0356_0002_piece10 w0356_0002_piece11))

private theorem w0356_0003_piece12 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 12=true := by decide +kernel
private theorem w0356_0003_piece13 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 13=true := by decide +kernel
private theorem w0356_0003_piece14 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 14=true := by decide +kernel
private theorem w0356_0003_piece15 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 15=true := by decide +kernel
private theorem w0356_0003 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0356_0003_piece12 w0356_0003_piece13) (join_windows (step := 24) (j := 7) w0356_0003_piece14 w0356_0003_piece15))

private theorem w0356_0004_piece16 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 16=true := by decide +kernel
private theorem w0356_0004_piece17 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 17=true := by decide +kernel
private theorem w0356_0004_piece18 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 18=true := by decide +kernel
private theorem w0356_0004_piece19 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 19=true := by decide +kernel
private theorem w0356_0004 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0356_0004_piece16 w0356_0004_piece17) (join_windows (step := 24) (j := 9) w0356_0004_piece18 w0356_0004_piece19))

private theorem w0356_0005_piece20 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 20=true := by decide +kernel
private theorem w0356_0005_piece21 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 21=true := by decide +kernel
private theorem w0356_0005_piece22 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 22=true := by decide +kernel
private theorem w0356_0005_piece23 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 23=true := by decide +kernel
private theorem w0356_0005 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0356_0005_piece20 w0356_0005_piece21) (join_windows (step := 24) (j := 11) w0356_0005_piece22 w0356_0005_piece23))

private theorem w0356_0006_piece24 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 24=true := by decide +kernel
private theorem w0356_0006_piece25 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 25=true := by decide +kernel
private theorem w0356_0006_piece26 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 26=true := by decide +kernel
private theorem w0356_0006_piece27 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 27=true := by decide +kernel
private theorem w0356_0006 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0356_0006_piece24 w0356_0006_piece25) (join_windows (step := 24) (j := 13) w0356_0006_piece26 w0356_0006_piece27))

private theorem w0356_0007_piece28 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 28=true := by decide +kernel
private theorem w0356_0007_piece29 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 29=true := by decide +kernel
private theorem w0356_0007_piece30 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 30=true := by decide +kernel
private theorem w0356_0007_piece31 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 31=true := by decide +kernel
private theorem w0356_0007 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0356_0007_piece28 w0356_0007_piece29) (join_windows (step := 24) (j := 15) w0356_0007_piece30 w0356_0007_piece31))

private theorem w0356_0008_piece32 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 32=true := by decide +kernel
private theorem w0356_0008_piece33 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 33=true := by decide +kernel
private theorem w0356_0008_piece34 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 34=true := by decide +kernel
private theorem w0356_0008_piece35 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 35=true := by decide +kernel
private theorem w0356_0008 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0356_0008_piece32 w0356_0008_piece33) (join_windows (step := 24) (j := 17) w0356_0008_piece34 w0356_0008_piece35))

private theorem w0356_0009_piece36 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 36=true := by decide +kernel
private theorem w0356_0009_piece37 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 37=true := by decide +kernel
private theorem w0356_0009_piece38 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 38=true := by decide +kernel
private theorem w0356_0009_piece39 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 39=true := by decide +kernel
private theorem w0356_0009 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0356_0009_piece36 w0356_0009_piece37) (join_windows (step := 24) (j := 19) w0356_0009_piece38 w0356_0009_piece39))

private theorem w0356_0010_piece40 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 40=true := by decide +kernel
private theorem w0356_0010_piece41 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 41=true := by decide +kernel
private theorem w0356_0010_piece42 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 42=true := by decide +kernel
private theorem w0356_0010_piece43 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 43=true := by decide +kernel
private theorem w0356_0010 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0356_0010_piece40 w0356_0010_piece41) (join_windows (step := 24) (j := 21) w0356_0010_piece42 w0356_0010_piece43))

private theorem w0356_0011_piece44 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 44=true := by decide +kernel
private theorem w0356_0011_piece45 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 45=true := by decide +kernel
private theorem w0356_0011_piece46 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 46=true := by decide +kernel
private theorem w0356_0011_piece47 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 24 47=true := by decide +kernel
private theorem w0356_0011 : Machine.window 11 0 Numbers.base0356 PriceData.ledger0356 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0356_0011_piece44 w0356_0011_piece45) (join_windows (step := 24) (j := 23) w0356_0011_piece46 w0356_0011_piece47))

theorem batch0356_0000 : Machine.batch 11 0 Numbers.base0356 PriceData.ledger0356 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0356_0000) w0356_0001) w0356_0002) w0356_0003) w0356_0004) w0356_0005) w0356_0006) w0356_0007) w0356_0008) w0356_0009) w0356_0010) w0356_0011)

private theorem w0355_0000_piece0 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 0=true := by decide +kernel
private theorem w0355_0000_piece1 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 1=true := by decide +kernel
private theorem w0355_0000_piece2 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 2=true := by decide +kernel
private theorem w0355_0000_piece3 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 3=true := by decide +kernel
private theorem w0355_0000 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0355_0000_piece0 w0355_0000_piece1) (join_windows (step := 24) (j := 1) w0355_0000_piece2 w0355_0000_piece3))

private theorem w0355_0001_piece4 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 4=true := by decide +kernel
private theorem w0355_0001_piece5 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 5=true := by decide +kernel
private theorem w0355_0001_piece6 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 6=true := by decide +kernel
private theorem w0355_0001_piece7 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 7=true := by decide +kernel
private theorem w0355_0001 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0355_0001_piece4 w0355_0001_piece5) (join_windows (step := 24) (j := 3) w0355_0001_piece6 w0355_0001_piece7))

private theorem w0355_0002_piece8 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 8=true := by decide +kernel
private theorem w0355_0002_piece9 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 9=true := by decide +kernel
private theorem w0355_0002_piece10 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 10=true := by decide +kernel
private theorem w0355_0002_piece11 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 11=true := by decide +kernel
private theorem w0355_0002 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0355_0002_piece8 w0355_0002_piece9) (join_windows (step := 24) (j := 5) w0355_0002_piece10 w0355_0002_piece11))

private theorem w0355_0003_piece12 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 12=true := by decide +kernel
private theorem w0355_0003_piece13 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 13=true := by decide +kernel
private theorem w0355_0003_piece14 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 14=true := by decide +kernel
private theorem w0355_0003_piece15 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 15=true := by decide +kernel
private theorem w0355_0003 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0355_0003_piece12 w0355_0003_piece13) (join_windows (step := 24) (j := 7) w0355_0003_piece14 w0355_0003_piece15))

private theorem w0355_0004_piece16 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 16=true := by decide +kernel
private theorem w0355_0004_piece17 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 17=true := by decide +kernel
private theorem w0355_0004_piece18 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 18=true := by decide +kernel
private theorem w0355_0004_piece19 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 19=true := by decide +kernel
private theorem w0355_0004 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0355_0004_piece16 w0355_0004_piece17) (join_windows (step := 24) (j := 9) w0355_0004_piece18 w0355_0004_piece19))

private theorem w0355_0005_piece20 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 20=true := by decide +kernel
private theorem w0355_0005_piece21 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 21=true := by decide +kernel
private theorem w0355_0005_piece22 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 22=true := by decide +kernel
private theorem w0355_0005_piece23 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 23=true := by decide +kernel
private theorem w0355_0005 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0355_0005_piece20 w0355_0005_piece21) (join_windows (step := 24) (j := 11) w0355_0005_piece22 w0355_0005_piece23))

private theorem w0355_0006_piece24 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 24=true := by decide +kernel
private theorem w0355_0006_piece25 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 25=true := by decide +kernel
private theorem w0355_0006_piece26 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 26=true := by decide +kernel
private theorem w0355_0006_piece27 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 27=true := by decide +kernel
private theorem w0355_0006 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0355_0006_piece24 w0355_0006_piece25) (join_windows (step := 24) (j := 13) w0355_0006_piece26 w0355_0006_piece27))

private theorem w0355_0007_piece28 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 28=true := by decide +kernel
private theorem w0355_0007_piece29 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 29=true := by decide +kernel
private theorem w0355_0007_piece30 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 30=true := by decide +kernel
private theorem w0355_0007_piece31 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 31=true := by decide +kernel
private theorem w0355_0007 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0355_0007_piece28 w0355_0007_piece29) (join_windows (step := 24) (j := 15) w0355_0007_piece30 w0355_0007_piece31))

private theorem w0355_0008_piece32 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 32=true := by decide +kernel
private theorem w0355_0008_piece33 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 33=true := by decide +kernel
private theorem w0355_0008_piece34 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 34=true := by decide +kernel
private theorem w0355_0008_piece35 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 35=true := by decide +kernel
private theorem w0355_0008 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0355_0008_piece32 w0355_0008_piece33) (join_windows (step := 24) (j := 17) w0355_0008_piece34 w0355_0008_piece35))

private theorem w0355_0009_piece36 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 36=true := by decide +kernel
private theorem w0355_0009_piece37 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 37=true := by decide +kernel
private theorem w0355_0009_piece38 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 38=true := by decide +kernel
private theorem w0355_0009_piece39 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 39=true := by decide +kernel
private theorem w0355_0009 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0355_0009_piece36 w0355_0009_piece37) (join_windows (step := 24) (j := 19) w0355_0009_piece38 w0355_0009_piece39))

private theorem w0355_0010_piece40 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 40=true := by decide +kernel
private theorem w0355_0010_piece41 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 41=true := by decide +kernel
private theorem w0355_0010_piece42 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 42=true := by decide +kernel
private theorem w0355_0010_piece43 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 43=true := by decide +kernel
private theorem w0355_0010 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0355_0010_piece40 w0355_0010_piece41) (join_windows (step := 24) (j := 21) w0355_0010_piece42 w0355_0010_piece43))

private theorem w0355_0011_piece44 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 44=true := by decide +kernel
private theorem w0355_0011_piece45 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 45=true := by decide +kernel
private theorem w0355_0011_piece46 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 46=true := by decide +kernel
private theorem w0355_0011_piece47 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 24 47=true := by decide +kernel
private theorem w0355_0011 : Machine.window 11 0 Numbers.base0355 PriceData.ledger0355 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0355_0011_piece44 w0355_0011_piece45) (join_windows (step := 24) (j := 23) w0355_0011_piece46 w0355_0011_piece47))

theorem batch0355_0000 : Machine.batch 11 0 Numbers.base0355 PriceData.ledger0355 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0355_0000) w0355_0001) w0355_0002) w0355_0003) w0355_0004) w0355_0005) w0355_0006) w0355_0007) w0355_0008) w0355_0009) w0355_0010) w0355_0011)

end Levine.BookPair.IntegerChecks
