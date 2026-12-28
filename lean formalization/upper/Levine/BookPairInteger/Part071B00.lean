import Levine.BookPairNumbers.Part071
import Levine.BookPairPriceData.Part071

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

private theorem w8223_0000_piece0 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 0=true := by decide +kernel
private theorem w8223_0000_piece1 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 1=true := by decide +kernel
private theorem w8223_0000 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 0=true :=
  (join_windows (step := 48) (j := 0) w8223_0000_piece0 w8223_0000_piece1)

private theorem w8223_0001_piece2 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 2=true := by decide +kernel
private theorem w8223_0001_piece3 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 3=true := by decide +kernel
private theorem w8223_0001 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 1=true :=
  (join_windows (step := 48) (j := 1) w8223_0001_piece2 w8223_0001_piece3)

private theorem w8223_0002_piece4 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 4=true := by decide +kernel
private theorem w8223_0002_piece5 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 5=true := by decide +kernel
private theorem w8223_0002 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 2=true :=
  (join_windows (step := 48) (j := 2) w8223_0002_piece4 w8223_0002_piece5)

private theorem w8223_0003_piece6 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 6=true := by decide +kernel
private theorem w8223_0003_piece7 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 7=true := by decide +kernel
private theorem w8223_0003 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 3=true :=
  (join_windows (step := 48) (j := 3) w8223_0003_piece6 w8223_0003_piece7)

private theorem w8223_0004_piece8 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 8=true := by decide +kernel
private theorem w8223_0004_piece9 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 9=true := by decide +kernel
private theorem w8223_0004 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 4=true :=
  (join_windows (step := 48) (j := 4) w8223_0004_piece8 w8223_0004_piece9)

private theorem w8223_0005_piece10 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 10=true := by decide +kernel
private theorem w8223_0005_piece11 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 11=true := by decide +kernel
private theorem w8223_0005 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 5=true :=
  (join_windows (step := 48) (j := 5) w8223_0005_piece10 w8223_0005_piece11)

private theorem w8223_0006_piece12 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 12=true := by decide +kernel
private theorem w8223_0006_piece13 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 13=true := by decide +kernel
private theorem w8223_0006 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 6=true :=
  (join_windows (step := 48) (j := 6) w8223_0006_piece12 w8223_0006_piece13)

private theorem w8223_0007_piece14 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 14=true := by decide +kernel
private theorem w8223_0007_piece15 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 48 15=true := by decide +kernel
private theorem w8223_0007 : Machine.window 9 1 Numbers.base8223 PriceData.ledger8223 96 7=true :=
  (join_windows (step := 48) (j := 7) w8223_0007_piece14 w8223_0007_piece15)

theorem batch8223_0000 : Machine.batch 9 1 Numbers.base8223 PriceData.ledger8223 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8223_0000) w8223_0001) w8223_0002) w8223_0003) w8223_0004) w8223_0005) w8223_0006) w8223_0007)

private theorem w8196_0000_piece0 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 0=true := by decide +kernel
private theorem w8196_0000_piece1 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 1=true := by decide +kernel
private theorem w8196_0000 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 0=true :=
  (join_windows (step := 48) (j := 0) w8196_0000_piece0 w8196_0000_piece1)

private theorem w8196_0001_piece2 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 2=true := by decide +kernel
private theorem w8196_0001_piece3 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 3=true := by decide +kernel
private theorem w8196_0001 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 1=true :=
  (join_windows (step := 48) (j := 1) w8196_0001_piece2 w8196_0001_piece3)

private theorem w8196_0002_piece4 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 4=true := by decide +kernel
private theorem w8196_0002_piece5 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 5=true := by decide +kernel
private theorem w8196_0002 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 2=true :=
  (join_windows (step := 48) (j := 2) w8196_0002_piece4 w8196_0002_piece5)

private theorem w8196_0003_piece6 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 6=true := by decide +kernel
private theorem w8196_0003_piece7 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 7=true := by decide +kernel
private theorem w8196_0003 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 3=true :=
  (join_windows (step := 48) (j := 3) w8196_0003_piece6 w8196_0003_piece7)

private theorem w8196_0004_piece8 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 8=true := by decide +kernel
private theorem w8196_0004_piece9 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 9=true := by decide +kernel
private theorem w8196_0004 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 4=true :=
  (join_windows (step := 48) (j := 4) w8196_0004_piece8 w8196_0004_piece9)

private theorem w8196_0005_piece10 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 10=true := by decide +kernel
private theorem w8196_0005_piece11 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 11=true := by decide +kernel
private theorem w8196_0005 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 5=true :=
  (join_windows (step := 48) (j := 5) w8196_0005_piece10 w8196_0005_piece11)

private theorem w8196_0006_piece12 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 12=true := by decide +kernel
private theorem w8196_0006_piece13 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 13=true := by decide +kernel
private theorem w8196_0006 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 6=true :=
  (join_windows (step := 48) (j := 6) w8196_0006_piece12 w8196_0006_piece13)

private theorem w8196_0007_piece14 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 14=true := by decide +kernel
private theorem w8196_0007_piece15 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 48 15=true := by decide +kernel
private theorem w8196_0007 : Machine.window 9 1 Numbers.base8196 PriceData.ledger8196 96 7=true :=
  (join_windows (step := 48) (j := 7) w8196_0007_piece14 w8196_0007_piece15)

theorem batch8196_0000 : Machine.batch 9 1 Numbers.base8196 PriceData.ledger8196 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8196_0000) w8196_0001) w8196_0002) w8196_0003) w8196_0004) w8196_0005) w8196_0006) w8196_0007)

private theorem w8197_0000_piece0 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 0=true := by decide +kernel
private theorem w8197_0000_piece1 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 1=true := by decide +kernel
private theorem w8197_0000 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 0=true :=
  (join_windows (step := 48) (j := 0) w8197_0000_piece0 w8197_0000_piece1)

private theorem w8197_0001_piece2 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 2=true := by decide +kernel
private theorem w8197_0001_piece3 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 3=true := by decide +kernel
private theorem w8197_0001 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 1=true :=
  (join_windows (step := 48) (j := 1) w8197_0001_piece2 w8197_0001_piece3)

private theorem w8197_0002_piece4 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 4=true := by decide +kernel
private theorem w8197_0002_piece5 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 5=true := by decide +kernel
private theorem w8197_0002 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 2=true :=
  (join_windows (step := 48) (j := 2) w8197_0002_piece4 w8197_0002_piece5)

private theorem w8197_0003_piece6 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 6=true := by decide +kernel
private theorem w8197_0003_piece7 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 7=true := by decide +kernel
private theorem w8197_0003 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 3=true :=
  (join_windows (step := 48) (j := 3) w8197_0003_piece6 w8197_0003_piece7)

private theorem w8197_0004_piece8 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 8=true := by decide +kernel
private theorem w8197_0004_piece9 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 9=true := by decide +kernel
private theorem w8197_0004 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 4=true :=
  (join_windows (step := 48) (j := 4) w8197_0004_piece8 w8197_0004_piece9)

private theorem w8197_0005_piece10 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 10=true := by decide +kernel
private theorem w8197_0005_piece11 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 11=true := by decide +kernel
private theorem w8197_0005 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 5=true :=
  (join_windows (step := 48) (j := 5) w8197_0005_piece10 w8197_0005_piece11)

private theorem w8197_0006_piece12 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 12=true := by decide +kernel
private theorem w8197_0006_piece13 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 13=true := by decide +kernel
private theorem w8197_0006 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 6=true :=
  (join_windows (step := 48) (j := 6) w8197_0006_piece12 w8197_0006_piece13)

private theorem w8197_0007_piece14 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 14=true := by decide +kernel
private theorem w8197_0007_piece15 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 48 15=true := by decide +kernel
private theorem w8197_0007 : Machine.window 9 1 Numbers.base8197 PriceData.ledger8197 96 7=true :=
  (join_windows (step := 48) (j := 7) w8197_0007_piece14 w8197_0007_piece15)

theorem batch8197_0000 : Machine.batch 9 1 Numbers.base8197 PriceData.ledger8197 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8197_0000) w8197_0001) w8197_0002) w8197_0003) w8197_0004) w8197_0005) w8197_0006) w8197_0007)

private theorem w8199_0000_piece0 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 0=true := by decide +kernel
private theorem w8199_0000_piece1 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 1=true := by decide +kernel
private theorem w8199_0000 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 0=true :=
  (join_windows (step := 48) (j := 0) w8199_0000_piece0 w8199_0000_piece1)

private theorem w8199_0001_piece2 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 2=true := by decide +kernel
private theorem w8199_0001_piece3 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 3=true := by decide +kernel
private theorem w8199_0001 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 1=true :=
  (join_windows (step := 48) (j := 1) w8199_0001_piece2 w8199_0001_piece3)

private theorem w8199_0002_piece4 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 4=true := by decide +kernel
private theorem w8199_0002_piece5 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 5=true := by decide +kernel
private theorem w8199_0002 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 2=true :=
  (join_windows (step := 48) (j := 2) w8199_0002_piece4 w8199_0002_piece5)

private theorem w8199_0003_piece6 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 6=true := by decide +kernel
private theorem w8199_0003_piece7 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 7=true := by decide +kernel
private theorem w8199_0003 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 3=true :=
  (join_windows (step := 48) (j := 3) w8199_0003_piece6 w8199_0003_piece7)

private theorem w8199_0004_piece8 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 8=true := by decide +kernel
private theorem w8199_0004_piece9 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 9=true := by decide +kernel
private theorem w8199_0004 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 4=true :=
  (join_windows (step := 48) (j := 4) w8199_0004_piece8 w8199_0004_piece9)

private theorem w8199_0005_piece10 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 10=true := by decide +kernel
private theorem w8199_0005_piece11 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 11=true := by decide +kernel
private theorem w8199_0005 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 5=true :=
  (join_windows (step := 48) (j := 5) w8199_0005_piece10 w8199_0005_piece11)

private theorem w8199_0006_piece12 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 12=true := by decide +kernel
private theorem w8199_0006_piece13 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 13=true := by decide +kernel
private theorem w8199_0006 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 6=true :=
  (join_windows (step := 48) (j := 6) w8199_0006_piece12 w8199_0006_piece13)

private theorem w8199_0007_piece14 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 14=true := by decide +kernel
private theorem w8199_0007_piece15 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 48 15=true := by decide +kernel
private theorem w8199_0007 : Machine.window 9 1 Numbers.base8199 PriceData.ledger8199 96 7=true :=
  (join_windows (step := 48) (j := 7) w8199_0007_piece14 w8199_0007_piece15)

theorem batch8199_0000 : Machine.batch 9 1 Numbers.base8199 PriceData.ledger8199 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8199_0000) w8199_0001) w8199_0002) w8199_0003) w8199_0004) w8199_0005) w8199_0006) w8199_0007)

private theorem w8193_0000_piece0 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 0=true := by decide +kernel
private theorem w8193_0000_piece1 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 1=true := by decide +kernel
private theorem w8193_0000 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 0=true :=
  (join_windows (step := 48) (j := 0) w8193_0000_piece0 w8193_0000_piece1)

private theorem w8193_0001_piece2 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 2=true := by decide +kernel
private theorem w8193_0001_piece3 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 3=true := by decide +kernel
private theorem w8193_0001 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 1=true :=
  (join_windows (step := 48) (j := 1) w8193_0001_piece2 w8193_0001_piece3)

private theorem w8193_0002_piece4 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 4=true := by decide +kernel
private theorem w8193_0002_piece5 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 5=true := by decide +kernel
private theorem w8193_0002 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 2=true :=
  (join_windows (step := 48) (j := 2) w8193_0002_piece4 w8193_0002_piece5)

private theorem w8193_0003_piece6 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 6=true := by decide +kernel
private theorem w8193_0003_piece7 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 7=true := by decide +kernel
private theorem w8193_0003 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 3=true :=
  (join_windows (step := 48) (j := 3) w8193_0003_piece6 w8193_0003_piece7)

private theorem w8193_0004_piece8 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 8=true := by decide +kernel
private theorem w8193_0004_piece9 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 9=true := by decide +kernel
private theorem w8193_0004 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 4=true :=
  (join_windows (step := 48) (j := 4) w8193_0004_piece8 w8193_0004_piece9)

private theorem w8193_0005_piece10 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 10=true := by decide +kernel
private theorem w8193_0005_piece11 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 11=true := by decide +kernel
private theorem w8193_0005 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 5=true :=
  (join_windows (step := 48) (j := 5) w8193_0005_piece10 w8193_0005_piece11)

private theorem w8193_0006_piece12 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 12=true := by decide +kernel
private theorem w8193_0006_piece13 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 13=true := by decide +kernel
private theorem w8193_0006 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 6=true :=
  (join_windows (step := 48) (j := 6) w8193_0006_piece12 w8193_0006_piece13)

private theorem w8193_0007_piece14 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 14=true := by decide +kernel
private theorem w8193_0007_piece15 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 48 15=true := by decide +kernel
private theorem w8193_0007 : Machine.window 9 1 Numbers.base8193 PriceData.ledger8193 96 7=true :=
  (join_windows (step := 48) (j := 7) w8193_0007_piece14 w8193_0007_piece15)

theorem batch8193_0000 : Machine.batch 9 1 Numbers.base8193 PriceData.ledger8193 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8193_0000) w8193_0001) w8193_0002) w8193_0003) w8193_0004) w8193_0005) w8193_0006) w8193_0007)

private theorem w8204_0000_piece0 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 0=true := by decide +kernel
private theorem w8204_0000_piece1 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 1=true := by decide +kernel
private theorem w8204_0000 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 0=true :=
  (join_windows (step := 48) (j := 0) w8204_0000_piece0 w8204_0000_piece1)

private theorem w8204_0001_piece2 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 2=true := by decide +kernel
private theorem w8204_0001_piece3 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 3=true := by decide +kernel
private theorem w8204_0001 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 1=true :=
  (join_windows (step := 48) (j := 1) w8204_0001_piece2 w8204_0001_piece3)

private theorem w8204_0002_piece4 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 4=true := by decide +kernel
private theorem w8204_0002_piece5 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 5=true := by decide +kernel
private theorem w8204_0002 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 2=true :=
  (join_windows (step := 48) (j := 2) w8204_0002_piece4 w8204_0002_piece5)

private theorem w8204_0003_piece6 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 6=true := by decide +kernel
private theorem w8204_0003_piece7 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 7=true := by decide +kernel
private theorem w8204_0003 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 3=true :=
  (join_windows (step := 48) (j := 3) w8204_0003_piece6 w8204_0003_piece7)

private theorem w8204_0004_piece8 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 8=true := by decide +kernel
private theorem w8204_0004_piece9 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 9=true := by decide +kernel
private theorem w8204_0004 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 4=true :=
  (join_windows (step := 48) (j := 4) w8204_0004_piece8 w8204_0004_piece9)

private theorem w8204_0005_piece10 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 10=true := by decide +kernel
private theorem w8204_0005_piece11 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 11=true := by decide +kernel
private theorem w8204_0005 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 5=true :=
  (join_windows (step := 48) (j := 5) w8204_0005_piece10 w8204_0005_piece11)

private theorem w8204_0006_piece12 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 12=true := by decide +kernel
private theorem w8204_0006_piece13 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 13=true := by decide +kernel
private theorem w8204_0006 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 6=true :=
  (join_windows (step := 48) (j := 6) w8204_0006_piece12 w8204_0006_piece13)

private theorem w8204_0007_piece14 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 14=true := by decide +kernel
private theorem w8204_0007_piece15 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 48 15=true := by decide +kernel
private theorem w8204_0007 : Machine.window 9 1 Numbers.base8204 PriceData.ledger8204 96 7=true :=
  (join_windows (step := 48) (j := 7) w8204_0007_piece14 w8204_0007_piece15)

theorem batch8204_0000 : Machine.batch 9 1 Numbers.base8204 PriceData.ledger8204 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8204_0000) w8204_0001) w8204_0002) w8204_0003) w8204_0004) w8204_0005) w8204_0006) w8204_0007)

private theorem w8195_0000_piece0 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 0=true := by decide +kernel
private theorem w8195_0000_piece1 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 1=true := by decide +kernel
private theorem w8195_0000 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 0=true :=
  (join_windows (step := 48) (j := 0) w8195_0000_piece0 w8195_0000_piece1)

private theorem w8195_0001_piece2 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 2=true := by decide +kernel
private theorem w8195_0001_piece3 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 3=true := by decide +kernel
private theorem w8195_0001 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 1=true :=
  (join_windows (step := 48) (j := 1) w8195_0001_piece2 w8195_0001_piece3)

private theorem w8195_0002_piece4 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 4=true := by decide +kernel
private theorem w8195_0002_piece5 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 5=true := by decide +kernel
private theorem w8195_0002 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 2=true :=
  (join_windows (step := 48) (j := 2) w8195_0002_piece4 w8195_0002_piece5)

private theorem w8195_0003_piece6 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 6=true := by decide +kernel
private theorem w8195_0003_piece7 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 7=true := by decide +kernel
private theorem w8195_0003 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 3=true :=
  (join_windows (step := 48) (j := 3) w8195_0003_piece6 w8195_0003_piece7)

private theorem w8195_0004_piece8 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 8=true := by decide +kernel
private theorem w8195_0004_piece9 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 9=true := by decide +kernel
private theorem w8195_0004 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 4=true :=
  (join_windows (step := 48) (j := 4) w8195_0004_piece8 w8195_0004_piece9)

private theorem w8195_0005_piece10 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 10=true := by decide +kernel
private theorem w8195_0005_piece11 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 11=true := by decide +kernel
private theorem w8195_0005 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 5=true :=
  (join_windows (step := 48) (j := 5) w8195_0005_piece10 w8195_0005_piece11)

private theorem w8195_0006_piece12 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 12=true := by decide +kernel
private theorem w8195_0006_piece13 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 13=true := by decide +kernel
private theorem w8195_0006 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 6=true :=
  (join_windows (step := 48) (j := 6) w8195_0006_piece12 w8195_0006_piece13)

private theorem w8195_0007_piece14 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 14=true := by decide +kernel
private theorem w8195_0007_piece15 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 15=true := by decide +kernel
private theorem w8195_0007 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 7=true :=
  (join_windows (step := 48) (j := 7) w8195_0007_piece14 w8195_0007_piece15)

private theorem w8195_0008_piece16 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 16=true := by decide +kernel
private theorem w8195_0008_piece17 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 48 17=true := by decide +kernel
private theorem w8195_0008 : Machine.window 9 1 Numbers.base8195 PriceData.ledger8195 96 8=true :=
  (join_windows (step := 48) (j := 8) w8195_0008_piece16 w8195_0008_piece17)

theorem batch8195_0000 : Machine.batch 9 1 Numbers.base8195 PriceData.ledger8195 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8195_0000) w8195_0001) w8195_0002) w8195_0003) w8195_0004) w8195_0005) w8195_0006) w8195_0007) w8195_0008)

private theorem w8205_0000_piece0 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 0=true := by decide +kernel
private theorem w8205_0000_piece1 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 1=true := by decide +kernel
private theorem w8205_0000 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 0=true :=
  (join_windows (step := 48) (j := 0) w8205_0000_piece0 w8205_0000_piece1)

private theorem w8205_0001_piece2 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 2=true := by decide +kernel
private theorem w8205_0001_piece3 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 3=true := by decide +kernel
private theorem w8205_0001 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 1=true :=
  (join_windows (step := 48) (j := 1) w8205_0001_piece2 w8205_0001_piece3)

private theorem w8205_0002_piece4 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 4=true := by decide +kernel
private theorem w8205_0002_piece5 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 5=true := by decide +kernel
private theorem w8205_0002 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 2=true :=
  (join_windows (step := 48) (j := 2) w8205_0002_piece4 w8205_0002_piece5)

private theorem w8205_0003_piece6 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 6=true := by decide +kernel
private theorem w8205_0003_piece7 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 7=true := by decide +kernel
private theorem w8205_0003 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 3=true :=
  (join_windows (step := 48) (j := 3) w8205_0003_piece6 w8205_0003_piece7)

private theorem w8205_0004_piece8 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 8=true := by decide +kernel
private theorem w8205_0004_piece9 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 9=true := by decide +kernel
private theorem w8205_0004 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 4=true :=
  (join_windows (step := 48) (j := 4) w8205_0004_piece8 w8205_0004_piece9)

private theorem w8205_0005_piece10 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 10=true := by decide +kernel
private theorem w8205_0005_piece11 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 11=true := by decide +kernel
private theorem w8205_0005 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 5=true :=
  (join_windows (step := 48) (j := 5) w8205_0005_piece10 w8205_0005_piece11)

private theorem w8205_0006_piece12 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 12=true := by decide +kernel
private theorem w8205_0006_piece13 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 13=true := by decide +kernel
private theorem w8205_0006 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 6=true :=
  (join_windows (step := 48) (j := 6) w8205_0006_piece12 w8205_0006_piece13)

private theorem w8205_0007_piece14 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 14=true := by decide +kernel
private theorem w8205_0007_piece15 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 15=true := by decide +kernel
private theorem w8205_0007 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 7=true :=
  (join_windows (step := 48) (j := 7) w8205_0007_piece14 w8205_0007_piece15)

private theorem w8205_0008_piece16 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 16=true := by decide +kernel
private theorem w8205_0008_piece17 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 48 17=true := by decide +kernel
private theorem w8205_0008 : Machine.window 9 1 Numbers.base8205 PriceData.ledger8205 96 8=true :=
  (join_windows (step := 48) (j := 8) w8205_0008_piece16 w8205_0008_piece17)

theorem batch8205_0000 : Machine.batch 9 1 Numbers.base8205 PriceData.ledger8205 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8205_0000) w8205_0001) w8205_0002) w8205_0003) w8205_0004) w8205_0005) w8205_0006) w8205_0007) w8205_0008)

private theorem w8203_0000_piece0 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 0=true := by decide +kernel
private theorem w8203_0000_piece1 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 1=true := by decide +kernel
private theorem w8203_0000 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 0=true :=
  (join_windows (step := 48) (j := 0) w8203_0000_piece0 w8203_0000_piece1)

private theorem w8203_0001_piece2 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 2=true := by decide +kernel
private theorem w8203_0001_piece3 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 3=true := by decide +kernel
private theorem w8203_0001 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 1=true :=
  (join_windows (step := 48) (j := 1) w8203_0001_piece2 w8203_0001_piece3)

private theorem w8203_0002_piece4 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 4=true := by decide +kernel
private theorem w8203_0002_piece5 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 5=true := by decide +kernel
private theorem w8203_0002 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 2=true :=
  (join_windows (step := 48) (j := 2) w8203_0002_piece4 w8203_0002_piece5)

private theorem w8203_0003_piece6 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 6=true := by decide +kernel
private theorem w8203_0003_piece7 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 7=true := by decide +kernel
private theorem w8203_0003 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 3=true :=
  (join_windows (step := 48) (j := 3) w8203_0003_piece6 w8203_0003_piece7)

private theorem w8203_0004_piece8 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 8=true := by decide +kernel
private theorem w8203_0004_piece9 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 9=true := by decide +kernel
private theorem w8203_0004 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 4=true :=
  (join_windows (step := 48) (j := 4) w8203_0004_piece8 w8203_0004_piece9)

private theorem w8203_0005_piece10 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 10=true := by decide +kernel
private theorem w8203_0005_piece11 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 11=true := by decide +kernel
private theorem w8203_0005 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 5=true :=
  (join_windows (step := 48) (j := 5) w8203_0005_piece10 w8203_0005_piece11)

private theorem w8203_0006_piece12 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 12=true := by decide +kernel
private theorem w8203_0006_piece13 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 13=true := by decide +kernel
private theorem w8203_0006 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 6=true :=
  (join_windows (step := 48) (j := 6) w8203_0006_piece12 w8203_0006_piece13)

private theorem w8203_0007_piece14 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 14=true := by decide +kernel
private theorem w8203_0007_piece15 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 15=true := by decide +kernel
private theorem w8203_0007 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 7=true :=
  (join_windows (step := 48) (j := 7) w8203_0007_piece14 w8203_0007_piece15)

private theorem w8203_0008_piece16 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 16=true := by decide +kernel
private theorem w8203_0008_piece17 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 48 17=true := by decide +kernel
private theorem w8203_0008 : Machine.window 9 1 Numbers.base8203 PriceData.ledger8203 96 8=true :=
  (join_windows (step := 48) (j := 8) w8203_0008_piece16 w8203_0008_piece17)

theorem batch8203_0000 : Machine.batch 9 1 Numbers.base8203 PriceData.ledger8203 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8203_0000) w8203_0001) w8203_0002) w8203_0003) w8203_0004) w8203_0005) w8203_0006) w8203_0007) w8203_0008)

end Levine.BookPair.IntegerChecks
