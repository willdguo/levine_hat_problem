import Levine.BookPairNumbers.Part085
import Levine.BookPairPriceData.Part085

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

private theorem w8353_0000_piece0 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 0=true := by decide +kernel
private theorem w8353_0000_piece1 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 1=true := by decide +kernel
private theorem w8353_0000 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 0=true :=
  (join_windows (step := 48) (j := 0) w8353_0000_piece0 w8353_0000_piece1)

private theorem w8353_0001_piece2 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 2=true := by decide +kernel
private theorem w8353_0001_piece3 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 3=true := by decide +kernel
private theorem w8353_0001 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 1=true :=
  (join_windows (step := 48) (j := 1) w8353_0001_piece2 w8353_0001_piece3)

private theorem w8353_0002_piece4 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 4=true := by decide +kernel
private theorem w8353_0002_piece5 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 5=true := by decide +kernel
private theorem w8353_0002 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 2=true :=
  (join_windows (step := 48) (j := 2) w8353_0002_piece4 w8353_0002_piece5)

private theorem w8353_0003_piece6 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 6=true := by decide +kernel
private theorem w8353_0003_piece7 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 7=true := by decide +kernel
private theorem w8353_0003 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 3=true :=
  (join_windows (step := 48) (j := 3) w8353_0003_piece6 w8353_0003_piece7)

private theorem w8353_0004_piece8 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 8=true := by decide +kernel
private theorem w8353_0004_piece9 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 9=true := by decide +kernel
private theorem w8353_0004 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 4=true :=
  (join_windows (step := 48) (j := 4) w8353_0004_piece8 w8353_0004_piece9)

private theorem w8353_0005_piece10 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 10=true := by decide +kernel
private theorem w8353_0005_piece11 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 11=true := by decide +kernel
private theorem w8353_0005 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 5=true :=
  (join_windows (step := 48) (j := 5) w8353_0005_piece10 w8353_0005_piece11)

private theorem w8353_0006_piece12 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 12=true := by decide +kernel
private theorem w8353_0006_piece13 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 13=true := by decide +kernel
private theorem w8353_0006 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 6=true :=
  (join_windows (step := 48) (j := 6) w8353_0006_piece12 w8353_0006_piece13)

private theorem w8353_0007_piece14 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 14=true := by decide +kernel
private theorem w8353_0007_piece15 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 15=true := by decide +kernel
private theorem w8353_0007 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 7=true :=
  (join_windows (step := 48) (j := 7) w8353_0007_piece14 w8353_0007_piece15)

private theorem w8353_0008_piece16 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 16=true := by decide +kernel
private theorem w8353_0008_piece17 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 17=true := by decide +kernel
private theorem w8353_0008 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 8=true :=
  (join_windows (step := 48) (j := 8) w8353_0008_piece16 w8353_0008_piece17)

private theorem w8353_0009_piece18 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 18=true := by decide +kernel
private theorem w8353_0009_piece19 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 19=true := by decide +kernel
private theorem w8353_0009 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 9=true :=
  (join_windows (step := 48) (j := 9) w8353_0009_piece18 w8353_0009_piece19)

private theorem w8353_0010_piece20 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 20=true := by decide +kernel
private theorem w8353_0010_piece21 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 48 21=true := by decide +kernel
private theorem w8353_0010 : Machine.window 9 2 Numbers.base8353 PriceData.ledger8353 96 10=true :=
  (join_windows (step := 48) (j := 10) w8353_0010_piece20 w8353_0010_piece21)

theorem batch8353_0000 : Machine.batch 9 2 Numbers.base8353 PriceData.ledger8353 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8353_0000) w8353_0001) w8353_0002) w8353_0003) w8353_0004) w8353_0005) w8353_0006) w8353_0007) w8353_0008) w8353_0009) w8353_0010)

private theorem w8359_0000_piece0 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 0=true := by decide +kernel
private theorem w8359_0000_piece1 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 1=true := by decide +kernel
private theorem w8359_0000 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 0=true :=
  (join_windows (step := 48) (j := 0) w8359_0000_piece0 w8359_0000_piece1)

private theorem w8359_0001_piece2 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 2=true := by decide +kernel
private theorem w8359_0001_piece3 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 3=true := by decide +kernel
private theorem w8359_0001 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 1=true :=
  (join_windows (step := 48) (j := 1) w8359_0001_piece2 w8359_0001_piece3)

private theorem w8359_0002_piece4 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 4=true := by decide +kernel
private theorem w8359_0002_piece5 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 5=true := by decide +kernel
private theorem w8359_0002 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 2=true :=
  (join_windows (step := 48) (j := 2) w8359_0002_piece4 w8359_0002_piece5)

private theorem w8359_0003_piece6 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 6=true := by decide +kernel
private theorem w8359_0003_piece7 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 7=true := by decide +kernel
private theorem w8359_0003 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 3=true :=
  (join_windows (step := 48) (j := 3) w8359_0003_piece6 w8359_0003_piece7)

private theorem w8359_0004_piece8 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 8=true := by decide +kernel
private theorem w8359_0004_piece9 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 9=true := by decide +kernel
private theorem w8359_0004 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 4=true :=
  (join_windows (step := 48) (j := 4) w8359_0004_piece8 w8359_0004_piece9)

private theorem w8359_0005_piece10 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 10=true := by decide +kernel
private theorem w8359_0005_piece11 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 11=true := by decide +kernel
private theorem w8359_0005 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 5=true :=
  (join_windows (step := 48) (j := 5) w8359_0005_piece10 w8359_0005_piece11)

private theorem w8359_0006_piece12 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 12=true := by decide +kernel
private theorem w8359_0006_piece13 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 13=true := by decide +kernel
private theorem w8359_0006 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 6=true :=
  (join_windows (step := 48) (j := 6) w8359_0006_piece12 w8359_0006_piece13)

private theorem w8359_0007_piece14 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 14=true := by decide +kernel
private theorem w8359_0007_piece15 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 15=true := by decide +kernel
private theorem w8359_0007 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 7=true :=
  (join_windows (step := 48) (j := 7) w8359_0007_piece14 w8359_0007_piece15)

private theorem w8359_0008_piece16 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 16=true := by decide +kernel
private theorem w8359_0008_piece17 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 17=true := by decide +kernel
private theorem w8359_0008 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 8=true :=
  (join_windows (step := 48) (j := 8) w8359_0008_piece16 w8359_0008_piece17)

private theorem w8359_0009_piece18 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 18=true := by decide +kernel
private theorem w8359_0009_piece19 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 19=true := by decide +kernel
private theorem w8359_0009 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 9=true :=
  (join_windows (step := 48) (j := 9) w8359_0009_piece18 w8359_0009_piece19)

private theorem w8359_0010_piece20 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 20=true := by decide +kernel
private theorem w8359_0010_piece21 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 21=true := by decide +kernel
private theorem w8359_0010 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 10=true :=
  (join_windows (step := 48) (j := 10) w8359_0010_piece20 w8359_0010_piece21)

private theorem w8359_0011_piece22 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 22=true := by decide +kernel
private theorem w8359_0011_piece23 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 23=true := by decide +kernel
private theorem w8359_0011 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 11=true :=
  (join_windows (step := 48) (j := 11) w8359_0011_piece22 w8359_0011_piece23)

private theorem w8359_0012_piece24 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 24=true := by decide +kernel
private theorem w8359_0012_piece25 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 25=true := by decide +kernel
private theorem w8359_0012 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 12=true :=
  (join_windows (step := 48) (j := 12) w8359_0012_piece24 w8359_0012_piece25)

private theorem w8359_0013_piece26 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 26=true := by decide +kernel
private theorem w8359_0013_piece27 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 27=true := by decide +kernel
private theorem w8359_0013 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 13=true :=
  (join_windows (step := 48) (j := 13) w8359_0013_piece26 w8359_0013_piece27)

private theorem w8359_0014_piece28 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 28=true := by decide +kernel
private theorem w8359_0014_piece29 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 29=true := by decide +kernel
private theorem w8359_0014 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 14=true :=
  (join_windows (step := 48) (j := 14) w8359_0014_piece28 w8359_0014_piece29)

private theorem w8359_0015_piece30 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 30=true := by decide +kernel
private theorem w8359_0015_piece31 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 31=true := by decide +kernel
private theorem w8359_0015 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 15=true :=
  (join_windows (step := 48) (j := 15) w8359_0015_piece30 w8359_0015_piece31)

private theorem w8359_0016_piece32 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 32=true := by decide +kernel
private theorem w8359_0016_piece33 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 33=true := by decide +kernel
private theorem w8359_0016 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 16=true :=
  (join_windows (step := 48) (j := 16) w8359_0016_piece32 w8359_0016_piece33)

private theorem w8359_0017_piece34 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 34=true := by decide +kernel
private theorem w8359_0017_piece35 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 35=true := by decide +kernel
private theorem w8359_0017 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 17=true :=
  (join_windows (step := 48) (j := 17) w8359_0017_piece34 w8359_0017_piece35)

private theorem w8359_0018_piece36 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 36=true := by decide +kernel
private theorem w8359_0018_piece37 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 48 37=true := by decide +kernel
private theorem w8359_0018 : Machine.window 9 2 Numbers.base8359 PriceData.ledger8359 96 18=true :=
  (join_windows (step := 48) (j := 18) w8359_0018_piece36 w8359_0018_piece37)

theorem batch8359_0000 : Machine.batch 9 2 Numbers.base8359 PriceData.ledger8359 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8359_0000) w8359_0001) w8359_0002) w8359_0003) w8359_0004) w8359_0005) w8359_0006) w8359_0007) w8359_0008) w8359_0009) w8359_0010) w8359_0011) w8359_0012) w8359_0013) w8359_0014) w8359_0015) w8359_0016) w8359_0017) w8359_0018)

end Levine.BookPair.IntegerChecks
