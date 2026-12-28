import Levine.BookPairNumbers.Part058
import Levine.BookPairPriceData.Part058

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

private theorem w3720_0000_piece0 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 0=true := by decide +kernel
private theorem w3720_0000_piece1 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 1=true := by decide +kernel
private theorem w3720_0000 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 0=true :=
  (join_windows (step := 48) (j := 0) w3720_0000_piece0 w3720_0000_piece1)

private theorem w3720_0001_piece2 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 2=true := by decide +kernel
private theorem w3720_0001_piece3 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 3=true := by decide +kernel
private theorem w3720_0001 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 1=true :=
  (join_windows (step := 48) (j := 1) w3720_0001_piece2 w3720_0001_piece3)

private theorem w3720_0002_piece4 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 4=true := by decide +kernel
private theorem w3720_0002_piece5 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 5=true := by decide +kernel
private theorem w3720_0002 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 2=true :=
  (join_windows (step := 48) (j := 2) w3720_0002_piece4 w3720_0002_piece5)

private theorem w3720_0003_piece6 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 6=true := by decide +kernel
private theorem w3720_0003_piece7 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 7=true := by decide +kernel
private theorem w3720_0003 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 3=true :=
  (join_windows (step := 48) (j := 3) w3720_0003_piece6 w3720_0003_piece7)

private theorem w3720_0004_piece8 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 8=true := by decide +kernel
private theorem w3720_0004_piece9 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 9=true := by decide +kernel
private theorem w3720_0004 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 4=true :=
  (join_windows (step := 48) (j := 4) w3720_0004_piece8 w3720_0004_piece9)

private theorem w3720_0005_piece10 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 10=true := by decide +kernel
private theorem w3720_0005_piece11 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 11=true := by decide +kernel
private theorem w3720_0005 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 5=true :=
  (join_windows (step := 48) (j := 5) w3720_0005_piece10 w3720_0005_piece11)

private theorem w3720_0006_piece12 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 12=true := by decide +kernel
private theorem w3720_0006_piece13 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 13=true := by decide +kernel
private theorem w3720_0006 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 6=true :=
  (join_windows (step := 48) (j := 6) w3720_0006_piece12 w3720_0006_piece13)

private theorem w3720_0007_piece14 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 14=true := by decide +kernel
private theorem w3720_0007_piece15 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 48 15=true := by decide +kernel
private theorem w3720_0007 : Machine.window 9 0 Numbers.base3720 PriceData.ledger3720 96 7=true :=
  (join_windows (step := 48) (j := 7) w3720_0007_piece14 w3720_0007_piece15)

theorem batch3720_0000 : Machine.batch 9 0 Numbers.base3720 PriceData.ledger3720 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3720_0000) w3720_0001) w3720_0002) w3720_0003) w3720_0004) w3720_0005) w3720_0006) w3720_0007)

private theorem w3337_0000_piece0 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 0=true := by decide +kernel
private theorem w3337_0000_piece1 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 1=true := by decide +kernel
private theorem w3337_0000 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 0=true :=
  (join_windows (step := 48) (j := 0) w3337_0000_piece0 w3337_0000_piece1)

private theorem w3337_0001_piece2 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 2=true := by decide +kernel
private theorem w3337_0001_piece3 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 3=true := by decide +kernel
private theorem w3337_0001 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 1=true :=
  (join_windows (step := 48) (j := 1) w3337_0001_piece2 w3337_0001_piece3)

private theorem w3337_0002_piece4 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 4=true := by decide +kernel
private theorem w3337_0002_piece5 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 5=true := by decide +kernel
private theorem w3337_0002 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 2=true :=
  (join_windows (step := 48) (j := 2) w3337_0002_piece4 w3337_0002_piece5)

private theorem w3337_0003_piece6 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 6=true := by decide +kernel
private theorem w3337_0003_piece7 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 7=true := by decide +kernel
private theorem w3337_0003 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 3=true :=
  (join_windows (step := 48) (j := 3) w3337_0003_piece6 w3337_0003_piece7)

private theorem w3337_0004_piece8 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 8=true := by decide +kernel
private theorem w3337_0004_piece9 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 9=true := by decide +kernel
private theorem w3337_0004 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 4=true :=
  (join_windows (step := 48) (j := 4) w3337_0004_piece8 w3337_0004_piece9)

private theorem w3337_0005_piece10 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 10=true := by decide +kernel
private theorem w3337_0005_piece11 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 11=true := by decide +kernel
private theorem w3337_0005 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 5=true :=
  (join_windows (step := 48) (j := 5) w3337_0005_piece10 w3337_0005_piece11)

private theorem w3337_0006_piece12 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 12=true := by decide +kernel
private theorem w3337_0006_piece13 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 13=true := by decide +kernel
private theorem w3337_0006 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 6=true :=
  (join_windows (step := 48) (j := 6) w3337_0006_piece12 w3337_0006_piece13)

private theorem w3337_0007_piece14 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 14=true := by decide +kernel
private theorem w3337_0007_piece15 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 48 15=true := by decide +kernel
private theorem w3337_0007 : Machine.window 9 0 Numbers.base3337 PriceData.ledger3337 96 7=true :=
  (join_windows (step := 48) (j := 7) w3337_0007_piece14 w3337_0007_piece15)

theorem batch3337_0000 : Machine.batch 9 0 Numbers.base3337 PriceData.ledger3337 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3337_0000) w3337_0001) w3337_0002) w3337_0003) w3337_0004) w3337_0005) w3337_0006) w3337_0007)

private theorem w3164_0000_piece0 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 0=true := by decide +kernel
private theorem w3164_0000_piece1 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 1=true := by decide +kernel
private theorem w3164_0000 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 0=true :=
  (join_windows (step := 48) (j := 0) w3164_0000_piece0 w3164_0000_piece1)

private theorem w3164_0001_piece2 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 2=true := by decide +kernel
private theorem w3164_0001_piece3 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 3=true := by decide +kernel
private theorem w3164_0001 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 1=true :=
  (join_windows (step := 48) (j := 1) w3164_0001_piece2 w3164_0001_piece3)

private theorem w3164_0002_piece4 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 4=true := by decide +kernel
private theorem w3164_0002_piece5 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 5=true := by decide +kernel
private theorem w3164_0002 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 2=true :=
  (join_windows (step := 48) (j := 2) w3164_0002_piece4 w3164_0002_piece5)

private theorem w3164_0003_piece6 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 6=true := by decide +kernel
private theorem w3164_0003_piece7 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 7=true := by decide +kernel
private theorem w3164_0003 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 3=true :=
  (join_windows (step := 48) (j := 3) w3164_0003_piece6 w3164_0003_piece7)

private theorem w3164_0004_piece8 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 8=true := by decide +kernel
private theorem w3164_0004_piece9 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 9=true := by decide +kernel
private theorem w3164_0004 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 4=true :=
  (join_windows (step := 48) (j := 4) w3164_0004_piece8 w3164_0004_piece9)

private theorem w3164_0005_piece10 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 10=true := by decide +kernel
private theorem w3164_0005_piece11 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 11=true := by decide +kernel
private theorem w3164_0005 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 5=true :=
  (join_windows (step := 48) (j := 5) w3164_0005_piece10 w3164_0005_piece11)

private theorem w3164_0006_piece12 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 12=true := by decide +kernel
private theorem w3164_0006_piece13 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 13=true := by decide +kernel
private theorem w3164_0006 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 6=true :=
  (join_windows (step := 48) (j := 6) w3164_0006_piece12 w3164_0006_piece13)

private theorem w3164_0007_piece14 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 14=true := by decide +kernel
private theorem w3164_0007_piece15 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 48 15=true := by decide +kernel
private theorem w3164_0007 : Machine.window 9 0 Numbers.base3164 PriceData.ledger3164 96 7=true :=
  (join_windows (step := 48) (j := 7) w3164_0007_piece14 w3164_0007_piece15)

theorem batch3164_0000 : Machine.batch 9 0 Numbers.base3164 PriceData.ledger3164 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3164_0000) w3164_0001) w3164_0002) w3164_0003) w3164_0004) w3164_0005) w3164_0006) w3164_0007)

private theorem w3210_0000_piece0 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 0=true := by decide +kernel
private theorem w3210_0000_piece1 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 1=true := by decide +kernel
private theorem w3210_0000 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 0=true :=
  (join_windows (step := 48) (j := 0) w3210_0000_piece0 w3210_0000_piece1)

private theorem w3210_0001_piece2 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 2=true := by decide +kernel
private theorem w3210_0001_piece3 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 3=true := by decide +kernel
private theorem w3210_0001 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 1=true :=
  (join_windows (step := 48) (j := 1) w3210_0001_piece2 w3210_0001_piece3)

private theorem w3210_0002_piece4 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 4=true := by decide +kernel
private theorem w3210_0002_piece5 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 5=true := by decide +kernel
private theorem w3210_0002 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 2=true :=
  (join_windows (step := 48) (j := 2) w3210_0002_piece4 w3210_0002_piece5)

private theorem w3210_0003_piece6 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 6=true := by decide +kernel
private theorem w3210_0003_piece7 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 7=true := by decide +kernel
private theorem w3210_0003 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 3=true :=
  (join_windows (step := 48) (j := 3) w3210_0003_piece6 w3210_0003_piece7)

private theorem w3210_0004_piece8 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 8=true := by decide +kernel
private theorem w3210_0004_piece9 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 9=true := by decide +kernel
private theorem w3210_0004 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 4=true :=
  (join_windows (step := 48) (j := 4) w3210_0004_piece8 w3210_0004_piece9)

private theorem w3210_0005_piece10 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 10=true := by decide +kernel
private theorem w3210_0005_piece11 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 11=true := by decide +kernel
private theorem w3210_0005 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 5=true :=
  (join_windows (step := 48) (j := 5) w3210_0005_piece10 w3210_0005_piece11)

private theorem w3210_0006_piece12 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 12=true := by decide +kernel
private theorem w3210_0006_piece13 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 13=true := by decide +kernel
private theorem w3210_0006 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 6=true :=
  (join_windows (step := 48) (j := 6) w3210_0006_piece12 w3210_0006_piece13)

private theorem w3210_0007_piece14 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 14=true := by decide +kernel
private theorem w3210_0007_piece15 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 48 15=true := by decide +kernel
private theorem w3210_0007 : Machine.window 9 0 Numbers.base3210 PriceData.ledger3210 96 7=true :=
  (join_windows (step := 48) (j := 7) w3210_0007_piece14 w3210_0007_piece15)

theorem batch3210_0000 : Machine.batch 9 0 Numbers.base3210 PriceData.ledger3210 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3210_0000) w3210_0001) w3210_0002) w3210_0003) w3210_0004) w3210_0005) w3210_0006) w3210_0007)

private theorem w3357_0000_piece0 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 0=true := by decide +kernel
private theorem w3357_0000_piece1 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 1=true := by decide +kernel
private theorem w3357_0000 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 0=true :=
  (join_windows (step := 48) (j := 0) w3357_0000_piece0 w3357_0000_piece1)

private theorem w3357_0001_piece2 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 2=true := by decide +kernel
private theorem w3357_0001_piece3 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 3=true := by decide +kernel
private theorem w3357_0001 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 1=true :=
  (join_windows (step := 48) (j := 1) w3357_0001_piece2 w3357_0001_piece3)

private theorem w3357_0002_piece4 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 4=true := by decide +kernel
private theorem w3357_0002_piece5 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 5=true := by decide +kernel
private theorem w3357_0002 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 2=true :=
  (join_windows (step := 48) (j := 2) w3357_0002_piece4 w3357_0002_piece5)

private theorem w3357_0003_piece6 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 6=true := by decide +kernel
private theorem w3357_0003_piece7 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 7=true := by decide +kernel
private theorem w3357_0003 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 3=true :=
  (join_windows (step := 48) (j := 3) w3357_0003_piece6 w3357_0003_piece7)

private theorem w3357_0004_piece8 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 8=true := by decide +kernel
private theorem w3357_0004_piece9 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 9=true := by decide +kernel
private theorem w3357_0004 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 4=true :=
  (join_windows (step := 48) (j := 4) w3357_0004_piece8 w3357_0004_piece9)

private theorem w3357_0005_piece10 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 10=true := by decide +kernel
private theorem w3357_0005_piece11 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 11=true := by decide +kernel
private theorem w3357_0005 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 5=true :=
  (join_windows (step := 48) (j := 5) w3357_0005_piece10 w3357_0005_piece11)

private theorem w3357_0006_piece12 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 12=true := by decide +kernel
private theorem w3357_0006_piece13 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 13=true := by decide +kernel
private theorem w3357_0006 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 6=true :=
  (join_windows (step := 48) (j := 6) w3357_0006_piece12 w3357_0006_piece13)

private theorem w3357_0007_piece14 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 14=true := by decide +kernel
private theorem w3357_0007_piece15 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 48 15=true := by decide +kernel
private theorem w3357_0007 : Machine.window 9 0 Numbers.base3357 PriceData.ledger3357 96 7=true :=
  (join_windows (step := 48) (j := 7) w3357_0007_piece14 w3357_0007_piece15)

theorem batch3357_0000 : Machine.batch 9 0 Numbers.base3357 PriceData.ledger3357 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3357_0000) w3357_0001) w3357_0002) w3357_0003) w3357_0004) w3357_0005) w3357_0006) w3357_0007)

private theorem w3067_0000_piece0 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 0=true := by decide +kernel
private theorem w3067_0000_piece1 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 1=true := by decide +kernel
private theorem w3067_0000 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 0=true :=
  (join_windows (step := 48) (j := 0) w3067_0000_piece0 w3067_0000_piece1)

private theorem w3067_0001_piece2 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 2=true := by decide +kernel
private theorem w3067_0001_piece3 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 3=true := by decide +kernel
private theorem w3067_0001 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 1=true :=
  (join_windows (step := 48) (j := 1) w3067_0001_piece2 w3067_0001_piece3)

private theorem w3067_0002_piece4 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 4=true := by decide +kernel
private theorem w3067_0002_piece5 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 5=true := by decide +kernel
private theorem w3067_0002 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 2=true :=
  (join_windows (step := 48) (j := 2) w3067_0002_piece4 w3067_0002_piece5)

private theorem w3067_0003_piece6 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 6=true := by decide +kernel
private theorem w3067_0003_piece7 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 7=true := by decide +kernel
private theorem w3067_0003 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 3=true :=
  (join_windows (step := 48) (j := 3) w3067_0003_piece6 w3067_0003_piece7)

private theorem w3067_0004_piece8 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 8=true := by decide +kernel
private theorem w3067_0004_piece9 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 9=true := by decide +kernel
private theorem w3067_0004 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 4=true :=
  (join_windows (step := 48) (j := 4) w3067_0004_piece8 w3067_0004_piece9)

private theorem w3067_0005_piece10 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 10=true := by decide +kernel
private theorem w3067_0005_piece11 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 11=true := by decide +kernel
private theorem w3067_0005 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 5=true :=
  (join_windows (step := 48) (j := 5) w3067_0005_piece10 w3067_0005_piece11)

private theorem w3067_0006_piece12 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 12=true := by decide +kernel
private theorem w3067_0006_piece13 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 13=true := by decide +kernel
private theorem w3067_0006 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 6=true :=
  (join_windows (step := 48) (j := 6) w3067_0006_piece12 w3067_0006_piece13)

private theorem w3067_0007_piece14 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 14=true := by decide +kernel
private theorem w3067_0007_piece15 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 48 15=true := by decide +kernel
private theorem w3067_0007 : Machine.window 9 0 Numbers.base3067 PriceData.ledger3067 96 7=true :=
  (join_windows (step := 48) (j := 7) w3067_0007_piece14 w3067_0007_piece15)

theorem batch3067_0000 : Machine.batch 9 0 Numbers.base3067 PriceData.ledger3067 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3067_0000) w3067_0001) w3067_0002) w3067_0003) w3067_0004) w3067_0005) w3067_0006) w3067_0007)

private theorem w3364_0000_piece0 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 0=true := by decide +kernel
private theorem w3364_0000_piece1 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 1=true := by decide +kernel
private theorem w3364_0000 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 0=true :=
  (join_windows (step := 48) (j := 0) w3364_0000_piece0 w3364_0000_piece1)

private theorem w3364_0001_piece2 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 2=true := by decide +kernel
private theorem w3364_0001_piece3 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 3=true := by decide +kernel
private theorem w3364_0001 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 1=true :=
  (join_windows (step := 48) (j := 1) w3364_0001_piece2 w3364_0001_piece3)

private theorem w3364_0002_piece4 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 4=true := by decide +kernel
private theorem w3364_0002_piece5 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 5=true := by decide +kernel
private theorem w3364_0002 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 2=true :=
  (join_windows (step := 48) (j := 2) w3364_0002_piece4 w3364_0002_piece5)

private theorem w3364_0003_piece6 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 6=true := by decide +kernel
private theorem w3364_0003_piece7 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 7=true := by decide +kernel
private theorem w3364_0003 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 3=true :=
  (join_windows (step := 48) (j := 3) w3364_0003_piece6 w3364_0003_piece7)

private theorem w3364_0004_piece8 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 8=true := by decide +kernel
private theorem w3364_0004_piece9 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 9=true := by decide +kernel
private theorem w3364_0004 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 4=true :=
  (join_windows (step := 48) (j := 4) w3364_0004_piece8 w3364_0004_piece9)

private theorem w3364_0005_piece10 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 10=true := by decide +kernel
private theorem w3364_0005_piece11 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 11=true := by decide +kernel
private theorem w3364_0005 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 5=true :=
  (join_windows (step := 48) (j := 5) w3364_0005_piece10 w3364_0005_piece11)

private theorem w3364_0006_piece12 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 12=true := by decide +kernel
private theorem w3364_0006_piece13 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 13=true := by decide +kernel
private theorem w3364_0006 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 6=true :=
  (join_windows (step := 48) (j := 6) w3364_0006_piece12 w3364_0006_piece13)

private theorem w3364_0007_piece14 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 14=true := by decide +kernel
private theorem w3364_0007_piece15 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 48 15=true := by decide +kernel
private theorem w3364_0007 : Machine.window 9 0 Numbers.base3364 PriceData.ledger3364 96 7=true :=
  (join_windows (step := 48) (j := 7) w3364_0007_piece14 w3364_0007_piece15)

theorem batch3364_0000 : Machine.batch 9 0 Numbers.base3364 PriceData.ledger3364 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3364_0000) w3364_0001) w3364_0002) w3364_0003) w3364_0004) w3364_0005) w3364_0006) w3364_0007)

private theorem w3371_0000_piece0 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 0=true := by decide +kernel
private theorem w3371_0000_piece1 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 1=true := by decide +kernel
private theorem w3371_0000 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 0=true :=
  (join_windows (step := 48) (j := 0) w3371_0000_piece0 w3371_0000_piece1)

private theorem w3371_0001_piece2 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 2=true := by decide +kernel
private theorem w3371_0001_piece3 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 3=true := by decide +kernel
private theorem w3371_0001 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 1=true :=
  (join_windows (step := 48) (j := 1) w3371_0001_piece2 w3371_0001_piece3)

private theorem w3371_0002_piece4 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 4=true := by decide +kernel
private theorem w3371_0002_piece5 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 5=true := by decide +kernel
private theorem w3371_0002 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 2=true :=
  (join_windows (step := 48) (j := 2) w3371_0002_piece4 w3371_0002_piece5)

private theorem w3371_0003_piece6 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 6=true := by decide +kernel
private theorem w3371_0003_piece7 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 7=true := by decide +kernel
private theorem w3371_0003 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 3=true :=
  (join_windows (step := 48) (j := 3) w3371_0003_piece6 w3371_0003_piece7)

private theorem w3371_0004_piece8 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 8=true := by decide +kernel
private theorem w3371_0004_piece9 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 9=true := by decide +kernel
private theorem w3371_0004 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 4=true :=
  (join_windows (step := 48) (j := 4) w3371_0004_piece8 w3371_0004_piece9)

private theorem w3371_0005_piece10 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 10=true := by decide +kernel
private theorem w3371_0005_piece11 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 11=true := by decide +kernel
private theorem w3371_0005 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 5=true :=
  (join_windows (step := 48) (j := 5) w3371_0005_piece10 w3371_0005_piece11)

private theorem w3371_0006_piece12 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 12=true := by decide +kernel
private theorem w3371_0006_piece13 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 13=true := by decide +kernel
private theorem w3371_0006 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 6=true :=
  (join_windows (step := 48) (j := 6) w3371_0006_piece12 w3371_0006_piece13)

private theorem w3371_0007_piece14 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 14=true := by decide +kernel
private theorem w3371_0007_piece15 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 15=true := by decide +kernel
private theorem w3371_0007 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 7=true :=
  (join_windows (step := 48) (j := 7) w3371_0007_piece14 w3371_0007_piece15)

private theorem w3371_0008_piece16 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 16=true := by decide +kernel
private theorem w3371_0008_piece17 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 48 17=true := by decide +kernel
private theorem w3371_0008 : Machine.window 9 0 Numbers.base3371 PriceData.ledger3371 96 8=true :=
  (join_windows (step := 48) (j := 8) w3371_0008_piece16 w3371_0008_piece17)

theorem batch3371_0000 : Machine.batch 9 0 Numbers.base3371 PriceData.ledger3371 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w3371_0000) w3371_0001) w3371_0002) w3371_0003) w3371_0004) w3371_0005) w3371_0006) w3371_0007) w3371_0008)

end Levine.BookPair.IntegerChecks
