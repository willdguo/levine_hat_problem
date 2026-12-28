import Levine.BookPairNumbers.Part080
import Levine.BookPairPriceData.Part080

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

private theorem w8247_0000_piece0 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 0=true := by decide +kernel
private theorem w8247_0000_piece1 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 1=true := by decide +kernel
private theorem w8247_0000 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 0=true :=
  (join_windows (step := 48) (j := 0) w8247_0000_piece0 w8247_0000_piece1)

private theorem w8247_0001_piece2 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 2=true := by decide +kernel
private theorem w8247_0001_piece3 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 3=true := by decide +kernel
private theorem w8247_0001 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 1=true :=
  (join_windows (step := 48) (j := 1) w8247_0001_piece2 w8247_0001_piece3)

private theorem w8247_0002_piece4 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 4=true := by decide +kernel
private theorem w8247_0002_piece5 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 5=true := by decide +kernel
private theorem w8247_0002 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 2=true :=
  (join_windows (step := 48) (j := 2) w8247_0002_piece4 w8247_0002_piece5)

private theorem w8247_0003_piece6 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 6=true := by decide +kernel
private theorem w8247_0003_piece7 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 7=true := by decide +kernel
private theorem w8247_0003 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 3=true :=
  (join_windows (step := 48) (j := 3) w8247_0003_piece6 w8247_0003_piece7)

private theorem w8247_0004_piece8 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 8=true := by decide +kernel
private theorem w8247_0004_piece9 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 9=true := by decide +kernel
private theorem w8247_0004 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 4=true :=
  (join_windows (step := 48) (j := 4) w8247_0004_piece8 w8247_0004_piece9)

private theorem w8247_0005_piece10 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 10=true := by decide +kernel
private theorem w8247_0005_piece11 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 11=true := by decide +kernel
private theorem w8247_0005 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 5=true :=
  (join_windows (step := 48) (j := 5) w8247_0005_piece10 w8247_0005_piece11)

private theorem w8247_0006_piece12 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 12=true := by decide +kernel
private theorem w8247_0006_piece13 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 13=true := by decide +kernel
private theorem w8247_0006 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 6=true :=
  (join_windows (step := 48) (j := 6) w8247_0006_piece12 w8247_0006_piece13)

private theorem w8247_0007_piece14 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 14=true := by decide +kernel
private theorem w8247_0007_piece15 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 15=true := by decide +kernel
private theorem w8247_0007 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 7=true :=
  (join_windows (step := 48) (j := 7) w8247_0007_piece14 w8247_0007_piece15)

private theorem w8247_0008_piece16 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 16=true := by decide +kernel
private theorem w8247_0008_piece17 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 17=true := by decide +kernel
private theorem w8247_0008 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 8=true :=
  (join_windows (step := 48) (j := 8) w8247_0008_piece16 w8247_0008_piece17)

private theorem w8247_0009_piece18 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 18=true := by decide +kernel
private theorem w8247_0009_piece19 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 19=true := by decide +kernel
private theorem w8247_0009 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 9=true :=
  (join_windows (step := 48) (j := 9) w8247_0009_piece18 w8247_0009_piece19)

private theorem w8247_0010_piece20 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 20=true := by decide +kernel
private theorem w8247_0010_piece21 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 48 21=true := by decide +kernel
private theorem w8247_0010 : Machine.window 10 2 Numbers.base8247 PriceData.ledger8247 96 10=true :=
  (join_windows (step := 48) (j := 10) w8247_0010_piece20 w8247_0010_piece21)

theorem batch8247_0000 : Machine.batch 10 2 Numbers.base8247 PriceData.ledger8247 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8247_0000) w8247_0001) w8247_0002) w8247_0003) w8247_0004) w8247_0005) w8247_0006) w8247_0007) w8247_0008) w8247_0009) w8247_0010)

private theorem w8242_0000_piece0 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 0=true := by decide +kernel
private theorem w8242_0000_piece1 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 1=true := by decide +kernel
private theorem w8242_0000 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 0=true :=
  (join_windows (step := 48) (j := 0) w8242_0000_piece0 w8242_0000_piece1)

private theorem w8242_0001_piece2 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 2=true := by decide +kernel
private theorem w8242_0001_piece3 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 3=true := by decide +kernel
private theorem w8242_0001 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 1=true :=
  (join_windows (step := 48) (j := 1) w8242_0001_piece2 w8242_0001_piece3)

private theorem w8242_0002_piece4 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 4=true := by decide +kernel
private theorem w8242_0002_piece5 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 5=true := by decide +kernel
private theorem w8242_0002 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 2=true :=
  (join_windows (step := 48) (j := 2) w8242_0002_piece4 w8242_0002_piece5)

private theorem w8242_0003_piece6 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 6=true := by decide +kernel
private theorem w8242_0003_piece7 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 7=true := by decide +kernel
private theorem w8242_0003 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 3=true :=
  (join_windows (step := 48) (j := 3) w8242_0003_piece6 w8242_0003_piece7)

private theorem w8242_0004_piece8 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 8=true := by decide +kernel
private theorem w8242_0004_piece9 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 9=true := by decide +kernel
private theorem w8242_0004 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 4=true :=
  (join_windows (step := 48) (j := 4) w8242_0004_piece8 w8242_0004_piece9)

private theorem w8242_0005_piece10 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 10=true := by decide +kernel
private theorem w8242_0005_piece11 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 11=true := by decide +kernel
private theorem w8242_0005 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 5=true :=
  (join_windows (step := 48) (j := 5) w8242_0005_piece10 w8242_0005_piece11)

private theorem w8242_0006_piece12 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 12=true := by decide +kernel
private theorem w8242_0006_piece13 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 13=true := by decide +kernel
private theorem w8242_0006 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 6=true :=
  (join_windows (step := 48) (j := 6) w8242_0006_piece12 w8242_0006_piece13)

private theorem w8242_0007_piece14 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 14=true := by decide +kernel
private theorem w8242_0007_piece15 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 15=true := by decide +kernel
private theorem w8242_0007 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 7=true :=
  (join_windows (step := 48) (j := 7) w8242_0007_piece14 w8242_0007_piece15)

private theorem w8242_0008_piece16 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 16=true := by decide +kernel
private theorem w8242_0008_piece17 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 17=true := by decide +kernel
private theorem w8242_0008 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 8=true :=
  (join_windows (step := 48) (j := 8) w8242_0008_piece16 w8242_0008_piece17)

private theorem w8242_0009_piece18 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 18=true := by decide +kernel
private theorem w8242_0009_piece19 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 19=true := by decide +kernel
private theorem w8242_0009 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 9=true :=
  (join_windows (step := 48) (j := 9) w8242_0009_piece18 w8242_0009_piece19)

private theorem w8242_0010_piece20 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 20=true := by decide +kernel
private theorem w8242_0010_piece21 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 21=true := by decide +kernel
private theorem w8242_0010 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 10=true :=
  (join_windows (step := 48) (j := 10) w8242_0010_piece20 w8242_0010_piece21)

private theorem w8242_0011_piece22 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 22=true := by decide +kernel
private theorem w8242_0011_piece23 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 48 23=true := by decide +kernel
private theorem w8242_0011 : Machine.window 8 2 Numbers.base8242 PriceData.ledger8242 96 11=true :=
  (join_windows (step := 48) (j := 11) w8242_0011_piece22 w8242_0011_piece23)

theorem batch8242_0000 : Machine.batch 8 2 Numbers.base8242 PriceData.ledger8242 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8242_0000) w8242_0001) w8242_0002) w8242_0003) w8242_0004) w8242_0005) w8242_0006) w8242_0007) w8242_0008) w8242_0009) w8242_0010) w8242_0011)

private theorem w8245_0000_piece0 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 0=true := by decide +kernel
private theorem w8245_0000_piece1 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 1=true := by decide +kernel
private theorem w8245_0000 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 0=true :=
  (join_windows (step := 48) (j := 0) w8245_0000_piece0 w8245_0000_piece1)

private theorem w8245_0001_piece2 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 2=true := by decide +kernel
private theorem w8245_0001_piece3 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 3=true := by decide +kernel
private theorem w8245_0001 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 1=true :=
  (join_windows (step := 48) (j := 1) w8245_0001_piece2 w8245_0001_piece3)

private theorem w8245_0002_piece4 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 4=true := by decide +kernel
private theorem w8245_0002_piece5 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 5=true := by decide +kernel
private theorem w8245_0002 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 2=true :=
  (join_windows (step := 48) (j := 2) w8245_0002_piece4 w8245_0002_piece5)

private theorem w8245_0003_piece6 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 6=true := by decide +kernel
private theorem w8245_0003_piece7 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 7=true := by decide +kernel
private theorem w8245_0003 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 3=true :=
  (join_windows (step := 48) (j := 3) w8245_0003_piece6 w8245_0003_piece7)

private theorem w8245_0004_piece8 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 8=true := by decide +kernel
private theorem w8245_0004_piece9 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 9=true := by decide +kernel
private theorem w8245_0004 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 4=true :=
  (join_windows (step := 48) (j := 4) w8245_0004_piece8 w8245_0004_piece9)

private theorem w8245_0005_piece10 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 10=true := by decide +kernel
private theorem w8245_0005_piece11 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 11=true := by decide +kernel
private theorem w8245_0005 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 5=true :=
  (join_windows (step := 48) (j := 5) w8245_0005_piece10 w8245_0005_piece11)

private theorem w8245_0006_piece12 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 12=true := by decide +kernel
private theorem w8245_0006_piece13 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 13=true := by decide +kernel
private theorem w8245_0006 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 6=true :=
  (join_windows (step := 48) (j := 6) w8245_0006_piece12 w8245_0006_piece13)

private theorem w8245_0007_piece14 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 14=true := by decide +kernel
private theorem w8245_0007_piece15 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 15=true := by decide +kernel
private theorem w8245_0007 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 7=true :=
  (join_windows (step := 48) (j := 7) w8245_0007_piece14 w8245_0007_piece15)

private theorem w8245_0008_piece16 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 16=true := by decide +kernel
private theorem w8245_0008_piece17 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 17=true := by decide +kernel
private theorem w8245_0008 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 8=true :=
  (join_windows (step := 48) (j := 8) w8245_0008_piece16 w8245_0008_piece17)

private theorem w8245_0009_piece18 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 18=true := by decide +kernel
private theorem w8245_0009_piece19 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 19=true := by decide +kernel
private theorem w8245_0009 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 9=true :=
  (join_windows (step := 48) (j := 9) w8245_0009_piece18 w8245_0009_piece19)

private theorem w8245_0010_piece20 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 20=true := by decide +kernel
private theorem w8245_0010_piece21 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 21=true := by decide +kernel
private theorem w8245_0010 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 10=true :=
  (join_windows (step := 48) (j := 10) w8245_0010_piece20 w8245_0010_piece21)

private theorem w8245_0011_piece22 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 22=true := by decide +kernel
private theorem w8245_0011_piece23 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 23=true := by decide +kernel
private theorem w8245_0011 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 11=true :=
  (join_windows (step := 48) (j := 11) w8245_0011_piece22 w8245_0011_piece23)

private theorem w8245_0012_piece24 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 24=true := by decide +kernel
private theorem w8245_0012_piece25 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 48 25=true := by decide +kernel
private theorem w8245_0012 : Machine.window 10 2 Numbers.base8245 PriceData.ledger8245 96 12=true :=
  (join_windows (step := 48) (j := 12) w8245_0012_piece24 w8245_0012_piece25)

theorem batch8245_0000 : Machine.batch 10 2 Numbers.base8245 PriceData.ledger8245 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8245_0000) w8245_0001) w8245_0002) w8245_0003) w8245_0004) w8245_0005) w8245_0006) w8245_0007) w8245_0008) w8245_0009) w8245_0010) w8245_0011) w8245_0012)

private theorem w8241_0000_piece0 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 0=true := by decide +kernel
private theorem w8241_0000_piece1 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 1=true := by decide +kernel
private theorem w8241_0000 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 0=true :=
  (join_windows (step := 48) (j := 0) w8241_0000_piece0 w8241_0000_piece1)

private theorem w8241_0001_piece2 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 2=true := by decide +kernel
private theorem w8241_0001_piece3 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 3=true := by decide +kernel
private theorem w8241_0001 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 1=true :=
  (join_windows (step := 48) (j := 1) w8241_0001_piece2 w8241_0001_piece3)

private theorem w8241_0002_piece4 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 4=true := by decide +kernel
private theorem w8241_0002_piece5 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 5=true := by decide +kernel
private theorem w8241_0002 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 2=true :=
  (join_windows (step := 48) (j := 2) w8241_0002_piece4 w8241_0002_piece5)

private theorem w8241_0003_piece6 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 6=true := by decide +kernel
private theorem w8241_0003_piece7 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 7=true := by decide +kernel
private theorem w8241_0003 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 3=true :=
  (join_windows (step := 48) (j := 3) w8241_0003_piece6 w8241_0003_piece7)

private theorem w8241_0004_piece8 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 8=true := by decide +kernel
private theorem w8241_0004_piece9 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 9=true := by decide +kernel
private theorem w8241_0004 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 4=true :=
  (join_windows (step := 48) (j := 4) w8241_0004_piece8 w8241_0004_piece9)

private theorem w8241_0005_piece10 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 10=true := by decide +kernel
private theorem w8241_0005_piece11 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 11=true := by decide +kernel
private theorem w8241_0005 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 5=true :=
  (join_windows (step := 48) (j := 5) w8241_0005_piece10 w8241_0005_piece11)

private theorem w8241_0006_piece12 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 12=true := by decide +kernel
private theorem w8241_0006_piece13 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 13=true := by decide +kernel
private theorem w8241_0006 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 6=true :=
  (join_windows (step := 48) (j := 6) w8241_0006_piece12 w8241_0006_piece13)

private theorem w8241_0007_piece14 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 14=true := by decide +kernel
private theorem w8241_0007_piece15 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 15=true := by decide +kernel
private theorem w8241_0007 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 7=true :=
  (join_windows (step := 48) (j := 7) w8241_0007_piece14 w8241_0007_piece15)

private theorem w8241_0008_piece16 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 16=true := by decide +kernel
private theorem w8241_0008_piece17 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 17=true := by decide +kernel
private theorem w8241_0008 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 8=true :=
  (join_windows (step := 48) (j := 8) w8241_0008_piece16 w8241_0008_piece17)

private theorem w8241_0009_piece18 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 18=true := by decide +kernel
private theorem w8241_0009_piece19 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 19=true := by decide +kernel
private theorem w8241_0009 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 9=true :=
  (join_windows (step := 48) (j := 9) w8241_0009_piece18 w8241_0009_piece19)

private theorem w8241_0010_piece20 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 20=true := by decide +kernel
private theorem w8241_0010_piece21 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 21=true := by decide +kernel
private theorem w8241_0010 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 10=true :=
  (join_windows (step := 48) (j := 10) w8241_0010_piece20 w8241_0010_piece21)

private theorem w8241_0011_piece22 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 22=true := by decide +kernel
private theorem w8241_0011_piece23 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 23=true := by decide +kernel
private theorem w8241_0011 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 11=true :=
  (join_windows (step := 48) (j := 11) w8241_0011_piece22 w8241_0011_piece23)

private theorem w8241_0012_piece24 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 24=true := by decide +kernel
private theorem w8241_0012_piece25 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 25=true := by decide +kernel
private theorem w8241_0012 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 12=true :=
  (join_windows (step := 48) (j := 12) w8241_0012_piece24 w8241_0012_piece25)

private theorem w8241_0013_piece26 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 26=true := by decide +kernel
private theorem w8241_0013_piece27 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 27=true := by decide +kernel
private theorem w8241_0013 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 13=true :=
  (join_windows (step := 48) (j := 13) w8241_0013_piece26 w8241_0013_piece27)

private theorem w8241_0014_piece28 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 28=true := by decide +kernel
private theorem w8241_0014_piece29 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 29=true := by decide +kernel
private theorem w8241_0014 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 14=true :=
  (join_windows (step := 48) (j := 14) w8241_0014_piece28 w8241_0014_piece29)

private theorem w8241_0015_piece30 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 30=true := by decide +kernel
private theorem w8241_0015_piece31 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 31=true := by decide +kernel
private theorem w8241_0015 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 15=true :=
  (join_windows (step := 48) (j := 15) w8241_0015_piece30 w8241_0015_piece31)

private theorem w8241_0016_piece32 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 32=true := by decide +kernel
private theorem w8241_0016_piece33 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 33=true := by decide +kernel
private theorem w8241_0016 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 16=true :=
  (join_windows (step := 48) (j := 16) w8241_0016_piece32 w8241_0016_piece33)

private theorem w8241_0017_piece34 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 34=true := by decide +kernel
private theorem w8241_0017_piece35 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 35=true := by decide +kernel
private theorem w8241_0017 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 17=true :=
  (join_windows (step := 48) (j := 17) w8241_0017_piece34 w8241_0017_piece35)

private theorem w8241_0018_piece36 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 36=true := by decide +kernel
private theorem w8241_0018_piece37 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 37=true := by decide +kernel
private theorem w8241_0018 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 18=true :=
  (join_windows (step := 48) (j := 18) w8241_0018_piece36 w8241_0018_piece37)

private theorem w8241_0019_piece38 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 38=true := by decide +kernel
private theorem w8241_0019_piece39 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 39=true := by decide +kernel
private theorem w8241_0019 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 19=true :=
  (join_windows (step := 48) (j := 19) w8241_0019_piece38 w8241_0019_piece39)

private theorem w8241_0020_piece40 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 40=true := by decide +kernel
private theorem w8241_0020_piece41 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 41=true := by decide +kernel
private theorem w8241_0020 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 20=true :=
  (join_windows (step := 48) (j := 20) w8241_0020_piece40 w8241_0020_piece41)

private theorem w8241_0021_piece42 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 42=true := by decide +kernel
private theorem w8241_0021_piece43 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 48 43=true := by decide +kernel
private theorem w8241_0021 : Machine.window 9 2 Numbers.base8241 PriceData.ledger8241 96 21=true :=
  (join_windows (step := 48) (j := 21) w8241_0021_piece42 w8241_0021_piece43)

theorem batch8241_0000 : Machine.batch 9 2 Numbers.base8241 PriceData.ledger8241 96 0 22=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8241_0000) w8241_0001) w8241_0002) w8241_0003) w8241_0004) w8241_0005) w8241_0006) w8241_0007) w8241_0008) w8241_0009) w8241_0010) w8241_0011) w8241_0012) w8241_0013) w8241_0014) w8241_0015) w8241_0016) w8241_0017) w8241_0018) w8241_0019) w8241_0020) w8241_0021)

end Levine.BookPair.IntegerChecks
