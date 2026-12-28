import Levine.BookPairNumbers.Part038
import Levine.BookPairPriceData.Part038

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

private theorem w0862_0000_piece0 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 0=true := by decide +kernel
private theorem w0862_0000_piece1 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 1=true := by decide +kernel
private theorem w0862_0000 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 0=true :=
  (join_windows (step := 48) (j := 0) w0862_0000_piece0 w0862_0000_piece1)

private theorem w0862_0001_piece2 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 2=true := by decide +kernel
private theorem w0862_0001_piece3 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 3=true := by decide +kernel
private theorem w0862_0001 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 1=true :=
  (join_windows (step := 48) (j := 1) w0862_0001_piece2 w0862_0001_piece3)

private theorem w0862_0002_piece4 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 4=true := by decide +kernel
private theorem w0862_0002_piece5 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 5=true := by decide +kernel
private theorem w0862_0002 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 2=true :=
  (join_windows (step := 48) (j := 2) w0862_0002_piece4 w0862_0002_piece5)

private theorem w0862_0003_piece6 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 6=true := by decide +kernel
private theorem w0862_0003_piece7 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 7=true := by decide +kernel
private theorem w0862_0003 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 3=true :=
  (join_windows (step := 48) (j := 3) w0862_0003_piece6 w0862_0003_piece7)

private theorem w0862_0004_piece8 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 8=true := by decide +kernel
private theorem w0862_0004_piece9 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 9=true := by decide +kernel
private theorem w0862_0004 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 4=true :=
  (join_windows (step := 48) (j := 4) w0862_0004_piece8 w0862_0004_piece9)

private theorem w0862_0005_piece10 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 10=true := by decide +kernel
private theorem w0862_0005_piece11 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 11=true := by decide +kernel
private theorem w0862_0005 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 5=true :=
  (join_windows (step := 48) (j := 5) w0862_0005_piece10 w0862_0005_piece11)

private theorem w0862_0006_piece12 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 12=true := by decide +kernel
private theorem w0862_0006_piece13 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 13=true := by decide +kernel
private theorem w0862_0006 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 6=true :=
  (join_windows (step := 48) (j := 6) w0862_0006_piece12 w0862_0006_piece13)

private theorem w0862_0007_piece14 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 14=true := by decide +kernel
private theorem w0862_0007_piece15 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 48 15=true := by decide +kernel
private theorem w0862_0007 : Machine.window 8 0 Numbers.base0862 PriceData.ledger0862 96 7=true :=
  (join_windows (step := 48) (j := 7) w0862_0007_piece14 w0862_0007_piece15)

theorem batch0862_0000 : Machine.batch 8 0 Numbers.base0862 PriceData.ledger0862 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0862_0000) w0862_0001) w0862_0002) w0862_0003) w0862_0004) w0862_0005) w0862_0006) w0862_0007)

private theorem w0839_0000_piece0 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 0=true := by decide +kernel
private theorem w0839_0000_piece1 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 1=true := by decide +kernel
private theorem w0839_0000 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 0=true :=
  (join_windows (step := 48) (j := 0) w0839_0000_piece0 w0839_0000_piece1)

private theorem w0839_0001_piece2 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 2=true := by decide +kernel
private theorem w0839_0001_piece3 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 3=true := by decide +kernel
private theorem w0839_0001 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 1=true :=
  (join_windows (step := 48) (j := 1) w0839_0001_piece2 w0839_0001_piece3)

private theorem w0839_0002_piece4 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 4=true := by decide +kernel
private theorem w0839_0002_piece5 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 5=true := by decide +kernel
private theorem w0839_0002 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 2=true :=
  (join_windows (step := 48) (j := 2) w0839_0002_piece4 w0839_0002_piece5)

private theorem w0839_0003_piece6 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 6=true := by decide +kernel
private theorem w0839_0003_piece7 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 7=true := by decide +kernel
private theorem w0839_0003 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 3=true :=
  (join_windows (step := 48) (j := 3) w0839_0003_piece6 w0839_0003_piece7)

private theorem w0839_0004_piece8 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 8=true := by decide +kernel
private theorem w0839_0004_piece9 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 9=true := by decide +kernel
private theorem w0839_0004 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 4=true :=
  (join_windows (step := 48) (j := 4) w0839_0004_piece8 w0839_0004_piece9)

private theorem w0839_0005_piece10 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 10=true := by decide +kernel
private theorem w0839_0005_piece11 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 11=true := by decide +kernel
private theorem w0839_0005 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 5=true :=
  (join_windows (step := 48) (j := 5) w0839_0005_piece10 w0839_0005_piece11)

private theorem w0839_0006_piece12 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 12=true := by decide +kernel
private theorem w0839_0006_piece13 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 13=true := by decide +kernel
private theorem w0839_0006 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 6=true :=
  (join_windows (step := 48) (j := 6) w0839_0006_piece12 w0839_0006_piece13)

private theorem w0839_0007_piece14 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 14=true := by decide +kernel
private theorem w0839_0007_piece15 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 48 15=true := by decide +kernel
private theorem w0839_0007 : Machine.window 9 0 Numbers.base0839 PriceData.ledger0839 96 7=true :=
  (join_windows (step := 48) (j := 7) w0839_0007_piece14 w0839_0007_piece15)

theorem batch0839_0000 : Machine.batch 9 0 Numbers.base0839 PriceData.ledger0839 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0839_0000) w0839_0001) w0839_0002) w0839_0003) w0839_0004) w0839_0005) w0839_0006) w0839_0007)

private theorem w0753_0000_piece0 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 0=true := by decide +kernel
private theorem w0753_0000_piece1 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 1=true := by decide +kernel
private theorem w0753_0000 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 0=true :=
  (join_windows (step := 48) (j := 0) w0753_0000_piece0 w0753_0000_piece1)

private theorem w0753_0001_piece2 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 2=true := by decide +kernel
private theorem w0753_0001_piece3 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 3=true := by decide +kernel
private theorem w0753_0001 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 1=true :=
  (join_windows (step := 48) (j := 1) w0753_0001_piece2 w0753_0001_piece3)

private theorem w0753_0002_piece4 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 4=true := by decide +kernel
private theorem w0753_0002_piece5 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 5=true := by decide +kernel
private theorem w0753_0002 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 2=true :=
  (join_windows (step := 48) (j := 2) w0753_0002_piece4 w0753_0002_piece5)

private theorem w0753_0003_piece6 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 6=true := by decide +kernel
private theorem w0753_0003_piece7 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 7=true := by decide +kernel
private theorem w0753_0003 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 3=true :=
  (join_windows (step := 48) (j := 3) w0753_0003_piece6 w0753_0003_piece7)

private theorem w0753_0004_piece8 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 8=true := by decide +kernel
private theorem w0753_0004_piece9 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 9=true := by decide +kernel
private theorem w0753_0004 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 4=true :=
  (join_windows (step := 48) (j := 4) w0753_0004_piece8 w0753_0004_piece9)

private theorem w0753_0005_piece10 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 10=true := by decide +kernel
private theorem w0753_0005_piece11 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 11=true := by decide +kernel
private theorem w0753_0005 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 5=true :=
  (join_windows (step := 48) (j := 5) w0753_0005_piece10 w0753_0005_piece11)

private theorem w0753_0006_piece12 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 12=true := by decide +kernel
private theorem w0753_0006_piece13 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 13=true := by decide +kernel
private theorem w0753_0006 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 6=true :=
  (join_windows (step := 48) (j := 6) w0753_0006_piece12 w0753_0006_piece13)

private theorem w0753_0007_piece14 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 14=true := by decide +kernel
private theorem w0753_0007_piece15 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 15=true := by decide +kernel
private theorem w0753_0007 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 7=true :=
  (join_windows (step := 48) (j := 7) w0753_0007_piece14 w0753_0007_piece15)

private theorem w0753_0008_piece16 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 16=true := by decide +kernel
private theorem w0753_0008_piece17 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 48 17=true := by decide +kernel
private theorem w0753_0008 : Machine.window 9 0 Numbers.base0753 PriceData.ledger0753 96 8=true :=
  (join_windows (step := 48) (j := 8) w0753_0008_piece16 w0753_0008_piece17)

theorem batch0753_0000 : Machine.batch 9 0 Numbers.base0753 PriceData.ledger0753 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0753_0000) w0753_0001) w0753_0002) w0753_0003) w0753_0004) w0753_0005) w0753_0006) w0753_0007) w0753_0008)

private theorem w0837_0000_piece0 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 0=true := by decide +kernel
private theorem w0837_0000_piece1 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 1=true := by decide +kernel
private theorem w0837_0000 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 0=true :=
  (join_windows (step := 48) (j := 0) w0837_0000_piece0 w0837_0000_piece1)

private theorem w0837_0001_piece2 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 2=true := by decide +kernel
private theorem w0837_0001_piece3 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 3=true := by decide +kernel
private theorem w0837_0001 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 1=true :=
  (join_windows (step := 48) (j := 1) w0837_0001_piece2 w0837_0001_piece3)

private theorem w0837_0002_piece4 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 4=true := by decide +kernel
private theorem w0837_0002_piece5 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 5=true := by decide +kernel
private theorem w0837_0002 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 2=true :=
  (join_windows (step := 48) (j := 2) w0837_0002_piece4 w0837_0002_piece5)

private theorem w0837_0003_piece6 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 6=true := by decide +kernel
private theorem w0837_0003_piece7 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 7=true := by decide +kernel
private theorem w0837_0003 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 3=true :=
  (join_windows (step := 48) (j := 3) w0837_0003_piece6 w0837_0003_piece7)

private theorem w0837_0004_piece8 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 8=true := by decide +kernel
private theorem w0837_0004_piece9 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 9=true := by decide +kernel
private theorem w0837_0004 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 4=true :=
  (join_windows (step := 48) (j := 4) w0837_0004_piece8 w0837_0004_piece9)

private theorem w0837_0005_piece10 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 10=true := by decide +kernel
private theorem w0837_0005_piece11 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 11=true := by decide +kernel
private theorem w0837_0005 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 5=true :=
  (join_windows (step := 48) (j := 5) w0837_0005_piece10 w0837_0005_piece11)

private theorem w0837_0006_piece12 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 12=true := by decide +kernel
private theorem w0837_0006_piece13 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 13=true := by decide +kernel
private theorem w0837_0006 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 6=true :=
  (join_windows (step := 48) (j := 6) w0837_0006_piece12 w0837_0006_piece13)

private theorem w0837_0007_piece14 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 14=true := by decide +kernel
private theorem w0837_0007_piece15 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 15=true := by decide +kernel
private theorem w0837_0007 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 7=true :=
  (join_windows (step := 48) (j := 7) w0837_0007_piece14 w0837_0007_piece15)

private theorem w0837_0008_piece16 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 16=true := by decide +kernel
private theorem w0837_0008_piece17 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 17=true := by decide +kernel
private theorem w0837_0008 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 8=true :=
  (join_windows (step := 48) (j := 8) w0837_0008_piece16 w0837_0008_piece17)

private theorem w0837_0009_piece18 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 18=true := by decide +kernel
private theorem w0837_0009_piece19 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 48 19=true := by decide +kernel
private theorem w0837_0009 : Machine.window 10 0 Numbers.base0837 PriceData.ledger0837 96 9=true :=
  (join_windows (step := 48) (j := 9) w0837_0009_piece18 w0837_0009_piece19)

theorem batch0837_0000 : Machine.batch 10 0 Numbers.base0837 PriceData.ledger0837 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0837_0000) w0837_0001) w0837_0002) w0837_0003) w0837_0004) w0837_0005) w0837_0006) w0837_0007) w0837_0008) w0837_0009)

private theorem w0865_0000_piece0 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 0=true := by decide +kernel
private theorem w0865_0000_piece1 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 1=true := by decide +kernel
private theorem w0865_0000 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 0=true :=
  (join_windows (step := 48) (j := 0) w0865_0000_piece0 w0865_0000_piece1)

private theorem w0865_0001_piece2 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 2=true := by decide +kernel
private theorem w0865_0001_piece3 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 3=true := by decide +kernel
private theorem w0865_0001 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 1=true :=
  (join_windows (step := 48) (j := 1) w0865_0001_piece2 w0865_0001_piece3)

private theorem w0865_0002_piece4 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 4=true := by decide +kernel
private theorem w0865_0002_piece5 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 5=true := by decide +kernel
private theorem w0865_0002 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 2=true :=
  (join_windows (step := 48) (j := 2) w0865_0002_piece4 w0865_0002_piece5)

private theorem w0865_0003_piece6 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 6=true := by decide +kernel
private theorem w0865_0003_piece7 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 7=true := by decide +kernel
private theorem w0865_0003 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 3=true :=
  (join_windows (step := 48) (j := 3) w0865_0003_piece6 w0865_0003_piece7)

private theorem w0865_0004_piece8 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 8=true := by decide +kernel
private theorem w0865_0004_piece9 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 9=true := by decide +kernel
private theorem w0865_0004 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 4=true :=
  (join_windows (step := 48) (j := 4) w0865_0004_piece8 w0865_0004_piece9)

private theorem w0865_0005_piece10 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 10=true := by decide +kernel
private theorem w0865_0005_piece11 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 11=true := by decide +kernel
private theorem w0865_0005 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 5=true :=
  (join_windows (step := 48) (j := 5) w0865_0005_piece10 w0865_0005_piece11)

private theorem w0865_0006_piece12 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 12=true := by decide +kernel
private theorem w0865_0006_piece13 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 13=true := by decide +kernel
private theorem w0865_0006 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 6=true :=
  (join_windows (step := 48) (j := 6) w0865_0006_piece12 w0865_0006_piece13)

private theorem w0865_0007_piece14 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 14=true := by decide +kernel
private theorem w0865_0007_piece15 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 15=true := by decide +kernel
private theorem w0865_0007 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 7=true :=
  (join_windows (step := 48) (j := 7) w0865_0007_piece14 w0865_0007_piece15)

private theorem w0865_0008_piece16 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 16=true := by decide +kernel
private theorem w0865_0008_piece17 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 17=true := by decide +kernel
private theorem w0865_0008 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 8=true :=
  (join_windows (step := 48) (j := 8) w0865_0008_piece16 w0865_0008_piece17)

private theorem w0865_0009_piece18 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 18=true := by decide +kernel
private theorem w0865_0009_piece19 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 48 19=true := by decide +kernel
private theorem w0865_0009 : Machine.window 9 0 Numbers.base0865 PriceData.ledger0865 96 9=true :=
  (join_windows (step := 48) (j := 9) w0865_0009_piece18 w0865_0009_piece19)

theorem batch0865_0000 : Machine.batch 9 0 Numbers.base0865 PriceData.ledger0865 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0865_0000) w0865_0001) w0865_0002) w0865_0003) w0865_0004) w0865_0005) w0865_0006) w0865_0007) w0865_0008) w0865_0009)

private theorem w0723_0000_piece0 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 0=true := by decide +kernel
private theorem w0723_0000_piece1 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 1=true := by decide +kernel
private theorem w0723_0000 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 0=true :=
  (join_windows (step := 48) (j := 0) w0723_0000_piece0 w0723_0000_piece1)

private theorem w0723_0001_piece2 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 2=true := by decide +kernel
private theorem w0723_0001_piece3 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 3=true := by decide +kernel
private theorem w0723_0001 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 1=true :=
  (join_windows (step := 48) (j := 1) w0723_0001_piece2 w0723_0001_piece3)

private theorem w0723_0002_piece4 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 4=true := by decide +kernel
private theorem w0723_0002_piece5 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 5=true := by decide +kernel
private theorem w0723_0002 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 2=true :=
  (join_windows (step := 48) (j := 2) w0723_0002_piece4 w0723_0002_piece5)

private theorem w0723_0003_piece6 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 6=true := by decide +kernel
private theorem w0723_0003_piece7 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 7=true := by decide +kernel
private theorem w0723_0003 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 3=true :=
  (join_windows (step := 48) (j := 3) w0723_0003_piece6 w0723_0003_piece7)

private theorem w0723_0004_piece8 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 8=true := by decide +kernel
private theorem w0723_0004_piece9 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 9=true := by decide +kernel
private theorem w0723_0004 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 4=true :=
  (join_windows (step := 48) (j := 4) w0723_0004_piece8 w0723_0004_piece9)

private theorem w0723_0005_piece10 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 10=true := by decide +kernel
private theorem w0723_0005_piece11 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 11=true := by decide +kernel
private theorem w0723_0005 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 5=true :=
  (join_windows (step := 48) (j := 5) w0723_0005_piece10 w0723_0005_piece11)

private theorem w0723_0006_piece12 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 12=true := by decide +kernel
private theorem w0723_0006_piece13 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 13=true := by decide +kernel
private theorem w0723_0006 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 6=true :=
  (join_windows (step := 48) (j := 6) w0723_0006_piece12 w0723_0006_piece13)

private theorem w0723_0007_piece14 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 14=true := by decide +kernel
private theorem w0723_0007_piece15 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 15=true := by decide +kernel
private theorem w0723_0007 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 7=true :=
  (join_windows (step := 48) (j := 7) w0723_0007_piece14 w0723_0007_piece15)

private theorem w0723_0008_piece16 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 16=true := by decide +kernel
private theorem w0723_0008_piece17 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 17=true := by decide +kernel
private theorem w0723_0008 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 8=true :=
  (join_windows (step := 48) (j := 8) w0723_0008_piece16 w0723_0008_piece17)

private theorem w0723_0009_piece18 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 18=true := by decide +kernel
private theorem w0723_0009_piece19 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 19=true := by decide +kernel
private theorem w0723_0009 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 9=true :=
  (join_windows (step := 48) (j := 9) w0723_0009_piece18 w0723_0009_piece19)

private theorem w0723_0010_piece20 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 20=true := by decide +kernel
private theorem w0723_0010_piece21 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 48 21=true := by decide +kernel
private theorem w0723_0010 : Machine.window 9 0 Numbers.base0723 PriceData.ledger0723 96 10=true :=
  (join_windows (step := 48) (j := 10) w0723_0010_piece20 w0723_0010_piece21)

theorem batch0723_0000 : Machine.batch 9 0 Numbers.base0723 PriceData.ledger0723 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0723_0000) w0723_0001) w0723_0002) w0723_0003) w0723_0004) w0723_0005) w0723_0006) w0723_0007) w0723_0008) w0723_0009) w0723_0010)

private theorem w0727_0000_piece0 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 0=true := by decide +kernel
private theorem w0727_0000_piece1 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 1=true := by decide +kernel
private theorem w0727_0000 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 0=true :=
  (join_windows (step := 48) (j := 0) w0727_0000_piece0 w0727_0000_piece1)

private theorem w0727_0001_piece2 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 2=true := by decide +kernel
private theorem w0727_0001_piece3 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 3=true := by decide +kernel
private theorem w0727_0001 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 1=true :=
  (join_windows (step := 48) (j := 1) w0727_0001_piece2 w0727_0001_piece3)

private theorem w0727_0002_piece4 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 4=true := by decide +kernel
private theorem w0727_0002_piece5 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 5=true := by decide +kernel
private theorem w0727_0002 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 2=true :=
  (join_windows (step := 48) (j := 2) w0727_0002_piece4 w0727_0002_piece5)

private theorem w0727_0003_piece6 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 6=true := by decide +kernel
private theorem w0727_0003_piece7 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 7=true := by decide +kernel
private theorem w0727_0003 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 3=true :=
  (join_windows (step := 48) (j := 3) w0727_0003_piece6 w0727_0003_piece7)

private theorem w0727_0004_piece8 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 8=true := by decide +kernel
private theorem w0727_0004_piece9 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 9=true := by decide +kernel
private theorem w0727_0004 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 4=true :=
  (join_windows (step := 48) (j := 4) w0727_0004_piece8 w0727_0004_piece9)

private theorem w0727_0005_piece10 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 10=true := by decide +kernel
private theorem w0727_0005_piece11 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 11=true := by decide +kernel
private theorem w0727_0005 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 5=true :=
  (join_windows (step := 48) (j := 5) w0727_0005_piece10 w0727_0005_piece11)

private theorem w0727_0006_piece12 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 12=true := by decide +kernel
private theorem w0727_0006_piece13 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 13=true := by decide +kernel
private theorem w0727_0006 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 6=true :=
  (join_windows (step := 48) (j := 6) w0727_0006_piece12 w0727_0006_piece13)

private theorem w0727_0007_piece14 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 14=true := by decide +kernel
private theorem w0727_0007_piece15 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 15=true := by decide +kernel
private theorem w0727_0007 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 7=true :=
  (join_windows (step := 48) (j := 7) w0727_0007_piece14 w0727_0007_piece15)

private theorem w0727_0008_piece16 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 16=true := by decide +kernel
private theorem w0727_0008_piece17 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 17=true := by decide +kernel
private theorem w0727_0008 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 8=true :=
  (join_windows (step := 48) (j := 8) w0727_0008_piece16 w0727_0008_piece17)

private theorem w0727_0009_piece18 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 18=true := by decide +kernel
private theorem w0727_0009_piece19 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 19=true := by decide +kernel
private theorem w0727_0009 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 9=true :=
  (join_windows (step := 48) (j := 9) w0727_0009_piece18 w0727_0009_piece19)

private theorem w0727_0010_piece20 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 20=true := by decide +kernel
private theorem w0727_0010_piece21 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 48 21=true := by decide +kernel
private theorem w0727_0010 : Machine.window 9 0 Numbers.base0727 PriceData.ledger0727 96 10=true :=
  (join_windows (step := 48) (j := 10) w0727_0010_piece20 w0727_0010_piece21)

theorem batch0727_0000 : Machine.batch 9 0 Numbers.base0727 PriceData.ledger0727 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0727_0000) w0727_0001) w0727_0002) w0727_0003) w0727_0004) w0727_0005) w0727_0006) w0727_0007) w0727_0008) w0727_0009) w0727_0010)

end Levine.BookPair.IntegerChecks
