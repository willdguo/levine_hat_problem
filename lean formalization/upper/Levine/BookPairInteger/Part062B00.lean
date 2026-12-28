import Levine.BookPairNumbers.Part062
import Levine.BookPairPriceData.Part062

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

private theorem w6225_0000_piece0 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 0=true := by decide +kernel
private theorem w6225_0000_piece1 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 1=true := by decide +kernel
private theorem w6225_0000 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 0=true :=
  (join_windows (step := 48) (j := 0) w6225_0000_piece0 w6225_0000_piece1)

private theorem w6225_0001_piece2 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 2=true := by decide +kernel
private theorem w6225_0001_piece3 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 3=true := by decide +kernel
private theorem w6225_0001 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 1=true :=
  (join_windows (step := 48) (j := 1) w6225_0001_piece2 w6225_0001_piece3)

private theorem w6225_0002_piece4 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 4=true := by decide +kernel
private theorem w6225_0002_piece5 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 5=true := by decide +kernel
private theorem w6225_0002 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 2=true :=
  (join_windows (step := 48) (j := 2) w6225_0002_piece4 w6225_0002_piece5)

private theorem w6225_0003_piece6 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 6=true := by decide +kernel
private theorem w6225_0003_piece7 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 7=true := by decide +kernel
private theorem w6225_0003 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 3=true :=
  (join_windows (step := 48) (j := 3) w6225_0003_piece6 w6225_0003_piece7)

private theorem w6225_0004_piece8 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 8=true := by decide +kernel
private theorem w6225_0004_piece9 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 9=true := by decide +kernel
private theorem w6225_0004 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 4=true :=
  (join_windows (step := 48) (j := 4) w6225_0004_piece8 w6225_0004_piece9)

private theorem w6225_0005_piece10 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 10=true := by decide +kernel
private theorem w6225_0005_piece11 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 11=true := by decide +kernel
private theorem w6225_0005 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 5=true :=
  (join_windows (step := 48) (j := 5) w6225_0005_piece10 w6225_0005_piece11)

private theorem w6225_0006_piece12 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 12=true := by decide +kernel
private theorem w6225_0006_piece13 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 13=true := by decide +kernel
private theorem w6225_0006 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 6=true :=
  (join_windows (step := 48) (j := 6) w6225_0006_piece12 w6225_0006_piece13)

private theorem w6225_0007_piece14 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 14=true := by decide +kernel
private theorem w6225_0007_piece15 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 48 15=true := by decide +kernel
private theorem w6225_0007 : Machine.window 9 0 Numbers.base6225 PriceData.ledger6225 96 7=true :=
  (join_windows (step := 48) (j := 7) w6225_0007_piece14 w6225_0007_piece15)

theorem batch6225_0000 : Machine.batch 9 0 Numbers.base6225 PriceData.ledger6225 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6225_0000) w6225_0001) w6225_0002) w6225_0003) w6225_0004) w6225_0005) w6225_0006) w6225_0007)

private theorem w7063_0000_piece0 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 0=true := by decide +kernel
private theorem w7063_0000_piece1 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 1=true := by decide +kernel
private theorem w7063_0000 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 0=true :=
  (join_windows (step := 48) (j := 0) w7063_0000_piece0 w7063_0000_piece1)

private theorem w7063_0001_piece2 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 2=true := by decide +kernel
private theorem w7063_0001_piece3 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 3=true := by decide +kernel
private theorem w7063_0001 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 1=true :=
  (join_windows (step := 48) (j := 1) w7063_0001_piece2 w7063_0001_piece3)

private theorem w7063_0002_piece4 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 4=true := by decide +kernel
private theorem w7063_0002_piece5 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 5=true := by decide +kernel
private theorem w7063_0002 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 2=true :=
  (join_windows (step := 48) (j := 2) w7063_0002_piece4 w7063_0002_piece5)

private theorem w7063_0003_piece6 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 6=true := by decide +kernel
private theorem w7063_0003_piece7 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 7=true := by decide +kernel
private theorem w7063_0003 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 3=true :=
  (join_windows (step := 48) (j := 3) w7063_0003_piece6 w7063_0003_piece7)

private theorem w7063_0004_piece8 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 8=true := by decide +kernel
private theorem w7063_0004_piece9 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 9=true := by decide +kernel
private theorem w7063_0004 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 4=true :=
  (join_windows (step := 48) (j := 4) w7063_0004_piece8 w7063_0004_piece9)

private theorem w7063_0005_piece10 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 10=true := by decide +kernel
private theorem w7063_0005_piece11 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 11=true := by decide +kernel
private theorem w7063_0005 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 5=true :=
  (join_windows (step := 48) (j := 5) w7063_0005_piece10 w7063_0005_piece11)

private theorem w7063_0006_piece12 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 12=true := by decide +kernel
private theorem w7063_0006_piece13 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 13=true := by decide +kernel
private theorem w7063_0006 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 6=true :=
  (join_windows (step := 48) (j := 6) w7063_0006_piece12 w7063_0006_piece13)

private theorem w7063_0007_piece14 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 14=true := by decide +kernel
private theorem w7063_0007_piece15 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 48 15=true := by decide +kernel
private theorem w7063_0007 : Machine.window 9 0 Numbers.base7063 PriceData.ledger7063 96 7=true :=
  (join_windows (step := 48) (j := 7) w7063_0007_piece14 w7063_0007_piece15)

theorem batch7063_0000 : Machine.batch 9 0 Numbers.base7063 PriceData.ledger7063 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7063_0000) w7063_0001) w7063_0002) w7063_0003) w7063_0004) w7063_0005) w7063_0006) w7063_0007)

private theorem w6185_0000_piece0 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 0=true := by decide +kernel
private theorem w6185_0000_piece1 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 1=true := by decide +kernel
private theorem w6185_0000 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 0=true :=
  (join_windows (step := 48) (j := 0) w6185_0000_piece0 w6185_0000_piece1)

private theorem w6185_0001_piece2 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 2=true := by decide +kernel
private theorem w6185_0001_piece3 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 3=true := by decide +kernel
private theorem w6185_0001 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 1=true :=
  (join_windows (step := 48) (j := 1) w6185_0001_piece2 w6185_0001_piece3)

private theorem w6185_0002_piece4 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 4=true := by decide +kernel
private theorem w6185_0002_piece5 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 5=true := by decide +kernel
private theorem w6185_0002 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 2=true :=
  (join_windows (step := 48) (j := 2) w6185_0002_piece4 w6185_0002_piece5)

private theorem w6185_0003_piece6 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 6=true := by decide +kernel
private theorem w6185_0003_piece7 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 7=true := by decide +kernel
private theorem w6185_0003 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 3=true :=
  (join_windows (step := 48) (j := 3) w6185_0003_piece6 w6185_0003_piece7)

private theorem w6185_0004_piece8 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 8=true := by decide +kernel
private theorem w6185_0004_piece9 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 9=true := by decide +kernel
private theorem w6185_0004 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 4=true :=
  (join_windows (step := 48) (j := 4) w6185_0004_piece8 w6185_0004_piece9)

private theorem w6185_0005_piece10 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 10=true := by decide +kernel
private theorem w6185_0005_piece11 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 11=true := by decide +kernel
private theorem w6185_0005 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 5=true :=
  (join_windows (step := 48) (j := 5) w6185_0005_piece10 w6185_0005_piece11)

private theorem w6185_0006_piece12 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 12=true := by decide +kernel
private theorem w6185_0006_piece13 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 13=true := by decide +kernel
private theorem w6185_0006 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 6=true :=
  (join_windows (step := 48) (j := 6) w6185_0006_piece12 w6185_0006_piece13)

private theorem w6185_0007_piece14 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 14=true := by decide +kernel
private theorem w6185_0007_piece15 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 48 15=true := by decide +kernel
private theorem w6185_0007 : Machine.window 9 0 Numbers.base6185 PriceData.ledger6185 96 7=true :=
  (join_windows (step := 48) (j := 7) w6185_0007_piece14 w6185_0007_piece15)

theorem batch6185_0000 : Machine.batch 9 0 Numbers.base6185 PriceData.ledger6185 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6185_0000) w6185_0001) w6185_0002) w6185_0003) w6185_0004) w6185_0005) w6185_0006) w6185_0007)

private theorem w6988_0000_piece0 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 0=true := by decide +kernel
private theorem w6988_0000_piece1 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 1=true := by decide +kernel
private theorem w6988_0000 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 0=true :=
  (join_windows (step := 48) (j := 0) w6988_0000_piece0 w6988_0000_piece1)

private theorem w6988_0001_piece2 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 2=true := by decide +kernel
private theorem w6988_0001_piece3 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 3=true := by decide +kernel
private theorem w6988_0001 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 1=true :=
  (join_windows (step := 48) (j := 1) w6988_0001_piece2 w6988_0001_piece3)

private theorem w6988_0002_piece4 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 4=true := by decide +kernel
private theorem w6988_0002_piece5 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 5=true := by decide +kernel
private theorem w6988_0002 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 2=true :=
  (join_windows (step := 48) (j := 2) w6988_0002_piece4 w6988_0002_piece5)

private theorem w6988_0003_piece6 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 6=true := by decide +kernel
private theorem w6988_0003_piece7 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 7=true := by decide +kernel
private theorem w6988_0003 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 3=true :=
  (join_windows (step := 48) (j := 3) w6988_0003_piece6 w6988_0003_piece7)

private theorem w6988_0004_piece8 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 8=true := by decide +kernel
private theorem w6988_0004_piece9 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 9=true := by decide +kernel
private theorem w6988_0004 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 4=true :=
  (join_windows (step := 48) (j := 4) w6988_0004_piece8 w6988_0004_piece9)

private theorem w6988_0005_piece10 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 10=true := by decide +kernel
private theorem w6988_0005_piece11 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 11=true := by decide +kernel
private theorem w6988_0005 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 5=true :=
  (join_windows (step := 48) (j := 5) w6988_0005_piece10 w6988_0005_piece11)

private theorem w6988_0006_piece12 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 12=true := by decide +kernel
private theorem w6988_0006_piece13 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 13=true := by decide +kernel
private theorem w6988_0006 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 6=true :=
  (join_windows (step := 48) (j := 6) w6988_0006_piece12 w6988_0006_piece13)

private theorem w6988_0007_piece14 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 14=true := by decide +kernel
private theorem w6988_0007_piece15 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 48 15=true := by decide +kernel
private theorem w6988_0007 : Machine.window 9 0 Numbers.base6988 PriceData.ledger6988 96 7=true :=
  (join_windows (step := 48) (j := 7) w6988_0007_piece14 w6988_0007_piece15)

theorem batch6988_0000 : Machine.batch 9 0 Numbers.base6988 PriceData.ledger6988 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6988_0000) w6988_0001) w6988_0002) w6988_0003) w6988_0004) w6988_0005) w6988_0006) w6988_0007)

private theorem w6189_0000_piece0 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 0=true := by decide +kernel
private theorem w6189_0000_piece1 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 1=true := by decide +kernel
private theorem w6189_0000 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 0=true :=
  (join_windows (step := 48) (j := 0) w6189_0000_piece0 w6189_0000_piece1)

private theorem w6189_0001_piece2 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 2=true := by decide +kernel
private theorem w6189_0001_piece3 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 3=true := by decide +kernel
private theorem w6189_0001 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 1=true :=
  (join_windows (step := 48) (j := 1) w6189_0001_piece2 w6189_0001_piece3)

private theorem w6189_0002_piece4 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 4=true := by decide +kernel
private theorem w6189_0002_piece5 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 5=true := by decide +kernel
private theorem w6189_0002 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 2=true :=
  (join_windows (step := 48) (j := 2) w6189_0002_piece4 w6189_0002_piece5)

private theorem w6189_0003_piece6 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 6=true := by decide +kernel
private theorem w6189_0003_piece7 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 7=true := by decide +kernel
private theorem w6189_0003 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 3=true :=
  (join_windows (step := 48) (j := 3) w6189_0003_piece6 w6189_0003_piece7)

private theorem w6189_0004_piece8 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 8=true := by decide +kernel
private theorem w6189_0004_piece9 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 9=true := by decide +kernel
private theorem w6189_0004 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 4=true :=
  (join_windows (step := 48) (j := 4) w6189_0004_piece8 w6189_0004_piece9)

private theorem w6189_0005_piece10 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 10=true := by decide +kernel
private theorem w6189_0005_piece11 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 11=true := by decide +kernel
private theorem w6189_0005 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 5=true :=
  (join_windows (step := 48) (j := 5) w6189_0005_piece10 w6189_0005_piece11)

private theorem w6189_0006_piece12 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 12=true := by decide +kernel
private theorem w6189_0006_piece13 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 13=true := by decide +kernel
private theorem w6189_0006 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 6=true :=
  (join_windows (step := 48) (j := 6) w6189_0006_piece12 w6189_0006_piece13)

private theorem w6189_0007_piece14 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 14=true := by decide +kernel
private theorem w6189_0007_piece15 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 48 15=true := by decide +kernel
private theorem w6189_0007 : Machine.window 9 0 Numbers.base6189 PriceData.ledger6189 96 7=true :=
  (join_windows (step := 48) (j := 7) w6189_0007_piece14 w6189_0007_piece15)

theorem batch6189_0000 : Machine.batch 9 0 Numbers.base6189 PriceData.ledger6189 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6189_0000) w6189_0001) w6189_0002) w6189_0003) w6189_0004) w6189_0005) w6189_0006) w6189_0007)

private theorem w7065_0000_piece0 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 0=true := by decide +kernel
private theorem w7065_0000_piece1 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 1=true := by decide +kernel
private theorem w7065_0000 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 0=true :=
  (join_windows (step := 48) (j := 0) w7065_0000_piece0 w7065_0000_piece1)

private theorem w7065_0001_piece2 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 2=true := by decide +kernel
private theorem w7065_0001_piece3 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 3=true := by decide +kernel
private theorem w7065_0001 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 1=true :=
  (join_windows (step := 48) (j := 1) w7065_0001_piece2 w7065_0001_piece3)

private theorem w7065_0002_piece4 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 4=true := by decide +kernel
private theorem w7065_0002_piece5 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 5=true := by decide +kernel
private theorem w7065_0002 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 2=true :=
  (join_windows (step := 48) (j := 2) w7065_0002_piece4 w7065_0002_piece5)

private theorem w7065_0003_piece6 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 6=true := by decide +kernel
private theorem w7065_0003_piece7 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 7=true := by decide +kernel
private theorem w7065_0003 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 3=true :=
  (join_windows (step := 48) (j := 3) w7065_0003_piece6 w7065_0003_piece7)

private theorem w7065_0004_piece8 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 8=true := by decide +kernel
private theorem w7065_0004_piece9 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 9=true := by decide +kernel
private theorem w7065_0004 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 4=true :=
  (join_windows (step := 48) (j := 4) w7065_0004_piece8 w7065_0004_piece9)

private theorem w7065_0005_piece10 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 10=true := by decide +kernel
private theorem w7065_0005_piece11 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 11=true := by decide +kernel
private theorem w7065_0005 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 5=true :=
  (join_windows (step := 48) (j := 5) w7065_0005_piece10 w7065_0005_piece11)

private theorem w7065_0006_piece12 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 12=true := by decide +kernel
private theorem w7065_0006_piece13 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 13=true := by decide +kernel
private theorem w7065_0006 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 6=true :=
  (join_windows (step := 48) (j := 6) w7065_0006_piece12 w7065_0006_piece13)

private theorem w7065_0007_piece14 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 14=true := by decide +kernel
private theorem w7065_0007_piece15 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 48 15=true := by decide +kernel
private theorem w7065_0007 : Machine.window 9 0 Numbers.base7065 PriceData.ledger7065 96 7=true :=
  (join_windows (step := 48) (j := 7) w7065_0007_piece14 w7065_0007_piece15)

theorem batch7065_0000 : Machine.batch 9 0 Numbers.base7065 PriceData.ledger7065 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7065_0000) w7065_0001) w7065_0002) w7065_0003) w7065_0004) w7065_0005) w7065_0006) w7065_0007)

private theorem w7008_0000_piece0 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 0=true := by decide +kernel
private theorem w7008_0000_piece1 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 1=true := by decide +kernel
private theorem w7008_0000 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 0=true :=
  (join_windows (step := 48) (j := 0) w7008_0000_piece0 w7008_0000_piece1)

private theorem w7008_0001_piece2 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 2=true := by decide +kernel
private theorem w7008_0001_piece3 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 3=true := by decide +kernel
private theorem w7008_0001 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 1=true :=
  (join_windows (step := 48) (j := 1) w7008_0001_piece2 w7008_0001_piece3)

private theorem w7008_0002_piece4 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 4=true := by decide +kernel
private theorem w7008_0002_piece5 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 5=true := by decide +kernel
private theorem w7008_0002 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 2=true :=
  (join_windows (step := 48) (j := 2) w7008_0002_piece4 w7008_0002_piece5)

private theorem w7008_0003_piece6 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 6=true := by decide +kernel
private theorem w7008_0003_piece7 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 7=true := by decide +kernel
private theorem w7008_0003 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 3=true :=
  (join_windows (step := 48) (j := 3) w7008_0003_piece6 w7008_0003_piece7)

private theorem w7008_0004_piece8 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 8=true := by decide +kernel
private theorem w7008_0004_piece9 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 9=true := by decide +kernel
private theorem w7008_0004 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 4=true :=
  (join_windows (step := 48) (j := 4) w7008_0004_piece8 w7008_0004_piece9)

private theorem w7008_0005_piece10 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 10=true := by decide +kernel
private theorem w7008_0005_piece11 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 11=true := by decide +kernel
private theorem w7008_0005 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 5=true :=
  (join_windows (step := 48) (j := 5) w7008_0005_piece10 w7008_0005_piece11)

private theorem w7008_0006_piece12 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 12=true := by decide +kernel
private theorem w7008_0006_piece13 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 13=true := by decide +kernel
private theorem w7008_0006 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 6=true :=
  (join_windows (step := 48) (j := 6) w7008_0006_piece12 w7008_0006_piece13)

private theorem w7008_0007_piece14 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 14=true := by decide +kernel
private theorem w7008_0007_piece15 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 48 15=true := by decide +kernel
private theorem w7008_0007 : Machine.window 9 0 Numbers.base7008 PriceData.ledger7008 96 7=true :=
  (join_windows (step := 48) (j := 7) w7008_0007_piece14 w7008_0007_piece15)

theorem batch7008_0000 : Machine.batch 9 0 Numbers.base7008 PriceData.ledger7008 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7008_0000) w7008_0001) w7008_0002) w7008_0003) w7008_0004) w7008_0005) w7008_0006) w7008_0007)

private theorem w6191_0000_piece0 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 0=true := by decide +kernel
private theorem w6191_0000_piece1 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 1=true := by decide +kernel
private theorem w6191_0000 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 0=true :=
  (join_windows (step := 48) (j := 0) w6191_0000_piece0 w6191_0000_piece1)

private theorem w6191_0001_piece2 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 2=true := by decide +kernel
private theorem w6191_0001_piece3 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 3=true := by decide +kernel
private theorem w6191_0001 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 1=true :=
  (join_windows (step := 48) (j := 1) w6191_0001_piece2 w6191_0001_piece3)

private theorem w6191_0002_piece4 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 4=true := by decide +kernel
private theorem w6191_0002_piece5 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 5=true := by decide +kernel
private theorem w6191_0002 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 2=true :=
  (join_windows (step := 48) (j := 2) w6191_0002_piece4 w6191_0002_piece5)

private theorem w6191_0003_piece6 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 6=true := by decide +kernel
private theorem w6191_0003_piece7 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 7=true := by decide +kernel
private theorem w6191_0003 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 3=true :=
  (join_windows (step := 48) (j := 3) w6191_0003_piece6 w6191_0003_piece7)

private theorem w6191_0004_piece8 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 8=true := by decide +kernel
private theorem w6191_0004_piece9 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 9=true := by decide +kernel
private theorem w6191_0004 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 4=true :=
  (join_windows (step := 48) (j := 4) w6191_0004_piece8 w6191_0004_piece9)

private theorem w6191_0005_piece10 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 10=true := by decide +kernel
private theorem w6191_0005_piece11 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 11=true := by decide +kernel
private theorem w6191_0005 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 5=true :=
  (join_windows (step := 48) (j := 5) w6191_0005_piece10 w6191_0005_piece11)

private theorem w6191_0006_piece12 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 12=true := by decide +kernel
private theorem w6191_0006_piece13 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 13=true := by decide +kernel
private theorem w6191_0006 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 6=true :=
  (join_windows (step := 48) (j := 6) w6191_0006_piece12 w6191_0006_piece13)

private theorem w6191_0007_piece14 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 14=true := by decide +kernel
private theorem w6191_0007_piece15 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 48 15=true := by decide +kernel
private theorem w6191_0007 : Machine.window 9 0 Numbers.base6191 PriceData.ledger6191 96 7=true :=
  (join_windows (step := 48) (j := 7) w6191_0007_piece14 w6191_0007_piece15)

theorem batch6191_0000 : Machine.batch 9 0 Numbers.base6191 PriceData.ledger6191 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w6191_0000) w6191_0001) w6191_0002) w6191_0003) w6191_0004) w6191_0005) w6191_0006) w6191_0007)

private theorem w7061_0000_piece0 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 0=true := by decide +kernel
private theorem w7061_0000_piece1 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 1=true := by decide +kernel
private theorem w7061_0000 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 0=true :=
  (join_windows (step := 48) (j := 0) w7061_0000_piece0 w7061_0000_piece1)

private theorem w7061_0001_piece2 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 2=true := by decide +kernel
private theorem w7061_0001_piece3 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 3=true := by decide +kernel
private theorem w7061_0001 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 1=true :=
  (join_windows (step := 48) (j := 1) w7061_0001_piece2 w7061_0001_piece3)

private theorem w7061_0002_piece4 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 4=true := by decide +kernel
private theorem w7061_0002_piece5 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 5=true := by decide +kernel
private theorem w7061_0002 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 2=true :=
  (join_windows (step := 48) (j := 2) w7061_0002_piece4 w7061_0002_piece5)

private theorem w7061_0003_piece6 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 6=true := by decide +kernel
private theorem w7061_0003_piece7 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 7=true := by decide +kernel
private theorem w7061_0003 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 3=true :=
  (join_windows (step := 48) (j := 3) w7061_0003_piece6 w7061_0003_piece7)

private theorem w7061_0004_piece8 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 8=true := by decide +kernel
private theorem w7061_0004_piece9 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 9=true := by decide +kernel
private theorem w7061_0004 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 4=true :=
  (join_windows (step := 48) (j := 4) w7061_0004_piece8 w7061_0004_piece9)

private theorem w7061_0005_piece10 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 10=true := by decide +kernel
private theorem w7061_0005_piece11 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 11=true := by decide +kernel
private theorem w7061_0005 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 5=true :=
  (join_windows (step := 48) (j := 5) w7061_0005_piece10 w7061_0005_piece11)

private theorem w7061_0006_piece12 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 12=true := by decide +kernel
private theorem w7061_0006_piece13 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 13=true := by decide +kernel
private theorem w7061_0006 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 6=true :=
  (join_windows (step := 48) (j := 6) w7061_0006_piece12 w7061_0006_piece13)

private theorem w7061_0007_piece14 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 14=true := by decide +kernel
private theorem w7061_0007_piece15 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 48 15=true := by decide +kernel
private theorem w7061_0007 : Machine.window 9 0 Numbers.base7061 PriceData.ledger7061 96 7=true :=
  (join_windows (step := 48) (j := 7) w7061_0007_piece14 w7061_0007_piece15)

theorem batch7061_0000 : Machine.batch 9 0 Numbers.base7061 PriceData.ledger7061 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w7061_0000) w7061_0001) w7061_0002) w7061_0003) w7061_0004) w7061_0005) w7061_0006) w7061_0007)

end Levine.BookPair.IntegerChecks
