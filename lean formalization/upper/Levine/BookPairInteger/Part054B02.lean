import Levine.BookPairNumbers.Part054
import Levine.BookPairPriceData.Part054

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

private theorem w2434_0000_piece0 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 0=true := by decide +kernel
private theorem w2434_0000_piece1 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 1=true := by decide +kernel
private theorem w2434_0000_piece2 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 2=true := by decide +kernel
private theorem w2434_0000_piece3 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 3=true := by decide +kernel
private theorem w2434_0000 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w2434_0000_piece0 w2434_0000_piece1) (join_windows (step := 24) (j := 1) w2434_0000_piece2 w2434_0000_piece3))

private theorem w2434_0001_piece4 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 4=true := by decide +kernel
private theorem w2434_0001_piece5 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 5=true := by decide +kernel
private theorem w2434_0001_piece6 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 6=true := by decide +kernel
private theorem w2434_0001_piece7 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 7=true := by decide +kernel
private theorem w2434_0001 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w2434_0001_piece4 w2434_0001_piece5) (join_windows (step := 24) (j := 3) w2434_0001_piece6 w2434_0001_piece7))

private theorem w2434_0002_piece8 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 8=true := by decide +kernel
private theorem w2434_0002_piece9 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 9=true := by decide +kernel
private theorem w2434_0002_piece10 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 10=true := by decide +kernel
private theorem w2434_0002_piece11 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 11=true := by decide +kernel
private theorem w2434_0002 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w2434_0002_piece8 w2434_0002_piece9) (join_windows (step := 24) (j := 5) w2434_0002_piece10 w2434_0002_piece11))

private theorem w2434_0003_piece12 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 12=true := by decide +kernel
private theorem w2434_0003_piece13 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 13=true := by decide +kernel
private theorem w2434_0003_piece14 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 14=true := by decide +kernel
private theorem w2434_0003_piece15 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 15=true := by decide +kernel
private theorem w2434_0003 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w2434_0003_piece12 w2434_0003_piece13) (join_windows (step := 24) (j := 7) w2434_0003_piece14 w2434_0003_piece15))

private theorem w2434_0004_piece16 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 16=true := by decide +kernel
private theorem w2434_0004_piece17 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 17=true := by decide +kernel
private theorem w2434_0004_piece18 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 18=true := by decide +kernel
private theorem w2434_0004_piece19 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 19=true := by decide +kernel
private theorem w2434_0004 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w2434_0004_piece16 w2434_0004_piece17) (join_windows (step := 24) (j := 9) w2434_0004_piece18 w2434_0004_piece19))

private theorem w2434_0005_piece20 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 20=true := by decide +kernel
private theorem w2434_0005_piece21 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 21=true := by decide +kernel
private theorem w2434_0005_piece22 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 22=true := by decide +kernel
private theorem w2434_0005_piece23 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 23=true := by decide +kernel
private theorem w2434_0005 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w2434_0005_piece20 w2434_0005_piece21) (join_windows (step := 24) (j := 11) w2434_0005_piece22 w2434_0005_piece23))

private theorem w2434_0006_piece24 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 24=true := by decide +kernel
private theorem w2434_0006_piece25 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 25=true := by decide +kernel
private theorem w2434_0006_piece26 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 26=true := by decide +kernel
private theorem w2434_0006_piece27 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 27=true := by decide +kernel
private theorem w2434_0006 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w2434_0006_piece24 w2434_0006_piece25) (join_windows (step := 24) (j := 13) w2434_0006_piece26 w2434_0006_piece27))

private theorem w2434_0007_piece28 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 28=true := by decide +kernel
private theorem w2434_0007_piece29 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 29=true := by decide +kernel
private theorem w2434_0007_piece30 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 30=true := by decide +kernel
private theorem w2434_0007_piece31 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 31=true := by decide +kernel
private theorem w2434_0007 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w2434_0007_piece28 w2434_0007_piece29) (join_windows (step := 24) (j := 15) w2434_0007_piece30 w2434_0007_piece31))

private theorem w2434_0008_piece32 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 32=true := by decide +kernel
private theorem w2434_0008_piece33 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 33=true := by decide +kernel
private theorem w2434_0008_piece34 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 34=true := by decide +kernel
private theorem w2434_0008_piece35 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 35=true := by decide +kernel
private theorem w2434_0008 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w2434_0008_piece32 w2434_0008_piece33) (join_windows (step := 24) (j := 17) w2434_0008_piece34 w2434_0008_piece35))

private theorem w2434_0009_piece36 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 36=true := by decide +kernel
private theorem w2434_0009_piece37 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 37=true := by decide +kernel
private theorem w2434_0009_piece38 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 38=true := by decide +kernel
private theorem w2434_0009_piece39 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 39=true := by decide +kernel
private theorem w2434_0009 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w2434_0009_piece36 w2434_0009_piece37) (join_windows (step := 24) (j := 19) w2434_0009_piece38 w2434_0009_piece39))

private theorem w2434_0010_piece40 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 40=true := by decide +kernel
private theorem w2434_0010_piece41 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 41=true := by decide +kernel
private theorem w2434_0010_piece42 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 42=true := by decide +kernel
private theorem w2434_0010_piece43 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 43=true := by decide +kernel
private theorem w2434_0010 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w2434_0010_piece40 w2434_0010_piece41) (join_windows (step := 24) (j := 21) w2434_0010_piece42 w2434_0010_piece43))

private theorem w2434_0011_piece44 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 44=true := by decide +kernel
private theorem w2434_0011_piece45 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 45=true := by decide +kernel
private theorem w2434_0011_piece46 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 46=true := by decide +kernel
private theorem w2434_0011_piece47 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 24 47=true := by decide +kernel
private theorem w2434_0011 : Machine.window 11 0 Numbers.base2434 PriceData.ledger2434 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w2434_0011_piece44 w2434_0011_piece45) (join_windows (step := 24) (j := 23) w2434_0011_piece46 w2434_0011_piece47))

theorem batch2434_0000 : Machine.batch 11 0 Numbers.base2434 PriceData.ledger2434 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2434_0000) w2434_0001) w2434_0002) w2434_0003) w2434_0004) w2434_0005) w2434_0006) w2434_0007) w2434_0008) w2434_0009) w2434_0010) w2434_0011)

private theorem w2368_0000_piece0 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 0=true := by decide +kernel
private theorem w2368_0000_piece1 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 1=true := by decide +kernel
private theorem w2368_0000 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 0=true :=
  (join_windows (step := 48) (j := 0) w2368_0000_piece0 w2368_0000_piece1)

private theorem w2368_0001_piece2 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 2=true := by decide +kernel
private theorem w2368_0001_piece3 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 3=true := by decide +kernel
private theorem w2368_0001 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 1=true :=
  (join_windows (step := 48) (j := 1) w2368_0001_piece2 w2368_0001_piece3)

private theorem w2368_0002_piece4 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 4=true := by decide +kernel
private theorem w2368_0002_piece5 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 5=true := by decide +kernel
private theorem w2368_0002 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 2=true :=
  (join_windows (step := 48) (j := 2) w2368_0002_piece4 w2368_0002_piece5)

private theorem w2368_0003_piece6 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 6=true := by decide +kernel
private theorem w2368_0003_piece7 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 7=true := by decide +kernel
private theorem w2368_0003 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 3=true :=
  (join_windows (step := 48) (j := 3) w2368_0003_piece6 w2368_0003_piece7)

private theorem w2368_0004_piece8 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 8=true := by decide +kernel
private theorem w2368_0004_piece9 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 9=true := by decide +kernel
private theorem w2368_0004 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 4=true :=
  (join_windows (step := 48) (j := 4) w2368_0004_piece8 w2368_0004_piece9)

private theorem w2368_0005_piece10 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 10=true := by decide +kernel
private theorem w2368_0005_piece11 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 11=true := by decide +kernel
private theorem w2368_0005 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 5=true :=
  (join_windows (step := 48) (j := 5) w2368_0005_piece10 w2368_0005_piece11)

private theorem w2368_0006_piece12 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 12=true := by decide +kernel
private theorem w2368_0006_piece13 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 13=true := by decide +kernel
private theorem w2368_0006 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 6=true :=
  (join_windows (step := 48) (j := 6) w2368_0006_piece12 w2368_0006_piece13)

private theorem w2368_0007_piece14 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 14=true := by decide +kernel
private theorem w2368_0007_piece15 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 15=true := by decide +kernel
private theorem w2368_0007 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 7=true :=
  (join_windows (step := 48) (j := 7) w2368_0007_piece14 w2368_0007_piece15)

private theorem w2368_0008_piece16 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 16=true := by decide +kernel
private theorem w2368_0008_piece17 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 17=true := by decide +kernel
private theorem w2368_0008 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 8=true :=
  (join_windows (step := 48) (j := 8) w2368_0008_piece16 w2368_0008_piece17)

private theorem w2368_0009_piece18 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 18=true := by decide +kernel
private theorem w2368_0009_piece19 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 19=true := by decide +kernel
private theorem w2368_0009 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 9=true :=
  (join_windows (step := 48) (j := 9) w2368_0009_piece18 w2368_0009_piece19)

private theorem w2368_0010_piece20 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 20=true := by decide +kernel
private theorem w2368_0010_piece21 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 21=true := by decide +kernel
private theorem w2368_0010 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 10=true :=
  (join_windows (step := 48) (j := 10) w2368_0010_piece20 w2368_0010_piece21)

private theorem w2368_0011_piece22 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 22=true := by decide +kernel
private theorem w2368_0011_piece23 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 23=true := by decide +kernel
private theorem w2368_0011 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 11=true :=
  (join_windows (step := 48) (j := 11) w2368_0011_piece22 w2368_0011_piece23)

private theorem w2368_0012_piece24 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 24=true := by decide +kernel
private theorem w2368_0012_piece25 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 48 25=true := by decide +kernel
private theorem w2368_0012 : Machine.window 10 0 Numbers.base2368 PriceData.ledger2368 96 12=true :=
  (join_windows (step := 48) (j := 12) w2368_0012_piece24 w2368_0012_piece25)

theorem batch2368_0000 : Machine.batch 10 0 Numbers.base2368 PriceData.ledger2368 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2368_0000) w2368_0001) w2368_0002) w2368_0003) w2368_0004) w2368_0005) w2368_0006) w2368_0007) w2368_0008) w2368_0009) w2368_0010) w2368_0011) w2368_0012)

private theorem w2408_0000_piece0 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 0=true := by decide +kernel
private theorem w2408_0000_piece1 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 1=true := by decide +kernel
private theorem w2408_0000 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 0=true :=
  (join_windows (step := 48) (j := 0) w2408_0000_piece0 w2408_0000_piece1)

private theorem w2408_0001_piece2 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 2=true := by decide +kernel
private theorem w2408_0001_piece3 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 3=true := by decide +kernel
private theorem w2408_0001 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 1=true :=
  (join_windows (step := 48) (j := 1) w2408_0001_piece2 w2408_0001_piece3)

private theorem w2408_0002_piece4 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 4=true := by decide +kernel
private theorem w2408_0002_piece5 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 5=true := by decide +kernel
private theorem w2408_0002 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 2=true :=
  (join_windows (step := 48) (j := 2) w2408_0002_piece4 w2408_0002_piece5)

private theorem w2408_0003_piece6 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 6=true := by decide +kernel
private theorem w2408_0003_piece7 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 7=true := by decide +kernel
private theorem w2408_0003 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 3=true :=
  (join_windows (step := 48) (j := 3) w2408_0003_piece6 w2408_0003_piece7)

private theorem w2408_0004_piece8 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 8=true := by decide +kernel
private theorem w2408_0004_piece9 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 9=true := by decide +kernel
private theorem w2408_0004 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 4=true :=
  (join_windows (step := 48) (j := 4) w2408_0004_piece8 w2408_0004_piece9)

private theorem w2408_0005_piece10 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 10=true := by decide +kernel
private theorem w2408_0005_piece11 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 11=true := by decide +kernel
private theorem w2408_0005 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 5=true :=
  (join_windows (step := 48) (j := 5) w2408_0005_piece10 w2408_0005_piece11)

private theorem w2408_0006_piece12 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 12=true := by decide +kernel
private theorem w2408_0006_piece13 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 13=true := by decide +kernel
private theorem w2408_0006 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 6=true :=
  (join_windows (step := 48) (j := 6) w2408_0006_piece12 w2408_0006_piece13)

private theorem w2408_0007_piece14 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 14=true := by decide +kernel
private theorem w2408_0007_piece15 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 15=true := by decide +kernel
private theorem w2408_0007 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 7=true :=
  (join_windows (step := 48) (j := 7) w2408_0007_piece14 w2408_0007_piece15)

private theorem w2408_0008_piece16 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 16=true := by decide +kernel
private theorem w2408_0008_piece17 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 17=true := by decide +kernel
private theorem w2408_0008 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 8=true :=
  (join_windows (step := 48) (j := 8) w2408_0008_piece16 w2408_0008_piece17)

private theorem w2408_0009_piece18 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 18=true := by decide +kernel
private theorem w2408_0009_piece19 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 19=true := by decide +kernel
private theorem w2408_0009 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 9=true :=
  (join_windows (step := 48) (j := 9) w2408_0009_piece18 w2408_0009_piece19)

private theorem w2408_0010_piece20 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 20=true := by decide +kernel
private theorem w2408_0010_piece21 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 21=true := by decide +kernel
private theorem w2408_0010 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 10=true :=
  (join_windows (step := 48) (j := 10) w2408_0010_piece20 w2408_0010_piece21)

private theorem w2408_0011_piece22 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 22=true := by decide +kernel
private theorem w2408_0011_piece23 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 23=true := by decide +kernel
private theorem w2408_0011 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 11=true :=
  (join_windows (step := 48) (j := 11) w2408_0011_piece22 w2408_0011_piece23)

private theorem w2408_0012_piece24 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 24=true := by decide +kernel
private theorem w2408_0012_piece25 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 25=true := by decide +kernel
private theorem w2408_0012 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 12=true :=
  (join_windows (step := 48) (j := 12) w2408_0012_piece24 w2408_0012_piece25)

private theorem w2408_0013_piece26 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 26=true := by decide +kernel
private theorem w2408_0013_piece27 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 27=true := by decide +kernel
private theorem w2408_0013 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 13=true :=
  (join_windows (step := 48) (j := 13) w2408_0013_piece26 w2408_0013_piece27)

private theorem w2408_0014_piece28 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 28=true := by decide +kernel
private theorem w2408_0014_piece29 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 48 29=true := by decide +kernel
private theorem w2408_0014 : Machine.window 10 0 Numbers.base2408 PriceData.ledger2408 96 14=true :=
  (join_windows (step := 48) (j := 14) w2408_0014_piece28 w2408_0014_piece29)

theorem batch2408_0000 : Machine.batch 10 0 Numbers.base2408 PriceData.ledger2408 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w2408_0000) w2408_0001) w2408_0002) w2408_0003) w2408_0004) w2408_0005) w2408_0006) w2408_0007) w2408_0008) w2408_0009) w2408_0010) w2408_0011) w2408_0012) w2408_0013) w2408_0014)

end Levine.BookPair.IntegerChecks
