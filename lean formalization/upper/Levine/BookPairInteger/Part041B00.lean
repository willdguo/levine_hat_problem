import Levine.BookPairNumbers.Part041
import Levine.BookPairPriceData.Part041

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

private theorem w0975_0000_piece0 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 0=true := by decide +kernel
private theorem w0975_0000_piece1 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 1=true := by decide +kernel
private theorem w0975_0000 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 0=true :=
  (join_windows (step := 48) (j := 0) w0975_0000_piece0 w0975_0000_piece1)

private theorem w0975_0001_piece2 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 2=true := by decide +kernel
private theorem w0975_0001_piece3 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 3=true := by decide +kernel
private theorem w0975_0001 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 1=true :=
  (join_windows (step := 48) (j := 1) w0975_0001_piece2 w0975_0001_piece3)

private theorem w0975_0002_piece4 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 4=true := by decide +kernel
private theorem w0975_0002_piece5 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 5=true := by decide +kernel
private theorem w0975_0002 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 2=true :=
  (join_windows (step := 48) (j := 2) w0975_0002_piece4 w0975_0002_piece5)

private theorem w0975_0003_piece6 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 6=true := by decide +kernel
private theorem w0975_0003_piece7 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 7=true := by decide +kernel
private theorem w0975_0003 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 3=true :=
  (join_windows (step := 48) (j := 3) w0975_0003_piece6 w0975_0003_piece7)

private theorem w0975_0004_piece8 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 8=true := by decide +kernel
private theorem w0975_0004_piece9 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 9=true := by decide +kernel
private theorem w0975_0004 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 4=true :=
  (join_windows (step := 48) (j := 4) w0975_0004_piece8 w0975_0004_piece9)

private theorem w0975_0005_piece10 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 10=true := by decide +kernel
private theorem w0975_0005_piece11 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 11=true := by decide +kernel
private theorem w0975_0005 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 5=true :=
  (join_windows (step := 48) (j := 5) w0975_0005_piece10 w0975_0005_piece11)

private theorem w0975_0006_piece12 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 12=true := by decide +kernel
private theorem w0975_0006_piece13 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 13=true := by decide +kernel
private theorem w0975_0006 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 6=true :=
  (join_windows (step := 48) (j := 6) w0975_0006_piece12 w0975_0006_piece13)

private theorem w0975_0007_piece14 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 14=true := by decide +kernel
private theorem w0975_0007_piece15 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 15=true := by decide +kernel
private theorem w0975_0007 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 7=true :=
  (join_windows (step := 48) (j := 7) w0975_0007_piece14 w0975_0007_piece15)

private theorem w0975_0008_piece16 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 16=true := by decide +kernel
private theorem w0975_0008_piece17 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 48 17=true := by decide +kernel
private theorem w0975_0008 : Machine.window 9 0 Numbers.base0975 PriceData.ledger0975 96 8=true :=
  (join_windows (step := 48) (j := 8) w0975_0008_piece16 w0975_0008_piece17)

theorem batch0975_0000 : Machine.batch 9 0 Numbers.base0975 PriceData.ledger0975 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0975_0000) w0975_0001) w0975_0002) w0975_0003) w0975_0004) w0975_0005) w0975_0006) w0975_0007) w0975_0008)

private theorem w0972_0000_piece0 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 0=true := by decide +kernel
private theorem w0972_0000_piece1 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 1=true := by decide +kernel
private theorem w0972_0000 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 0=true :=
  (join_windows (step := 48) (j := 0) w0972_0000_piece0 w0972_0000_piece1)

private theorem w0972_0001_piece2 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 2=true := by decide +kernel
private theorem w0972_0001_piece3 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 3=true := by decide +kernel
private theorem w0972_0001 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 1=true :=
  (join_windows (step := 48) (j := 1) w0972_0001_piece2 w0972_0001_piece3)

private theorem w0972_0002_piece4 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 4=true := by decide +kernel
private theorem w0972_0002_piece5 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 5=true := by decide +kernel
private theorem w0972_0002 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 2=true :=
  (join_windows (step := 48) (j := 2) w0972_0002_piece4 w0972_0002_piece5)

private theorem w0972_0003_piece6 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 6=true := by decide +kernel
private theorem w0972_0003_piece7 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 7=true := by decide +kernel
private theorem w0972_0003 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 3=true :=
  (join_windows (step := 48) (j := 3) w0972_0003_piece6 w0972_0003_piece7)

private theorem w0972_0004_piece8 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 8=true := by decide +kernel
private theorem w0972_0004_piece9 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 9=true := by decide +kernel
private theorem w0972_0004 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 4=true :=
  (join_windows (step := 48) (j := 4) w0972_0004_piece8 w0972_0004_piece9)

private theorem w0972_0005_piece10 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 10=true := by decide +kernel
private theorem w0972_0005_piece11 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 11=true := by decide +kernel
private theorem w0972_0005 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 5=true :=
  (join_windows (step := 48) (j := 5) w0972_0005_piece10 w0972_0005_piece11)

private theorem w0972_0006_piece12 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 12=true := by decide +kernel
private theorem w0972_0006_piece13 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 13=true := by decide +kernel
private theorem w0972_0006 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 6=true :=
  (join_windows (step := 48) (j := 6) w0972_0006_piece12 w0972_0006_piece13)

private theorem w0972_0007_piece14 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 14=true := by decide +kernel
private theorem w0972_0007_piece15 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 15=true := by decide +kernel
private theorem w0972_0007 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 7=true :=
  (join_windows (step := 48) (j := 7) w0972_0007_piece14 w0972_0007_piece15)

private theorem w0972_0008_piece16 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 16=true := by decide +kernel
private theorem w0972_0008_piece17 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 17=true := by decide +kernel
private theorem w0972_0008 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 8=true :=
  (join_windows (step := 48) (j := 8) w0972_0008_piece16 w0972_0008_piece17)

private theorem w0972_0009_piece18 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 18=true := by decide +kernel
private theorem w0972_0009_piece19 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 19=true := by decide +kernel
private theorem w0972_0009 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 9=true :=
  (join_windows (step := 48) (j := 9) w0972_0009_piece18 w0972_0009_piece19)

private theorem w0972_0010_piece20 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 20=true := by decide +kernel
private theorem w0972_0010_piece21 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 21=true := by decide +kernel
private theorem w0972_0010 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 10=true :=
  (join_windows (step := 48) (j := 10) w0972_0010_piece20 w0972_0010_piece21)

private theorem w0972_0011_piece22 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 22=true := by decide +kernel
private theorem w0972_0011_piece23 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 23=true := by decide +kernel
private theorem w0972_0011 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 11=true :=
  (join_windows (step := 48) (j := 11) w0972_0011_piece22 w0972_0011_piece23)

private theorem w0972_0012_piece24 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 24=true := by decide +kernel
private theorem w0972_0012_piece25 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 48 25=true := by decide +kernel
private theorem w0972_0012 : Machine.window 8 0 Numbers.base0972 PriceData.ledger0972 96 12=true :=
  (join_windows (step := 48) (j := 12) w0972_0012_piece24 w0972_0012_piece25)

theorem batch0972_0000 : Machine.batch 8 0 Numbers.base0972 PriceData.ledger0972 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0972_0000) w0972_0001) w0972_0002) w0972_0003) w0972_0004) w0972_0005) w0972_0006) w0972_0007) w0972_0008) w0972_0009) w0972_0010) w0972_0011) w0972_0012)

private theorem w0974_0000_piece0 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 0=true := by decide +kernel
private theorem w0974_0000_piece1 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 1=true := by decide +kernel
private theorem w0974_0000 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 0=true :=
  (join_windows (step := 48) (j := 0) w0974_0000_piece0 w0974_0000_piece1)

private theorem w0974_0001_piece2 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 2=true := by decide +kernel
private theorem w0974_0001_piece3 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 3=true := by decide +kernel
private theorem w0974_0001 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 1=true :=
  (join_windows (step := 48) (j := 1) w0974_0001_piece2 w0974_0001_piece3)

private theorem w0974_0002_piece4 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 4=true := by decide +kernel
private theorem w0974_0002_piece5 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 5=true := by decide +kernel
private theorem w0974_0002 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 2=true :=
  (join_windows (step := 48) (j := 2) w0974_0002_piece4 w0974_0002_piece5)

private theorem w0974_0003_piece6 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 6=true := by decide +kernel
private theorem w0974_0003_piece7 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 7=true := by decide +kernel
private theorem w0974_0003 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 3=true :=
  (join_windows (step := 48) (j := 3) w0974_0003_piece6 w0974_0003_piece7)

private theorem w0974_0004_piece8 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 8=true := by decide +kernel
private theorem w0974_0004_piece9 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 9=true := by decide +kernel
private theorem w0974_0004 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 4=true :=
  (join_windows (step := 48) (j := 4) w0974_0004_piece8 w0974_0004_piece9)

private theorem w0974_0005_piece10 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 10=true := by decide +kernel
private theorem w0974_0005_piece11 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 11=true := by decide +kernel
private theorem w0974_0005 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 5=true :=
  (join_windows (step := 48) (j := 5) w0974_0005_piece10 w0974_0005_piece11)

private theorem w0974_0006_piece12 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 12=true := by decide +kernel
private theorem w0974_0006_piece13 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 13=true := by decide +kernel
private theorem w0974_0006 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 6=true :=
  (join_windows (step := 48) (j := 6) w0974_0006_piece12 w0974_0006_piece13)

private theorem w0974_0007_piece14 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 14=true := by decide +kernel
private theorem w0974_0007_piece15 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 15=true := by decide +kernel
private theorem w0974_0007 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 7=true :=
  (join_windows (step := 48) (j := 7) w0974_0007_piece14 w0974_0007_piece15)

private theorem w0974_0008_piece16 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 16=true := by decide +kernel
private theorem w0974_0008_piece17 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 17=true := by decide +kernel
private theorem w0974_0008 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 8=true :=
  (join_windows (step := 48) (j := 8) w0974_0008_piece16 w0974_0008_piece17)

private theorem w0974_0009_piece18 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 18=true := by decide +kernel
private theorem w0974_0009_piece19 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 19=true := by decide +kernel
private theorem w0974_0009 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 9=true :=
  (join_windows (step := 48) (j := 9) w0974_0009_piece18 w0974_0009_piece19)

private theorem w0974_0010_piece20 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 20=true := by decide +kernel
private theorem w0974_0010_piece21 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 21=true := by decide +kernel
private theorem w0974_0010 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 10=true :=
  (join_windows (step := 48) (j := 10) w0974_0010_piece20 w0974_0010_piece21)

private theorem w0974_0011_piece22 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 22=true := by decide +kernel
private theorem w0974_0011_piece23 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 23=true := by decide +kernel
private theorem w0974_0011 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 11=true :=
  (join_windows (step := 48) (j := 11) w0974_0011_piece22 w0974_0011_piece23)

private theorem w0974_0012_piece24 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 24=true := by decide +kernel
private theorem w0974_0012_piece25 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 48 25=true := by decide +kernel
private theorem w0974_0012 : Machine.window 8 0 Numbers.base0974 PriceData.ledger0974 96 12=true :=
  (join_windows (step := 48) (j := 12) w0974_0012_piece24 w0974_0012_piece25)

theorem batch0974_0000 : Machine.batch 8 0 Numbers.base0974 PriceData.ledger0974 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0974_0000) w0974_0001) w0974_0002) w0974_0003) w0974_0004) w0974_0005) w0974_0006) w0974_0007) w0974_0008) w0974_0009) w0974_0010) w0974_0011) w0974_0012)

private theorem w0970_0000_piece0 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 0=true := by decide +kernel
private theorem w0970_0000_piece1 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 1=true := by decide +kernel
private theorem w0970_0000 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 0=true :=
  (join_windows (step := 48) (j := 0) w0970_0000_piece0 w0970_0000_piece1)

private theorem w0970_0001_piece2 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 2=true := by decide +kernel
private theorem w0970_0001_piece3 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 3=true := by decide +kernel
private theorem w0970_0001 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 1=true :=
  (join_windows (step := 48) (j := 1) w0970_0001_piece2 w0970_0001_piece3)

private theorem w0970_0002_piece4 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 4=true := by decide +kernel
private theorem w0970_0002_piece5 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 5=true := by decide +kernel
private theorem w0970_0002 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 2=true :=
  (join_windows (step := 48) (j := 2) w0970_0002_piece4 w0970_0002_piece5)

private theorem w0970_0003_piece6 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 6=true := by decide +kernel
private theorem w0970_0003_piece7 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 7=true := by decide +kernel
private theorem w0970_0003 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 3=true :=
  (join_windows (step := 48) (j := 3) w0970_0003_piece6 w0970_0003_piece7)

private theorem w0970_0004_piece8 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 8=true := by decide +kernel
private theorem w0970_0004_piece9 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 9=true := by decide +kernel
private theorem w0970_0004 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 4=true :=
  (join_windows (step := 48) (j := 4) w0970_0004_piece8 w0970_0004_piece9)

private theorem w0970_0005_piece10 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 10=true := by decide +kernel
private theorem w0970_0005_piece11 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 11=true := by decide +kernel
private theorem w0970_0005 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 5=true :=
  (join_windows (step := 48) (j := 5) w0970_0005_piece10 w0970_0005_piece11)

private theorem w0970_0006_piece12 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 12=true := by decide +kernel
private theorem w0970_0006_piece13 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 13=true := by decide +kernel
private theorem w0970_0006 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 6=true :=
  (join_windows (step := 48) (j := 6) w0970_0006_piece12 w0970_0006_piece13)

private theorem w0970_0007_piece14 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 14=true := by decide +kernel
private theorem w0970_0007_piece15 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 15=true := by decide +kernel
private theorem w0970_0007 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 7=true :=
  (join_windows (step := 48) (j := 7) w0970_0007_piece14 w0970_0007_piece15)

private theorem w0970_0008_piece16 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 16=true := by decide +kernel
private theorem w0970_0008_piece17 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 17=true := by decide +kernel
private theorem w0970_0008 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 8=true :=
  (join_windows (step := 48) (j := 8) w0970_0008_piece16 w0970_0008_piece17)

private theorem w0970_0009_piece18 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 18=true := by decide +kernel
private theorem w0970_0009_piece19 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 19=true := by decide +kernel
private theorem w0970_0009 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 9=true :=
  (join_windows (step := 48) (j := 9) w0970_0009_piece18 w0970_0009_piece19)

private theorem w0970_0010_piece20 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 20=true := by decide +kernel
private theorem w0970_0010_piece21 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 21=true := by decide +kernel
private theorem w0970_0010 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 10=true :=
  (join_windows (step := 48) (j := 10) w0970_0010_piece20 w0970_0010_piece21)

private theorem w0970_0011_piece22 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 22=true := by decide +kernel
private theorem w0970_0011_piece23 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 23=true := by decide +kernel
private theorem w0970_0011 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 11=true :=
  (join_windows (step := 48) (j := 11) w0970_0011_piece22 w0970_0011_piece23)

private theorem w0970_0012_piece24 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 24=true := by decide +kernel
private theorem w0970_0012_piece25 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 25=true := by decide +kernel
private theorem w0970_0012 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 12=true :=
  (join_windows (step := 48) (j := 12) w0970_0012_piece24 w0970_0012_piece25)

private theorem w0970_0013_piece26 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 26=true := by decide +kernel
private theorem w0970_0013_piece27 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 27=true := by decide +kernel
private theorem w0970_0013 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 13=true :=
  (join_windows (step := 48) (j := 13) w0970_0013_piece26 w0970_0013_piece27)

private theorem w0970_0014_piece28 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 28=true := by decide +kernel
private theorem w0970_0014_piece29 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 48 29=true := by decide +kernel
private theorem w0970_0014 : Machine.window 9 0 Numbers.base0970 PriceData.ledger0970 96 14=true :=
  (join_windows (step := 48) (j := 14) w0970_0014_piece28 w0970_0014_piece29)

theorem batch0970_0000 : Machine.batch 9 0 Numbers.base0970 PriceData.ledger0970 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0970_0000) w0970_0001) w0970_0002) w0970_0003) w0970_0004) w0970_0005) w0970_0006) w0970_0007) w0970_0008) w0970_0009) w0970_0010) w0970_0011) w0970_0012) w0970_0013) w0970_0014)

private theorem w0969_0000_piece0 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 0=true := by decide +kernel
private theorem w0969_0000_piece1 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 1=true := by decide +kernel
private theorem w0969_0000 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 0=true :=
  (join_windows (step := 48) (j := 0) w0969_0000_piece0 w0969_0000_piece1)

private theorem w0969_0001_piece2 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 2=true := by decide +kernel
private theorem w0969_0001_piece3 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 3=true := by decide +kernel
private theorem w0969_0001 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 1=true :=
  (join_windows (step := 48) (j := 1) w0969_0001_piece2 w0969_0001_piece3)

private theorem w0969_0002_piece4 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 4=true := by decide +kernel
private theorem w0969_0002_piece5 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 5=true := by decide +kernel
private theorem w0969_0002 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 2=true :=
  (join_windows (step := 48) (j := 2) w0969_0002_piece4 w0969_0002_piece5)

private theorem w0969_0003_piece6 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 6=true := by decide +kernel
private theorem w0969_0003_piece7 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 7=true := by decide +kernel
private theorem w0969_0003 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 3=true :=
  (join_windows (step := 48) (j := 3) w0969_0003_piece6 w0969_0003_piece7)

private theorem w0969_0004_piece8 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 8=true := by decide +kernel
private theorem w0969_0004_piece9 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 9=true := by decide +kernel
private theorem w0969_0004 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 4=true :=
  (join_windows (step := 48) (j := 4) w0969_0004_piece8 w0969_0004_piece9)

private theorem w0969_0005_piece10 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 10=true := by decide +kernel
private theorem w0969_0005_piece11 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 11=true := by decide +kernel
private theorem w0969_0005 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 5=true :=
  (join_windows (step := 48) (j := 5) w0969_0005_piece10 w0969_0005_piece11)

private theorem w0969_0006_piece12 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 12=true := by decide +kernel
private theorem w0969_0006_piece13 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 13=true := by decide +kernel
private theorem w0969_0006 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 6=true :=
  (join_windows (step := 48) (j := 6) w0969_0006_piece12 w0969_0006_piece13)

private theorem w0969_0007_piece14 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 14=true := by decide +kernel
private theorem w0969_0007_piece15 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 15=true := by decide +kernel
private theorem w0969_0007 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 7=true :=
  (join_windows (step := 48) (j := 7) w0969_0007_piece14 w0969_0007_piece15)

private theorem w0969_0008_piece16 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 16=true := by decide +kernel
private theorem w0969_0008_piece17 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 17=true := by decide +kernel
private theorem w0969_0008 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 8=true :=
  (join_windows (step := 48) (j := 8) w0969_0008_piece16 w0969_0008_piece17)

private theorem w0969_0009_piece18 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 18=true := by decide +kernel
private theorem w0969_0009_piece19 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 19=true := by decide +kernel
private theorem w0969_0009 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 9=true :=
  (join_windows (step := 48) (j := 9) w0969_0009_piece18 w0969_0009_piece19)

private theorem w0969_0010_piece20 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 20=true := by decide +kernel
private theorem w0969_0010_piece21 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 21=true := by decide +kernel
private theorem w0969_0010 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 10=true :=
  (join_windows (step := 48) (j := 10) w0969_0010_piece20 w0969_0010_piece21)

private theorem w0969_0011_piece22 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 22=true := by decide +kernel
private theorem w0969_0011_piece23 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 23=true := by decide +kernel
private theorem w0969_0011 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 11=true :=
  (join_windows (step := 48) (j := 11) w0969_0011_piece22 w0969_0011_piece23)

private theorem w0969_0012_piece24 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 24=true := by decide +kernel
private theorem w0969_0012_piece25 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 25=true := by decide +kernel
private theorem w0969_0012 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 12=true :=
  (join_windows (step := 48) (j := 12) w0969_0012_piece24 w0969_0012_piece25)

private theorem w0969_0013_piece26 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 26=true := by decide +kernel
private theorem w0969_0013_piece27 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 27=true := by decide +kernel
private theorem w0969_0013 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 13=true :=
  (join_windows (step := 48) (j := 13) w0969_0013_piece26 w0969_0013_piece27)

private theorem w0969_0014_piece28 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 28=true := by decide +kernel
private theorem w0969_0014_piece29 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 48 29=true := by decide +kernel
private theorem w0969_0014 : Machine.window 9 0 Numbers.base0969 PriceData.ledger0969 96 14=true :=
  (join_windows (step := 48) (j := 14) w0969_0014_piece28 w0969_0014_piece29)

theorem batch0969_0000 : Machine.batch 9 0 Numbers.base0969 PriceData.ledger0969 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0969_0000) w0969_0001) w0969_0002) w0969_0003) w0969_0004) w0969_0005) w0969_0006) w0969_0007) w0969_0008) w0969_0009) w0969_0010) w0969_0011) w0969_0012) w0969_0013) w0969_0014)

end Levine.BookPair.IntegerChecks
