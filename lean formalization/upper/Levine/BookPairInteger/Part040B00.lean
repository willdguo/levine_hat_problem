import Levine.BookPairNumbers.Part040
import Levine.BookPairPriceData.Part040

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

private theorem w0961_0000_piece0 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 0=true := by decide +kernel
private theorem w0961_0000_piece1 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 1=true := by decide +kernel
private theorem w0961_0000 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 0=true :=
  (join_windows (step := 48) (j := 0) w0961_0000_piece0 w0961_0000_piece1)

private theorem w0961_0001_piece2 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 2=true := by decide +kernel
private theorem w0961_0001_piece3 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 3=true := by decide +kernel
private theorem w0961_0001 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 1=true :=
  (join_windows (step := 48) (j := 1) w0961_0001_piece2 w0961_0001_piece3)

private theorem w0961_0002_piece4 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 4=true := by decide +kernel
private theorem w0961_0002_piece5 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 5=true := by decide +kernel
private theorem w0961_0002 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 2=true :=
  (join_windows (step := 48) (j := 2) w0961_0002_piece4 w0961_0002_piece5)

private theorem w0961_0003_piece6 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 6=true := by decide +kernel
private theorem w0961_0003_piece7 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 7=true := by decide +kernel
private theorem w0961_0003 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 3=true :=
  (join_windows (step := 48) (j := 3) w0961_0003_piece6 w0961_0003_piece7)

private theorem w0961_0004_piece8 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 8=true := by decide +kernel
private theorem w0961_0004_piece9 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 9=true := by decide +kernel
private theorem w0961_0004 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 4=true :=
  (join_windows (step := 48) (j := 4) w0961_0004_piece8 w0961_0004_piece9)

private theorem w0961_0005_piece10 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 10=true := by decide +kernel
private theorem w0961_0005_piece11 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 11=true := by decide +kernel
private theorem w0961_0005 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 5=true :=
  (join_windows (step := 48) (j := 5) w0961_0005_piece10 w0961_0005_piece11)

private theorem w0961_0006_piece12 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 12=true := by decide +kernel
private theorem w0961_0006_piece13 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 13=true := by decide +kernel
private theorem w0961_0006 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 6=true :=
  (join_windows (step := 48) (j := 6) w0961_0006_piece12 w0961_0006_piece13)

private theorem w0961_0007_piece14 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 14=true := by decide +kernel
private theorem w0961_0007_piece15 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 15=true := by decide +kernel
private theorem w0961_0007 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 7=true :=
  (join_windows (step := 48) (j := 7) w0961_0007_piece14 w0961_0007_piece15)

private theorem w0961_0008_piece16 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 16=true := by decide +kernel
private theorem w0961_0008_piece17 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 48 17=true := by decide +kernel
private theorem w0961_0008 : Machine.window 9 0 Numbers.base0961 PriceData.ledger0961 96 8=true :=
  (join_windows (step := 48) (j := 8) w0961_0008_piece16 w0961_0008_piece17)

theorem batch0961_0000 : Machine.batch 9 0 Numbers.base0961 PriceData.ledger0961 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0961_0000) w0961_0001) w0961_0002) w0961_0003) w0961_0004) w0961_0005) w0961_0006) w0961_0007) w0961_0008)

private theorem w0958_0000_piece0 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 0=true := by decide +kernel
private theorem w0958_0000_piece1 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 1=true := by decide +kernel
private theorem w0958_0000 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 0=true :=
  (join_windows (step := 48) (j := 0) w0958_0000_piece0 w0958_0000_piece1)

private theorem w0958_0001_piece2 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 2=true := by decide +kernel
private theorem w0958_0001_piece3 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 3=true := by decide +kernel
private theorem w0958_0001 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 1=true :=
  (join_windows (step := 48) (j := 1) w0958_0001_piece2 w0958_0001_piece3)

private theorem w0958_0002_piece4 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 4=true := by decide +kernel
private theorem w0958_0002_piece5 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 5=true := by decide +kernel
private theorem w0958_0002 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 2=true :=
  (join_windows (step := 48) (j := 2) w0958_0002_piece4 w0958_0002_piece5)

private theorem w0958_0003_piece6 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 6=true := by decide +kernel
private theorem w0958_0003_piece7 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 7=true := by decide +kernel
private theorem w0958_0003 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 3=true :=
  (join_windows (step := 48) (j := 3) w0958_0003_piece6 w0958_0003_piece7)

private theorem w0958_0004_piece8 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 8=true := by decide +kernel
private theorem w0958_0004_piece9 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 9=true := by decide +kernel
private theorem w0958_0004 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 4=true :=
  (join_windows (step := 48) (j := 4) w0958_0004_piece8 w0958_0004_piece9)

private theorem w0958_0005_piece10 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 10=true := by decide +kernel
private theorem w0958_0005_piece11 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 11=true := by decide +kernel
private theorem w0958_0005 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 5=true :=
  (join_windows (step := 48) (j := 5) w0958_0005_piece10 w0958_0005_piece11)

private theorem w0958_0006_piece12 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 12=true := by decide +kernel
private theorem w0958_0006_piece13 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 13=true := by decide +kernel
private theorem w0958_0006 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 6=true :=
  (join_windows (step := 48) (j := 6) w0958_0006_piece12 w0958_0006_piece13)

private theorem w0958_0007_piece14 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 14=true := by decide +kernel
private theorem w0958_0007_piece15 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 15=true := by decide +kernel
private theorem w0958_0007 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 7=true :=
  (join_windows (step := 48) (j := 7) w0958_0007_piece14 w0958_0007_piece15)

private theorem w0958_0008_piece16 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 16=true := by decide +kernel
private theorem w0958_0008_piece17 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 17=true := by decide +kernel
private theorem w0958_0008 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 8=true :=
  (join_windows (step := 48) (j := 8) w0958_0008_piece16 w0958_0008_piece17)

private theorem w0958_0009_piece18 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 18=true := by decide +kernel
private theorem w0958_0009_piece19 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 19=true := by decide +kernel
private theorem w0958_0009 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 9=true :=
  (join_windows (step := 48) (j := 9) w0958_0009_piece18 w0958_0009_piece19)

private theorem w0958_0010_piece20 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 20=true := by decide +kernel
private theorem w0958_0010_piece21 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 48 21=true := by decide +kernel
private theorem w0958_0010 : Machine.window 10 0 Numbers.base0958 PriceData.ledger0958 96 10=true :=
  (join_windows (step := 48) (j := 10) w0958_0010_piece20 w0958_0010_piece21)

theorem batch0958_0000 : Machine.batch 10 0 Numbers.base0958 PriceData.ledger0958 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0958_0000) w0958_0001) w0958_0002) w0958_0003) w0958_0004) w0958_0005) w0958_0006) w0958_0007) w0958_0008) w0958_0009) w0958_0010)

private theorem w0959_0000_piece0 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 0=true := by decide +kernel
private theorem w0959_0000_piece1 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 1=true := by decide +kernel
private theorem w0959_0000 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 0=true :=
  (join_windows (step := 48) (j := 0) w0959_0000_piece0 w0959_0000_piece1)

private theorem w0959_0001_piece2 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 2=true := by decide +kernel
private theorem w0959_0001_piece3 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 3=true := by decide +kernel
private theorem w0959_0001 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 1=true :=
  (join_windows (step := 48) (j := 1) w0959_0001_piece2 w0959_0001_piece3)

private theorem w0959_0002_piece4 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 4=true := by decide +kernel
private theorem w0959_0002_piece5 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 5=true := by decide +kernel
private theorem w0959_0002 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 2=true :=
  (join_windows (step := 48) (j := 2) w0959_0002_piece4 w0959_0002_piece5)

private theorem w0959_0003_piece6 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 6=true := by decide +kernel
private theorem w0959_0003_piece7 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 7=true := by decide +kernel
private theorem w0959_0003 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 3=true :=
  (join_windows (step := 48) (j := 3) w0959_0003_piece6 w0959_0003_piece7)

private theorem w0959_0004_piece8 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 8=true := by decide +kernel
private theorem w0959_0004_piece9 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 9=true := by decide +kernel
private theorem w0959_0004 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 4=true :=
  (join_windows (step := 48) (j := 4) w0959_0004_piece8 w0959_0004_piece9)

private theorem w0959_0005_piece10 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 10=true := by decide +kernel
private theorem w0959_0005_piece11 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 11=true := by decide +kernel
private theorem w0959_0005 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 5=true :=
  (join_windows (step := 48) (j := 5) w0959_0005_piece10 w0959_0005_piece11)

private theorem w0959_0006_piece12 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 12=true := by decide +kernel
private theorem w0959_0006_piece13 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 13=true := by decide +kernel
private theorem w0959_0006 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 6=true :=
  (join_windows (step := 48) (j := 6) w0959_0006_piece12 w0959_0006_piece13)

private theorem w0959_0007_piece14 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 14=true := by decide +kernel
private theorem w0959_0007_piece15 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 15=true := by decide +kernel
private theorem w0959_0007 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 7=true :=
  (join_windows (step := 48) (j := 7) w0959_0007_piece14 w0959_0007_piece15)

private theorem w0959_0008_piece16 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 16=true := by decide +kernel
private theorem w0959_0008_piece17 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 17=true := by decide +kernel
private theorem w0959_0008 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 8=true :=
  (join_windows (step := 48) (j := 8) w0959_0008_piece16 w0959_0008_piece17)

private theorem w0959_0009_piece18 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 18=true := by decide +kernel
private theorem w0959_0009_piece19 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 19=true := by decide +kernel
private theorem w0959_0009 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 9=true :=
  (join_windows (step := 48) (j := 9) w0959_0009_piece18 w0959_0009_piece19)

private theorem w0959_0010_piece20 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 20=true := by decide +kernel
private theorem w0959_0010_piece21 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 21=true := by decide +kernel
private theorem w0959_0010 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 10=true :=
  (join_windows (step := 48) (j := 10) w0959_0010_piece20 w0959_0010_piece21)

private theorem w0959_0011_piece22 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 22=true := by decide +kernel
private theorem w0959_0011_piece23 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 23=true := by decide +kernel
private theorem w0959_0011 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 11=true :=
  (join_windows (step := 48) (j := 11) w0959_0011_piece22 w0959_0011_piece23)

private theorem w0959_0012_piece24 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 24=true := by decide +kernel
private theorem w0959_0012_piece25 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 48 25=true := by decide +kernel
private theorem w0959_0012 : Machine.window 8 0 Numbers.base0959 PriceData.ledger0959 96 12=true :=
  (join_windows (step := 48) (j := 12) w0959_0012_piece24 w0959_0012_piece25)

theorem batch0959_0000 : Machine.batch 8 0 Numbers.base0959 PriceData.ledger0959 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0959_0000) w0959_0001) w0959_0002) w0959_0003) w0959_0004) w0959_0005) w0959_0006) w0959_0007) w0959_0008) w0959_0009) w0959_0010) w0959_0011) w0959_0012)

private theorem w0960_0000_piece0 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 0=true := by decide +kernel
private theorem w0960_0000_piece1 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 1=true := by decide +kernel
private theorem w0960_0000 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 0=true :=
  (join_windows (step := 48) (j := 0) w0960_0000_piece0 w0960_0000_piece1)

private theorem w0960_0001_piece2 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 2=true := by decide +kernel
private theorem w0960_0001_piece3 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 3=true := by decide +kernel
private theorem w0960_0001 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 1=true :=
  (join_windows (step := 48) (j := 1) w0960_0001_piece2 w0960_0001_piece3)

private theorem w0960_0002_piece4 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 4=true := by decide +kernel
private theorem w0960_0002_piece5 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 5=true := by decide +kernel
private theorem w0960_0002 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 2=true :=
  (join_windows (step := 48) (j := 2) w0960_0002_piece4 w0960_0002_piece5)

private theorem w0960_0003_piece6 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 6=true := by decide +kernel
private theorem w0960_0003_piece7 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 7=true := by decide +kernel
private theorem w0960_0003 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 3=true :=
  (join_windows (step := 48) (j := 3) w0960_0003_piece6 w0960_0003_piece7)

private theorem w0960_0004_piece8 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 8=true := by decide +kernel
private theorem w0960_0004_piece9 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 9=true := by decide +kernel
private theorem w0960_0004 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 4=true :=
  (join_windows (step := 48) (j := 4) w0960_0004_piece8 w0960_0004_piece9)

private theorem w0960_0005_piece10 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 10=true := by decide +kernel
private theorem w0960_0005_piece11 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 11=true := by decide +kernel
private theorem w0960_0005 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 5=true :=
  (join_windows (step := 48) (j := 5) w0960_0005_piece10 w0960_0005_piece11)

private theorem w0960_0006_piece12 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 12=true := by decide +kernel
private theorem w0960_0006_piece13 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 13=true := by decide +kernel
private theorem w0960_0006 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 6=true :=
  (join_windows (step := 48) (j := 6) w0960_0006_piece12 w0960_0006_piece13)

private theorem w0960_0007_piece14 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 14=true := by decide +kernel
private theorem w0960_0007_piece15 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 15=true := by decide +kernel
private theorem w0960_0007 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 7=true :=
  (join_windows (step := 48) (j := 7) w0960_0007_piece14 w0960_0007_piece15)

private theorem w0960_0008_piece16 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 16=true := by decide +kernel
private theorem w0960_0008_piece17 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 17=true := by decide +kernel
private theorem w0960_0008 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 8=true :=
  (join_windows (step := 48) (j := 8) w0960_0008_piece16 w0960_0008_piece17)

private theorem w0960_0009_piece18 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 18=true := by decide +kernel
private theorem w0960_0009_piece19 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 19=true := by decide +kernel
private theorem w0960_0009 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 9=true :=
  (join_windows (step := 48) (j := 9) w0960_0009_piece18 w0960_0009_piece19)

private theorem w0960_0010_piece20 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 20=true := by decide +kernel
private theorem w0960_0010_piece21 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 21=true := by decide +kernel
private theorem w0960_0010 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 10=true :=
  (join_windows (step := 48) (j := 10) w0960_0010_piece20 w0960_0010_piece21)

private theorem w0960_0011_piece22 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 22=true := by decide +kernel
private theorem w0960_0011_piece23 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 23=true := by decide +kernel
private theorem w0960_0011 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 11=true :=
  (join_windows (step := 48) (j := 11) w0960_0011_piece22 w0960_0011_piece23)

private theorem w0960_0012_piece24 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 24=true := by decide +kernel
private theorem w0960_0012_piece25 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 25=true := by decide +kernel
private theorem w0960_0012 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 12=true :=
  (join_windows (step := 48) (j := 12) w0960_0012_piece24 w0960_0012_piece25)

private theorem w0960_0013_piece26 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 26=true := by decide +kernel
private theorem w0960_0013_piece27 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 27=true := by decide +kernel
private theorem w0960_0013 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 13=true :=
  (join_windows (step := 48) (j := 13) w0960_0013_piece26 w0960_0013_piece27)

private theorem w0960_0014_piece28 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 28=true := by decide +kernel
private theorem w0960_0014_piece29 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 29=true := by decide +kernel
private theorem w0960_0014 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 14=true :=
  (join_windows (step := 48) (j := 14) w0960_0014_piece28 w0960_0014_piece29)

private theorem w0960_0015_piece30 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 30=true := by decide +kernel
private theorem w0960_0015_piece31 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 31=true := by decide +kernel
private theorem w0960_0015 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 15=true :=
  (join_windows (step := 48) (j := 15) w0960_0015_piece30 w0960_0015_piece31)

private theorem w0960_0016_piece32 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 32=true := by decide +kernel
private theorem w0960_0016_piece33 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 33=true := by decide +kernel
private theorem w0960_0016 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 16=true :=
  (join_windows (step := 48) (j := 16) w0960_0016_piece32 w0960_0016_piece33)

private theorem w0960_0017_piece34 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 34=true := by decide +kernel
private theorem w0960_0017_piece35 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 35=true := by decide +kernel
private theorem w0960_0017 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 17=true :=
  (join_windows (step := 48) (j := 17) w0960_0017_piece34 w0960_0017_piece35)

private theorem w0960_0018_piece36 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 36=true := by decide +kernel
private theorem w0960_0018_piece37 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 48 37=true := by decide +kernel
private theorem w0960_0018 : Machine.window 9 0 Numbers.base0960 PriceData.ledger0960 96 18=true :=
  (join_windows (step := 48) (j := 18) w0960_0018_piece36 w0960_0018_piece37)

theorem batch0960_0000 : Machine.batch 9 0 Numbers.base0960 PriceData.ledger0960 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0960_0000) w0960_0001) w0960_0002) w0960_0003) w0960_0004) w0960_0005) w0960_0006) w0960_0007) w0960_0008) w0960_0009) w0960_0010) w0960_0011) w0960_0012) w0960_0013) w0960_0014) w0960_0015) w0960_0016) w0960_0017) w0960_0018)

private theorem w0957_0000_piece0 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 0=true := by decide +kernel
private theorem w0957_0000_piece1 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 1=true := by decide +kernel
private theorem w0957_0000 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 0=true :=
  (join_windows (step := 48) (j := 0) w0957_0000_piece0 w0957_0000_piece1)

private theorem w0957_0001_piece2 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 2=true := by decide +kernel
private theorem w0957_0001_piece3 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 3=true := by decide +kernel
private theorem w0957_0001 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 1=true :=
  (join_windows (step := 48) (j := 1) w0957_0001_piece2 w0957_0001_piece3)

private theorem w0957_0002_piece4 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 4=true := by decide +kernel
private theorem w0957_0002_piece5 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 5=true := by decide +kernel
private theorem w0957_0002 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 2=true :=
  (join_windows (step := 48) (j := 2) w0957_0002_piece4 w0957_0002_piece5)

private theorem w0957_0003_piece6 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 6=true := by decide +kernel
private theorem w0957_0003_piece7 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 7=true := by decide +kernel
private theorem w0957_0003 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 3=true :=
  (join_windows (step := 48) (j := 3) w0957_0003_piece6 w0957_0003_piece7)

private theorem w0957_0004_piece8 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 8=true := by decide +kernel
private theorem w0957_0004_piece9 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 9=true := by decide +kernel
private theorem w0957_0004 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 4=true :=
  (join_windows (step := 48) (j := 4) w0957_0004_piece8 w0957_0004_piece9)

private theorem w0957_0005_piece10 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 10=true := by decide +kernel
private theorem w0957_0005_piece11 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 11=true := by decide +kernel
private theorem w0957_0005 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 5=true :=
  (join_windows (step := 48) (j := 5) w0957_0005_piece10 w0957_0005_piece11)

private theorem w0957_0006_piece12 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 12=true := by decide +kernel
private theorem w0957_0006_piece13 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 13=true := by decide +kernel
private theorem w0957_0006 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 6=true :=
  (join_windows (step := 48) (j := 6) w0957_0006_piece12 w0957_0006_piece13)

private theorem w0957_0007_piece14 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 14=true := by decide +kernel
private theorem w0957_0007_piece15 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 15=true := by decide +kernel
private theorem w0957_0007 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 7=true :=
  (join_windows (step := 48) (j := 7) w0957_0007_piece14 w0957_0007_piece15)

private theorem w0957_0008_piece16 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 16=true := by decide +kernel
private theorem w0957_0008_piece17 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 17=true := by decide +kernel
private theorem w0957_0008 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 8=true :=
  (join_windows (step := 48) (j := 8) w0957_0008_piece16 w0957_0008_piece17)

private theorem w0957_0009_piece18 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 18=true := by decide +kernel
private theorem w0957_0009_piece19 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 19=true := by decide +kernel
private theorem w0957_0009 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 9=true :=
  (join_windows (step := 48) (j := 9) w0957_0009_piece18 w0957_0009_piece19)

private theorem w0957_0010_piece20 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 20=true := by decide +kernel
private theorem w0957_0010_piece21 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 21=true := by decide +kernel
private theorem w0957_0010 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 10=true :=
  (join_windows (step := 48) (j := 10) w0957_0010_piece20 w0957_0010_piece21)

private theorem w0957_0011_piece22 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 22=true := by decide +kernel
private theorem w0957_0011_piece23 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 23=true := by decide +kernel
private theorem w0957_0011 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 11=true :=
  (join_windows (step := 48) (j := 11) w0957_0011_piece22 w0957_0011_piece23)

private theorem w0957_0012_piece24 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 24=true := by decide +kernel
private theorem w0957_0012_piece25 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 25=true := by decide +kernel
private theorem w0957_0012 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 12=true :=
  (join_windows (step := 48) (j := 12) w0957_0012_piece24 w0957_0012_piece25)

private theorem w0957_0013_piece26 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 26=true := by decide +kernel
private theorem w0957_0013_piece27 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 27=true := by decide +kernel
private theorem w0957_0013 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 13=true :=
  (join_windows (step := 48) (j := 13) w0957_0013_piece26 w0957_0013_piece27)

private theorem w0957_0014_piece28 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 28=true := by decide +kernel
private theorem w0957_0014_piece29 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 29=true := by decide +kernel
private theorem w0957_0014 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 14=true :=
  (join_windows (step := 48) (j := 14) w0957_0014_piece28 w0957_0014_piece29)

private theorem w0957_0015_piece30 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 30=true := by decide +kernel
private theorem w0957_0015_piece31 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 31=true := by decide +kernel
private theorem w0957_0015 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 15=true :=
  (join_windows (step := 48) (j := 15) w0957_0015_piece30 w0957_0015_piece31)

private theorem w0957_0016_piece32 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 32=true := by decide +kernel
private theorem w0957_0016_piece33 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 33=true := by decide +kernel
private theorem w0957_0016 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 16=true :=
  (join_windows (step := 48) (j := 16) w0957_0016_piece32 w0957_0016_piece33)

private theorem w0957_0017_piece34 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 34=true := by decide +kernel
private theorem w0957_0017_piece35 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 35=true := by decide +kernel
private theorem w0957_0017 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 17=true :=
  (join_windows (step := 48) (j := 17) w0957_0017_piece34 w0957_0017_piece35)

private theorem w0957_0018_piece36 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 36=true := by decide +kernel
private theorem w0957_0018_piece37 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 37=true := by decide +kernel
private theorem w0957_0018 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 18=true :=
  (join_windows (step := 48) (j := 18) w0957_0018_piece36 w0957_0018_piece37)

private theorem w0957_0019_piece38 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 38=true := by decide +kernel
private theorem w0957_0019_piece39 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 48 39=true := by decide +kernel
private theorem w0957_0019 : Machine.window 9 0 Numbers.base0957 PriceData.ledger0957 96 19=true :=
  (join_windows (step := 48) (j := 19) w0957_0019_piece38 w0957_0019_piece39)

theorem batch0957_0000 : Machine.batch 9 0 Numbers.base0957 PriceData.ledger0957 96 0 20=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0957_0000) w0957_0001) w0957_0002) w0957_0003) w0957_0004) w0957_0005) w0957_0006) w0957_0007) w0957_0008) w0957_0009) w0957_0010) w0957_0011) w0957_0012) w0957_0013) w0957_0014) w0957_0015) w0957_0016) w0957_0017) w0957_0018) w0957_0019)

end Levine.BookPair.IntegerChecks
