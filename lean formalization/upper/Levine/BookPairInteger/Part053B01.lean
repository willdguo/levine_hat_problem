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

private theorem w2058_0000_piece0 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 0=true := by decide +kernel
private theorem w2058_0000_piece1 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 1=true := by decide +kernel
private theorem w2058_0000 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 0=true :=
  (join_windows (step := 48) (j := 0) w2058_0000_piece0 w2058_0000_piece1)

private theorem w2058_0001_piece2 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 2=true := by decide +kernel
private theorem w2058_0001_piece3 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 3=true := by decide +kernel
private theorem w2058_0001 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 1=true :=
  (join_windows (step := 48) (j := 1) w2058_0001_piece2 w2058_0001_piece3)

private theorem w2058_0002_piece4 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 4=true := by decide +kernel
private theorem w2058_0002_piece5 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 5=true := by decide +kernel
private theorem w2058_0002 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 2=true :=
  (join_windows (step := 48) (j := 2) w2058_0002_piece4 w2058_0002_piece5)

private theorem w2058_0003_piece6 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 6=true := by decide +kernel
private theorem w2058_0003_piece7 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 7=true := by decide +kernel
private theorem w2058_0003 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 3=true :=
  (join_windows (step := 48) (j := 3) w2058_0003_piece6 w2058_0003_piece7)

private theorem w2058_0004_piece8 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 8=true := by decide +kernel
private theorem w2058_0004_piece9 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 9=true := by decide +kernel
private theorem w2058_0004 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 4=true :=
  (join_windows (step := 48) (j := 4) w2058_0004_piece8 w2058_0004_piece9)

private theorem w2058_0005_piece10 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 10=true := by decide +kernel
private theorem w2058_0005_piece11 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 11=true := by decide +kernel
private theorem w2058_0005 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 5=true :=
  (join_windows (step := 48) (j := 5) w2058_0005_piece10 w2058_0005_piece11)

private theorem w2058_0006_piece12 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 12=true := by decide +kernel
private theorem w2058_0006_piece13 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 13=true := by decide +kernel
private theorem w2058_0006 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 6=true :=
  (join_windows (step := 48) (j := 6) w2058_0006_piece12 w2058_0006_piece13)

private theorem w2058_0007_piece14 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 14=true := by decide +kernel
private theorem w2058_0007_piece15 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 15=true := by decide +kernel
private theorem w2058_0007 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 7=true :=
  (join_windows (step := 48) (j := 7) w2058_0007_piece14 w2058_0007_piece15)

private theorem w2058_0008_piece16 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 16=true := by decide +kernel
private theorem w2058_0008_piece17 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 17=true := by decide +kernel
private theorem w2058_0008 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 8=true :=
  (join_windows (step := 48) (j := 8) w2058_0008_piece16 w2058_0008_piece17)

private theorem w2058_0009_piece18 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 18=true := by decide +kernel
private theorem w2058_0009_piece19 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 19=true := by decide +kernel
private theorem w2058_0009 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 9=true :=
  (join_windows (step := 48) (j := 9) w2058_0009_piece18 w2058_0009_piece19)

private theorem w2058_0010_piece20 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 20=true := by decide +kernel
private theorem w2058_0010_piece21 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 48 21=true := by decide +kernel
private theorem w2058_0010 : Machine.window 10 0 Numbers.base2058 PriceData.ledger2058 96 10=true :=
  (join_windows (step := 48) (j := 10) w2058_0010_piece20 w2058_0010_piece21)

theorem batch2058_0000 : Machine.batch 10 0 Numbers.base2058 PriceData.ledger2058 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2058_0000) w2058_0001) w2058_0002) w2058_0003) w2058_0004) w2058_0005) w2058_0006) w2058_0007) w2058_0008) w2058_0009) w2058_0010)

private theorem w2052_0000_piece0 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 0=true := by decide +kernel
private theorem w2052_0000_piece1 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 1=true := by decide +kernel
private theorem w2052_0000 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 0=true :=
  (join_windows (step := 48) (j := 0) w2052_0000_piece0 w2052_0000_piece1)

private theorem w2052_0001_piece2 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 2=true := by decide +kernel
private theorem w2052_0001_piece3 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 3=true := by decide +kernel
private theorem w2052_0001 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 1=true :=
  (join_windows (step := 48) (j := 1) w2052_0001_piece2 w2052_0001_piece3)

private theorem w2052_0002_piece4 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 4=true := by decide +kernel
private theorem w2052_0002_piece5 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 5=true := by decide +kernel
private theorem w2052_0002 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 2=true :=
  (join_windows (step := 48) (j := 2) w2052_0002_piece4 w2052_0002_piece5)

private theorem w2052_0003_piece6 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 6=true := by decide +kernel
private theorem w2052_0003_piece7 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 7=true := by decide +kernel
private theorem w2052_0003 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 3=true :=
  (join_windows (step := 48) (j := 3) w2052_0003_piece6 w2052_0003_piece7)

private theorem w2052_0004_piece8 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 8=true := by decide +kernel
private theorem w2052_0004_piece9 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 9=true := by decide +kernel
private theorem w2052_0004 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 4=true :=
  (join_windows (step := 48) (j := 4) w2052_0004_piece8 w2052_0004_piece9)

private theorem w2052_0005_piece10 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 10=true := by decide +kernel
private theorem w2052_0005_piece11 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 11=true := by decide +kernel
private theorem w2052_0005 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 5=true :=
  (join_windows (step := 48) (j := 5) w2052_0005_piece10 w2052_0005_piece11)

private theorem w2052_0006_piece12 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 12=true := by decide +kernel
private theorem w2052_0006_piece13 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 13=true := by decide +kernel
private theorem w2052_0006 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 6=true :=
  (join_windows (step := 48) (j := 6) w2052_0006_piece12 w2052_0006_piece13)

private theorem w2052_0007_piece14 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 14=true := by decide +kernel
private theorem w2052_0007_piece15 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 15=true := by decide +kernel
private theorem w2052_0007 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 7=true :=
  (join_windows (step := 48) (j := 7) w2052_0007_piece14 w2052_0007_piece15)

private theorem w2052_0008_piece16 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 16=true := by decide +kernel
private theorem w2052_0008_piece17 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 17=true := by decide +kernel
private theorem w2052_0008 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 8=true :=
  (join_windows (step := 48) (j := 8) w2052_0008_piece16 w2052_0008_piece17)

private theorem w2052_0009_piece18 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 18=true := by decide +kernel
private theorem w2052_0009_piece19 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 19=true := by decide +kernel
private theorem w2052_0009 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 9=true :=
  (join_windows (step := 48) (j := 9) w2052_0009_piece18 w2052_0009_piece19)

private theorem w2052_0010_piece20 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 20=true := by decide +kernel
private theorem w2052_0010_piece21 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 48 21=true := by decide +kernel
private theorem w2052_0010 : Machine.window 10 0 Numbers.base2052 PriceData.ledger2052 96 10=true :=
  (join_windows (step := 48) (j := 10) w2052_0010_piece20 w2052_0010_piece21)

theorem batch2052_0000 : Machine.batch 10 0 Numbers.base2052 PriceData.ledger2052 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2052_0000) w2052_0001) w2052_0002) w2052_0003) w2052_0004) w2052_0005) w2052_0006) w2052_0007) w2052_0008) w2052_0009) w2052_0010)

private theorem w1964_0000_piece0 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 0=true := by decide +kernel
private theorem w1964_0000_piece1 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 1=true := by decide +kernel
private theorem w1964_0000 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 0=true :=
  (join_windows (step := 48) (j := 0) w1964_0000_piece0 w1964_0000_piece1)

private theorem w1964_0001_piece2 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 2=true := by decide +kernel
private theorem w1964_0001_piece3 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 3=true := by decide +kernel
private theorem w1964_0001 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 1=true :=
  (join_windows (step := 48) (j := 1) w1964_0001_piece2 w1964_0001_piece3)

private theorem w1964_0002_piece4 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 4=true := by decide +kernel
private theorem w1964_0002_piece5 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 5=true := by decide +kernel
private theorem w1964_0002 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 2=true :=
  (join_windows (step := 48) (j := 2) w1964_0002_piece4 w1964_0002_piece5)

private theorem w1964_0003_piece6 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 6=true := by decide +kernel
private theorem w1964_0003_piece7 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 7=true := by decide +kernel
private theorem w1964_0003 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 3=true :=
  (join_windows (step := 48) (j := 3) w1964_0003_piece6 w1964_0003_piece7)

private theorem w1964_0004_piece8 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 8=true := by decide +kernel
private theorem w1964_0004_piece9 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 9=true := by decide +kernel
private theorem w1964_0004 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 4=true :=
  (join_windows (step := 48) (j := 4) w1964_0004_piece8 w1964_0004_piece9)

private theorem w1964_0005_piece10 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 10=true := by decide +kernel
private theorem w1964_0005_piece11 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 11=true := by decide +kernel
private theorem w1964_0005 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 5=true :=
  (join_windows (step := 48) (j := 5) w1964_0005_piece10 w1964_0005_piece11)

private theorem w1964_0006_piece12 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 12=true := by decide +kernel
private theorem w1964_0006_piece13 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 13=true := by decide +kernel
private theorem w1964_0006 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 6=true :=
  (join_windows (step := 48) (j := 6) w1964_0006_piece12 w1964_0006_piece13)

private theorem w1964_0007_piece14 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 14=true := by decide +kernel
private theorem w1964_0007_piece15 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 15=true := by decide +kernel
private theorem w1964_0007 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 7=true :=
  (join_windows (step := 48) (j := 7) w1964_0007_piece14 w1964_0007_piece15)

private theorem w1964_0008_piece16 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 16=true := by decide +kernel
private theorem w1964_0008_piece17 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 17=true := by decide +kernel
private theorem w1964_0008 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 8=true :=
  (join_windows (step := 48) (j := 8) w1964_0008_piece16 w1964_0008_piece17)

private theorem w1964_0009_piece18 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 18=true := by decide +kernel
private theorem w1964_0009_piece19 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 19=true := by decide +kernel
private theorem w1964_0009 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 9=true :=
  (join_windows (step := 48) (j := 9) w1964_0009_piece18 w1964_0009_piece19)

private theorem w1964_0010_piece20 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 20=true := by decide +kernel
private theorem w1964_0010_piece21 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 48 21=true := by decide +kernel
private theorem w1964_0010 : Machine.window 10 0 Numbers.base1964 PriceData.ledger1964 96 10=true :=
  (join_windows (step := 48) (j := 10) w1964_0010_piece20 w1964_0010_piece21)

theorem batch1964_0000 : Machine.batch 10 0 Numbers.base1964 PriceData.ledger1964 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1964_0000) w1964_0001) w1964_0002) w1964_0003) w1964_0004) w1964_0005) w1964_0006) w1964_0007) w1964_0008) w1964_0009) w1964_0010)

private theorem w1965_0000_piece0 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 0=true := by decide +kernel
private theorem w1965_0000_piece1 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 1=true := by decide +kernel
private theorem w1965_0000 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 0=true :=
  (join_windows (step := 48) (j := 0) w1965_0000_piece0 w1965_0000_piece1)

private theorem w1965_0001_piece2 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 2=true := by decide +kernel
private theorem w1965_0001_piece3 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 3=true := by decide +kernel
private theorem w1965_0001 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 1=true :=
  (join_windows (step := 48) (j := 1) w1965_0001_piece2 w1965_0001_piece3)

private theorem w1965_0002_piece4 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 4=true := by decide +kernel
private theorem w1965_0002_piece5 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 5=true := by decide +kernel
private theorem w1965_0002 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 2=true :=
  (join_windows (step := 48) (j := 2) w1965_0002_piece4 w1965_0002_piece5)

private theorem w1965_0003_piece6 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 6=true := by decide +kernel
private theorem w1965_0003_piece7 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 7=true := by decide +kernel
private theorem w1965_0003 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 3=true :=
  (join_windows (step := 48) (j := 3) w1965_0003_piece6 w1965_0003_piece7)

private theorem w1965_0004_piece8 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 8=true := by decide +kernel
private theorem w1965_0004_piece9 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 9=true := by decide +kernel
private theorem w1965_0004 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 4=true :=
  (join_windows (step := 48) (j := 4) w1965_0004_piece8 w1965_0004_piece9)

private theorem w1965_0005_piece10 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 10=true := by decide +kernel
private theorem w1965_0005_piece11 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 11=true := by decide +kernel
private theorem w1965_0005 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 5=true :=
  (join_windows (step := 48) (j := 5) w1965_0005_piece10 w1965_0005_piece11)

private theorem w1965_0006_piece12 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 12=true := by decide +kernel
private theorem w1965_0006_piece13 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 13=true := by decide +kernel
private theorem w1965_0006 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 6=true :=
  (join_windows (step := 48) (j := 6) w1965_0006_piece12 w1965_0006_piece13)

private theorem w1965_0007_piece14 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 14=true := by decide +kernel
private theorem w1965_0007_piece15 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 15=true := by decide +kernel
private theorem w1965_0007 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 7=true :=
  (join_windows (step := 48) (j := 7) w1965_0007_piece14 w1965_0007_piece15)

private theorem w1965_0008_piece16 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 16=true := by decide +kernel
private theorem w1965_0008_piece17 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 17=true := by decide +kernel
private theorem w1965_0008 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 8=true :=
  (join_windows (step := 48) (j := 8) w1965_0008_piece16 w1965_0008_piece17)

private theorem w1965_0009_piece18 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 18=true := by decide +kernel
private theorem w1965_0009_piece19 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 19=true := by decide +kernel
private theorem w1965_0009 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 9=true :=
  (join_windows (step := 48) (j := 9) w1965_0009_piece18 w1965_0009_piece19)

private theorem w1965_0010_piece20 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 20=true := by decide +kernel
private theorem w1965_0010_piece21 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 48 21=true := by decide +kernel
private theorem w1965_0010 : Machine.window 10 0 Numbers.base1965 PriceData.ledger1965 96 10=true :=
  (join_windows (step := 48) (j := 10) w1965_0010_piece20 w1965_0010_piece21)

theorem batch1965_0000 : Machine.batch 10 0 Numbers.base1965 PriceData.ledger1965 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1965_0000) w1965_0001) w1965_0002) w1965_0003) w1965_0004) w1965_0005) w1965_0006) w1965_0007) w1965_0008) w1965_0009) w1965_0010)

private theorem w2070_0000_piece0 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 0=true := by decide +kernel
private theorem w2070_0000_piece1 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 1=true := by decide +kernel
private theorem w2070_0000_piece2 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 2=true := by decide +kernel
private theorem w2070_0000_piece3 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 3=true := by decide +kernel
private theorem w2070_0000 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w2070_0000_piece0 w2070_0000_piece1) (join_windows (step := 24) (j := 1) w2070_0000_piece2 w2070_0000_piece3))

private theorem w2070_0001_piece4 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 4=true := by decide +kernel
private theorem w2070_0001_piece5 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 5=true := by decide +kernel
private theorem w2070_0001_piece6 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 6=true := by decide +kernel
private theorem w2070_0001_piece7 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 7=true := by decide +kernel
private theorem w2070_0001 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w2070_0001_piece4 w2070_0001_piece5) (join_windows (step := 24) (j := 3) w2070_0001_piece6 w2070_0001_piece7))

private theorem w2070_0002_piece8 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 8=true := by decide +kernel
private theorem w2070_0002_piece9 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 9=true := by decide +kernel
private theorem w2070_0002_piece10 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 10=true := by decide +kernel
private theorem w2070_0002_piece11 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 11=true := by decide +kernel
private theorem w2070_0002 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w2070_0002_piece8 w2070_0002_piece9) (join_windows (step := 24) (j := 5) w2070_0002_piece10 w2070_0002_piece11))

private theorem w2070_0003_piece12 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 12=true := by decide +kernel
private theorem w2070_0003_piece13 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 13=true := by decide +kernel
private theorem w2070_0003_piece14 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 14=true := by decide +kernel
private theorem w2070_0003_piece15 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 15=true := by decide +kernel
private theorem w2070_0003 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w2070_0003_piece12 w2070_0003_piece13) (join_windows (step := 24) (j := 7) w2070_0003_piece14 w2070_0003_piece15))

private theorem w2070_0004_piece16 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 16=true := by decide +kernel
private theorem w2070_0004_piece17 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 17=true := by decide +kernel
private theorem w2070_0004_piece18 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 18=true := by decide +kernel
private theorem w2070_0004_piece19 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 19=true := by decide +kernel
private theorem w2070_0004 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w2070_0004_piece16 w2070_0004_piece17) (join_windows (step := 24) (j := 9) w2070_0004_piece18 w2070_0004_piece19))

private theorem w2070_0005_piece20 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 20=true := by decide +kernel
private theorem w2070_0005_piece21 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 21=true := by decide +kernel
private theorem w2070_0005_piece22 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 22=true := by decide +kernel
private theorem w2070_0005_piece23 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 23=true := by decide +kernel
private theorem w2070_0005 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w2070_0005_piece20 w2070_0005_piece21) (join_windows (step := 24) (j := 11) w2070_0005_piece22 w2070_0005_piece23))

private theorem w2070_0006_piece24 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 24=true := by decide +kernel
private theorem w2070_0006_piece25 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 25=true := by decide +kernel
private theorem w2070_0006_piece26 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 26=true := by decide +kernel
private theorem w2070_0006_piece27 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 27=true := by decide +kernel
private theorem w2070_0006 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w2070_0006_piece24 w2070_0006_piece25) (join_windows (step := 24) (j := 13) w2070_0006_piece26 w2070_0006_piece27))

private theorem w2070_0007_piece28 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 28=true := by decide +kernel
private theorem w2070_0007_piece29 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 29=true := by decide +kernel
private theorem w2070_0007_piece30 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 30=true := by decide +kernel
private theorem w2070_0007_piece31 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 31=true := by decide +kernel
private theorem w2070_0007 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w2070_0007_piece28 w2070_0007_piece29) (join_windows (step := 24) (j := 15) w2070_0007_piece30 w2070_0007_piece31))

private theorem w2070_0008_piece32 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 32=true := by decide +kernel
private theorem w2070_0008_piece33 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 33=true := by decide +kernel
private theorem w2070_0008_piece34 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 34=true := by decide +kernel
private theorem w2070_0008_piece35 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 35=true := by decide +kernel
private theorem w2070_0008 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w2070_0008_piece32 w2070_0008_piece33) (join_windows (step := 24) (j := 17) w2070_0008_piece34 w2070_0008_piece35))

private theorem w2070_0009_piece36 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 36=true := by decide +kernel
private theorem w2070_0009_piece37 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 37=true := by decide +kernel
private theorem w2070_0009_piece38 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 38=true := by decide +kernel
private theorem w2070_0009_piece39 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 39=true := by decide +kernel
private theorem w2070_0009 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w2070_0009_piece36 w2070_0009_piece37) (join_windows (step := 24) (j := 19) w2070_0009_piece38 w2070_0009_piece39))

private theorem w2070_0010_piece40 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 40=true := by decide +kernel
private theorem w2070_0010_piece41 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 41=true := by decide +kernel
private theorem w2070_0010_piece42 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 42=true := by decide +kernel
private theorem w2070_0010_piece43 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 43=true := by decide +kernel
private theorem w2070_0010 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w2070_0010_piece40 w2070_0010_piece41) (join_windows (step := 24) (j := 21) w2070_0010_piece42 w2070_0010_piece43))

private theorem w2070_0011_piece44 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 44=true := by decide +kernel
private theorem w2070_0011_piece45 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 45=true := by decide +kernel
private theorem w2070_0011_piece46 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 46=true := by decide +kernel
private theorem w2070_0011_piece47 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 24 47=true := by decide +kernel
private theorem w2070_0011 : Machine.window 11 0 Numbers.base2070 PriceData.ledger2070 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w2070_0011_piece44 w2070_0011_piece45) (join_windows (step := 24) (j := 23) w2070_0011_piece46 w2070_0011_piece47))

theorem batch2070_0000 : Machine.batch 11 0 Numbers.base2070 PriceData.ledger2070 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2070_0000) w2070_0001) w2070_0002) w2070_0003) w2070_0004) w2070_0005) w2070_0006) w2070_0007) w2070_0008) w2070_0009) w2070_0010) w2070_0011)

private theorem w2106_0000_piece0 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 0=true := by decide +kernel
private theorem w2106_0000_piece1 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 1=true := by decide +kernel
private theorem w2106_0000_piece2 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 2=true := by decide +kernel
private theorem w2106_0000_piece3 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 3=true := by decide +kernel
private theorem w2106_0000 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w2106_0000_piece0 w2106_0000_piece1) (join_windows (step := 24) (j := 1) w2106_0000_piece2 w2106_0000_piece3))

private theorem w2106_0001_piece4 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 4=true := by decide +kernel
private theorem w2106_0001_piece5 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 5=true := by decide +kernel
private theorem w2106_0001_piece6 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 6=true := by decide +kernel
private theorem w2106_0001_piece7 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 7=true := by decide +kernel
private theorem w2106_0001 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w2106_0001_piece4 w2106_0001_piece5) (join_windows (step := 24) (j := 3) w2106_0001_piece6 w2106_0001_piece7))

private theorem w2106_0002_piece8 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 8=true := by decide +kernel
private theorem w2106_0002_piece9 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 9=true := by decide +kernel
private theorem w2106_0002_piece10 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 10=true := by decide +kernel
private theorem w2106_0002_piece11 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 11=true := by decide +kernel
private theorem w2106_0002 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w2106_0002_piece8 w2106_0002_piece9) (join_windows (step := 24) (j := 5) w2106_0002_piece10 w2106_0002_piece11))

private theorem w2106_0003_piece12 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 12=true := by decide +kernel
private theorem w2106_0003_piece13 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 13=true := by decide +kernel
private theorem w2106_0003_piece14 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 14=true := by decide +kernel
private theorem w2106_0003_piece15 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 15=true := by decide +kernel
private theorem w2106_0003 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w2106_0003_piece12 w2106_0003_piece13) (join_windows (step := 24) (j := 7) w2106_0003_piece14 w2106_0003_piece15))

private theorem w2106_0004_piece16 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 16=true := by decide +kernel
private theorem w2106_0004_piece17 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 17=true := by decide +kernel
private theorem w2106_0004_piece18 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 18=true := by decide +kernel
private theorem w2106_0004_piece19 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 19=true := by decide +kernel
private theorem w2106_0004 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w2106_0004_piece16 w2106_0004_piece17) (join_windows (step := 24) (j := 9) w2106_0004_piece18 w2106_0004_piece19))

private theorem w2106_0005_piece20 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 20=true := by decide +kernel
private theorem w2106_0005_piece21 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 21=true := by decide +kernel
private theorem w2106_0005_piece22 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 22=true := by decide +kernel
private theorem w2106_0005_piece23 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 23=true := by decide +kernel
private theorem w2106_0005 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w2106_0005_piece20 w2106_0005_piece21) (join_windows (step := 24) (j := 11) w2106_0005_piece22 w2106_0005_piece23))

private theorem w2106_0006_piece24 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 24=true := by decide +kernel
private theorem w2106_0006_piece25 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 25=true := by decide +kernel
private theorem w2106_0006_piece26 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 26=true := by decide +kernel
private theorem w2106_0006_piece27 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 27=true := by decide +kernel
private theorem w2106_0006 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w2106_0006_piece24 w2106_0006_piece25) (join_windows (step := 24) (j := 13) w2106_0006_piece26 w2106_0006_piece27))

private theorem w2106_0007_piece28 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 28=true := by decide +kernel
private theorem w2106_0007_piece29 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 29=true := by decide +kernel
private theorem w2106_0007_piece30 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 30=true := by decide +kernel
private theorem w2106_0007_piece31 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 31=true := by decide +kernel
private theorem w2106_0007 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w2106_0007_piece28 w2106_0007_piece29) (join_windows (step := 24) (j := 15) w2106_0007_piece30 w2106_0007_piece31))

private theorem w2106_0008_piece32 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 32=true := by decide +kernel
private theorem w2106_0008_piece33 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 33=true := by decide +kernel
private theorem w2106_0008_piece34 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 34=true := by decide +kernel
private theorem w2106_0008_piece35 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 35=true := by decide +kernel
private theorem w2106_0008 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w2106_0008_piece32 w2106_0008_piece33) (join_windows (step := 24) (j := 17) w2106_0008_piece34 w2106_0008_piece35))

private theorem w2106_0009_piece36 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 36=true := by decide +kernel
private theorem w2106_0009_piece37 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 37=true := by decide +kernel
private theorem w2106_0009_piece38 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 38=true := by decide +kernel
private theorem w2106_0009_piece39 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 39=true := by decide +kernel
private theorem w2106_0009 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w2106_0009_piece36 w2106_0009_piece37) (join_windows (step := 24) (j := 19) w2106_0009_piece38 w2106_0009_piece39))

private theorem w2106_0010_piece40 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 40=true := by decide +kernel
private theorem w2106_0010_piece41 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 41=true := by decide +kernel
private theorem w2106_0010_piece42 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 42=true := by decide +kernel
private theorem w2106_0010_piece43 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 43=true := by decide +kernel
private theorem w2106_0010 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w2106_0010_piece40 w2106_0010_piece41) (join_windows (step := 24) (j := 21) w2106_0010_piece42 w2106_0010_piece43))

private theorem w2106_0011_piece44 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 44=true := by decide +kernel
private theorem w2106_0011_piece45 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 45=true := by decide +kernel
private theorem w2106_0011_piece46 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 46=true := by decide +kernel
private theorem w2106_0011_piece47 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 24 47=true := by decide +kernel
private theorem w2106_0011 : Machine.window 11 0 Numbers.base2106 PriceData.ledger2106 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w2106_0011_piece44 w2106_0011_piece45) (join_windows (step := 24) (j := 23) w2106_0011_piece46 w2106_0011_piece47))

theorem batch2106_0000 : Machine.batch 11 0 Numbers.base2106 PriceData.ledger2106 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2106_0000) w2106_0001) w2106_0002) w2106_0003) w2106_0004) w2106_0005) w2106_0006) w2106_0007) w2106_0008) w2106_0009) w2106_0010) w2106_0011)

end Levine.BookPair.IntegerChecks
