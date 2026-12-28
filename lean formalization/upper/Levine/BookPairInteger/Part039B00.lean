import Levine.BookPairNumbers.Part039
import Levine.BookPairPriceData.Part039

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

private theorem w0906_0000_piece0 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 0=true := by decide +kernel
private theorem w0906_0000_piece1 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 1=true := by decide +kernel
private theorem w0906_0000 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 0=true :=
  (join_windows (step := 48) (j := 0) w0906_0000_piece0 w0906_0000_piece1)

private theorem w0906_0001_piece2 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 2=true := by decide +kernel
private theorem w0906_0001_piece3 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 3=true := by decide +kernel
private theorem w0906_0001 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 1=true :=
  (join_windows (step := 48) (j := 1) w0906_0001_piece2 w0906_0001_piece3)

private theorem w0906_0002_piece4 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 4=true := by decide +kernel
private theorem w0906_0002_piece5 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 5=true := by decide +kernel
private theorem w0906_0002 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 2=true :=
  (join_windows (step := 48) (j := 2) w0906_0002_piece4 w0906_0002_piece5)

private theorem w0906_0003_piece6 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 6=true := by decide +kernel
private theorem w0906_0003_piece7 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 7=true := by decide +kernel
private theorem w0906_0003 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 3=true :=
  (join_windows (step := 48) (j := 3) w0906_0003_piece6 w0906_0003_piece7)

private theorem w0906_0004_piece8 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 8=true := by decide +kernel
private theorem w0906_0004_piece9 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 9=true := by decide +kernel
private theorem w0906_0004 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 4=true :=
  (join_windows (step := 48) (j := 4) w0906_0004_piece8 w0906_0004_piece9)

private theorem w0906_0005_piece10 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 10=true := by decide +kernel
private theorem w0906_0005_piece11 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 11=true := by decide +kernel
private theorem w0906_0005 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 5=true :=
  (join_windows (step := 48) (j := 5) w0906_0005_piece10 w0906_0005_piece11)

private theorem w0906_0006_piece12 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 12=true := by decide +kernel
private theorem w0906_0006_piece13 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 13=true := by decide +kernel
private theorem w0906_0006 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 6=true :=
  (join_windows (step := 48) (j := 6) w0906_0006_piece12 w0906_0006_piece13)

private theorem w0906_0007_piece14 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 14=true := by decide +kernel
private theorem w0906_0007_piece15 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 48 15=true := by decide +kernel
private theorem w0906_0007 : Machine.window 8 0 Numbers.base0906 PriceData.ledger0906 96 7=true :=
  (join_windows (step := 48) (j := 7) w0906_0007_piece14 w0906_0007_piece15)

theorem batch0906_0000 : Machine.batch 8 0 Numbers.base0906 PriceData.ledger0906 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0906_0000) w0906_0001) w0906_0002) w0906_0003) w0906_0004) w0906_0005) w0906_0006) w0906_0007)

private theorem w0872_0000_piece0 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 0=true := by decide +kernel
private theorem w0872_0000_piece1 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 1=true := by decide +kernel
private theorem w0872_0000 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 0=true :=
  (join_windows (step := 48) (j := 0) w0872_0000_piece0 w0872_0000_piece1)

private theorem w0872_0001_piece2 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 2=true := by decide +kernel
private theorem w0872_0001_piece3 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 3=true := by decide +kernel
private theorem w0872_0001 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 1=true :=
  (join_windows (step := 48) (j := 1) w0872_0001_piece2 w0872_0001_piece3)

private theorem w0872_0002_piece4 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 4=true := by decide +kernel
private theorem w0872_0002_piece5 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 5=true := by decide +kernel
private theorem w0872_0002 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 2=true :=
  (join_windows (step := 48) (j := 2) w0872_0002_piece4 w0872_0002_piece5)

private theorem w0872_0003_piece6 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 6=true := by decide +kernel
private theorem w0872_0003_piece7 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 7=true := by decide +kernel
private theorem w0872_0003 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 3=true :=
  (join_windows (step := 48) (j := 3) w0872_0003_piece6 w0872_0003_piece7)

private theorem w0872_0004_piece8 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 8=true := by decide +kernel
private theorem w0872_0004_piece9 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 9=true := by decide +kernel
private theorem w0872_0004 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 4=true :=
  (join_windows (step := 48) (j := 4) w0872_0004_piece8 w0872_0004_piece9)

private theorem w0872_0005_piece10 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 10=true := by decide +kernel
private theorem w0872_0005_piece11 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 11=true := by decide +kernel
private theorem w0872_0005 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 5=true :=
  (join_windows (step := 48) (j := 5) w0872_0005_piece10 w0872_0005_piece11)

private theorem w0872_0006_piece12 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 12=true := by decide +kernel
private theorem w0872_0006_piece13 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 13=true := by decide +kernel
private theorem w0872_0006 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 6=true :=
  (join_windows (step := 48) (j := 6) w0872_0006_piece12 w0872_0006_piece13)

private theorem w0872_0007_piece14 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 14=true := by decide +kernel
private theorem w0872_0007_piece15 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 48 15=true := by decide +kernel
private theorem w0872_0007 : Machine.window 9 0 Numbers.base0872 PriceData.ledger0872 96 7=true :=
  (join_windows (step := 48) (j := 7) w0872_0007_piece14 w0872_0007_piece15)

theorem batch0872_0000 : Machine.batch 9 0 Numbers.base0872 PriceData.ledger0872 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0872_0000) w0872_0001) w0872_0002) w0872_0003) w0872_0004) w0872_0005) w0872_0006) w0872_0007)

private theorem w0927_0000_piece0 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 0=true := by decide +kernel
private theorem w0927_0000_piece1 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 1=true := by decide +kernel
private theorem w0927_0000 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 0=true :=
  (join_windows (step := 48) (j := 0) w0927_0000_piece0 w0927_0000_piece1)

private theorem w0927_0001_piece2 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 2=true := by decide +kernel
private theorem w0927_0001_piece3 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 3=true := by decide +kernel
private theorem w0927_0001 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 1=true :=
  (join_windows (step := 48) (j := 1) w0927_0001_piece2 w0927_0001_piece3)

private theorem w0927_0002_piece4 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 4=true := by decide +kernel
private theorem w0927_0002_piece5 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 5=true := by decide +kernel
private theorem w0927_0002 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 2=true :=
  (join_windows (step := 48) (j := 2) w0927_0002_piece4 w0927_0002_piece5)

private theorem w0927_0003_piece6 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 6=true := by decide +kernel
private theorem w0927_0003_piece7 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 7=true := by decide +kernel
private theorem w0927_0003 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 3=true :=
  (join_windows (step := 48) (j := 3) w0927_0003_piece6 w0927_0003_piece7)

private theorem w0927_0004_piece8 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 8=true := by decide +kernel
private theorem w0927_0004_piece9 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 9=true := by decide +kernel
private theorem w0927_0004 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 4=true :=
  (join_windows (step := 48) (j := 4) w0927_0004_piece8 w0927_0004_piece9)

private theorem w0927_0005_piece10 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 10=true := by decide +kernel
private theorem w0927_0005_piece11 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 11=true := by decide +kernel
private theorem w0927_0005 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 5=true :=
  (join_windows (step := 48) (j := 5) w0927_0005_piece10 w0927_0005_piece11)

private theorem w0927_0006_piece12 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 12=true := by decide +kernel
private theorem w0927_0006_piece13 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 13=true := by decide +kernel
private theorem w0927_0006 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 6=true :=
  (join_windows (step := 48) (j := 6) w0927_0006_piece12 w0927_0006_piece13)

private theorem w0927_0007_piece14 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 14=true := by decide +kernel
private theorem w0927_0007_piece15 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 48 15=true := by decide +kernel
private theorem w0927_0007 : Machine.window 9 0 Numbers.base0927 PriceData.ledger0927 96 7=true :=
  (join_windows (step := 48) (j := 7) w0927_0007_piece14 w0927_0007_piece15)

theorem batch0927_0000 : Machine.batch 9 0 Numbers.base0927 PriceData.ledger0927 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0927_0000) w0927_0001) w0927_0002) w0927_0003) w0927_0004) w0927_0005) w0927_0006) w0927_0007)

private theorem w0944_0000_piece0 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 0=true := by decide +kernel
private theorem w0944_0000_piece1 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 1=true := by decide +kernel
private theorem w0944_0000 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 0=true :=
  (join_windows (step := 48) (j := 0) w0944_0000_piece0 w0944_0000_piece1)

private theorem w0944_0001_piece2 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 2=true := by decide +kernel
private theorem w0944_0001_piece3 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 3=true := by decide +kernel
private theorem w0944_0001 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 1=true :=
  (join_windows (step := 48) (j := 1) w0944_0001_piece2 w0944_0001_piece3)

private theorem w0944_0002_piece4 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 4=true := by decide +kernel
private theorem w0944_0002_piece5 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 5=true := by decide +kernel
private theorem w0944_0002 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 2=true :=
  (join_windows (step := 48) (j := 2) w0944_0002_piece4 w0944_0002_piece5)

private theorem w0944_0003_piece6 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 6=true := by decide +kernel
private theorem w0944_0003_piece7 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 7=true := by decide +kernel
private theorem w0944_0003 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 3=true :=
  (join_windows (step := 48) (j := 3) w0944_0003_piece6 w0944_0003_piece7)

private theorem w0944_0004_piece8 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 8=true := by decide +kernel
private theorem w0944_0004_piece9 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 9=true := by decide +kernel
private theorem w0944_0004 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 4=true :=
  (join_windows (step := 48) (j := 4) w0944_0004_piece8 w0944_0004_piece9)

private theorem w0944_0005_piece10 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 10=true := by decide +kernel
private theorem w0944_0005_piece11 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 11=true := by decide +kernel
private theorem w0944_0005 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 5=true :=
  (join_windows (step := 48) (j := 5) w0944_0005_piece10 w0944_0005_piece11)

private theorem w0944_0006_piece12 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 12=true := by decide +kernel
private theorem w0944_0006_piece13 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 13=true := by decide +kernel
private theorem w0944_0006 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 6=true :=
  (join_windows (step := 48) (j := 6) w0944_0006_piece12 w0944_0006_piece13)

private theorem w0944_0007_piece14 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 14=true := by decide +kernel
private theorem w0944_0007_piece15 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 15=true := by decide +kernel
private theorem w0944_0007 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 7=true :=
  (join_windows (step := 48) (j := 7) w0944_0007_piece14 w0944_0007_piece15)

private theorem w0944_0008_piece16 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 16=true := by decide +kernel
private theorem w0944_0008_piece17 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 48 17=true := by decide +kernel
private theorem w0944_0008 : Machine.window 9 0 Numbers.base0944 PriceData.ledger0944 96 8=true :=
  (join_windows (step := 48) (j := 8) w0944_0008_piece16 w0944_0008_piece17)

theorem batch0944_0000 : Machine.batch 9 0 Numbers.base0944 PriceData.ledger0944 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0944_0000) w0944_0001) w0944_0002) w0944_0003) w0944_0004) w0944_0005) w0944_0006) w0944_0007) w0944_0008)

private theorem w0891_0000_piece0 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 0=true := by decide +kernel
private theorem w0891_0000_piece1 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 1=true := by decide +kernel
private theorem w0891_0000 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 0=true :=
  (join_windows (step := 48) (j := 0) w0891_0000_piece0 w0891_0000_piece1)

private theorem w0891_0001_piece2 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 2=true := by decide +kernel
private theorem w0891_0001_piece3 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 3=true := by decide +kernel
private theorem w0891_0001 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 1=true :=
  (join_windows (step := 48) (j := 1) w0891_0001_piece2 w0891_0001_piece3)

private theorem w0891_0002_piece4 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 4=true := by decide +kernel
private theorem w0891_0002_piece5 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 5=true := by decide +kernel
private theorem w0891_0002 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 2=true :=
  (join_windows (step := 48) (j := 2) w0891_0002_piece4 w0891_0002_piece5)

private theorem w0891_0003_piece6 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 6=true := by decide +kernel
private theorem w0891_0003_piece7 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 7=true := by decide +kernel
private theorem w0891_0003 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 3=true :=
  (join_windows (step := 48) (j := 3) w0891_0003_piece6 w0891_0003_piece7)

private theorem w0891_0004_piece8 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 8=true := by decide +kernel
private theorem w0891_0004_piece9 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 9=true := by decide +kernel
private theorem w0891_0004 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 4=true :=
  (join_windows (step := 48) (j := 4) w0891_0004_piece8 w0891_0004_piece9)

private theorem w0891_0005_piece10 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 10=true := by decide +kernel
private theorem w0891_0005_piece11 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 11=true := by decide +kernel
private theorem w0891_0005 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 5=true :=
  (join_windows (step := 48) (j := 5) w0891_0005_piece10 w0891_0005_piece11)

private theorem w0891_0006_piece12 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 12=true := by decide +kernel
private theorem w0891_0006_piece13 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 13=true := by decide +kernel
private theorem w0891_0006 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 6=true :=
  (join_windows (step := 48) (j := 6) w0891_0006_piece12 w0891_0006_piece13)

private theorem w0891_0007_piece14 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 14=true := by decide +kernel
private theorem w0891_0007_piece15 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 15=true := by decide +kernel
private theorem w0891_0007 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 7=true :=
  (join_windows (step := 48) (j := 7) w0891_0007_piece14 w0891_0007_piece15)

private theorem w0891_0008_piece16 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 16=true := by decide +kernel
private theorem w0891_0008_piece17 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 17=true := by decide +kernel
private theorem w0891_0008 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 8=true :=
  (join_windows (step := 48) (j := 8) w0891_0008_piece16 w0891_0008_piece17)

private theorem w0891_0009_piece18 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 18=true := by decide +kernel
private theorem w0891_0009_piece19 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 48 19=true := by decide +kernel
private theorem w0891_0009 : Machine.window 10 0 Numbers.base0891 PriceData.ledger0891 96 9=true :=
  (join_windows (step := 48) (j := 9) w0891_0009_piece18 w0891_0009_piece19)

theorem batch0891_0000 : Machine.batch 10 0 Numbers.base0891 PriceData.ledger0891 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0891_0000) w0891_0001) w0891_0002) w0891_0003) w0891_0004) w0891_0005) w0891_0006) w0891_0007) w0891_0008) w0891_0009)

private theorem w0914_0000_piece0 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 0=true := by decide +kernel
private theorem w0914_0000_piece1 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 1=true := by decide +kernel
private theorem w0914_0000 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 0=true :=
  (join_windows (step := 48) (j := 0) w0914_0000_piece0 w0914_0000_piece1)

private theorem w0914_0001_piece2 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 2=true := by decide +kernel
private theorem w0914_0001_piece3 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 3=true := by decide +kernel
private theorem w0914_0001 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 1=true :=
  (join_windows (step := 48) (j := 1) w0914_0001_piece2 w0914_0001_piece3)

private theorem w0914_0002_piece4 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 4=true := by decide +kernel
private theorem w0914_0002_piece5 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 5=true := by decide +kernel
private theorem w0914_0002 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 2=true :=
  (join_windows (step := 48) (j := 2) w0914_0002_piece4 w0914_0002_piece5)

private theorem w0914_0003_piece6 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 6=true := by decide +kernel
private theorem w0914_0003_piece7 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 7=true := by decide +kernel
private theorem w0914_0003 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 3=true :=
  (join_windows (step := 48) (j := 3) w0914_0003_piece6 w0914_0003_piece7)

private theorem w0914_0004_piece8 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 8=true := by decide +kernel
private theorem w0914_0004_piece9 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 9=true := by decide +kernel
private theorem w0914_0004 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 4=true :=
  (join_windows (step := 48) (j := 4) w0914_0004_piece8 w0914_0004_piece9)

private theorem w0914_0005_piece10 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 10=true := by decide +kernel
private theorem w0914_0005_piece11 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 11=true := by decide +kernel
private theorem w0914_0005 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 5=true :=
  (join_windows (step := 48) (j := 5) w0914_0005_piece10 w0914_0005_piece11)

private theorem w0914_0006_piece12 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 12=true := by decide +kernel
private theorem w0914_0006_piece13 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 13=true := by decide +kernel
private theorem w0914_0006 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 6=true :=
  (join_windows (step := 48) (j := 6) w0914_0006_piece12 w0914_0006_piece13)

private theorem w0914_0007_piece14 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 14=true := by decide +kernel
private theorem w0914_0007_piece15 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 15=true := by decide +kernel
private theorem w0914_0007 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 7=true :=
  (join_windows (step := 48) (j := 7) w0914_0007_piece14 w0914_0007_piece15)

private theorem w0914_0008_piece16 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 16=true := by decide +kernel
private theorem w0914_0008_piece17 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 17=true := by decide +kernel
private theorem w0914_0008 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 8=true :=
  (join_windows (step := 48) (j := 8) w0914_0008_piece16 w0914_0008_piece17)

private theorem w0914_0009_piece18 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 18=true := by decide +kernel
private theorem w0914_0009_piece19 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 48 19=true := by decide +kernel
private theorem w0914_0009 : Machine.window 9 0 Numbers.base0914 PriceData.ledger0914 96 9=true :=
  (join_windows (step := 48) (j := 9) w0914_0009_piece18 w0914_0009_piece19)

theorem batch0914_0000 : Machine.batch 9 0 Numbers.base0914 PriceData.ledger0914 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0914_0000) w0914_0001) w0914_0002) w0914_0003) w0914_0004) w0914_0005) w0914_0006) w0914_0007) w0914_0008) w0914_0009)

private theorem w0924_0000_piece0 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 0=true := by decide +kernel
private theorem w0924_0000_piece1 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 1=true := by decide +kernel
private theorem w0924_0000 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 0=true :=
  (join_windows (step := 48) (j := 0) w0924_0000_piece0 w0924_0000_piece1)

private theorem w0924_0001_piece2 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 2=true := by decide +kernel
private theorem w0924_0001_piece3 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 3=true := by decide +kernel
private theorem w0924_0001 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 1=true :=
  (join_windows (step := 48) (j := 1) w0924_0001_piece2 w0924_0001_piece3)

private theorem w0924_0002_piece4 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 4=true := by decide +kernel
private theorem w0924_0002_piece5 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 5=true := by decide +kernel
private theorem w0924_0002 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 2=true :=
  (join_windows (step := 48) (j := 2) w0924_0002_piece4 w0924_0002_piece5)

private theorem w0924_0003_piece6 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 6=true := by decide +kernel
private theorem w0924_0003_piece7 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 7=true := by decide +kernel
private theorem w0924_0003 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 3=true :=
  (join_windows (step := 48) (j := 3) w0924_0003_piece6 w0924_0003_piece7)

private theorem w0924_0004_piece8 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 8=true := by decide +kernel
private theorem w0924_0004_piece9 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 9=true := by decide +kernel
private theorem w0924_0004 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 4=true :=
  (join_windows (step := 48) (j := 4) w0924_0004_piece8 w0924_0004_piece9)

private theorem w0924_0005_piece10 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 10=true := by decide +kernel
private theorem w0924_0005_piece11 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 11=true := by decide +kernel
private theorem w0924_0005 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 5=true :=
  (join_windows (step := 48) (j := 5) w0924_0005_piece10 w0924_0005_piece11)

private theorem w0924_0006_piece12 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 12=true := by decide +kernel
private theorem w0924_0006_piece13 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 13=true := by decide +kernel
private theorem w0924_0006 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 6=true :=
  (join_windows (step := 48) (j := 6) w0924_0006_piece12 w0924_0006_piece13)

private theorem w0924_0007_piece14 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 14=true := by decide +kernel
private theorem w0924_0007_piece15 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 15=true := by decide +kernel
private theorem w0924_0007 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 7=true :=
  (join_windows (step := 48) (j := 7) w0924_0007_piece14 w0924_0007_piece15)

private theorem w0924_0008_piece16 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 16=true := by decide +kernel
private theorem w0924_0008_piece17 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 17=true := by decide +kernel
private theorem w0924_0008 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 8=true :=
  (join_windows (step := 48) (j := 8) w0924_0008_piece16 w0924_0008_piece17)

private theorem w0924_0009_piece18 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 18=true := by decide +kernel
private theorem w0924_0009_piece19 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 48 19=true := by decide +kernel
private theorem w0924_0009 : Machine.window 9 0 Numbers.base0924 PriceData.ledger0924 96 9=true :=
  (join_windows (step := 48) (j := 9) w0924_0009_piece18 w0924_0009_piece19)

theorem batch0924_0000 : Machine.batch 9 0 Numbers.base0924 PriceData.ledger0924 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0924_0000) w0924_0001) w0924_0002) w0924_0003) w0924_0004) w0924_0005) w0924_0006) w0924_0007) w0924_0008) w0924_0009)

private theorem w0929_0000_piece0 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 0=true := by decide +kernel
private theorem w0929_0000_piece1 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 1=true := by decide +kernel
private theorem w0929_0000 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 0=true :=
  (join_windows (step := 48) (j := 0) w0929_0000_piece0 w0929_0000_piece1)

private theorem w0929_0001_piece2 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 2=true := by decide +kernel
private theorem w0929_0001_piece3 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 3=true := by decide +kernel
private theorem w0929_0001 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 1=true :=
  (join_windows (step := 48) (j := 1) w0929_0001_piece2 w0929_0001_piece3)

private theorem w0929_0002_piece4 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 4=true := by decide +kernel
private theorem w0929_0002_piece5 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 5=true := by decide +kernel
private theorem w0929_0002 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 2=true :=
  (join_windows (step := 48) (j := 2) w0929_0002_piece4 w0929_0002_piece5)

private theorem w0929_0003_piece6 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 6=true := by decide +kernel
private theorem w0929_0003_piece7 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 7=true := by decide +kernel
private theorem w0929_0003 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 3=true :=
  (join_windows (step := 48) (j := 3) w0929_0003_piece6 w0929_0003_piece7)

private theorem w0929_0004_piece8 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 8=true := by decide +kernel
private theorem w0929_0004_piece9 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 9=true := by decide +kernel
private theorem w0929_0004 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 4=true :=
  (join_windows (step := 48) (j := 4) w0929_0004_piece8 w0929_0004_piece9)

private theorem w0929_0005_piece10 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 10=true := by decide +kernel
private theorem w0929_0005_piece11 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 11=true := by decide +kernel
private theorem w0929_0005 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 5=true :=
  (join_windows (step := 48) (j := 5) w0929_0005_piece10 w0929_0005_piece11)

private theorem w0929_0006_piece12 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 12=true := by decide +kernel
private theorem w0929_0006_piece13 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 13=true := by decide +kernel
private theorem w0929_0006 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 6=true :=
  (join_windows (step := 48) (j := 6) w0929_0006_piece12 w0929_0006_piece13)

private theorem w0929_0007_piece14 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 14=true := by decide +kernel
private theorem w0929_0007_piece15 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 15=true := by decide +kernel
private theorem w0929_0007 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 7=true :=
  (join_windows (step := 48) (j := 7) w0929_0007_piece14 w0929_0007_piece15)

private theorem w0929_0008_piece16 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 16=true := by decide +kernel
private theorem w0929_0008_piece17 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 17=true := by decide +kernel
private theorem w0929_0008 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 8=true :=
  (join_windows (step := 48) (j := 8) w0929_0008_piece16 w0929_0008_piece17)

private theorem w0929_0009_piece18 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 18=true := by decide +kernel
private theorem w0929_0009_piece19 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 19=true := by decide +kernel
private theorem w0929_0009 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 9=true :=
  (join_windows (step := 48) (j := 9) w0929_0009_piece18 w0929_0009_piece19)

private theorem w0929_0010_piece20 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 20=true := by decide +kernel
private theorem w0929_0010_piece21 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 48 21=true := by decide +kernel
private theorem w0929_0010 : Machine.window 9 0 Numbers.base0929 PriceData.ledger0929 96 10=true :=
  (join_windows (step := 48) (j := 10) w0929_0010_piece20 w0929_0010_piece21)

theorem batch0929_0000 : Machine.batch 9 0 Numbers.base0929 PriceData.ledger0929 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0929_0000) w0929_0001) w0929_0002) w0929_0003) w0929_0004) w0929_0005) w0929_0006) w0929_0007) w0929_0008) w0929_0009) w0929_0010)

end Levine.BookPair.IntegerChecks
