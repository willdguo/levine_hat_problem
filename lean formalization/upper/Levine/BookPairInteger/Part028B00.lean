import Levine.BookPairNumbers.Part028
import Levine.BookPairPriceData.Part028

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

private theorem w0207_0000_piece0 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 0=true := by decide +kernel
private theorem w0207_0000_piece1 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 1=true := by decide +kernel
private theorem w0207_0000 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 0=true :=
  (join_windows (step := 48) (j := 0) w0207_0000_piece0 w0207_0000_piece1)

private theorem w0207_0001_piece2 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 2=true := by decide +kernel
private theorem w0207_0001_piece3 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 3=true := by decide +kernel
private theorem w0207_0001 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 1=true :=
  (join_windows (step := 48) (j := 1) w0207_0001_piece2 w0207_0001_piece3)

private theorem w0207_0002_piece4 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 4=true := by decide +kernel
private theorem w0207_0002_piece5 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 5=true := by decide +kernel
private theorem w0207_0002 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 2=true :=
  (join_windows (step := 48) (j := 2) w0207_0002_piece4 w0207_0002_piece5)

private theorem w0207_0003_piece6 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 6=true := by decide +kernel
private theorem w0207_0003_piece7 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 7=true := by decide +kernel
private theorem w0207_0003 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 3=true :=
  (join_windows (step := 48) (j := 3) w0207_0003_piece6 w0207_0003_piece7)

private theorem w0207_0004_piece8 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 8=true := by decide +kernel
private theorem w0207_0004_piece9 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 9=true := by decide +kernel
private theorem w0207_0004 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 4=true :=
  (join_windows (step := 48) (j := 4) w0207_0004_piece8 w0207_0004_piece9)

private theorem w0207_0005_piece10 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 10=true := by decide +kernel
private theorem w0207_0005_piece11 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 11=true := by decide +kernel
private theorem w0207_0005 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 5=true :=
  (join_windows (step := 48) (j := 5) w0207_0005_piece10 w0207_0005_piece11)

private theorem w0207_0006_piece12 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 12=true := by decide +kernel
private theorem w0207_0006_piece13 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 13=true := by decide +kernel
private theorem w0207_0006 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 6=true :=
  (join_windows (step := 48) (j := 6) w0207_0006_piece12 w0207_0006_piece13)

private theorem w0207_0007_piece14 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 14=true := by decide +kernel
private theorem w0207_0007_piece15 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 15=true := by decide +kernel
private theorem w0207_0007 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 7=true :=
  (join_windows (step := 48) (j := 7) w0207_0007_piece14 w0207_0007_piece15)

private theorem w0207_0008_piece16 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 16=true := by decide +kernel
private theorem w0207_0008_piece17 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 48 17=true := by decide +kernel
private theorem w0207_0008 : Machine.window 9 0 Numbers.base0207 PriceData.ledger0207 96 8=true :=
  (join_windows (step := 48) (j := 8) w0207_0008_piece16 w0207_0008_piece17)

theorem batch0207_0000 : Machine.batch 9 0 Numbers.base0207 PriceData.ledger0207 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0207_0000) w0207_0001) w0207_0002) w0207_0003) w0207_0004) w0207_0005) w0207_0006) w0207_0007) w0207_0008)

private theorem w0208_0000_piece0 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 0=true := by decide +kernel
private theorem w0208_0000_piece1 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 1=true := by decide +kernel
private theorem w0208_0000 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 0=true :=
  (join_windows (step := 48) (j := 0) w0208_0000_piece0 w0208_0000_piece1)

private theorem w0208_0001_piece2 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 2=true := by decide +kernel
private theorem w0208_0001_piece3 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 3=true := by decide +kernel
private theorem w0208_0001 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 1=true :=
  (join_windows (step := 48) (j := 1) w0208_0001_piece2 w0208_0001_piece3)

private theorem w0208_0002_piece4 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 4=true := by decide +kernel
private theorem w0208_0002_piece5 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 5=true := by decide +kernel
private theorem w0208_0002 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 2=true :=
  (join_windows (step := 48) (j := 2) w0208_0002_piece4 w0208_0002_piece5)

private theorem w0208_0003_piece6 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 6=true := by decide +kernel
private theorem w0208_0003_piece7 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 7=true := by decide +kernel
private theorem w0208_0003 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 3=true :=
  (join_windows (step := 48) (j := 3) w0208_0003_piece6 w0208_0003_piece7)

private theorem w0208_0004_piece8 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 8=true := by decide +kernel
private theorem w0208_0004_piece9 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 9=true := by decide +kernel
private theorem w0208_0004 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 4=true :=
  (join_windows (step := 48) (j := 4) w0208_0004_piece8 w0208_0004_piece9)

private theorem w0208_0005_piece10 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 10=true := by decide +kernel
private theorem w0208_0005_piece11 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 11=true := by decide +kernel
private theorem w0208_0005 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 5=true :=
  (join_windows (step := 48) (j := 5) w0208_0005_piece10 w0208_0005_piece11)

private theorem w0208_0006_piece12 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 12=true := by decide +kernel
private theorem w0208_0006_piece13 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 13=true := by decide +kernel
private theorem w0208_0006 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 6=true :=
  (join_windows (step := 48) (j := 6) w0208_0006_piece12 w0208_0006_piece13)

private theorem w0208_0007_piece14 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 14=true := by decide +kernel
private theorem w0208_0007_piece15 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 15=true := by decide +kernel
private theorem w0208_0007 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 7=true :=
  (join_windows (step := 48) (j := 7) w0208_0007_piece14 w0208_0007_piece15)

private theorem w0208_0008_piece16 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 16=true := by decide +kernel
private theorem w0208_0008_piece17 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 17=true := by decide +kernel
private theorem w0208_0008 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 8=true :=
  (join_windows (step := 48) (j := 8) w0208_0008_piece16 w0208_0008_piece17)

private theorem w0208_0009_piece18 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 18=true := by decide +kernel
private theorem w0208_0009_piece19 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 48 19=true := by decide +kernel
private theorem w0208_0009 : Machine.window 10 0 Numbers.base0208 PriceData.ledger0208 96 9=true :=
  (join_windows (step := 48) (j := 9) w0208_0009_piece18 w0208_0009_piece19)

theorem batch0208_0000 : Machine.batch 10 0 Numbers.base0208 PriceData.ledger0208 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0208_0000) w0208_0001) w0208_0002) w0208_0003) w0208_0004) w0208_0005) w0208_0006) w0208_0007) w0208_0008) w0208_0009)

private theorem w0210_0000_piece0 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 0=true := by decide +kernel
private theorem w0210_0000_piece1 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 1=true := by decide +kernel
private theorem w0210_0000 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 0=true :=
  (join_windows (step := 48) (j := 0) w0210_0000_piece0 w0210_0000_piece1)

private theorem w0210_0001_piece2 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 2=true := by decide +kernel
private theorem w0210_0001_piece3 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 3=true := by decide +kernel
private theorem w0210_0001 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 1=true :=
  (join_windows (step := 48) (j := 1) w0210_0001_piece2 w0210_0001_piece3)

private theorem w0210_0002_piece4 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 4=true := by decide +kernel
private theorem w0210_0002_piece5 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 5=true := by decide +kernel
private theorem w0210_0002 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 2=true :=
  (join_windows (step := 48) (j := 2) w0210_0002_piece4 w0210_0002_piece5)

private theorem w0210_0003_piece6 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 6=true := by decide +kernel
private theorem w0210_0003_piece7 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 7=true := by decide +kernel
private theorem w0210_0003 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 3=true :=
  (join_windows (step := 48) (j := 3) w0210_0003_piece6 w0210_0003_piece7)

private theorem w0210_0004_piece8 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 8=true := by decide +kernel
private theorem w0210_0004_piece9 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 9=true := by decide +kernel
private theorem w0210_0004 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 4=true :=
  (join_windows (step := 48) (j := 4) w0210_0004_piece8 w0210_0004_piece9)

private theorem w0210_0005_piece10 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 10=true := by decide +kernel
private theorem w0210_0005_piece11 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 11=true := by decide +kernel
private theorem w0210_0005 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 5=true :=
  (join_windows (step := 48) (j := 5) w0210_0005_piece10 w0210_0005_piece11)

private theorem w0210_0006_piece12 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 12=true := by decide +kernel
private theorem w0210_0006_piece13 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 13=true := by decide +kernel
private theorem w0210_0006 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 6=true :=
  (join_windows (step := 48) (j := 6) w0210_0006_piece12 w0210_0006_piece13)

private theorem w0210_0007_piece14 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 14=true := by decide +kernel
private theorem w0210_0007_piece15 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 15=true := by decide +kernel
private theorem w0210_0007 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 7=true :=
  (join_windows (step := 48) (j := 7) w0210_0007_piece14 w0210_0007_piece15)

private theorem w0210_0008_piece16 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 16=true := by decide +kernel
private theorem w0210_0008_piece17 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 17=true := by decide +kernel
private theorem w0210_0008 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 8=true :=
  (join_windows (step := 48) (j := 8) w0210_0008_piece16 w0210_0008_piece17)

private theorem w0210_0009_piece18 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 18=true := by decide +kernel
private theorem w0210_0009_piece19 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 19=true := by decide +kernel
private theorem w0210_0009 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 9=true :=
  (join_windows (step := 48) (j := 9) w0210_0009_piece18 w0210_0009_piece19)

private theorem w0210_0010_piece20 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 20=true := by decide +kernel
private theorem w0210_0010_piece21 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 21=true := by decide +kernel
private theorem w0210_0010 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 10=true :=
  (join_windows (step := 48) (j := 10) w0210_0010_piece20 w0210_0010_piece21)

private theorem w0210_0011_piece22 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 22=true := by decide +kernel
private theorem w0210_0011_piece23 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 48 23=true := by decide +kernel
private theorem w0210_0011 : Machine.window 10 0 Numbers.base0210 PriceData.ledger0210 96 11=true :=
  (join_windows (step := 48) (j := 11) w0210_0011_piece22 w0210_0011_piece23)

theorem batch0210_0000 : Machine.batch 10 0 Numbers.base0210 PriceData.ledger0210 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0210_0000) w0210_0001) w0210_0002) w0210_0003) w0210_0004) w0210_0005) w0210_0006) w0210_0007) w0210_0008) w0210_0009) w0210_0010) w0210_0011)

private theorem w0209_0000_piece0 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 0=true := by decide +kernel
private theorem w0209_0000_piece1 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 1=true := by decide +kernel
private theorem w0209_0000 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 0=true :=
  (join_windows (step := 48) (j := 0) w0209_0000_piece0 w0209_0000_piece1)

private theorem w0209_0001_piece2 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 2=true := by decide +kernel
private theorem w0209_0001_piece3 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 3=true := by decide +kernel
private theorem w0209_0001 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 1=true :=
  (join_windows (step := 48) (j := 1) w0209_0001_piece2 w0209_0001_piece3)

private theorem w0209_0002_piece4 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 4=true := by decide +kernel
private theorem w0209_0002_piece5 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 5=true := by decide +kernel
private theorem w0209_0002 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 2=true :=
  (join_windows (step := 48) (j := 2) w0209_0002_piece4 w0209_0002_piece5)

private theorem w0209_0003_piece6 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 6=true := by decide +kernel
private theorem w0209_0003_piece7 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 7=true := by decide +kernel
private theorem w0209_0003 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 3=true :=
  (join_windows (step := 48) (j := 3) w0209_0003_piece6 w0209_0003_piece7)

private theorem w0209_0004_piece8 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 8=true := by decide +kernel
private theorem w0209_0004_piece9 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 9=true := by decide +kernel
private theorem w0209_0004 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 4=true :=
  (join_windows (step := 48) (j := 4) w0209_0004_piece8 w0209_0004_piece9)

private theorem w0209_0005_piece10 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 10=true := by decide +kernel
private theorem w0209_0005_piece11 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 11=true := by decide +kernel
private theorem w0209_0005 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 5=true :=
  (join_windows (step := 48) (j := 5) w0209_0005_piece10 w0209_0005_piece11)

private theorem w0209_0006_piece12 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 12=true := by decide +kernel
private theorem w0209_0006_piece13 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 13=true := by decide +kernel
private theorem w0209_0006 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 6=true :=
  (join_windows (step := 48) (j := 6) w0209_0006_piece12 w0209_0006_piece13)

private theorem w0209_0007_piece14 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 14=true := by decide +kernel
private theorem w0209_0007_piece15 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 15=true := by decide +kernel
private theorem w0209_0007 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 7=true :=
  (join_windows (step := 48) (j := 7) w0209_0007_piece14 w0209_0007_piece15)

private theorem w0209_0008_piece16 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 16=true := by decide +kernel
private theorem w0209_0008_piece17 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 17=true := by decide +kernel
private theorem w0209_0008 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 8=true :=
  (join_windows (step := 48) (j := 8) w0209_0008_piece16 w0209_0008_piece17)

private theorem w0209_0009_piece18 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 18=true := by decide +kernel
private theorem w0209_0009_piece19 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 19=true := by decide +kernel
private theorem w0209_0009 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 9=true :=
  (join_windows (step := 48) (j := 9) w0209_0009_piece18 w0209_0009_piece19)

private theorem w0209_0010_piece20 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 20=true := by decide +kernel
private theorem w0209_0010_piece21 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 21=true := by decide +kernel
private theorem w0209_0010 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 10=true :=
  (join_windows (step := 48) (j := 10) w0209_0010_piece20 w0209_0010_piece21)

private theorem w0209_0011_piece22 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 22=true := by decide +kernel
private theorem w0209_0011_piece23 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 23=true := by decide +kernel
private theorem w0209_0011 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 11=true :=
  (join_windows (step := 48) (j := 11) w0209_0011_piece22 w0209_0011_piece23)

private theorem w0209_0012_piece24 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 24=true := by decide +kernel
private theorem w0209_0012_piece25 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 25=true := by decide +kernel
private theorem w0209_0012 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 12=true :=
  (join_windows (step := 48) (j := 12) w0209_0012_piece24 w0209_0012_piece25)

private theorem w0209_0013_piece26 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 26=true := by decide +kernel
private theorem w0209_0013_piece27 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 27=true := by decide +kernel
private theorem w0209_0013 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 13=true :=
  (join_windows (step := 48) (j := 13) w0209_0013_piece26 w0209_0013_piece27)

private theorem w0209_0014_piece28 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 28=true := by decide +kernel
private theorem w0209_0014_piece29 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 48 29=true := by decide +kernel
private theorem w0209_0014 : Machine.window 9 0 Numbers.base0209 PriceData.ledger0209 96 14=true :=
  (join_windows (step := 48) (j := 14) w0209_0014_piece28 w0209_0014_piece29)

theorem batch0209_0000 : Machine.batch 9 0 Numbers.base0209 PriceData.ledger0209 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0209_0000) w0209_0001) w0209_0002) w0209_0003) w0209_0004) w0209_0005) w0209_0006) w0209_0007) w0209_0008) w0209_0009) w0209_0010) w0209_0011) w0209_0012) w0209_0013) w0209_0014)

private theorem w0206_0000_piece0 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 0=true := by decide +kernel
private theorem w0206_0000_piece1 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 1=true := by decide +kernel
private theorem w0206_0000 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 0=true :=
  (join_windows (step := 48) (j := 0) w0206_0000_piece0 w0206_0000_piece1)

private theorem w0206_0001_piece2 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 2=true := by decide +kernel
private theorem w0206_0001_piece3 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 3=true := by decide +kernel
private theorem w0206_0001 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 1=true :=
  (join_windows (step := 48) (j := 1) w0206_0001_piece2 w0206_0001_piece3)

private theorem w0206_0002_piece4 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 4=true := by decide +kernel
private theorem w0206_0002_piece5 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 5=true := by decide +kernel
private theorem w0206_0002 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 2=true :=
  (join_windows (step := 48) (j := 2) w0206_0002_piece4 w0206_0002_piece5)

private theorem w0206_0003_piece6 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 6=true := by decide +kernel
private theorem w0206_0003_piece7 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 7=true := by decide +kernel
private theorem w0206_0003 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 3=true :=
  (join_windows (step := 48) (j := 3) w0206_0003_piece6 w0206_0003_piece7)

private theorem w0206_0004_piece8 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 8=true := by decide +kernel
private theorem w0206_0004_piece9 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 9=true := by decide +kernel
private theorem w0206_0004 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 4=true :=
  (join_windows (step := 48) (j := 4) w0206_0004_piece8 w0206_0004_piece9)

private theorem w0206_0005_piece10 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 10=true := by decide +kernel
private theorem w0206_0005_piece11 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 11=true := by decide +kernel
private theorem w0206_0005 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 5=true :=
  (join_windows (step := 48) (j := 5) w0206_0005_piece10 w0206_0005_piece11)

private theorem w0206_0006_piece12 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 12=true := by decide +kernel
private theorem w0206_0006_piece13 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 13=true := by decide +kernel
private theorem w0206_0006 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 6=true :=
  (join_windows (step := 48) (j := 6) w0206_0006_piece12 w0206_0006_piece13)

private theorem w0206_0007_piece14 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 14=true := by decide +kernel
private theorem w0206_0007_piece15 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 15=true := by decide +kernel
private theorem w0206_0007 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 7=true :=
  (join_windows (step := 48) (j := 7) w0206_0007_piece14 w0206_0007_piece15)

private theorem w0206_0008_piece16 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 16=true := by decide +kernel
private theorem w0206_0008_piece17 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 17=true := by decide +kernel
private theorem w0206_0008 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 8=true :=
  (join_windows (step := 48) (j := 8) w0206_0008_piece16 w0206_0008_piece17)

private theorem w0206_0009_piece18 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 18=true := by decide +kernel
private theorem w0206_0009_piece19 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 19=true := by decide +kernel
private theorem w0206_0009 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 9=true :=
  (join_windows (step := 48) (j := 9) w0206_0009_piece18 w0206_0009_piece19)

private theorem w0206_0010_piece20 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 20=true := by decide +kernel
private theorem w0206_0010_piece21 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 21=true := by decide +kernel
private theorem w0206_0010 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 10=true :=
  (join_windows (step := 48) (j := 10) w0206_0010_piece20 w0206_0010_piece21)

private theorem w0206_0011_piece22 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 22=true := by decide +kernel
private theorem w0206_0011_piece23 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 23=true := by decide +kernel
private theorem w0206_0011 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 11=true :=
  (join_windows (step := 48) (j := 11) w0206_0011_piece22 w0206_0011_piece23)

private theorem w0206_0012_piece24 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 24=true := by decide +kernel
private theorem w0206_0012_piece25 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 25=true := by decide +kernel
private theorem w0206_0012 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 12=true :=
  (join_windows (step := 48) (j := 12) w0206_0012_piece24 w0206_0012_piece25)

private theorem w0206_0013_piece26 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 26=true := by decide +kernel
private theorem w0206_0013_piece27 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 27=true := by decide +kernel
private theorem w0206_0013 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 13=true :=
  (join_windows (step := 48) (j := 13) w0206_0013_piece26 w0206_0013_piece27)

private theorem w0206_0014_piece28 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 28=true := by decide +kernel
private theorem w0206_0014_piece29 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 29=true := by decide +kernel
private theorem w0206_0014 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 14=true :=
  (join_windows (step := 48) (j := 14) w0206_0014_piece28 w0206_0014_piece29)

private theorem w0206_0015_piece30 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 30=true := by decide +kernel
private theorem w0206_0015_piece31 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 31=true := by decide +kernel
private theorem w0206_0015 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 15=true :=
  (join_windows (step := 48) (j := 15) w0206_0015_piece30 w0206_0015_piece31)

private theorem w0206_0016_piece32 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 32=true := by decide +kernel
private theorem w0206_0016_piece33 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 33=true := by decide +kernel
private theorem w0206_0016 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 16=true :=
  (join_windows (step := 48) (j := 16) w0206_0016_piece32 w0206_0016_piece33)

private theorem w0206_0017_piece34 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 34=true := by decide +kernel
private theorem w0206_0017_piece35 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 35=true := by decide +kernel
private theorem w0206_0017 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 17=true :=
  (join_windows (step := 48) (j := 17) w0206_0017_piece34 w0206_0017_piece35)

private theorem w0206_0018_piece36 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 36=true := by decide +kernel
private theorem w0206_0018_piece37 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 48 37=true := by decide +kernel
private theorem w0206_0018 : Machine.window 9 0 Numbers.base0206 PriceData.ledger0206 96 18=true :=
  (join_windows (step := 48) (j := 18) w0206_0018_piece36 w0206_0018_piece37)

theorem batch0206_0000 : Machine.batch 9 0 Numbers.base0206 PriceData.ledger0206 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0206_0000) w0206_0001) w0206_0002) w0206_0003) w0206_0004) w0206_0005) w0206_0006) w0206_0007) w0206_0008) w0206_0009) w0206_0010) w0206_0011) w0206_0012) w0206_0013) w0206_0014) w0206_0015) w0206_0016) w0206_0017) w0206_0018)

end Levine.BookPair.IntegerChecks
