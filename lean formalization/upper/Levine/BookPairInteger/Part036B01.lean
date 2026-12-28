import Levine.BookPairNumbers.Part036
import Levine.BookPairPriceData.Part036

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

private theorem w0506_0000_piece0 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 0=true := by decide +kernel
private theorem w0506_0000_piece1 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 1=true := by decide +kernel
private theorem w0506_0000 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 0=true :=
  (join_windows (step := 48) (j := 0) w0506_0000_piece0 w0506_0000_piece1)

private theorem w0506_0001_piece2 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 2=true := by decide +kernel
private theorem w0506_0001_piece3 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 3=true := by decide +kernel
private theorem w0506_0001 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 1=true :=
  (join_windows (step := 48) (j := 1) w0506_0001_piece2 w0506_0001_piece3)

private theorem w0506_0002_piece4 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 4=true := by decide +kernel
private theorem w0506_0002_piece5 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 5=true := by decide +kernel
private theorem w0506_0002 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 2=true :=
  (join_windows (step := 48) (j := 2) w0506_0002_piece4 w0506_0002_piece5)

private theorem w0506_0003_piece6 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 6=true := by decide +kernel
private theorem w0506_0003_piece7 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 7=true := by decide +kernel
private theorem w0506_0003 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 3=true :=
  (join_windows (step := 48) (j := 3) w0506_0003_piece6 w0506_0003_piece7)

private theorem w0506_0004_piece8 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 8=true := by decide +kernel
private theorem w0506_0004_piece9 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 9=true := by decide +kernel
private theorem w0506_0004 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 4=true :=
  (join_windows (step := 48) (j := 4) w0506_0004_piece8 w0506_0004_piece9)

private theorem w0506_0005_piece10 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 10=true := by decide +kernel
private theorem w0506_0005_piece11 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 11=true := by decide +kernel
private theorem w0506_0005 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 5=true :=
  (join_windows (step := 48) (j := 5) w0506_0005_piece10 w0506_0005_piece11)

private theorem w0506_0006_piece12 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 12=true := by decide +kernel
private theorem w0506_0006_piece13 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 13=true := by decide +kernel
private theorem w0506_0006 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 6=true :=
  (join_windows (step := 48) (j := 6) w0506_0006_piece12 w0506_0006_piece13)

private theorem w0506_0007_piece14 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 14=true := by decide +kernel
private theorem w0506_0007_piece15 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 15=true := by decide +kernel
private theorem w0506_0007 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 7=true :=
  (join_windows (step := 48) (j := 7) w0506_0007_piece14 w0506_0007_piece15)

private theorem w0506_0008_piece16 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 16=true := by decide +kernel
private theorem w0506_0008_piece17 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 17=true := by decide +kernel
private theorem w0506_0008 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 8=true :=
  (join_windows (step := 48) (j := 8) w0506_0008_piece16 w0506_0008_piece17)

private theorem w0506_0009_piece18 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 18=true := by decide +kernel
private theorem w0506_0009_piece19 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 19=true := by decide +kernel
private theorem w0506_0009 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 9=true :=
  (join_windows (step := 48) (j := 9) w0506_0009_piece18 w0506_0009_piece19)

private theorem w0506_0010_piece20 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 20=true := by decide +kernel
private theorem w0506_0010_piece21 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 48 21=true := by decide +kernel
private theorem w0506_0010 : Machine.window 9 0 Numbers.base0506 PriceData.ledger0506 96 10=true :=
  (join_windows (step := 48) (j := 10) w0506_0010_piece20 w0506_0010_piece21)

theorem batch0506_0000 : Machine.batch 9 0 Numbers.base0506 PriceData.ledger0506 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0506_0000) w0506_0001) w0506_0002) w0506_0003) w0506_0004) w0506_0005) w0506_0006) w0506_0007) w0506_0008) w0506_0009) w0506_0010)

private theorem w0386_0000_piece0 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 0=true := by decide +kernel
private theorem w0386_0000_piece1 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 1=true := by decide +kernel
private theorem w0386_0000 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 0=true :=
  (join_windows (step := 48) (j := 0) w0386_0000_piece0 w0386_0000_piece1)

private theorem w0386_0001_piece2 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 2=true := by decide +kernel
private theorem w0386_0001_piece3 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 3=true := by decide +kernel
private theorem w0386_0001 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 1=true :=
  (join_windows (step := 48) (j := 1) w0386_0001_piece2 w0386_0001_piece3)

private theorem w0386_0002_piece4 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 4=true := by decide +kernel
private theorem w0386_0002_piece5 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 5=true := by decide +kernel
private theorem w0386_0002 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 2=true :=
  (join_windows (step := 48) (j := 2) w0386_0002_piece4 w0386_0002_piece5)

private theorem w0386_0003_piece6 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 6=true := by decide +kernel
private theorem w0386_0003_piece7 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 7=true := by decide +kernel
private theorem w0386_0003 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 3=true :=
  (join_windows (step := 48) (j := 3) w0386_0003_piece6 w0386_0003_piece7)

private theorem w0386_0004_piece8 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 8=true := by decide +kernel
private theorem w0386_0004_piece9 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 9=true := by decide +kernel
private theorem w0386_0004 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 4=true :=
  (join_windows (step := 48) (j := 4) w0386_0004_piece8 w0386_0004_piece9)

private theorem w0386_0005_piece10 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 10=true := by decide +kernel
private theorem w0386_0005_piece11 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 11=true := by decide +kernel
private theorem w0386_0005 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 5=true :=
  (join_windows (step := 48) (j := 5) w0386_0005_piece10 w0386_0005_piece11)

private theorem w0386_0006_piece12 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 12=true := by decide +kernel
private theorem w0386_0006_piece13 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 13=true := by decide +kernel
private theorem w0386_0006 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 6=true :=
  (join_windows (step := 48) (j := 6) w0386_0006_piece12 w0386_0006_piece13)

private theorem w0386_0007_piece14 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 14=true := by decide +kernel
private theorem w0386_0007_piece15 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 15=true := by decide +kernel
private theorem w0386_0007 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 7=true :=
  (join_windows (step := 48) (j := 7) w0386_0007_piece14 w0386_0007_piece15)

private theorem w0386_0008_piece16 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 16=true := by decide +kernel
private theorem w0386_0008_piece17 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 17=true := by decide +kernel
private theorem w0386_0008 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 8=true :=
  (join_windows (step := 48) (j := 8) w0386_0008_piece16 w0386_0008_piece17)

private theorem w0386_0009_piece18 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 18=true := by decide +kernel
private theorem w0386_0009_piece19 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 19=true := by decide +kernel
private theorem w0386_0009 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 9=true :=
  (join_windows (step := 48) (j := 9) w0386_0009_piece18 w0386_0009_piece19)

private theorem w0386_0010_piece20 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 20=true := by decide +kernel
private theorem w0386_0010_piece21 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 48 21=true := by decide +kernel
private theorem w0386_0010 : Machine.window 9 0 Numbers.base0386 PriceData.ledger0386 96 10=true :=
  (join_windows (step := 48) (j := 10) w0386_0010_piece20 w0386_0010_piece21)

theorem batch0386_0000 : Machine.batch 9 0 Numbers.base0386 PriceData.ledger0386 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0386_0000) w0386_0001) w0386_0002) w0386_0003) w0386_0004) w0386_0005) w0386_0006) w0386_0007) w0386_0008) w0386_0009) w0386_0010)

private theorem w0360_0000_piece0 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 0=true := by decide +kernel
private theorem w0360_0000_piece1 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 1=true := by decide +kernel
private theorem w0360_0000_piece2 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 2=true := by decide +kernel
private theorem w0360_0000_piece3 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 3=true := by decide +kernel
private theorem w0360_0000 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0360_0000_piece0 w0360_0000_piece1) (join_windows (step := 24) (j := 1) w0360_0000_piece2 w0360_0000_piece3))

private theorem w0360_0001_piece4 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 4=true := by decide +kernel
private theorem w0360_0001_piece5 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 5=true := by decide +kernel
private theorem w0360_0001_piece6 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 6=true := by decide +kernel
private theorem w0360_0001_piece7 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 7=true := by decide +kernel
private theorem w0360_0001 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0360_0001_piece4 w0360_0001_piece5) (join_windows (step := 24) (j := 3) w0360_0001_piece6 w0360_0001_piece7))

private theorem w0360_0002_piece8 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 8=true := by decide +kernel
private theorem w0360_0002_piece9 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 9=true := by decide +kernel
private theorem w0360_0002_piece10 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 10=true := by decide +kernel
private theorem w0360_0002_piece11 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 11=true := by decide +kernel
private theorem w0360_0002 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0360_0002_piece8 w0360_0002_piece9) (join_windows (step := 24) (j := 5) w0360_0002_piece10 w0360_0002_piece11))

private theorem w0360_0003_piece12 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 12=true := by decide +kernel
private theorem w0360_0003_piece13 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 13=true := by decide +kernel
private theorem w0360_0003_piece14 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 14=true := by decide +kernel
private theorem w0360_0003_piece15 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 15=true := by decide +kernel
private theorem w0360_0003 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0360_0003_piece12 w0360_0003_piece13) (join_windows (step := 24) (j := 7) w0360_0003_piece14 w0360_0003_piece15))

private theorem w0360_0004_piece16 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 16=true := by decide +kernel
private theorem w0360_0004_piece17 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 17=true := by decide +kernel
private theorem w0360_0004_piece18 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 18=true := by decide +kernel
private theorem w0360_0004_piece19 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 19=true := by decide +kernel
private theorem w0360_0004 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0360_0004_piece16 w0360_0004_piece17) (join_windows (step := 24) (j := 9) w0360_0004_piece18 w0360_0004_piece19))

private theorem w0360_0005_piece20 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 20=true := by decide +kernel
private theorem w0360_0005_piece21 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 21=true := by decide +kernel
private theorem w0360_0005_piece22 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 22=true := by decide +kernel
private theorem w0360_0005_piece23 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 23=true := by decide +kernel
private theorem w0360_0005 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0360_0005_piece20 w0360_0005_piece21) (join_windows (step := 24) (j := 11) w0360_0005_piece22 w0360_0005_piece23))

private theorem w0360_0006_piece24 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 24=true := by decide +kernel
private theorem w0360_0006_piece25 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 25=true := by decide +kernel
private theorem w0360_0006_piece26 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 26=true := by decide +kernel
private theorem w0360_0006_piece27 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 27=true := by decide +kernel
private theorem w0360_0006 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0360_0006_piece24 w0360_0006_piece25) (join_windows (step := 24) (j := 13) w0360_0006_piece26 w0360_0006_piece27))

private theorem w0360_0007_piece28 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 28=true := by decide +kernel
private theorem w0360_0007_piece29 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 29=true := by decide +kernel
private theorem w0360_0007_piece30 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 30=true := by decide +kernel
private theorem w0360_0007_piece31 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 31=true := by decide +kernel
private theorem w0360_0007 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0360_0007_piece28 w0360_0007_piece29) (join_windows (step := 24) (j := 15) w0360_0007_piece30 w0360_0007_piece31))

private theorem w0360_0008_piece32 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 32=true := by decide +kernel
private theorem w0360_0008_piece33 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 33=true := by decide +kernel
private theorem w0360_0008_piece34 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 34=true := by decide +kernel
private theorem w0360_0008_piece35 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 35=true := by decide +kernel
private theorem w0360_0008 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0360_0008_piece32 w0360_0008_piece33) (join_windows (step := 24) (j := 17) w0360_0008_piece34 w0360_0008_piece35))

private theorem w0360_0009_piece36 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 36=true := by decide +kernel
private theorem w0360_0009_piece37 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 37=true := by decide +kernel
private theorem w0360_0009_piece38 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 38=true := by decide +kernel
private theorem w0360_0009_piece39 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 39=true := by decide +kernel
private theorem w0360_0009 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0360_0009_piece36 w0360_0009_piece37) (join_windows (step := 24) (j := 19) w0360_0009_piece38 w0360_0009_piece39))

private theorem w0360_0010_piece40 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 40=true := by decide +kernel
private theorem w0360_0010_piece41 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 41=true := by decide +kernel
private theorem w0360_0010_piece42 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 42=true := by decide +kernel
private theorem w0360_0010_piece43 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 43=true := by decide +kernel
private theorem w0360_0010 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0360_0010_piece40 w0360_0010_piece41) (join_windows (step := 24) (j := 21) w0360_0010_piece42 w0360_0010_piece43))

private theorem w0360_0011_piece44 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 44=true := by decide +kernel
private theorem w0360_0011_piece45 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 45=true := by decide +kernel
private theorem w0360_0011_piece46 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 46=true := by decide +kernel
private theorem w0360_0011_piece47 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 24 47=true := by decide +kernel
private theorem w0360_0011 : Machine.window 11 0 Numbers.base0360 PriceData.ledger0360 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0360_0011_piece44 w0360_0011_piece45) (join_windows (step := 24) (j := 23) w0360_0011_piece46 w0360_0011_piece47))

theorem batch0360_0000 : Machine.batch 11 0 Numbers.base0360 PriceData.ledger0360 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0360_0000) w0360_0001) w0360_0002) w0360_0003) w0360_0004) w0360_0005) w0360_0006) w0360_0007) w0360_0008) w0360_0009) w0360_0010) w0360_0011)

private theorem w0496_0000_piece0 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 0=true := by decide +kernel
private theorem w0496_0000_piece1 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 1=true := by decide +kernel
private theorem w0496_0000 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 0=true :=
  (join_windows (step := 48) (j := 0) w0496_0000_piece0 w0496_0000_piece1)

private theorem w0496_0001_piece2 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 2=true := by decide +kernel
private theorem w0496_0001_piece3 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 3=true := by decide +kernel
private theorem w0496_0001 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 1=true :=
  (join_windows (step := 48) (j := 1) w0496_0001_piece2 w0496_0001_piece3)

private theorem w0496_0002_piece4 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 4=true := by decide +kernel
private theorem w0496_0002_piece5 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 5=true := by decide +kernel
private theorem w0496_0002 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 2=true :=
  (join_windows (step := 48) (j := 2) w0496_0002_piece4 w0496_0002_piece5)

private theorem w0496_0003_piece6 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 6=true := by decide +kernel
private theorem w0496_0003_piece7 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 7=true := by decide +kernel
private theorem w0496_0003 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 3=true :=
  (join_windows (step := 48) (j := 3) w0496_0003_piece6 w0496_0003_piece7)

private theorem w0496_0004_piece8 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 8=true := by decide +kernel
private theorem w0496_0004_piece9 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 9=true := by decide +kernel
private theorem w0496_0004 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 4=true :=
  (join_windows (step := 48) (j := 4) w0496_0004_piece8 w0496_0004_piece9)

private theorem w0496_0005_piece10 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 10=true := by decide +kernel
private theorem w0496_0005_piece11 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 11=true := by decide +kernel
private theorem w0496_0005 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 5=true :=
  (join_windows (step := 48) (j := 5) w0496_0005_piece10 w0496_0005_piece11)

private theorem w0496_0006_piece12 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 12=true := by decide +kernel
private theorem w0496_0006_piece13 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 13=true := by decide +kernel
private theorem w0496_0006 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 6=true :=
  (join_windows (step := 48) (j := 6) w0496_0006_piece12 w0496_0006_piece13)

private theorem w0496_0007_piece14 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 14=true := by decide +kernel
private theorem w0496_0007_piece15 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 15=true := by decide +kernel
private theorem w0496_0007 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 7=true :=
  (join_windows (step := 48) (j := 7) w0496_0007_piece14 w0496_0007_piece15)

private theorem w0496_0008_piece16 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 16=true := by decide +kernel
private theorem w0496_0008_piece17 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 17=true := by decide +kernel
private theorem w0496_0008 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 8=true :=
  (join_windows (step := 48) (j := 8) w0496_0008_piece16 w0496_0008_piece17)

private theorem w0496_0009_piece18 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 18=true := by decide +kernel
private theorem w0496_0009_piece19 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 19=true := by decide +kernel
private theorem w0496_0009 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 9=true :=
  (join_windows (step := 48) (j := 9) w0496_0009_piece18 w0496_0009_piece19)

private theorem w0496_0010_piece20 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 20=true := by decide +kernel
private theorem w0496_0010_piece21 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 21=true := by decide +kernel
private theorem w0496_0010 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 10=true :=
  (join_windows (step := 48) (j := 10) w0496_0010_piece20 w0496_0010_piece21)

private theorem w0496_0011_piece22 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 22=true := by decide +kernel
private theorem w0496_0011_piece23 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 48 23=true := by decide +kernel
private theorem w0496_0011 : Machine.window 9 0 Numbers.base0496 PriceData.ledger0496 96 11=true :=
  (join_windows (step := 48) (j := 11) w0496_0011_piece22 w0496_0011_piece23)

theorem batch0496_0000 : Machine.batch 9 0 Numbers.base0496 PriceData.ledger0496 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0496_0000) w0496_0001) w0496_0002) w0496_0003) w0496_0004) w0496_0005) w0496_0006) w0496_0007) w0496_0008) w0496_0009) w0496_0010) w0496_0011)

private theorem w0529_0000_piece0 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 0=true := by decide +kernel
private theorem w0529_0000_piece1 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 1=true := by decide +kernel
private theorem w0529_0000 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 0=true :=
  (join_windows (step := 48) (j := 0) w0529_0000_piece0 w0529_0000_piece1)

private theorem w0529_0001_piece2 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 2=true := by decide +kernel
private theorem w0529_0001_piece3 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 3=true := by decide +kernel
private theorem w0529_0001 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 1=true :=
  (join_windows (step := 48) (j := 1) w0529_0001_piece2 w0529_0001_piece3)

private theorem w0529_0002_piece4 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 4=true := by decide +kernel
private theorem w0529_0002_piece5 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 5=true := by decide +kernel
private theorem w0529_0002 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 2=true :=
  (join_windows (step := 48) (j := 2) w0529_0002_piece4 w0529_0002_piece5)

private theorem w0529_0003_piece6 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 6=true := by decide +kernel
private theorem w0529_0003_piece7 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 7=true := by decide +kernel
private theorem w0529_0003 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 3=true :=
  (join_windows (step := 48) (j := 3) w0529_0003_piece6 w0529_0003_piece7)

private theorem w0529_0004_piece8 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 8=true := by decide +kernel
private theorem w0529_0004_piece9 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 9=true := by decide +kernel
private theorem w0529_0004 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 4=true :=
  (join_windows (step := 48) (j := 4) w0529_0004_piece8 w0529_0004_piece9)

private theorem w0529_0005_piece10 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 10=true := by decide +kernel
private theorem w0529_0005_piece11 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 11=true := by decide +kernel
private theorem w0529_0005 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 5=true :=
  (join_windows (step := 48) (j := 5) w0529_0005_piece10 w0529_0005_piece11)

private theorem w0529_0006_piece12 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 12=true := by decide +kernel
private theorem w0529_0006_piece13 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 13=true := by decide +kernel
private theorem w0529_0006 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 6=true :=
  (join_windows (step := 48) (j := 6) w0529_0006_piece12 w0529_0006_piece13)

private theorem w0529_0007_piece14 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 14=true := by decide +kernel
private theorem w0529_0007_piece15 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 15=true := by decide +kernel
private theorem w0529_0007 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 7=true :=
  (join_windows (step := 48) (j := 7) w0529_0007_piece14 w0529_0007_piece15)

private theorem w0529_0008_piece16 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 16=true := by decide +kernel
private theorem w0529_0008_piece17 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 17=true := by decide +kernel
private theorem w0529_0008 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 8=true :=
  (join_windows (step := 48) (j := 8) w0529_0008_piece16 w0529_0008_piece17)

private theorem w0529_0009_piece18 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 18=true := by decide +kernel
private theorem w0529_0009_piece19 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 19=true := by decide +kernel
private theorem w0529_0009 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 9=true :=
  (join_windows (step := 48) (j := 9) w0529_0009_piece18 w0529_0009_piece19)

private theorem w0529_0010_piece20 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 20=true := by decide +kernel
private theorem w0529_0010_piece21 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 21=true := by decide +kernel
private theorem w0529_0010 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 10=true :=
  (join_windows (step := 48) (j := 10) w0529_0010_piece20 w0529_0010_piece21)

private theorem w0529_0011_piece22 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 22=true := by decide +kernel
private theorem w0529_0011_piece23 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 23=true := by decide +kernel
private theorem w0529_0011 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 11=true :=
  (join_windows (step := 48) (j := 11) w0529_0011_piece22 w0529_0011_piece23)

private theorem w0529_0012_piece24 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 24=true := by decide +kernel
private theorem w0529_0012_piece25 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 48 25=true := by decide +kernel
private theorem w0529_0012 : Machine.window 9 0 Numbers.base0529 PriceData.ledger0529 96 12=true :=
  (join_windows (step := 48) (j := 12) w0529_0012_piece24 w0529_0012_piece25)

theorem batch0529_0000 : Machine.batch 9 0 Numbers.base0529 PriceData.ledger0529 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0529_0000) w0529_0001) w0529_0002) w0529_0003) w0529_0004) w0529_0005) w0529_0006) w0529_0007) w0529_0008) w0529_0009) w0529_0010) w0529_0011) w0529_0012)

private theorem w0399_0000_piece0 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 0=true := by decide +kernel
private theorem w0399_0000_piece1 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 1=true := by decide +kernel
private theorem w0399_0000 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 0=true :=
  (join_windows (step := 48) (j := 0) w0399_0000_piece0 w0399_0000_piece1)

private theorem w0399_0001_piece2 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 2=true := by decide +kernel
private theorem w0399_0001_piece3 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 3=true := by decide +kernel
private theorem w0399_0001 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 1=true :=
  (join_windows (step := 48) (j := 1) w0399_0001_piece2 w0399_0001_piece3)

private theorem w0399_0002_piece4 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 4=true := by decide +kernel
private theorem w0399_0002_piece5 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 5=true := by decide +kernel
private theorem w0399_0002 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 2=true :=
  (join_windows (step := 48) (j := 2) w0399_0002_piece4 w0399_0002_piece5)

private theorem w0399_0003_piece6 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 6=true := by decide +kernel
private theorem w0399_0003_piece7 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 7=true := by decide +kernel
private theorem w0399_0003 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 3=true :=
  (join_windows (step := 48) (j := 3) w0399_0003_piece6 w0399_0003_piece7)

private theorem w0399_0004_piece8 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 8=true := by decide +kernel
private theorem w0399_0004_piece9 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 9=true := by decide +kernel
private theorem w0399_0004 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 4=true :=
  (join_windows (step := 48) (j := 4) w0399_0004_piece8 w0399_0004_piece9)

private theorem w0399_0005_piece10 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 10=true := by decide +kernel
private theorem w0399_0005_piece11 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 11=true := by decide +kernel
private theorem w0399_0005 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 5=true :=
  (join_windows (step := 48) (j := 5) w0399_0005_piece10 w0399_0005_piece11)

private theorem w0399_0006_piece12 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 12=true := by decide +kernel
private theorem w0399_0006_piece13 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 13=true := by decide +kernel
private theorem w0399_0006 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 6=true :=
  (join_windows (step := 48) (j := 6) w0399_0006_piece12 w0399_0006_piece13)

private theorem w0399_0007_piece14 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 14=true := by decide +kernel
private theorem w0399_0007_piece15 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 15=true := by decide +kernel
private theorem w0399_0007 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 7=true :=
  (join_windows (step := 48) (j := 7) w0399_0007_piece14 w0399_0007_piece15)

private theorem w0399_0008_piece16 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 16=true := by decide +kernel
private theorem w0399_0008_piece17 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 17=true := by decide +kernel
private theorem w0399_0008 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 8=true :=
  (join_windows (step := 48) (j := 8) w0399_0008_piece16 w0399_0008_piece17)

private theorem w0399_0009_piece18 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 18=true := by decide +kernel
private theorem w0399_0009_piece19 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 19=true := by decide +kernel
private theorem w0399_0009 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 9=true :=
  (join_windows (step := 48) (j := 9) w0399_0009_piece18 w0399_0009_piece19)

private theorem w0399_0010_piece20 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 20=true := by decide +kernel
private theorem w0399_0010_piece21 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 21=true := by decide +kernel
private theorem w0399_0010 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 10=true :=
  (join_windows (step := 48) (j := 10) w0399_0010_piece20 w0399_0010_piece21)

private theorem w0399_0011_piece22 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 22=true := by decide +kernel
private theorem w0399_0011_piece23 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 23=true := by decide +kernel
private theorem w0399_0011 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 11=true :=
  (join_windows (step := 48) (j := 11) w0399_0011_piece22 w0399_0011_piece23)

private theorem w0399_0012_piece24 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 24=true := by decide +kernel
private theorem w0399_0012_piece25 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 25=true := by decide +kernel
private theorem w0399_0012 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 12=true :=
  (join_windows (step := 48) (j := 12) w0399_0012_piece24 w0399_0012_piece25)

private theorem w0399_0013_piece26 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 26=true := by decide +kernel
private theorem w0399_0013_piece27 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 48 27=true := by decide +kernel
private theorem w0399_0013 : Machine.window 10 0 Numbers.base0399 PriceData.ledger0399 96 13=true :=
  (join_windows (step := 48) (j := 13) w0399_0013_piece26 w0399_0013_piece27)

theorem batch0399_0000 : Machine.batch 10 0 Numbers.base0399 PriceData.ledger0399 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0399_0000) w0399_0001) w0399_0002) w0399_0003) w0399_0004) w0399_0005) w0399_0006) w0399_0007) w0399_0008) w0399_0009) w0399_0010) w0399_0011) w0399_0012) w0399_0013)

end Levine.BookPair.IntegerChecks
