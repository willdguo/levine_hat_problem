import Levine.BookPairNumbers.Part047
import Levine.BookPairPriceData.Part047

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

private theorem w1252_0000_piece0 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 0=true := by decide +kernel
private theorem w1252_0000_piece1 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 1=true := by decide +kernel
private theorem w1252_0000 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 0=true :=
  (join_windows (step := 48) (j := 0) w1252_0000_piece0 w1252_0000_piece1)

private theorem w1252_0001_piece2 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 2=true := by decide +kernel
private theorem w1252_0001_piece3 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 3=true := by decide +kernel
private theorem w1252_0001 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 1=true :=
  (join_windows (step := 48) (j := 1) w1252_0001_piece2 w1252_0001_piece3)

private theorem w1252_0002_piece4 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 4=true := by decide +kernel
private theorem w1252_0002_piece5 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 5=true := by decide +kernel
private theorem w1252_0002 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 2=true :=
  (join_windows (step := 48) (j := 2) w1252_0002_piece4 w1252_0002_piece5)

private theorem w1252_0003_piece6 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 6=true := by decide +kernel
private theorem w1252_0003_piece7 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 7=true := by decide +kernel
private theorem w1252_0003 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 3=true :=
  (join_windows (step := 48) (j := 3) w1252_0003_piece6 w1252_0003_piece7)

private theorem w1252_0004_piece8 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 8=true := by decide +kernel
private theorem w1252_0004_piece9 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 9=true := by decide +kernel
private theorem w1252_0004 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 4=true :=
  (join_windows (step := 48) (j := 4) w1252_0004_piece8 w1252_0004_piece9)

private theorem w1252_0005_piece10 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 10=true := by decide +kernel
private theorem w1252_0005_piece11 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 11=true := by decide +kernel
private theorem w1252_0005 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 5=true :=
  (join_windows (step := 48) (j := 5) w1252_0005_piece10 w1252_0005_piece11)

private theorem w1252_0006_piece12 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 12=true := by decide +kernel
private theorem w1252_0006_piece13 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 13=true := by decide +kernel
private theorem w1252_0006 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 6=true :=
  (join_windows (step := 48) (j := 6) w1252_0006_piece12 w1252_0006_piece13)

private theorem w1252_0007_piece14 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 14=true := by decide +kernel
private theorem w1252_0007_piece15 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 15=true := by decide +kernel
private theorem w1252_0007 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 7=true :=
  (join_windows (step := 48) (j := 7) w1252_0007_piece14 w1252_0007_piece15)

private theorem w1252_0008_piece16 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 16=true := by decide +kernel
private theorem w1252_0008_piece17 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 17=true := by decide +kernel
private theorem w1252_0008 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 8=true :=
  (join_windows (step := 48) (j := 8) w1252_0008_piece16 w1252_0008_piece17)

private theorem w1252_0009_piece18 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 18=true := by decide +kernel
private theorem w1252_0009_piece19 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 19=true := by decide +kernel
private theorem w1252_0009 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 9=true :=
  (join_windows (step := 48) (j := 9) w1252_0009_piece18 w1252_0009_piece19)

private theorem w1252_0010_piece20 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 20=true := by decide +kernel
private theorem w1252_0010_piece21 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 48 21=true := by decide +kernel
private theorem w1252_0010 : Machine.window 10 0 Numbers.base1252 PriceData.ledger1252 96 10=true :=
  (join_windows (step := 48) (j := 10) w1252_0010_piece20 w1252_0010_piece21)

theorem batch1252_0000 : Machine.batch 10 0 Numbers.base1252 PriceData.ledger1252 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1252_0000) w1252_0001) w1252_0002) w1252_0003) w1252_0004) w1252_0005) w1252_0006) w1252_0007) w1252_0008) w1252_0009) w1252_0010)

private theorem w1238_0000_piece0 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 0=true := by decide +kernel
private theorem w1238_0000_piece1 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 1=true := by decide +kernel
private theorem w1238_0000 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 0=true :=
  (join_windows (step := 48) (j := 0) w1238_0000_piece0 w1238_0000_piece1)

private theorem w1238_0001_piece2 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 2=true := by decide +kernel
private theorem w1238_0001_piece3 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 3=true := by decide +kernel
private theorem w1238_0001 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 1=true :=
  (join_windows (step := 48) (j := 1) w1238_0001_piece2 w1238_0001_piece3)

private theorem w1238_0002_piece4 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 4=true := by decide +kernel
private theorem w1238_0002_piece5 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 5=true := by decide +kernel
private theorem w1238_0002 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 2=true :=
  (join_windows (step := 48) (j := 2) w1238_0002_piece4 w1238_0002_piece5)

private theorem w1238_0003_piece6 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 6=true := by decide +kernel
private theorem w1238_0003_piece7 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 7=true := by decide +kernel
private theorem w1238_0003 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 3=true :=
  (join_windows (step := 48) (j := 3) w1238_0003_piece6 w1238_0003_piece7)

private theorem w1238_0004_piece8 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 8=true := by decide +kernel
private theorem w1238_0004_piece9 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 9=true := by decide +kernel
private theorem w1238_0004 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 4=true :=
  (join_windows (step := 48) (j := 4) w1238_0004_piece8 w1238_0004_piece9)

private theorem w1238_0005_piece10 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 10=true := by decide +kernel
private theorem w1238_0005_piece11 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 11=true := by decide +kernel
private theorem w1238_0005 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 5=true :=
  (join_windows (step := 48) (j := 5) w1238_0005_piece10 w1238_0005_piece11)

private theorem w1238_0006_piece12 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 12=true := by decide +kernel
private theorem w1238_0006_piece13 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 13=true := by decide +kernel
private theorem w1238_0006 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 6=true :=
  (join_windows (step := 48) (j := 6) w1238_0006_piece12 w1238_0006_piece13)

private theorem w1238_0007_piece14 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 14=true := by decide +kernel
private theorem w1238_0007_piece15 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 15=true := by decide +kernel
private theorem w1238_0007 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 7=true :=
  (join_windows (step := 48) (j := 7) w1238_0007_piece14 w1238_0007_piece15)

private theorem w1238_0008_piece16 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 16=true := by decide +kernel
private theorem w1238_0008_piece17 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 17=true := by decide +kernel
private theorem w1238_0008 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 8=true :=
  (join_windows (step := 48) (j := 8) w1238_0008_piece16 w1238_0008_piece17)

private theorem w1238_0009_piece18 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 18=true := by decide +kernel
private theorem w1238_0009_piece19 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 19=true := by decide +kernel
private theorem w1238_0009 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 9=true :=
  (join_windows (step := 48) (j := 9) w1238_0009_piece18 w1238_0009_piece19)

private theorem w1238_0010_piece20 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 20=true := by decide +kernel
private theorem w1238_0010_piece21 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 48 21=true := by decide +kernel
private theorem w1238_0010 : Machine.window 9 0 Numbers.base1238 PriceData.ledger1238 96 10=true :=
  (join_windows (step := 48) (j := 10) w1238_0010_piece20 w1238_0010_piece21)

theorem batch1238_0000 : Machine.batch 9 0 Numbers.base1238 PriceData.ledger1238 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1238_0000) w1238_0001) w1238_0002) w1238_0003) w1238_0004) w1238_0005) w1238_0006) w1238_0007) w1238_0008) w1238_0009) w1238_0010)

private theorem w1240_0000_piece0 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 0=true := by decide +kernel
private theorem w1240_0000_piece1 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 1=true := by decide +kernel
private theorem w1240_0000 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 0=true :=
  (join_windows (step := 48) (j := 0) w1240_0000_piece0 w1240_0000_piece1)

private theorem w1240_0001_piece2 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 2=true := by decide +kernel
private theorem w1240_0001_piece3 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 3=true := by decide +kernel
private theorem w1240_0001 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 1=true :=
  (join_windows (step := 48) (j := 1) w1240_0001_piece2 w1240_0001_piece3)

private theorem w1240_0002_piece4 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 4=true := by decide +kernel
private theorem w1240_0002_piece5 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 5=true := by decide +kernel
private theorem w1240_0002 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 2=true :=
  (join_windows (step := 48) (j := 2) w1240_0002_piece4 w1240_0002_piece5)

private theorem w1240_0003_piece6 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 6=true := by decide +kernel
private theorem w1240_0003_piece7 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 7=true := by decide +kernel
private theorem w1240_0003 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 3=true :=
  (join_windows (step := 48) (j := 3) w1240_0003_piece6 w1240_0003_piece7)

private theorem w1240_0004_piece8 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 8=true := by decide +kernel
private theorem w1240_0004_piece9 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 9=true := by decide +kernel
private theorem w1240_0004 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 4=true :=
  (join_windows (step := 48) (j := 4) w1240_0004_piece8 w1240_0004_piece9)

private theorem w1240_0005_piece10 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 10=true := by decide +kernel
private theorem w1240_0005_piece11 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 11=true := by decide +kernel
private theorem w1240_0005 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 5=true :=
  (join_windows (step := 48) (j := 5) w1240_0005_piece10 w1240_0005_piece11)

private theorem w1240_0006_piece12 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 12=true := by decide +kernel
private theorem w1240_0006_piece13 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 13=true := by decide +kernel
private theorem w1240_0006 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 6=true :=
  (join_windows (step := 48) (j := 6) w1240_0006_piece12 w1240_0006_piece13)

private theorem w1240_0007_piece14 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 14=true := by decide +kernel
private theorem w1240_0007_piece15 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 15=true := by decide +kernel
private theorem w1240_0007 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 7=true :=
  (join_windows (step := 48) (j := 7) w1240_0007_piece14 w1240_0007_piece15)

private theorem w1240_0008_piece16 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 16=true := by decide +kernel
private theorem w1240_0008_piece17 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 17=true := by decide +kernel
private theorem w1240_0008 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 8=true :=
  (join_windows (step := 48) (j := 8) w1240_0008_piece16 w1240_0008_piece17)

private theorem w1240_0009_piece18 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 18=true := by decide +kernel
private theorem w1240_0009_piece19 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 19=true := by decide +kernel
private theorem w1240_0009 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 9=true :=
  (join_windows (step := 48) (j := 9) w1240_0009_piece18 w1240_0009_piece19)

private theorem w1240_0010_piece20 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 20=true := by decide +kernel
private theorem w1240_0010_piece21 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 48 21=true := by decide +kernel
private theorem w1240_0010 : Machine.window 9 0 Numbers.base1240 PriceData.ledger1240 96 10=true :=
  (join_windows (step := 48) (j := 10) w1240_0010_piece20 w1240_0010_piece21)

theorem batch1240_0000 : Machine.batch 9 0 Numbers.base1240 PriceData.ledger1240 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1240_0000) w1240_0001) w1240_0002) w1240_0003) w1240_0004) w1240_0005) w1240_0006) w1240_0007) w1240_0008) w1240_0009) w1240_0010)

private theorem w1247_0000_piece0 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 0=true := by decide +kernel
private theorem w1247_0000_piece1 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 1=true := by decide +kernel
private theorem w1247_0000 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 0=true :=
  (join_windows (step := 48) (j := 0) w1247_0000_piece0 w1247_0000_piece1)

private theorem w1247_0001_piece2 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 2=true := by decide +kernel
private theorem w1247_0001_piece3 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 3=true := by decide +kernel
private theorem w1247_0001 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 1=true :=
  (join_windows (step := 48) (j := 1) w1247_0001_piece2 w1247_0001_piece3)

private theorem w1247_0002_piece4 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 4=true := by decide +kernel
private theorem w1247_0002_piece5 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 5=true := by decide +kernel
private theorem w1247_0002 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 2=true :=
  (join_windows (step := 48) (j := 2) w1247_0002_piece4 w1247_0002_piece5)

private theorem w1247_0003_piece6 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 6=true := by decide +kernel
private theorem w1247_0003_piece7 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 7=true := by decide +kernel
private theorem w1247_0003 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 3=true :=
  (join_windows (step := 48) (j := 3) w1247_0003_piece6 w1247_0003_piece7)

private theorem w1247_0004_piece8 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 8=true := by decide +kernel
private theorem w1247_0004_piece9 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 9=true := by decide +kernel
private theorem w1247_0004 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 4=true :=
  (join_windows (step := 48) (j := 4) w1247_0004_piece8 w1247_0004_piece9)

private theorem w1247_0005_piece10 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 10=true := by decide +kernel
private theorem w1247_0005_piece11 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 11=true := by decide +kernel
private theorem w1247_0005 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 5=true :=
  (join_windows (step := 48) (j := 5) w1247_0005_piece10 w1247_0005_piece11)

private theorem w1247_0006_piece12 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 12=true := by decide +kernel
private theorem w1247_0006_piece13 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 13=true := by decide +kernel
private theorem w1247_0006 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 6=true :=
  (join_windows (step := 48) (j := 6) w1247_0006_piece12 w1247_0006_piece13)

private theorem w1247_0007_piece14 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 14=true := by decide +kernel
private theorem w1247_0007_piece15 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 15=true := by decide +kernel
private theorem w1247_0007 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 7=true :=
  (join_windows (step := 48) (j := 7) w1247_0007_piece14 w1247_0007_piece15)

private theorem w1247_0008_piece16 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 16=true := by decide +kernel
private theorem w1247_0008_piece17 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 17=true := by decide +kernel
private theorem w1247_0008 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 8=true :=
  (join_windows (step := 48) (j := 8) w1247_0008_piece16 w1247_0008_piece17)

private theorem w1247_0009_piece18 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 18=true := by decide +kernel
private theorem w1247_0009_piece19 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 19=true := by decide +kernel
private theorem w1247_0009 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 9=true :=
  (join_windows (step := 48) (j := 9) w1247_0009_piece18 w1247_0009_piece19)

private theorem w1247_0010_piece20 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 20=true := by decide +kernel
private theorem w1247_0010_piece21 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 21=true := by decide +kernel
private theorem w1247_0010 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 10=true :=
  (join_windows (step := 48) (j := 10) w1247_0010_piece20 w1247_0010_piece21)

private theorem w1247_0011_piece22 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 22=true := by decide +kernel
private theorem w1247_0011_piece23 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 48 23=true := by decide +kernel
private theorem w1247_0011 : Machine.window 9 0 Numbers.base1247 PriceData.ledger1247 96 11=true :=
  (join_windows (step := 48) (j := 11) w1247_0011_piece22 w1247_0011_piece23)

theorem batch1247_0000 : Machine.batch 9 0 Numbers.base1247 PriceData.ledger1247 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1247_0000) w1247_0001) w1247_0002) w1247_0003) w1247_0004) w1247_0005) w1247_0006) w1247_0007) w1247_0008) w1247_0009) w1247_0010) w1247_0011)

private theorem w1234_0000_piece0 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 0=true := by decide +kernel
private theorem w1234_0000_piece1 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 1=true := by decide +kernel
private theorem w1234_0000 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 0=true :=
  (join_windows (step := 48) (j := 0) w1234_0000_piece0 w1234_0000_piece1)

private theorem w1234_0001_piece2 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 2=true := by decide +kernel
private theorem w1234_0001_piece3 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 3=true := by decide +kernel
private theorem w1234_0001 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 1=true :=
  (join_windows (step := 48) (j := 1) w1234_0001_piece2 w1234_0001_piece3)

private theorem w1234_0002_piece4 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 4=true := by decide +kernel
private theorem w1234_0002_piece5 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 5=true := by decide +kernel
private theorem w1234_0002 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 2=true :=
  (join_windows (step := 48) (j := 2) w1234_0002_piece4 w1234_0002_piece5)

private theorem w1234_0003_piece6 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 6=true := by decide +kernel
private theorem w1234_0003_piece7 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 7=true := by decide +kernel
private theorem w1234_0003 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 3=true :=
  (join_windows (step := 48) (j := 3) w1234_0003_piece6 w1234_0003_piece7)

private theorem w1234_0004_piece8 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 8=true := by decide +kernel
private theorem w1234_0004_piece9 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 9=true := by decide +kernel
private theorem w1234_0004 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 4=true :=
  (join_windows (step := 48) (j := 4) w1234_0004_piece8 w1234_0004_piece9)

private theorem w1234_0005_piece10 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 10=true := by decide +kernel
private theorem w1234_0005_piece11 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 11=true := by decide +kernel
private theorem w1234_0005 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 5=true :=
  (join_windows (step := 48) (j := 5) w1234_0005_piece10 w1234_0005_piece11)

private theorem w1234_0006_piece12 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 12=true := by decide +kernel
private theorem w1234_0006_piece13 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 13=true := by decide +kernel
private theorem w1234_0006 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 6=true :=
  (join_windows (step := 48) (j := 6) w1234_0006_piece12 w1234_0006_piece13)

private theorem w1234_0007_piece14 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 14=true := by decide +kernel
private theorem w1234_0007_piece15 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 15=true := by decide +kernel
private theorem w1234_0007 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 7=true :=
  (join_windows (step := 48) (j := 7) w1234_0007_piece14 w1234_0007_piece15)

private theorem w1234_0008_piece16 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 16=true := by decide +kernel
private theorem w1234_0008_piece17 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 17=true := by decide +kernel
private theorem w1234_0008 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 8=true :=
  (join_windows (step := 48) (j := 8) w1234_0008_piece16 w1234_0008_piece17)

private theorem w1234_0009_piece18 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 18=true := by decide +kernel
private theorem w1234_0009_piece19 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 19=true := by decide +kernel
private theorem w1234_0009 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 9=true :=
  (join_windows (step := 48) (j := 9) w1234_0009_piece18 w1234_0009_piece19)

private theorem w1234_0010_piece20 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 20=true := by decide +kernel
private theorem w1234_0010_piece21 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 21=true := by decide +kernel
private theorem w1234_0010 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 10=true :=
  (join_windows (step := 48) (j := 10) w1234_0010_piece20 w1234_0010_piece21)

private theorem w1234_0011_piece22 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 22=true := by decide +kernel
private theorem w1234_0011_piece23 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 23=true := by decide +kernel
private theorem w1234_0011 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 11=true :=
  (join_windows (step := 48) (j := 11) w1234_0011_piece22 w1234_0011_piece23)

private theorem w1234_0012_piece24 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 24=true := by decide +kernel
private theorem w1234_0012_piece25 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 48 25=true := by decide +kernel
private theorem w1234_0012 : Machine.window 10 0 Numbers.base1234 PriceData.ledger1234 96 12=true :=
  (join_windows (step := 48) (j := 12) w1234_0012_piece24 w1234_0012_piece25)

theorem batch1234_0000 : Machine.batch 10 0 Numbers.base1234 PriceData.ledger1234 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1234_0000) w1234_0001) w1234_0002) w1234_0003) w1234_0004) w1234_0005) w1234_0006) w1234_0007) w1234_0008) w1234_0009) w1234_0010) w1234_0011) w1234_0012)

private theorem w1246_0000_piece0 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 0=true := by decide +kernel
private theorem w1246_0000_piece1 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 1=true := by decide +kernel
private theorem w1246_0000 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 0=true :=
  (join_windows (step := 48) (j := 0) w1246_0000_piece0 w1246_0000_piece1)

private theorem w1246_0001_piece2 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 2=true := by decide +kernel
private theorem w1246_0001_piece3 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 3=true := by decide +kernel
private theorem w1246_0001 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 1=true :=
  (join_windows (step := 48) (j := 1) w1246_0001_piece2 w1246_0001_piece3)

private theorem w1246_0002_piece4 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 4=true := by decide +kernel
private theorem w1246_0002_piece5 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 5=true := by decide +kernel
private theorem w1246_0002 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 2=true :=
  (join_windows (step := 48) (j := 2) w1246_0002_piece4 w1246_0002_piece5)

private theorem w1246_0003_piece6 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 6=true := by decide +kernel
private theorem w1246_0003_piece7 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 7=true := by decide +kernel
private theorem w1246_0003 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 3=true :=
  (join_windows (step := 48) (j := 3) w1246_0003_piece6 w1246_0003_piece7)

private theorem w1246_0004_piece8 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 8=true := by decide +kernel
private theorem w1246_0004_piece9 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 9=true := by decide +kernel
private theorem w1246_0004 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 4=true :=
  (join_windows (step := 48) (j := 4) w1246_0004_piece8 w1246_0004_piece9)

private theorem w1246_0005_piece10 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 10=true := by decide +kernel
private theorem w1246_0005_piece11 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 11=true := by decide +kernel
private theorem w1246_0005 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 5=true :=
  (join_windows (step := 48) (j := 5) w1246_0005_piece10 w1246_0005_piece11)

private theorem w1246_0006_piece12 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 12=true := by decide +kernel
private theorem w1246_0006_piece13 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 13=true := by decide +kernel
private theorem w1246_0006 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 6=true :=
  (join_windows (step := 48) (j := 6) w1246_0006_piece12 w1246_0006_piece13)

private theorem w1246_0007_piece14 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 14=true := by decide +kernel
private theorem w1246_0007_piece15 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 15=true := by decide +kernel
private theorem w1246_0007 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 7=true :=
  (join_windows (step := 48) (j := 7) w1246_0007_piece14 w1246_0007_piece15)

private theorem w1246_0008_piece16 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 16=true := by decide +kernel
private theorem w1246_0008_piece17 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 17=true := by decide +kernel
private theorem w1246_0008 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 8=true :=
  (join_windows (step := 48) (j := 8) w1246_0008_piece16 w1246_0008_piece17)

private theorem w1246_0009_piece18 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 18=true := by decide +kernel
private theorem w1246_0009_piece19 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 19=true := by decide +kernel
private theorem w1246_0009 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 9=true :=
  (join_windows (step := 48) (j := 9) w1246_0009_piece18 w1246_0009_piece19)

private theorem w1246_0010_piece20 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 20=true := by decide +kernel
private theorem w1246_0010_piece21 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 21=true := by decide +kernel
private theorem w1246_0010 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 10=true :=
  (join_windows (step := 48) (j := 10) w1246_0010_piece20 w1246_0010_piece21)

private theorem w1246_0011_piece22 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 22=true := by decide +kernel
private theorem w1246_0011_piece23 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 23=true := by decide +kernel
private theorem w1246_0011 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 11=true :=
  (join_windows (step := 48) (j := 11) w1246_0011_piece22 w1246_0011_piece23)

private theorem w1246_0012_piece24 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 24=true := by decide +kernel
private theorem w1246_0012_piece25 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 48 25=true := by decide +kernel
private theorem w1246_0012 : Machine.window 9 0 Numbers.base1246 PriceData.ledger1246 96 12=true :=
  (join_windows (step := 48) (j := 12) w1246_0012_piece24 w1246_0012_piece25)

theorem batch1246_0000 : Machine.batch 9 0 Numbers.base1246 PriceData.ledger1246 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1246_0000) w1246_0001) w1246_0002) w1246_0003) w1246_0004) w1246_0005) w1246_0006) w1246_0007) w1246_0008) w1246_0009) w1246_0010) w1246_0011) w1246_0012)

end Levine.BookPair.IntegerChecks
