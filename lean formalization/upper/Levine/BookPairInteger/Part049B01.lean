import Levine.BookPairNumbers.Part049
import Levine.BookPairPriceData.Part049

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

private theorem w1390_0000_piece0 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 0=true := by decide +kernel
private theorem w1390_0000_piece1 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 1=true := by decide +kernel
private theorem w1390_0000 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 0=true :=
  (join_windows (step := 48) (j := 0) w1390_0000_piece0 w1390_0000_piece1)

private theorem w1390_0001_piece2 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 2=true := by decide +kernel
private theorem w1390_0001_piece3 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 3=true := by decide +kernel
private theorem w1390_0001 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 1=true :=
  (join_windows (step := 48) (j := 1) w1390_0001_piece2 w1390_0001_piece3)

private theorem w1390_0002_piece4 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 4=true := by decide +kernel
private theorem w1390_0002_piece5 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 5=true := by decide +kernel
private theorem w1390_0002 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 2=true :=
  (join_windows (step := 48) (j := 2) w1390_0002_piece4 w1390_0002_piece5)

private theorem w1390_0003_piece6 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 6=true := by decide +kernel
private theorem w1390_0003_piece7 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 7=true := by decide +kernel
private theorem w1390_0003 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 3=true :=
  (join_windows (step := 48) (j := 3) w1390_0003_piece6 w1390_0003_piece7)

private theorem w1390_0004_piece8 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 8=true := by decide +kernel
private theorem w1390_0004_piece9 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 9=true := by decide +kernel
private theorem w1390_0004 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 4=true :=
  (join_windows (step := 48) (j := 4) w1390_0004_piece8 w1390_0004_piece9)

private theorem w1390_0005_piece10 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 10=true := by decide +kernel
private theorem w1390_0005_piece11 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 11=true := by decide +kernel
private theorem w1390_0005 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 5=true :=
  (join_windows (step := 48) (j := 5) w1390_0005_piece10 w1390_0005_piece11)

private theorem w1390_0006_piece12 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 12=true := by decide +kernel
private theorem w1390_0006_piece13 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 13=true := by decide +kernel
private theorem w1390_0006 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 6=true :=
  (join_windows (step := 48) (j := 6) w1390_0006_piece12 w1390_0006_piece13)

private theorem w1390_0007_piece14 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 14=true := by decide +kernel
private theorem w1390_0007_piece15 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 15=true := by decide +kernel
private theorem w1390_0007 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 7=true :=
  (join_windows (step := 48) (j := 7) w1390_0007_piece14 w1390_0007_piece15)

private theorem w1390_0008_piece16 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 16=true := by decide +kernel
private theorem w1390_0008_piece17 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 17=true := by decide +kernel
private theorem w1390_0008 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 8=true :=
  (join_windows (step := 48) (j := 8) w1390_0008_piece16 w1390_0008_piece17)

private theorem w1390_0009_piece18 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 18=true := by decide +kernel
private theorem w1390_0009_piece19 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 19=true := by decide +kernel
private theorem w1390_0009 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 9=true :=
  (join_windows (step := 48) (j := 9) w1390_0009_piece18 w1390_0009_piece19)

private theorem w1390_0010_piece20 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 20=true := by decide +kernel
private theorem w1390_0010_piece21 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 21=true := by decide +kernel
private theorem w1390_0010 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 10=true :=
  (join_windows (step := 48) (j := 10) w1390_0010_piece20 w1390_0010_piece21)

private theorem w1390_0011_piece22 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 22=true := by decide +kernel
private theorem w1390_0011_piece23 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 48 23=true := by decide +kernel
private theorem w1390_0011 : Machine.window 10 0 Numbers.base1390 PriceData.ledger1390 96 11=true :=
  (join_windows (step := 48) (j := 11) w1390_0011_piece22 w1390_0011_piece23)

theorem batch1390_0000 : Machine.batch 10 0 Numbers.base1390 PriceData.ledger1390 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1390_0000) w1390_0001) w1390_0002) w1390_0003) w1390_0004) w1390_0005) w1390_0006) w1390_0007) w1390_0008) w1390_0009) w1390_0010) w1390_0011)

private theorem w1385_0000_piece0 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 0=true := by decide +kernel
private theorem w1385_0000_piece1 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 1=true := by decide +kernel
private theorem w1385_0000 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 0=true :=
  (join_windows (step := 48) (j := 0) w1385_0000_piece0 w1385_0000_piece1)

private theorem w1385_0001_piece2 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 2=true := by decide +kernel
private theorem w1385_0001_piece3 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 3=true := by decide +kernel
private theorem w1385_0001 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 1=true :=
  (join_windows (step := 48) (j := 1) w1385_0001_piece2 w1385_0001_piece3)

private theorem w1385_0002_piece4 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 4=true := by decide +kernel
private theorem w1385_0002_piece5 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 5=true := by decide +kernel
private theorem w1385_0002 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 2=true :=
  (join_windows (step := 48) (j := 2) w1385_0002_piece4 w1385_0002_piece5)

private theorem w1385_0003_piece6 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 6=true := by decide +kernel
private theorem w1385_0003_piece7 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 7=true := by decide +kernel
private theorem w1385_0003 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 3=true :=
  (join_windows (step := 48) (j := 3) w1385_0003_piece6 w1385_0003_piece7)

private theorem w1385_0004_piece8 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 8=true := by decide +kernel
private theorem w1385_0004_piece9 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 9=true := by decide +kernel
private theorem w1385_0004 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 4=true :=
  (join_windows (step := 48) (j := 4) w1385_0004_piece8 w1385_0004_piece9)

private theorem w1385_0005_piece10 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 10=true := by decide +kernel
private theorem w1385_0005_piece11 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 11=true := by decide +kernel
private theorem w1385_0005 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 5=true :=
  (join_windows (step := 48) (j := 5) w1385_0005_piece10 w1385_0005_piece11)

private theorem w1385_0006_piece12 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 12=true := by decide +kernel
private theorem w1385_0006_piece13 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 13=true := by decide +kernel
private theorem w1385_0006 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 6=true :=
  (join_windows (step := 48) (j := 6) w1385_0006_piece12 w1385_0006_piece13)

private theorem w1385_0007_piece14 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 14=true := by decide +kernel
private theorem w1385_0007_piece15 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 15=true := by decide +kernel
private theorem w1385_0007 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 7=true :=
  (join_windows (step := 48) (j := 7) w1385_0007_piece14 w1385_0007_piece15)

private theorem w1385_0008_piece16 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 16=true := by decide +kernel
private theorem w1385_0008_piece17 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 17=true := by decide +kernel
private theorem w1385_0008 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 8=true :=
  (join_windows (step := 48) (j := 8) w1385_0008_piece16 w1385_0008_piece17)

private theorem w1385_0009_piece18 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 18=true := by decide +kernel
private theorem w1385_0009_piece19 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 19=true := by decide +kernel
private theorem w1385_0009 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 9=true :=
  (join_windows (step := 48) (j := 9) w1385_0009_piece18 w1385_0009_piece19)

private theorem w1385_0010_piece20 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 20=true := by decide +kernel
private theorem w1385_0010_piece21 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 21=true := by decide +kernel
private theorem w1385_0010 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 10=true :=
  (join_windows (step := 48) (j := 10) w1385_0010_piece20 w1385_0010_piece21)

private theorem w1385_0011_piece22 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 22=true := by decide +kernel
private theorem w1385_0011_piece23 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 48 23=true := by decide +kernel
private theorem w1385_0011 : Machine.window 10 0 Numbers.base1385 PriceData.ledger1385 96 11=true :=
  (join_windows (step := 48) (j := 11) w1385_0011_piece22 w1385_0011_piece23)

theorem batch1385_0000 : Machine.batch 10 0 Numbers.base1385 PriceData.ledger1385 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1385_0000) w1385_0001) w1385_0002) w1385_0003) w1385_0004) w1385_0005) w1385_0006) w1385_0007) w1385_0008) w1385_0009) w1385_0010) w1385_0011)

private theorem w1389_0000_piece0 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 0=true := by decide +kernel
private theorem w1389_0000_piece1 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 1=true := by decide +kernel
private theorem w1389_0000_piece2 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 2=true := by decide +kernel
private theorem w1389_0000_piece3 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 3=true := by decide +kernel
private theorem w1389_0000_piece4 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 4=true := by decide +kernel
private theorem w1389_0000_piece5 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 5=true := by decide +kernel
private theorem w1389_0000_piece6 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 6=true := by decide +kernel
private theorem w1389_0000_piece7 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 7=true := by decide +kernel
private theorem w1389_0000 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1389_0000_piece0 w1389_0000_piece1) (join_windows (step := 12) (j := 1) w1389_0000_piece2 w1389_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1389_0000_piece4 w1389_0000_piece5) (join_windows (step := 12) (j := 3) w1389_0000_piece6 w1389_0000_piece7)))

private theorem w1389_0001_piece8 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 8=true := by decide +kernel
private theorem w1389_0001_piece9 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 9=true := by decide +kernel
private theorem w1389_0001_piece10 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 10=true := by decide +kernel
private theorem w1389_0001_piece11 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 11=true := by decide +kernel
private theorem w1389_0001_piece12 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 12=true := by decide +kernel
private theorem w1389_0001_piece13 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 13=true := by decide +kernel
private theorem w1389_0001_piece14 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 14=true := by decide +kernel
private theorem w1389_0001_piece15 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 15=true := by decide +kernel
private theorem w1389_0001 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1389_0001_piece8 w1389_0001_piece9) (join_windows (step := 12) (j := 5) w1389_0001_piece10 w1389_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1389_0001_piece12 w1389_0001_piece13) (join_windows (step := 12) (j := 7) w1389_0001_piece14 w1389_0001_piece15)))

private theorem w1389_0002_piece16 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 16=true := by decide +kernel
private theorem w1389_0002_piece17 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 17=true := by decide +kernel
private theorem w1389_0002_piece18 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 18=true := by decide +kernel
private theorem w1389_0002_piece19 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 19=true := by decide +kernel
private theorem w1389_0002_piece20 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 20=true := by decide +kernel
private theorem w1389_0002_piece21 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 21=true := by decide +kernel
private theorem w1389_0002_piece22 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 22=true := by decide +kernel
private theorem w1389_0002_piece23 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 23=true := by decide +kernel
private theorem w1389_0002 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1389_0002_piece16 w1389_0002_piece17) (join_windows (step := 12) (j := 9) w1389_0002_piece18 w1389_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1389_0002_piece20 w1389_0002_piece21) (join_windows (step := 12) (j := 11) w1389_0002_piece22 w1389_0002_piece23)))

private theorem w1389_0003_piece24 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 24=true := by decide +kernel
private theorem w1389_0003_piece25 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 25=true := by decide +kernel
private theorem w1389_0003_piece26 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 26=true := by decide +kernel
private theorem w1389_0003_piece27 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 27=true := by decide +kernel
private theorem w1389_0003_piece28 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 28=true := by decide +kernel
private theorem w1389_0003_piece29 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 29=true := by decide +kernel
private theorem w1389_0003_piece30 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 30=true := by decide +kernel
private theorem w1389_0003_piece31 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 31=true := by decide +kernel
private theorem w1389_0003 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1389_0003_piece24 w1389_0003_piece25) (join_windows (step := 12) (j := 13) w1389_0003_piece26 w1389_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1389_0003_piece28 w1389_0003_piece29) (join_windows (step := 12) (j := 15) w1389_0003_piece30 w1389_0003_piece31)))

private theorem w1389_0004_piece32 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 32=true := by decide +kernel
private theorem w1389_0004_piece33 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 33=true := by decide +kernel
private theorem w1389_0004_piece34 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 34=true := by decide +kernel
private theorem w1389_0004_piece35 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 35=true := by decide +kernel
private theorem w1389_0004_piece36 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 36=true := by decide +kernel
private theorem w1389_0004_piece37 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 37=true := by decide +kernel
private theorem w1389_0004_piece38 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 38=true := by decide +kernel
private theorem w1389_0004_piece39 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 39=true := by decide +kernel
private theorem w1389_0004 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1389_0004_piece32 w1389_0004_piece33) (join_windows (step := 12) (j := 17) w1389_0004_piece34 w1389_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1389_0004_piece36 w1389_0004_piece37) (join_windows (step := 12) (j := 19) w1389_0004_piece38 w1389_0004_piece39)))

private theorem w1389_0005_piece40 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 40=true := by decide +kernel
private theorem w1389_0005_piece41 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 41=true := by decide +kernel
private theorem w1389_0005_piece42 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 42=true := by decide +kernel
private theorem w1389_0005_piece43 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 43=true := by decide +kernel
private theorem w1389_0005_piece44 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 44=true := by decide +kernel
private theorem w1389_0005_piece45 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 45=true := by decide +kernel
private theorem w1389_0005_piece46 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 46=true := by decide +kernel
private theorem w1389_0005_piece47 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 47=true := by decide +kernel
private theorem w1389_0005 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1389_0005_piece40 w1389_0005_piece41) (join_windows (step := 12) (j := 21) w1389_0005_piece42 w1389_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1389_0005_piece44 w1389_0005_piece45) (join_windows (step := 12) (j := 23) w1389_0005_piece46 w1389_0005_piece47)))

private theorem w1389_0006_piece48 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 48=true := by decide +kernel
private theorem w1389_0006_piece49 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 49=true := by decide +kernel
private theorem w1389_0006_piece50 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 50=true := by decide +kernel
private theorem w1389_0006_piece51 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 51=true := by decide +kernel
private theorem w1389_0006_piece52 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 52=true := by decide +kernel
private theorem w1389_0006_piece53 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 53=true := by decide +kernel
private theorem w1389_0006_piece54 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 54=true := by decide +kernel
private theorem w1389_0006_piece55 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 55=true := by decide +kernel
private theorem w1389_0006 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1389_0006_piece48 w1389_0006_piece49) (join_windows (step := 12) (j := 25) w1389_0006_piece50 w1389_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1389_0006_piece52 w1389_0006_piece53) (join_windows (step := 12) (j := 27) w1389_0006_piece54 w1389_0006_piece55)))

private theorem w1389_0007_piece56 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 56=true := by decide +kernel
private theorem w1389_0007_piece57 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 57=true := by decide +kernel
private theorem w1389_0007_piece58 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 58=true := by decide +kernel
private theorem w1389_0007_piece59 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 59=true := by decide +kernel
private theorem w1389_0007_piece60 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 60=true := by decide +kernel
private theorem w1389_0007_piece61 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 61=true := by decide +kernel
private theorem w1389_0007_piece62 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 62=true := by decide +kernel
private theorem w1389_0007_piece63 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 63=true := by decide +kernel
private theorem w1389_0007 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1389_0007_piece56 w1389_0007_piece57) (join_windows (step := 12) (j := 29) w1389_0007_piece58 w1389_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1389_0007_piece60 w1389_0007_piece61) (join_windows (step := 12) (j := 31) w1389_0007_piece62 w1389_0007_piece63)))

private theorem w1389_0008_piece64 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 64=true := by decide +kernel
private theorem w1389_0008_piece65 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 65=true := by decide +kernel
private theorem w1389_0008_piece66 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 66=true := by decide +kernel
private theorem w1389_0008_piece67 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 67=true := by decide +kernel
private theorem w1389_0008_piece68 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 68=true := by decide +kernel
private theorem w1389_0008_piece69 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 69=true := by decide +kernel
private theorem w1389_0008_piece70 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 70=true := by decide +kernel
private theorem w1389_0008_piece71 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 71=true := by decide +kernel
private theorem w1389_0008 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1389_0008_piece64 w1389_0008_piece65) (join_windows (step := 12) (j := 33) w1389_0008_piece66 w1389_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1389_0008_piece68 w1389_0008_piece69) (join_windows (step := 12) (j := 35) w1389_0008_piece70 w1389_0008_piece71)))

private theorem w1389_0009_piece72 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 72=true := by decide +kernel
private theorem w1389_0009_piece73 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 73=true := by decide +kernel
private theorem w1389_0009_piece74 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 74=true := by decide +kernel
private theorem w1389_0009_piece75 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 75=true := by decide +kernel
private theorem w1389_0009_piece76 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 76=true := by decide +kernel
private theorem w1389_0009_piece77 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 77=true := by decide +kernel
private theorem w1389_0009_piece78 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 78=true := by decide +kernel
private theorem w1389_0009_piece79 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 79=true := by decide +kernel
private theorem w1389_0009 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1389_0009_piece72 w1389_0009_piece73) (join_windows (step := 12) (j := 37) w1389_0009_piece74 w1389_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1389_0009_piece76 w1389_0009_piece77) (join_windows (step := 12) (j := 39) w1389_0009_piece78 w1389_0009_piece79)))

private theorem w1389_0010_piece80 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 80=true := by decide +kernel
private theorem w1389_0010_piece81 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 81=true := by decide +kernel
private theorem w1389_0010_piece82 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 82=true := by decide +kernel
private theorem w1389_0010_piece83 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 83=true := by decide +kernel
private theorem w1389_0010_piece84 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 84=true := by decide +kernel
private theorem w1389_0010_piece85 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 85=true := by decide +kernel
private theorem w1389_0010_piece86 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 86=true := by decide +kernel
private theorem w1389_0010_piece87 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 87=true := by decide +kernel
private theorem w1389_0010 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1389_0010_piece80 w1389_0010_piece81) (join_windows (step := 12) (j := 41) w1389_0010_piece82 w1389_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1389_0010_piece84 w1389_0010_piece85) (join_windows (step := 12) (j := 43) w1389_0010_piece86 w1389_0010_piece87)))

private theorem w1389_0011_piece88 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 88=true := by decide +kernel
private theorem w1389_0011_piece89 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 89=true := by decide +kernel
private theorem w1389_0011_piece90 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 90=true := by decide +kernel
private theorem w1389_0011_piece91 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 91=true := by decide +kernel
private theorem w1389_0011_piece92 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 92=true := by decide +kernel
private theorem w1389_0011_piece93 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 93=true := by decide +kernel
private theorem w1389_0011_piece94 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 94=true := by decide +kernel
private theorem w1389_0011_piece95 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 95=true := by decide +kernel
private theorem w1389_0011 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1389_0011_piece88 w1389_0011_piece89) (join_windows (step := 12) (j := 45) w1389_0011_piece90 w1389_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1389_0011_piece92 w1389_0011_piece93) (join_windows (step := 12) (j := 47) w1389_0011_piece94 w1389_0011_piece95)))

private theorem w1389_0012_piece96 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 96=true := by decide +kernel
private theorem w1389_0012_piece97 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 97=true := by decide +kernel
private theorem w1389_0012_piece98 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 98=true := by decide +kernel
private theorem w1389_0012_piece99 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 99=true := by decide +kernel
private theorem w1389_0012_piece100 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 100=true := by decide +kernel
private theorem w1389_0012_piece101 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 101=true := by decide +kernel
private theorem w1389_0012_piece102 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 102=true := by decide +kernel
private theorem w1389_0012_piece103 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 103=true := by decide +kernel
private theorem w1389_0012 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1389_0012_piece96 w1389_0012_piece97) (join_windows (step := 12) (j := 49) w1389_0012_piece98 w1389_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1389_0012_piece100 w1389_0012_piece101) (join_windows (step := 12) (j := 51) w1389_0012_piece102 w1389_0012_piece103)))

private theorem w1389_0013_piece104 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 104=true := by decide +kernel
private theorem w1389_0013_piece105 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 105=true := by decide +kernel
private theorem w1389_0013_piece106 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 106=true := by decide +kernel
private theorem w1389_0013_piece107 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 107=true := by decide +kernel
private theorem w1389_0013_piece108 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 108=true := by decide +kernel
private theorem w1389_0013_piece109 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 109=true := by decide +kernel
private theorem w1389_0013_piece110 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 110=true := by decide +kernel
private theorem w1389_0013_piece111 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 12 111=true := by decide +kernel
private theorem w1389_0013 : Machine.window 12 0 Numbers.base1389 PriceData.ledger1389 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1389_0013_piece104 w1389_0013_piece105) (join_windows (step := 12) (j := 53) w1389_0013_piece106 w1389_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1389_0013_piece108 w1389_0013_piece109) (join_windows (step := 12) (j := 55) w1389_0013_piece110 w1389_0013_piece111)))

theorem batch1389_0000 : Machine.batch 12 0 Numbers.base1389 PriceData.ledger1389 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1389_0000) w1389_0001) w1389_0002) w1389_0003) w1389_0004) w1389_0005) w1389_0006) w1389_0007) w1389_0008) w1389_0009) w1389_0010) w1389_0011) w1389_0012) w1389_0013)

private theorem w1379_0000_piece0 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 0=true := by decide +kernel
private theorem w1379_0000_piece1 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 1=true := by decide +kernel
private theorem w1379_0000_piece2 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 2=true := by decide +kernel
private theorem w1379_0000_piece3 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 3=true := by decide +kernel
private theorem w1379_0000 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1379_0000_piece0 w1379_0000_piece1) (join_windows (step := 24) (j := 1) w1379_0000_piece2 w1379_0000_piece3))

private theorem w1379_0001_piece4 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 4=true := by decide +kernel
private theorem w1379_0001_piece5 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 5=true := by decide +kernel
private theorem w1379_0001_piece6 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 6=true := by decide +kernel
private theorem w1379_0001_piece7 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 7=true := by decide +kernel
private theorem w1379_0001 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1379_0001_piece4 w1379_0001_piece5) (join_windows (step := 24) (j := 3) w1379_0001_piece6 w1379_0001_piece7))

private theorem w1379_0002_piece8 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 8=true := by decide +kernel
private theorem w1379_0002_piece9 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 9=true := by decide +kernel
private theorem w1379_0002_piece10 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 10=true := by decide +kernel
private theorem w1379_0002_piece11 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 11=true := by decide +kernel
private theorem w1379_0002 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1379_0002_piece8 w1379_0002_piece9) (join_windows (step := 24) (j := 5) w1379_0002_piece10 w1379_0002_piece11))

private theorem w1379_0003_piece12 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 12=true := by decide +kernel
private theorem w1379_0003_piece13 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 13=true := by decide +kernel
private theorem w1379_0003_piece14 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 14=true := by decide +kernel
private theorem w1379_0003_piece15 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 15=true := by decide +kernel
private theorem w1379_0003 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1379_0003_piece12 w1379_0003_piece13) (join_windows (step := 24) (j := 7) w1379_0003_piece14 w1379_0003_piece15))

private theorem w1379_0004_piece16 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 16=true := by decide +kernel
private theorem w1379_0004_piece17 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 17=true := by decide +kernel
private theorem w1379_0004_piece18 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 18=true := by decide +kernel
private theorem w1379_0004_piece19 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 19=true := by decide +kernel
private theorem w1379_0004 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1379_0004_piece16 w1379_0004_piece17) (join_windows (step := 24) (j := 9) w1379_0004_piece18 w1379_0004_piece19))

private theorem w1379_0005_piece20 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 20=true := by decide +kernel
private theorem w1379_0005_piece21 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 21=true := by decide +kernel
private theorem w1379_0005_piece22 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 22=true := by decide +kernel
private theorem w1379_0005_piece23 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 23=true := by decide +kernel
private theorem w1379_0005 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1379_0005_piece20 w1379_0005_piece21) (join_windows (step := 24) (j := 11) w1379_0005_piece22 w1379_0005_piece23))

private theorem w1379_0006_piece24 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 24=true := by decide +kernel
private theorem w1379_0006_piece25 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 25=true := by decide +kernel
private theorem w1379_0006_piece26 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 26=true := by decide +kernel
private theorem w1379_0006_piece27 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 27=true := by decide +kernel
private theorem w1379_0006 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1379_0006_piece24 w1379_0006_piece25) (join_windows (step := 24) (j := 13) w1379_0006_piece26 w1379_0006_piece27))

private theorem w1379_0007_piece28 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 28=true := by decide +kernel
private theorem w1379_0007_piece29 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 29=true := by decide +kernel
private theorem w1379_0007_piece30 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 30=true := by decide +kernel
private theorem w1379_0007_piece31 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 31=true := by decide +kernel
private theorem w1379_0007 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1379_0007_piece28 w1379_0007_piece29) (join_windows (step := 24) (j := 15) w1379_0007_piece30 w1379_0007_piece31))

private theorem w1379_0008_piece32 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 32=true := by decide +kernel
private theorem w1379_0008_piece33 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 33=true := by decide +kernel
private theorem w1379_0008_piece34 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 34=true := by decide +kernel
private theorem w1379_0008_piece35 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 35=true := by decide +kernel
private theorem w1379_0008 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1379_0008_piece32 w1379_0008_piece33) (join_windows (step := 24) (j := 17) w1379_0008_piece34 w1379_0008_piece35))

private theorem w1379_0009_piece36 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 36=true := by decide +kernel
private theorem w1379_0009_piece37 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 37=true := by decide +kernel
private theorem w1379_0009_piece38 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 38=true := by decide +kernel
private theorem w1379_0009_piece39 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 39=true := by decide +kernel
private theorem w1379_0009 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1379_0009_piece36 w1379_0009_piece37) (join_windows (step := 24) (j := 19) w1379_0009_piece38 w1379_0009_piece39))

private theorem w1379_0010_piece40 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 40=true := by decide +kernel
private theorem w1379_0010_piece41 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 41=true := by decide +kernel
private theorem w1379_0010_piece42 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 42=true := by decide +kernel
private theorem w1379_0010_piece43 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 43=true := by decide +kernel
private theorem w1379_0010 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1379_0010_piece40 w1379_0010_piece41) (join_windows (step := 24) (j := 21) w1379_0010_piece42 w1379_0010_piece43))

private theorem w1379_0011_piece44 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 44=true := by decide +kernel
private theorem w1379_0011_piece45 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 45=true := by decide +kernel
private theorem w1379_0011_piece46 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 46=true := by decide +kernel
private theorem w1379_0011_piece47 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 47=true := by decide +kernel
private theorem w1379_0011 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1379_0011_piece44 w1379_0011_piece45) (join_windows (step := 24) (j := 23) w1379_0011_piece46 w1379_0011_piece47))

private theorem w1379_0012_piece48 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 48=true := by decide +kernel
private theorem w1379_0012_piece49 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 49=true := by decide +kernel
private theorem w1379_0012_piece50 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 50=true := by decide +kernel
private theorem w1379_0012_piece51 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 51=true := by decide +kernel
private theorem w1379_0012 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1379_0012_piece48 w1379_0012_piece49) (join_windows (step := 24) (j := 25) w1379_0012_piece50 w1379_0012_piece51))

private theorem w1379_0013_piece52 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 52=true := by decide +kernel
private theorem w1379_0013_piece53 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 53=true := by decide +kernel
private theorem w1379_0013_piece54 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 54=true := by decide +kernel
private theorem w1379_0013_piece55 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 24 55=true := by decide +kernel
private theorem w1379_0013 : Machine.window 11 0 Numbers.base1379 PriceData.ledger1379 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1379_0013_piece52 w1379_0013_piece53) (join_windows (step := 24) (j := 27) w1379_0013_piece54 w1379_0013_piece55))

theorem batch1379_0000 : Machine.batch 11 0 Numbers.base1379 PriceData.ledger1379 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1379_0000) w1379_0001) w1379_0002) w1379_0003) w1379_0004) w1379_0005) w1379_0006) w1379_0007) w1379_0008) w1379_0009) w1379_0010) w1379_0011) w1379_0012) w1379_0013)

private theorem w1380_0000_piece0 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 0=true := by decide +kernel
private theorem w1380_0000_piece1 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 1=true := by decide +kernel
private theorem w1380_0000_piece2 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 2=true := by decide +kernel
private theorem w1380_0000_piece3 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 3=true := by decide +kernel
private theorem w1380_0000 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1380_0000_piece0 w1380_0000_piece1) (join_windows (step := 24) (j := 1) w1380_0000_piece2 w1380_0000_piece3))

private theorem w1380_0001_piece4 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 4=true := by decide +kernel
private theorem w1380_0001_piece5 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 5=true := by decide +kernel
private theorem w1380_0001_piece6 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 6=true := by decide +kernel
private theorem w1380_0001_piece7 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 7=true := by decide +kernel
private theorem w1380_0001 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1380_0001_piece4 w1380_0001_piece5) (join_windows (step := 24) (j := 3) w1380_0001_piece6 w1380_0001_piece7))

private theorem w1380_0002_piece8 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 8=true := by decide +kernel
private theorem w1380_0002_piece9 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 9=true := by decide +kernel
private theorem w1380_0002_piece10 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 10=true := by decide +kernel
private theorem w1380_0002_piece11 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 11=true := by decide +kernel
private theorem w1380_0002 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1380_0002_piece8 w1380_0002_piece9) (join_windows (step := 24) (j := 5) w1380_0002_piece10 w1380_0002_piece11))

private theorem w1380_0003_piece12 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 12=true := by decide +kernel
private theorem w1380_0003_piece13 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 13=true := by decide +kernel
private theorem w1380_0003_piece14 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 14=true := by decide +kernel
private theorem w1380_0003_piece15 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 15=true := by decide +kernel
private theorem w1380_0003 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1380_0003_piece12 w1380_0003_piece13) (join_windows (step := 24) (j := 7) w1380_0003_piece14 w1380_0003_piece15))

private theorem w1380_0004_piece16 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 16=true := by decide +kernel
private theorem w1380_0004_piece17 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 17=true := by decide +kernel
private theorem w1380_0004_piece18 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 18=true := by decide +kernel
private theorem w1380_0004_piece19 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 19=true := by decide +kernel
private theorem w1380_0004 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1380_0004_piece16 w1380_0004_piece17) (join_windows (step := 24) (j := 9) w1380_0004_piece18 w1380_0004_piece19))

private theorem w1380_0005_piece20 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 20=true := by decide +kernel
private theorem w1380_0005_piece21 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 21=true := by decide +kernel
private theorem w1380_0005_piece22 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 22=true := by decide +kernel
private theorem w1380_0005_piece23 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 23=true := by decide +kernel
private theorem w1380_0005 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1380_0005_piece20 w1380_0005_piece21) (join_windows (step := 24) (j := 11) w1380_0005_piece22 w1380_0005_piece23))

private theorem w1380_0006_piece24 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 24=true := by decide +kernel
private theorem w1380_0006_piece25 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 25=true := by decide +kernel
private theorem w1380_0006_piece26 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 26=true := by decide +kernel
private theorem w1380_0006_piece27 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 27=true := by decide +kernel
private theorem w1380_0006 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1380_0006_piece24 w1380_0006_piece25) (join_windows (step := 24) (j := 13) w1380_0006_piece26 w1380_0006_piece27))

private theorem w1380_0007_piece28 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 28=true := by decide +kernel
private theorem w1380_0007_piece29 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 29=true := by decide +kernel
private theorem w1380_0007_piece30 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 30=true := by decide +kernel
private theorem w1380_0007_piece31 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 31=true := by decide +kernel
private theorem w1380_0007 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1380_0007_piece28 w1380_0007_piece29) (join_windows (step := 24) (j := 15) w1380_0007_piece30 w1380_0007_piece31))

private theorem w1380_0008_piece32 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 32=true := by decide +kernel
private theorem w1380_0008_piece33 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 33=true := by decide +kernel
private theorem w1380_0008_piece34 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 34=true := by decide +kernel
private theorem w1380_0008_piece35 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 35=true := by decide +kernel
private theorem w1380_0008 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1380_0008_piece32 w1380_0008_piece33) (join_windows (step := 24) (j := 17) w1380_0008_piece34 w1380_0008_piece35))

private theorem w1380_0009_piece36 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 36=true := by decide +kernel
private theorem w1380_0009_piece37 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 37=true := by decide +kernel
private theorem w1380_0009_piece38 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 38=true := by decide +kernel
private theorem w1380_0009_piece39 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 39=true := by decide +kernel
private theorem w1380_0009 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1380_0009_piece36 w1380_0009_piece37) (join_windows (step := 24) (j := 19) w1380_0009_piece38 w1380_0009_piece39))

private theorem w1380_0010_piece40 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 40=true := by decide +kernel
private theorem w1380_0010_piece41 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 41=true := by decide +kernel
private theorem w1380_0010_piece42 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 42=true := by decide +kernel
private theorem w1380_0010_piece43 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 43=true := by decide +kernel
private theorem w1380_0010 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1380_0010_piece40 w1380_0010_piece41) (join_windows (step := 24) (j := 21) w1380_0010_piece42 w1380_0010_piece43))

private theorem w1380_0011_piece44 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 44=true := by decide +kernel
private theorem w1380_0011_piece45 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 45=true := by decide +kernel
private theorem w1380_0011_piece46 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 46=true := by decide +kernel
private theorem w1380_0011_piece47 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 47=true := by decide +kernel
private theorem w1380_0011 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1380_0011_piece44 w1380_0011_piece45) (join_windows (step := 24) (j := 23) w1380_0011_piece46 w1380_0011_piece47))

private theorem w1380_0012_piece48 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 48=true := by decide +kernel
private theorem w1380_0012_piece49 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 49=true := by decide +kernel
private theorem w1380_0012_piece50 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 50=true := by decide +kernel
private theorem w1380_0012_piece51 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 51=true := by decide +kernel
private theorem w1380_0012 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1380_0012_piece48 w1380_0012_piece49) (join_windows (step := 24) (j := 25) w1380_0012_piece50 w1380_0012_piece51))

private theorem w1380_0013_piece52 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 52=true := by decide +kernel
private theorem w1380_0013_piece53 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 53=true := by decide +kernel
private theorem w1380_0013_piece54 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 54=true := by decide +kernel
private theorem w1380_0013_piece55 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 24 55=true := by decide +kernel
private theorem w1380_0013 : Machine.window 11 0 Numbers.base1380 PriceData.ledger1380 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1380_0013_piece52 w1380_0013_piece53) (join_windows (step := 24) (j := 27) w1380_0013_piece54 w1380_0013_piece55))

theorem batch1380_0000 : Machine.batch 11 0 Numbers.base1380 PriceData.ledger1380 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1380_0000) w1380_0001) w1380_0002) w1380_0003) w1380_0004) w1380_0005) w1380_0006) w1380_0007) w1380_0008) w1380_0009) w1380_0010) w1380_0011) w1380_0012) w1380_0013)

end Levine.BookPair.IntegerChecks
