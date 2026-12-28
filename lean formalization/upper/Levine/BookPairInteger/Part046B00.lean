import Levine.BookPairNumbers.Part046
import Levine.BookPairPriceData.Part046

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

private theorem w1134_0000_piece0 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 0=true := by decide +kernel
private theorem w1134_0000_piece1 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 1=true := by decide +kernel
private theorem w1134_0000 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 0=true :=
  (join_windows (step := 48) (j := 0) w1134_0000_piece0 w1134_0000_piece1)

private theorem w1134_0001_piece2 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 2=true := by decide +kernel
private theorem w1134_0001_piece3 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 3=true := by decide +kernel
private theorem w1134_0001 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 1=true :=
  (join_windows (step := 48) (j := 1) w1134_0001_piece2 w1134_0001_piece3)

private theorem w1134_0002_piece4 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 4=true := by decide +kernel
private theorem w1134_0002_piece5 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 5=true := by decide +kernel
private theorem w1134_0002 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 2=true :=
  (join_windows (step := 48) (j := 2) w1134_0002_piece4 w1134_0002_piece5)

private theorem w1134_0003_piece6 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 6=true := by decide +kernel
private theorem w1134_0003_piece7 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 7=true := by decide +kernel
private theorem w1134_0003 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 3=true :=
  (join_windows (step := 48) (j := 3) w1134_0003_piece6 w1134_0003_piece7)

private theorem w1134_0004_piece8 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 8=true := by decide +kernel
private theorem w1134_0004_piece9 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 9=true := by decide +kernel
private theorem w1134_0004 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 4=true :=
  (join_windows (step := 48) (j := 4) w1134_0004_piece8 w1134_0004_piece9)

private theorem w1134_0005_piece10 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 10=true := by decide +kernel
private theorem w1134_0005_piece11 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 11=true := by decide +kernel
private theorem w1134_0005 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 5=true :=
  (join_windows (step := 48) (j := 5) w1134_0005_piece10 w1134_0005_piece11)

private theorem w1134_0006_piece12 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 12=true := by decide +kernel
private theorem w1134_0006_piece13 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 13=true := by decide +kernel
private theorem w1134_0006 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 6=true :=
  (join_windows (step := 48) (j := 6) w1134_0006_piece12 w1134_0006_piece13)

private theorem w1134_0007_piece14 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 14=true := by decide +kernel
private theorem w1134_0007_piece15 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 48 15=true := by decide +kernel
private theorem w1134_0007 : Machine.window 9 0 Numbers.base1134 PriceData.ledger1134 96 7=true :=
  (join_windows (step := 48) (j := 7) w1134_0007_piece14 w1134_0007_piece15)

theorem batch1134_0000 : Machine.batch 9 0 Numbers.base1134 PriceData.ledger1134 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1134_0000) w1134_0001) w1134_0002) w1134_0003) w1134_0004) w1134_0005) w1134_0006) w1134_0007)

private theorem w1216_0000_piece0 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 0=true := by decide +kernel
private theorem w1216_0000_piece1 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 1=true := by decide +kernel
private theorem w1216_0000 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 0=true :=
  (join_windows (step := 48) (j := 0) w1216_0000_piece0 w1216_0000_piece1)

private theorem w1216_0001_piece2 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 2=true := by decide +kernel
private theorem w1216_0001_piece3 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 3=true := by decide +kernel
private theorem w1216_0001 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 1=true :=
  (join_windows (step := 48) (j := 1) w1216_0001_piece2 w1216_0001_piece3)

private theorem w1216_0002_piece4 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 4=true := by decide +kernel
private theorem w1216_0002_piece5 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 5=true := by decide +kernel
private theorem w1216_0002 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 2=true :=
  (join_windows (step := 48) (j := 2) w1216_0002_piece4 w1216_0002_piece5)

private theorem w1216_0003_piece6 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 6=true := by decide +kernel
private theorem w1216_0003_piece7 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 7=true := by decide +kernel
private theorem w1216_0003 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 3=true :=
  (join_windows (step := 48) (j := 3) w1216_0003_piece6 w1216_0003_piece7)

private theorem w1216_0004_piece8 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 8=true := by decide +kernel
private theorem w1216_0004_piece9 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 9=true := by decide +kernel
private theorem w1216_0004 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 4=true :=
  (join_windows (step := 48) (j := 4) w1216_0004_piece8 w1216_0004_piece9)

private theorem w1216_0005_piece10 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 10=true := by decide +kernel
private theorem w1216_0005_piece11 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 11=true := by decide +kernel
private theorem w1216_0005 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 5=true :=
  (join_windows (step := 48) (j := 5) w1216_0005_piece10 w1216_0005_piece11)

private theorem w1216_0006_piece12 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 12=true := by decide +kernel
private theorem w1216_0006_piece13 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 13=true := by decide +kernel
private theorem w1216_0006 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 6=true :=
  (join_windows (step := 48) (j := 6) w1216_0006_piece12 w1216_0006_piece13)

private theorem w1216_0007_piece14 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 14=true := by decide +kernel
private theorem w1216_0007_piece15 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 48 15=true := by decide +kernel
private theorem w1216_0007 : Machine.window 9 0 Numbers.base1216 PriceData.ledger1216 96 7=true :=
  (join_windows (step := 48) (j := 7) w1216_0007_piece14 w1216_0007_piece15)

theorem batch1216_0000 : Machine.batch 9 0 Numbers.base1216 PriceData.ledger1216 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1216_0000) w1216_0001) w1216_0002) w1216_0003) w1216_0004) w1216_0005) w1216_0006) w1216_0007)

private theorem w1133_0000_piece0 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 0=true := by decide +kernel
private theorem w1133_0000_piece1 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 1=true := by decide +kernel
private theorem w1133_0000 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 0=true :=
  (join_windows (step := 48) (j := 0) w1133_0000_piece0 w1133_0000_piece1)

private theorem w1133_0001_piece2 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 2=true := by decide +kernel
private theorem w1133_0001_piece3 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 3=true := by decide +kernel
private theorem w1133_0001 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 1=true :=
  (join_windows (step := 48) (j := 1) w1133_0001_piece2 w1133_0001_piece3)

private theorem w1133_0002_piece4 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 4=true := by decide +kernel
private theorem w1133_0002_piece5 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 5=true := by decide +kernel
private theorem w1133_0002 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 2=true :=
  (join_windows (step := 48) (j := 2) w1133_0002_piece4 w1133_0002_piece5)

private theorem w1133_0003_piece6 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 6=true := by decide +kernel
private theorem w1133_0003_piece7 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 7=true := by decide +kernel
private theorem w1133_0003 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 3=true :=
  (join_windows (step := 48) (j := 3) w1133_0003_piece6 w1133_0003_piece7)

private theorem w1133_0004_piece8 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 8=true := by decide +kernel
private theorem w1133_0004_piece9 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 9=true := by decide +kernel
private theorem w1133_0004 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 4=true :=
  (join_windows (step := 48) (j := 4) w1133_0004_piece8 w1133_0004_piece9)

private theorem w1133_0005_piece10 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 10=true := by decide +kernel
private theorem w1133_0005_piece11 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 11=true := by decide +kernel
private theorem w1133_0005 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 5=true :=
  (join_windows (step := 48) (j := 5) w1133_0005_piece10 w1133_0005_piece11)

private theorem w1133_0006_piece12 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 12=true := by decide +kernel
private theorem w1133_0006_piece13 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 13=true := by decide +kernel
private theorem w1133_0006 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 6=true :=
  (join_windows (step := 48) (j := 6) w1133_0006_piece12 w1133_0006_piece13)

private theorem w1133_0007_piece14 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 14=true := by decide +kernel
private theorem w1133_0007_piece15 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 15=true := by decide +kernel
private theorem w1133_0007 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 7=true :=
  (join_windows (step := 48) (j := 7) w1133_0007_piece14 w1133_0007_piece15)

private theorem w1133_0008_piece16 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 16=true := by decide +kernel
private theorem w1133_0008_piece17 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 48 17=true := by decide +kernel
private theorem w1133_0008 : Machine.window 9 0 Numbers.base1133 PriceData.ledger1133 96 8=true :=
  (join_windows (step := 48) (j := 8) w1133_0008_piece16 w1133_0008_piece17)

theorem batch1133_0000 : Machine.batch 9 0 Numbers.base1133 PriceData.ledger1133 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1133_0000) w1133_0001) w1133_0002) w1133_0003) w1133_0004) w1133_0005) w1133_0006) w1133_0007) w1133_0008)

private theorem w1215_0000_piece0 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 0=true := by decide +kernel
private theorem w1215_0000_piece1 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 1=true := by decide +kernel
private theorem w1215_0000 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 0=true :=
  (join_windows (step := 48) (j := 0) w1215_0000_piece0 w1215_0000_piece1)

private theorem w1215_0001_piece2 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 2=true := by decide +kernel
private theorem w1215_0001_piece3 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 3=true := by decide +kernel
private theorem w1215_0001 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 1=true :=
  (join_windows (step := 48) (j := 1) w1215_0001_piece2 w1215_0001_piece3)

private theorem w1215_0002_piece4 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 4=true := by decide +kernel
private theorem w1215_0002_piece5 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 5=true := by decide +kernel
private theorem w1215_0002 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 2=true :=
  (join_windows (step := 48) (j := 2) w1215_0002_piece4 w1215_0002_piece5)

private theorem w1215_0003_piece6 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 6=true := by decide +kernel
private theorem w1215_0003_piece7 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 7=true := by decide +kernel
private theorem w1215_0003 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 3=true :=
  (join_windows (step := 48) (j := 3) w1215_0003_piece6 w1215_0003_piece7)

private theorem w1215_0004_piece8 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 8=true := by decide +kernel
private theorem w1215_0004_piece9 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 9=true := by decide +kernel
private theorem w1215_0004 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 4=true :=
  (join_windows (step := 48) (j := 4) w1215_0004_piece8 w1215_0004_piece9)

private theorem w1215_0005_piece10 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 10=true := by decide +kernel
private theorem w1215_0005_piece11 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 11=true := by decide +kernel
private theorem w1215_0005 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 5=true :=
  (join_windows (step := 48) (j := 5) w1215_0005_piece10 w1215_0005_piece11)

private theorem w1215_0006_piece12 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 12=true := by decide +kernel
private theorem w1215_0006_piece13 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 13=true := by decide +kernel
private theorem w1215_0006 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 6=true :=
  (join_windows (step := 48) (j := 6) w1215_0006_piece12 w1215_0006_piece13)

private theorem w1215_0007_piece14 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 14=true := by decide +kernel
private theorem w1215_0007_piece15 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 15=true := by decide +kernel
private theorem w1215_0007 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 7=true :=
  (join_windows (step := 48) (j := 7) w1215_0007_piece14 w1215_0007_piece15)

private theorem w1215_0008_piece16 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 16=true := by decide +kernel
private theorem w1215_0008_piece17 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 48 17=true := by decide +kernel
private theorem w1215_0008 : Machine.window 9 0 Numbers.base1215 PriceData.ledger1215 96 8=true :=
  (join_windows (step := 48) (j := 8) w1215_0008_piece16 w1215_0008_piece17)

theorem batch1215_0000 : Machine.batch 9 0 Numbers.base1215 PriceData.ledger1215 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1215_0000) w1215_0001) w1215_0002) w1215_0003) w1215_0004) w1215_0005) w1215_0006) w1215_0007) w1215_0008)

private theorem w1164_0000_piece0 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 0=true := by decide +kernel
private theorem w1164_0000_piece1 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 1=true := by decide +kernel
private theorem w1164_0000 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 0=true :=
  (join_windows (step := 48) (j := 0) w1164_0000_piece0 w1164_0000_piece1)

private theorem w1164_0001_piece2 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 2=true := by decide +kernel
private theorem w1164_0001_piece3 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 3=true := by decide +kernel
private theorem w1164_0001 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 1=true :=
  (join_windows (step := 48) (j := 1) w1164_0001_piece2 w1164_0001_piece3)

private theorem w1164_0002_piece4 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 4=true := by decide +kernel
private theorem w1164_0002_piece5 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 5=true := by decide +kernel
private theorem w1164_0002 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 2=true :=
  (join_windows (step := 48) (j := 2) w1164_0002_piece4 w1164_0002_piece5)

private theorem w1164_0003_piece6 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 6=true := by decide +kernel
private theorem w1164_0003_piece7 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 7=true := by decide +kernel
private theorem w1164_0003 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 3=true :=
  (join_windows (step := 48) (j := 3) w1164_0003_piece6 w1164_0003_piece7)

private theorem w1164_0004_piece8 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 8=true := by decide +kernel
private theorem w1164_0004_piece9 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 9=true := by decide +kernel
private theorem w1164_0004 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 4=true :=
  (join_windows (step := 48) (j := 4) w1164_0004_piece8 w1164_0004_piece9)

private theorem w1164_0005_piece10 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 10=true := by decide +kernel
private theorem w1164_0005_piece11 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 11=true := by decide +kernel
private theorem w1164_0005 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 5=true :=
  (join_windows (step := 48) (j := 5) w1164_0005_piece10 w1164_0005_piece11)

private theorem w1164_0006_piece12 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 12=true := by decide +kernel
private theorem w1164_0006_piece13 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 13=true := by decide +kernel
private theorem w1164_0006 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 6=true :=
  (join_windows (step := 48) (j := 6) w1164_0006_piece12 w1164_0006_piece13)

private theorem w1164_0007_piece14 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 14=true := by decide +kernel
private theorem w1164_0007_piece15 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 15=true := by decide +kernel
private theorem w1164_0007 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 7=true :=
  (join_windows (step := 48) (j := 7) w1164_0007_piece14 w1164_0007_piece15)

private theorem w1164_0008_piece16 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 16=true := by decide +kernel
private theorem w1164_0008_piece17 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 48 17=true := by decide +kernel
private theorem w1164_0008 : Machine.window 9 0 Numbers.base1164 PriceData.ledger1164 96 8=true :=
  (join_windows (step := 48) (j := 8) w1164_0008_piece16 w1164_0008_piece17)

theorem batch1164_0000 : Machine.batch 9 0 Numbers.base1164 PriceData.ledger1164 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1164_0000) w1164_0001) w1164_0002) w1164_0003) w1164_0004) w1164_0005) w1164_0006) w1164_0007) w1164_0008)

private theorem w1137_0000_piece0 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 0=true := by decide +kernel
private theorem w1137_0000_piece1 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 1=true := by decide +kernel
private theorem w1137_0000 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 0=true :=
  (join_windows (step := 48) (j := 0) w1137_0000_piece0 w1137_0000_piece1)

private theorem w1137_0001_piece2 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 2=true := by decide +kernel
private theorem w1137_0001_piece3 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 3=true := by decide +kernel
private theorem w1137_0001 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 1=true :=
  (join_windows (step := 48) (j := 1) w1137_0001_piece2 w1137_0001_piece3)

private theorem w1137_0002_piece4 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 4=true := by decide +kernel
private theorem w1137_0002_piece5 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 5=true := by decide +kernel
private theorem w1137_0002 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 2=true :=
  (join_windows (step := 48) (j := 2) w1137_0002_piece4 w1137_0002_piece5)

private theorem w1137_0003_piece6 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 6=true := by decide +kernel
private theorem w1137_0003_piece7 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 7=true := by decide +kernel
private theorem w1137_0003 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 3=true :=
  (join_windows (step := 48) (j := 3) w1137_0003_piece6 w1137_0003_piece7)

private theorem w1137_0004_piece8 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 8=true := by decide +kernel
private theorem w1137_0004_piece9 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 9=true := by decide +kernel
private theorem w1137_0004 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 4=true :=
  (join_windows (step := 48) (j := 4) w1137_0004_piece8 w1137_0004_piece9)

private theorem w1137_0005_piece10 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 10=true := by decide +kernel
private theorem w1137_0005_piece11 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 11=true := by decide +kernel
private theorem w1137_0005 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 5=true :=
  (join_windows (step := 48) (j := 5) w1137_0005_piece10 w1137_0005_piece11)

private theorem w1137_0006_piece12 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 12=true := by decide +kernel
private theorem w1137_0006_piece13 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 13=true := by decide +kernel
private theorem w1137_0006 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 6=true :=
  (join_windows (step := 48) (j := 6) w1137_0006_piece12 w1137_0006_piece13)

private theorem w1137_0007_piece14 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 14=true := by decide +kernel
private theorem w1137_0007_piece15 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 15=true := by decide +kernel
private theorem w1137_0007 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 7=true :=
  (join_windows (step := 48) (j := 7) w1137_0007_piece14 w1137_0007_piece15)

private theorem w1137_0008_piece16 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 16=true := by decide +kernel
private theorem w1137_0008_piece17 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 17=true := by decide +kernel
private theorem w1137_0008 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 8=true :=
  (join_windows (step := 48) (j := 8) w1137_0008_piece16 w1137_0008_piece17)

private theorem w1137_0009_piece18 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 18=true := by decide +kernel
private theorem w1137_0009_piece19 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 48 19=true := by decide +kernel
private theorem w1137_0009 : Machine.window 9 0 Numbers.base1137 PriceData.ledger1137 96 9=true :=
  (join_windows (step := 48) (j := 9) w1137_0009_piece18 w1137_0009_piece19)

theorem batch1137_0000 : Machine.batch 9 0 Numbers.base1137 PriceData.ledger1137 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1137_0000) w1137_0001) w1137_0002) w1137_0003) w1137_0004) w1137_0005) w1137_0006) w1137_0007) w1137_0008) w1137_0009)

private theorem w1203_0000_piece0 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 0=true := by decide +kernel
private theorem w1203_0000_piece1 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 1=true := by decide +kernel
private theorem w1203_0000 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 0=true :=
  (join_windows (step := 48) (j := 0) w1203_0000_piece0 w1203_0000_piece1)

private theorem w1203_0001_piece2 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 2=true := by decide +kernel
private theorem w1203_0001_piece3 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 3=true := by decide +kernel
private theorem w1203_0001 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 1=true :=
  (join_windows (step := 48) (j := 1) w1203_0001_piece2 w1203_0001_piece3)

private theorem w1203_0002_piece4 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 4=true := by decide +kernel
private theorem w1203_0002_piece5 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 5=true := by decide +kernel
private theorem w1203_0002 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 2=true :=
  (join_windows (step := 48) (j := 2) w1203_0002_piece4 w1203_0002_piece5)

private theorem w1203_0003_piece6 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 6=true := by decide +kernel
private theorem w1203_0003_piece7 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 7=true := by decide +kernel
private theorem w1203_0003 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 3=true :=
  (join_windows (step := 48) (j := 3) w1203_0003_piece6 w1203_0003_piece7)

private theorem w1203_0004_piece8 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 8=true := by decide +kernel
private theorem w1203_0004_piece9 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 9=true := by decide +kernel
private theorem w1203_0004 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 4=true :=
  (join_windows (step := 48) (j := 4) w1203_0004_piece8 w1203_0004_piece9)

private theorem w1203_0005_piece10 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 10=true := by decide +kernel
private theorem w1203_0005_piece11 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 11=true := by decide +kernel
private theorem w1203_0005 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 5=true :=
  (join_windows (step := 48) (j := 5) w1203_0005_piece10 w1203_0005_piece11)

private theorem w1203_0006_piece12 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 12=true := by decide +kernel
private theorem w1203_0006_piece13 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 13=true := by decide +kernel
private theorem w1203_0006 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 6=true :=
  (join_windows (step := 48) (j := 6) w1203_0006_piece12 w1203_0006_piece13)

private theorem w1203_0007_piece14 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 14=true := by decide +kernel
private theorem w1203_0007_piece15 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 15=true := by decide +kernel
private theorem w1203_0007 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 7=true :=
  (join_windows (step := 48) (j := 7) w1203_0007_piece14 w1203_0007_piece15)

private theorem w1203_0008_piece16 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 16=true := by decide +kernel
private theorem w1203_0008_piece17 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 17=true := by decide +kernel
private theorem w1203_0008 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 8=true :=
  (join_windows (step := 48) (j := 8) w1203_0008_piece16 w1203_0008_piece17)

private theorem w1203_0009_piece18 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 18=true := by decide +kernel
private theorem w1203_0009_piece19 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 48 19=true := by decide +kernel
private theorem w1203_0009 : Machine.window 9 0 Numbers.base1203 PriceData.ledger1203 96 9=true :=
  (join_windows (step := 48) (j := 9) w1203_0009_piece18 w1203_0009_piece19)

theorem batch1203_0000 : Machine.batch 9 0 Numbers.base1203 PriceData.ledger1203 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1203_0000) w1203_0001) w1203_0002) w1203_0003) w1203_0004) w1203_0005) w1203_0006) w1203_0007) w1203_0008) w1203_0009)

private theorem w1141_0000_piece0 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 0=true := by decide +kernel
private theorem w1141_0000_piece1 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 1=true := by decide +kernel
private theorem w1141_0000 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 0=true :=
  (join_windows (step := 48) (j := 0) w1141_0000_piece0 w1141_0000_piece1)

private theorem w1141_0001_piece2 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 2=true := by decide +kernel
private theorem w1141_0001_piece3 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 3=true := by decide +kernel
private theorem w1141_0001 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 1=true :=
  (join_windows (step := 48) (j := 1) w1141_0001_piece2 w1141_0001_piece3)

private theorem w1141_0002_piece4 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 4=true := by decide +kernel
private theorem w1141_0002_piece5 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 5=true := by decide +kernel
private theorem w1141_0002 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 2=true :=
  (join_windows (step := 48) (j := 2) w1141_0002_piece4 w1141_0002_piece5)

private theorem w1141_0003_piece6 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 6=true := by decide +kernel
private theorem w1141_0003_piece7 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 7=true := by decide +kernel
private theorem w1141_0003 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 3=true :=
  (join_windows (step := 48) (j := 3) w1141_0003_piece6 w1141_0003_piece7)

private theorem w1141_0004_piece8 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 8=true := by decide +kernel
private theorem w1141_0004_piece9 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 9=true := by decide +kernel
private theorem w1141_0004 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 4=true :=
  (join_windows (step := 48) (j := 4) w1141_0004_piece8 w1141_0004_piece9)

private theorem w1141_0005_piece10 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 10=true := by decide +kernel
private theorem w1141_0005_piece11 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 11=true := by decide +kernel
private theorem w1141_0005 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 5=true :=
  (join_windows (step := 48) (j := 5) w1141_0005_piece10 w1141_0005_piece11)

private theorem w1141_0006_piece12 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 12=true := by decide +kernel
private theorem w1141_0006_piece13 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 13=true := by decide +kernel
private theorem w1141_0006 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 6=true :=
  (join_windows (step := 48) (j := 6) w1141_0006_piece12 w1141_0006_piece13)

private theorem w1141_0007_piece14 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 14=true := by decide +kernel
private theorem w1141_0007_piece15 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 15=true := by decide +kernel
private theorem w1141_0007 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 7=true :=
  (join_windows (step := 48) (j := 7) w1141_0007_piece14 w1141_0007_piece15)

private theorem w1141_0008_piece16 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 16=true := by decide +kernel
private theorem w1141_0008_piece17 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 17=true := by decide +kernel
private theorem w1141_0008 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 8=true :=
  (join_windows (step := 48) (j := 8) w1141_0008_piece16 w1141_0008_piece17)

private theorem w1141_0009_piece18 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 18=true := by decide +kernel
private theorem w1141_0009_piece19 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 48 19=true := by decide +kernel
private theorem w1141_0009 : Machine.window 9 0 Numbers.base1141 PriceData.ledger1141 96 9=true :=
  (join_windows (step := 48) (j := 9) w1141_0009_piece18 w1141_0009_piece19)

theorem batch1141_0000 : Machine.batch 9 0 Numbers.base1141 PriceData.ledger1141 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1141_0000) w1141_0001) w1141_0002) w1141_0003) w1141_0004) w1141_0005) w1141_0006) w1141_0007) w1141_0008) w1141_0009)

end Levine.BookPair.IntegerChecks
