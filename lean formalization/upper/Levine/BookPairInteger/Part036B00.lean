import Levine.BookPairNumbers.Part036
import Levine.BookPairPriceData.Part036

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

private theorem w0382_0000_piece0 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 0=true := by decide +kernel
private theorem w0382_0000_piece1 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 1=true := by decide +kernel
private theorem w0382_0000 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 0=true :=
  (join_windows (step := 48) (j := 0) w0382_0000_piece0 w0382_0000_piece1)

private theorem w0382_0001_piece2 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 2=true := by decide +kernel
private theorem w0382_0001_piece3 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 3=true := by decide +kernel
private theorem w0382_0001 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 1=true :=
  (join_windows (step := 48) (j := 1) w0382_0001_piece2 w0382_0001_piece3)

private theorem w0382_0002_piece4 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 4=true := by decide +kernel
private theorem w0382_0002_piece5 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 5=true := by decide +kernel
private theorem w0382_0002 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 2=true :=
  (join_windows (step := 48) (j := 2) w0382_0002_piece4 w0382_0002_piece5)

private theorem w0382_0003_piece6 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 6=true := by decide +kernel
private theorem w0382_0003_piece7 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 7=true := by decide +kernel
private theorem w0382_0003 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 3=true :=
  (join_windows (step := 48) (j := 3) w0382_0003_piece6 w0382_0003_piece7)

private theorem w0382_0004_piece8 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 8=true := by decide +kernel
private theorem w0382_0004_piece9 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 9=true := by decide +kernel
private theorem w0382_0004 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 4=true :=
  (join_windows (step := 48) (j := 4) w0382_0004_piece8 w0382_0004_piece9)

private theorem w0382_0005_piece10 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 10=true := by decide +kernel
private theorem w0382_0005_piece11 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 11=true := by decide +kernel
private theorem w0382_0005 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 5=true :=
  (join_windows (step := 48) (j := 5) w0382_0005_piece10 w0382_0005_piece11)

private theorem w0382_0006_piece12 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 12=true := by decide +kernel
private theorem w0382_0006_piece13 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 13=true := by decide +kernel
private theorem w0382_0006 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 6=true :=
  (join_windows (step := 48) (j := 6) w0382_0006_piece12 w0382_0006_piece13)

private theorem w0382_0007_piece14 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 14=true := by decide +kernel
private theorem w0382_0007_piece15 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 15=true := by decide +kernel
private theorem w0382_0007 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 7=true :=
  (join_windows (step := 48) (j := 7) w0382_0007_piece14 w0382_0007_piece15)

private theorem w0382_0008_piece16 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 16=true := by decide +kernel
private theorem w0382_0008_piece17 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 48 17=true := by decide +kernel
private theorem w0382_0008 : Machine.window 9 0 Numbers.base0382 PriceData.ledger0382 96 8=true :=
  (join_windows (step := 48) (j := 8) w0382_0008_piece16 w0382_0008_piece17)

theorem batch0382_0000 : Machine.batch 9 0 Numbers.base0382 PriceData.ledger0382 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0382_0000) w0382_0001) w0382_0002) w0382_0003) w0382_0004) w0382_0005) w0382_0006) w0382_0007) w0382_0008)

private theorem w0494_0000_piece0 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 0=true := by decide +kernel
private theorem w0494_0000_piece1 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 1=true := by decide +kernel
private theorem w0494_0000 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 0=true :=
  (join_windows (step := 48) (j := 0) w0494_0000_piece0 w0494_0000_piece1)

private theorem w0494_0001_piece2 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 2=true := by decide +kernel
private theorem w0494_0001_piece3 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 3=true := by decide +kernel
private theorem w0494_0001 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 1=true :=
  (join_windows (step := 48) (j := 1) w0494_0001_piece2 w0494_0001_piece3)

private theorem w0494_0002_piece4 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 4=true := by decide +kernel
private theorem w0494_0002_piece5 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 5=true := by decide +kernel
private theorem w0494_0002 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 2=true :=
  (join_windows (step := 48) (j := 2) w0494_0002_piece4 w0494_0002_piece5)

private theorem w0494_0003_piece6 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 6=true := by decide +kernel
private theorem w0494_0003_piece7 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 7=true := by decide +kernel
private theorem w0494_0003 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 3=true :=
  (join_windows (step := 48) (j := 3) w0494_0003_piece6 w0494_0003_piece7)

private theorem w0494_0004_piece8 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 8=true := by decide +kernel
private theorem w0494_0004_piece9 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 9=true := by decide +kernel
private theorem w0494_0004 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 4=true :=
  (join_windows (step := 48) (j := 4) w0494_0004_piece8 w0494_0004_piece9)

private theorem w0494_0005_piece10 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 10=true := by decide +kernel
private theorem w0494_0005_piece11 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 11=true := by decide +kernel
private theorem w0494_0005 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 5=true :=
  (join_windows (step := 48) (j := 5) w0494_0005_piece10 w0494_0005_piece11)

private theorem w0494_0006_piece12 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 12=true := by decide +kernel
private theorem w0494_0006_piece13 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 13=true := by decide +kernel
private theorem w0494_0006 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 6=true :=
  (join_windows (step := 48) (j := 6) w0494_0006_piece12 w0494_0006_piece13)

private theorem w0494_0007_piece14 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 14=true := by decide +kernel
private theorem w0494_0007_piece15 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 15=true := by decide +kernel
private theorem w0494_0007 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 7=true :=
  (join_windows (step := 48) (j := 7) w0494_0007_piece14 w0494_0007_piece15)

private theorem w0494_0008_piece16 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 16=true := by decide +kernel
private theorem w0494_0008_piece17 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 48 17=true := by decide +kernel
private theorem w0494_0008 : Machine.window 9 0 Numbers.base0494 PriceData.ledger0494 96 8=true :=
  (join_windows (step := 48) (j := 8) w0494_0008_piece16 w0494_0008_piece17)

theorem batch0494_0000 : Machine.batch 9 0 Numbers.base0494 PriceData.ledger0494 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0494_0000) w0494_0001) w0494_0002) w0494_0003) w0494_0004) w0494_0005) w0494_0006) w0494_0007) w0494_0008)

private theorem w0521_0000_piece0 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 0=true := by decide +kernel
private theorem w0521_0000_piece1 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 1=true := by decide +kernel
private theorem w0521_0000 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 0=true :=
  (join_windows (step := 48) (j := 0) w0521_0000_piece0 w0521_0000_piece1)

private theorem w0521_0001_piece2 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 2=true := by decide +kernel
private theorem w0521_0001_piece3 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 3=true := by decide +kernel
private theorem w0521_0001 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 1=true :=
  (join_windows (step := 48) (j := 1) w0521_0001_piece2 w0521_0001_piece3)

private theorem w0521_0002_piece4 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 4=true := by decide +kernel
private theorem w0521_0002_piece5 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 5=true := by decide +kernel
private theorem w0521_0002 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 2=true :=
  (join_windows (step := 48) (j := 2) w0521_0002_piece4 w0521_0002_piece5)

private theorem w0521_0003_piece6 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 6=true := by decide +kernel
private theorem w0521_0003_piece7 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 7=true := by decide +kernel
private theorem w0521_0003 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 3=true :=
  (join_windows (step := 48) (j := 3) w0521_0003_piece6 w0521_0003_piece7)

private theorem w0521_0004_piece8 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 8=true := by decide +kernel
private theorem w0521_0004_piece9 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 9=true := by decide +kernel
private theorem w0521_0004 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 4=true :=
  (join_windows (step := 48) (j := 4) w0521_0004_piece8 w0521_0004_piece9)

private theorem w0521_0005_piece10 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 10=true := by decide +kernel
private theorem w0521_0005_piece11 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 11=true := by decide +kernel
private theorem w0521_0005 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 5=true :=
  (join_windows (step := 48) (j := 5) w0521_0005_piece10 w0521_0005_piece11)

private theorem w0521_0006_piece12 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 12=true := by decide +kernel
private theorem w0521_0006_piece13 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 13=true := by decide +kernel
private theorem w0521_0006 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 6=true :=
  (join_windows (step := 48) (j := 6) w0521_0006_piece12 w0521_0006_piece13)

private theorem w0521_0007_piece14 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 14=true := by decide +kernel
private theorem w0521_0007_piece15 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 15=true := by decide +kernel
private theorem w0521_0007 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 7=true :=
  (join_windows (step := 48) (j := 7) w0521_0007_piece14 w0521_0007_piece15)

private theorem w0521_0008_piece16 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 16=true := by decide +kernel
private theorem w0521_0008_piece17 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 48 17=true := by decide +kernel
private theorem w0521_0008 : Machine.window 9 0 Numbers.base0521 PriceData.ledger0521 96 8=true :=
  (join_windows (step := 48) (j := 8) w0521_0008_piece16 w0521_0008_piece17)

theorem batch0521_0000 : Machine.batch 9 0 Numbers.base0521 PriceData.ledger0521 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0521_0000) w0521_0001) w0521_0002) w0521_0003) w0521_0004) w0521_0005) w0521_0006) w0521_0007) w0521_0008)

private theorem w0426_0000_piece0 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 0=true := by decide +kernel
private theorem w0426_0000_piece1 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 1=true := by decide +kernel
private theorem w0426_0000 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 0=true :=
  (join_windows (step := 48) (j := 0) w0426_0000_piece0 w0426_0000_piece1)

private theorem w0426_0001_piece2 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 2=true := by decide +kernel
private theorem w0426_0001_piece3 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 3=true := by decide +kernel
private theorem w0426_0001 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 1=true :=
  (join_windows (step := 48) (j := 1) w0426_0001_piece2 w0426_0001_piece3)

private theorem w0426_0002_piece4 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 4=true := by decide +kernel
private theorem w0426_0002_piece5 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 5=true := by decide +kernel
private theorem w0426_0002 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 2=true :=
  (join_windows (step := 48) (j := 2) w0426_0002_piece4 w0426_0002_piece5)

private theorem w0426_0003_piece6 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 6=true := by decide +kernel
private theorem w0426_0003_piece7 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 7=true := by decide +kernel
private theorem w0426_0003 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 3=true :=
  (join_windows (step := 48) (j := 3) w0426_0003_piece6 w0426_0003_piece7)

private theorem w0426_0004_piece8 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 8=true := by decide +kernel
private theorem w0426_0004_piece9 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 9=true := by decide +kernel
private theorem w0426_0004 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 4=true :=
  (join_windows (step := 48) (j := 4) w0426_0004_piece8 w0426_0004_piece9)

private theorem w0426_0005_piece10 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 10=true := by decide +kernel
private theorem w0426_0005_piece11 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 11=true := by decide +kernel
private theorem w0426_0005 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 5=true :=
  (join_windows (step := 48) (j := 5) w0426_0005_piece10 w0426_0005_piece11)

private theorem w0426_0006_piece12 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 12=true := by decide +kernel
private theorem w0426_0006_piece13 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 13=true := by decide +kernel
private theorem w0426_0006 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 6=true :=
  (join_windows (step := 48) (j := 6) w0426_0006_piece12 w0426_0006_piece13)

private theorem w0426_0007_piece14 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 14=true := by decide +kernel
private theorem w0426_0007_piece15 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 15=true := by decide +kernel
private theorem w0426_0007 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 7=true :=
  (join_windows (step := 48) (j := 7) w0426_0007_piece14 w0426_0007_piece15)

private theorem w0426_0008_piece16 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 16=true := by decide +kernel
private theorem w0426_0008_piece17 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 48 17=true := by decide +kernel
private theorem w0426_0008 : Machine.window 9 0 Numbers.base0426 PriceData.ledger0426 96 8=true :=
  (join_windows (step := 48) (j := 8) w0426_0008_piece16 w0426_0008_piece17)

theorem batch0426_0000 : Machine.batch 9 0 Numbers.base0426 PriceData.ledger0426 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0426_0000) w0426_0001) w0426_0002) w0426_0003) w0426_0004) w0426_0005) w0426_0006) w0426_0007) w0426_0008)

private theorem w0457_0000_piece0 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 0=true := by decide +kernel
private theorem w0457_0000_piece1 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 1=true := by decide +kernel
private theorem w0457_0000 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 0=true :=
  (join_windows (step := 48) (j := 0) w0457_0000_piece0 w0457_0000_piece1)

private theorem w0457_0001_piece2 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 2=true := by decide +kernel
private theorem w0457_0001_piece3 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 3=true := by decide +kernel
private theorem w0457_0001 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 1=true :=
  (join_windows (step := 48) (j := 1) w0457_0001_piece2 w0457_0001_piece3)

private theorem w0457_0002_piece4 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 4=true := by decide +kernel
private theorem w0457_0002_piece5 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 5=true := by decide +kernel
private theorem w0457_0002 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 2=true :=
  (join_windows (step := 48) (j := 2) w0457_0002_piece4 w0457_0002_piece5)

private theorem w0457_0003_piece6 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 6=true := by decide +kernel
private theorem w0457_0003_piece7 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 7=true := by decide +kernel
private theorem w0457_0003 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 3=true :=
  (join_windows (step := 48) (j := 3) w0457_0003_piece6 w0457_0003_piece7)

private theorem w0457_0004_piece8 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 8=true := by decide +kernel
private theorem w0457_0004_piece9 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 9=true := by decide +kernel
private theorem w0457_0004 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 4=true :=
  (join_windows (step := 48) (j := 4) w0457_0004_piece8 w0457_0004_piece9)

private theorem w0457_0005_piece10 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 10=true := by decide +kernel
private theorem w0457_0005_piece11 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 11=true := by decide +kernel
private theorem w0457_0005 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 5=true :=
  (join_windows (step := 48) (j := 5) w0457_0005_piece10 w0457_0005_piece11)

private theorem w0457_0006_piece12 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 12=true := by decide +kernel
private theorem w0457_0006_piece13 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 13=true := by decide +kernel
private theorem w0457_0006 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 6=true :=
  (join_windows (step := 48) (j := 6) w0457_0006_piece12 w0457_0006_piece13)

private theorem w0457_0007_piece14 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 14=true := by decide +kernel
private theorem w0457_0007_piece15 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 15=true := by decide +kernel
private theorem w0457_0007 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 7=true :=
  (join_windows (step := 48) (j := 7) w0457_0007_piece14 w0457_0007_piece15)

private theorem w0457_0008_piece16 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 16=true := by decide +kernel
private theorem w0457_0008_piece17 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 17=true := by decide +kernel
private theorem w0457_0008 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 8=true :=
  (join_windows (step := 48) (j := 8) w0457_0008_piece16 w0457_0008_piece17)

private theorem w0457_0009_piece18 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 18=true := by decide +kernel
private theorem w0457_0009_piece19 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 48 19=true := by decide +kernel
private theorem w0457_0009 : Machine.window 9 0 Numbers.base0457 PriceData.ledger0457 96 9=true :=
  (join_windows (step := 48) (j := 9) w0457_0009_piece18 w0457_0009_piece19)

theorem batch0457_0000 : Machine.batch 9 0 Numbers.base0457 PriceData.ledger0457 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0457_0000) w0457_0001) w0457_0002) w0457_0003) w0457_0004) w0457_0005) w0457_0006) w0457_0007) w0457_0008) w0457_0009)

private theorem w0389_0000_piece0 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 0=true := by decide +kernel
private theorem w0389_0000_piece1 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 1=true := by decide +kernel
private theorem w0389_0000 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 0=true :=
  (join_windows (step := 48) (j := 0) w0389_0000_piece0 w0389_0000_piece1)

private theorem w0389_0001_piece2 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 2=true := by decide +kernel
private theorem w0389_0001_piece3 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 3=true := by decide +kernel
private theorem w0389_0001 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 1=true :=
  (join_windows (step := 48) (j := 1) w0389_0001_piece2 w0389_0001_piece3)

private theorem w0389_0002_piece4 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 4=true := by decide +kernel
private theorem w0389_0002_piece5 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 5=true := by decide +kernel
private theorem w0389_0002 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 2=true :=
  (join_windows (step := 48) (j := 2) w0389_0002_piece4 w0389_0002_piece5)

private theorem w0389_0003_piece6 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 6=true := by decide +kernel
private theorem w0389_0003_piece7 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 7=true := by decide +kernel
private theorem w0389_0003 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 3=true :=
  (join_windows (step := 48) (j := 3) w0389_0003_piece6 w0389_0003_piece7)

private theorem w0389_0004_piece8 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 8=true := by decide +kernel
private theorem w0389_0004_piece9 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 9=true := by decide +kernel
private theorem w0389_0004 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 4=true :=
  (join_windows (step := 48) (j := 4) w0389_0004_piece8 w0389_0004_piece9)

private theorem w0389_0005_piece10 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 10=true := by decide +kernel
private theorem w0389_0005_piece11 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 11=true := by decide +kernel
private theorem w0389_0005 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 5=true :=
  (join_windows (step := 48) (j := 5) w0389_0005_piece10 w0389_0005_piece11)

private theorem w0389_0006_piece12 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 12=true := by decide +kernel
private theorem w0389_0006_piece13 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 13=true := by decide +kernel
private theorem w0389_0006 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 6=true :=
  (join_windows (step := 48) (j := 6) w0389_0006_piece12 w0389_0006_piece13)

private theorem w0389_0007_piece14 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 14=true := by decide +kernel
private theorem w0389_0007_piece15 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 15=true := by decide +kernel
private theorem w0389_0007 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 7=true :=
  (join_windows (step := 48) (j := 7) w0389_0007_piece14 w0389_0007_piece15)

private theorem w0389_0008_piece16 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 16=true := by decide +kernel
private theorem w0389_0008_piece17 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 17=true := by decide +kernel
private theorem w0389_0008 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 8=true :=
  (join_windows (step := 48) (j := 8) w0389_0008_piece16 w0389_0008_piece17)

private theorem w0389_0009_piece18 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 18=true := by decide +kernel
private theorem w0389_0009_piece19 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 19=true := by decide +kernel
private theorem w0389_0009 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 9=true :=
  (join_windows (step := 48) (j := 9) w0389_0009_piece18 w0389_0009_piece19)

private theorem w0389_0010_piece20 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 20=true := by decide +kernel
private theorem w0389_0010_piece21 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 48 21=true := by decide +kernel
private theorem w0389_0010 : Machine.window 9 0 Numbers.base0389 PriceData.ledger0389 96 10=true :=
  (join_windows (step := 48) (j := 10) w0389_0010_piece20 w0389_0010_piece21)

theorem batch0389_0000 : Machine.batch 9 0 Numbers.base0389 PriceData.ledger0389 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0389_0000) w0389_0001) w0389_0002) w0389_0003) w0389_0004) w0389_0005) w0389_0006) w0389_0007) w0389_0008) w0389_0009) w0389_0010)

private theorem w0435_0000_piece0 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 0=true := by decide +kernel
private theorem w0435_0000_piece1 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 1=true := by decide +kernel
private theorem w0435_0000 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 0=true :=
  (join_windows (step := 48) (j := 0) w0435_0000_piece0 w0435_0000_piece1)

private theorem w0435_0001_piece2 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 2=true := by decide +kernel
private theorem w0435_0001_piece3 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 3=true := by decide +kernel
private theorem w0435_0001 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 1=true :=
  (join_windows (step := 48) (j := 1) w0435_0001_piece2 w0435_0001_piece3)

private theorem w0435_0002_piece4 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 4=true := by decide +kernel
private theorem w0435_0002_piece5 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 5=true := by decide +kernel
private theorem w0435_0002 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 2=true :=
  (join_windows (step := 48) (j := 2) w0435_0002_piece4 w0435_0002_piece5)

private theorem w0435_0003_piece6 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 6=true := by decide +kernel
private theorem w0435_0003_piece7 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 7=true := by decide +kernel
private theorem w0435_0003 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 3=true :=
  (join_windows (step := 48) (j := 3) w0435_0003_piece6 w0435_0003_piece7)

private theorem w0435_0004_piece8 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 8=true := by decide +kernel
private theorem w0435_0004_piece9 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 9=true := by decide +kernel
private theorem w0435_0004 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 4=true :=
  (join_windows (step := 48) (j := 4) w0435_0004_piece8 w0435_0004_piece9)

private theorem w0435_0005_piece10 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 10=true := by decide +kernel
private theorem w0435_0005_piece11 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 11=true := by decide +kernel
private theorem w0435_0005 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 5=true :=
  (join_windows (step := 48) (j := 5) w0435_0005_piece10 w0435_0005_piece11)

private theorem w0435_0006_piece12 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 12=true := by decide +kernel
private theorem w0435_0006_piece13 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 13=true := by decide +kernel
private theorem w0435_0006 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 6=true :=
  (join_windows (step := 48) (j := 6) w0435_0006_piece12 w0435_0006_piece13)

private theorem w0435_0007_piece14 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 14=true := by decide +kernel
private theorem w0435_0007_piece15 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 15=true := by decide +kernel
private theorem w0435_0007 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 7=true :=
  (join_windows (step := 48) (j := 7) w0435_0007_piece14 w0435_0007_piece15)

private theorem w0435_0008_piece16 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 16=true := by decide +kernel
private theorem w0435_0008_piece17 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 17=true := by decide +kernel
private theorem w0435_0008 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 8=true :=
  (join_windows (step := 48) (j := 8) w0435_0008_piece16 w0435_0008_piece17)

private theorem w0435_0009_piece18 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 18=true := by decide +kernel
private theorem w0435_0009_piece19 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 19=true := by decide +kernel
private theorem w0435_0009 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 9=true :=
  (join_windows (step := 48) (j := 9) w0435_0009_piece18 w0435_0009_piece19)

private theorem w0435_0010_piece20 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 20=true := by decide +kernel
private theorem w0435_0010_piece21 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 48 21=true := by decide +kernel
private theorem w0435_0010 : Machine.window 9 0 Numbers.base0435 PriceData.ledger0435 96 10=true :=
  (join_windows (step := 48) (j := 10) w0435_0010_piece20 w0435_0010_piece21)

theorem batch0435_0000 : Machine.batch 9 0 Numbers.base0435 PriceData.ledger0435 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0435_0000) w0435_0001) w0435_0002) w0435_0003) w0435_0004) w0435_0005) w0435_0006) w0435_0007) w0435_0008) w0435_0009) w0435_0010)

end Levine.BookPair.IntegerChecks
