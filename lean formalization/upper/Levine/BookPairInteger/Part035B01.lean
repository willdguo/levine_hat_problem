import Levine.BookPairNumbers.Part035
import Levine.BookPairPriceData.Part035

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

private theorem w0334_0000_piece0 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 0=true := by decide +kernel
private theorem w0334_0000_piece1 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 1=true := by decide +kernel
private theorem w0334_0000_piece2 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 2=true := by decide +kernel
private theorem w0334_0000_piece3 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 3=true := by decide +kernel
private theorem w0334_0000 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0334_0000_piece0 w0334_0000_piece1) (join_windows (step := 24) (j := 1) w0334_0000_piece2 w0334_0000_piece3))

private theorem w0334_0001_piece4 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 4=true := by decide +kernel
private theorem w0334_0001_piece5 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 5=true := by decide +kernel
private theorem w0334_0001_piece6 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 6=true := by decide +kernel
private theorem w0334_0001_piece7 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 7=true := by decide +kernel
private theorem w0334_0001 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0334_0001_piece4 w0334_0001_piece5) (join_windows (step := 24) (j := 3) w0334_0001_piece6 w0334_0001_piece7))

private theorem w0334_0002_piece8 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 8=true := by decide +kernel
private theorem w0334_0002_piece9 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 9=true := by decide +kernel
private theorem w0334_0002_piece10 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 10=true := by decide +kernel
private theorem w0334_0002_piece11 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 11=true := by decide +kernel
private theorem w0334_0002 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0334_0002_piece8 w0334_0002_piece9) (join_windows (step := 24) (j := 5) w0334_0002_piece10 w0334_0002_piece11))

private theorem w0334_0003_piece12 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 12=true := by decide +kernel
private theorem w0334_0003_piece13 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 13=true := by decide +kernel
private theorem w0334_0003_piece14 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 14=true := by decide +kernel
private theorem w0334_0003_piece15 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 15=true := by decide +kernel
private theorem w0334_0003 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0334_0003_piece12 w0334_0003_piece13) (join_windows (step := 24) (j := 7) w0334_0003_piece14 w0334_0003_piece15))

private theorem w0334_0004_piece16 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 16=true := by decide +kernel
private theorem w0334_0004_piece17 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 17=true := by decide +kernel
private theorem w0334_0004_piece18 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 18=true := by decide +kernel
private theorem w0334_0004_piece19 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 19=true := by decide +kernel
private theorem w0334_0004 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0334_0004_piece16 w0334_0004_piece17) (join_windows (step := 24) (j := 9) w0334_0004_piece18 w0334_0004_piece19))

private theorem w0334_0005_piece20 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 20=true := by decide +kernel
private theorem w0334_0005_piece21 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 21=true := by decide +kernel
private theorem w0334_0005_piece22 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 22=true := by decide +kernel
private theorem w0334_0005_piece23 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 23=true := by decide +kernel
private theorem w0334_0005 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0334_0005_piece20 w0334_0005_piece21) (join_windows (step := 24) (j := 11) w0334_0005_piece22 w0334_0005_piece23))

private theorem w0334_0006_piece24 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 24=true := by decide +kernel
private theorem w0334_0006_piece25 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 25=true := by decide +kernel
private theorem w0334_0006_piece26 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 26=true := by decide +kernel
private theorem w0334_0006_piece27 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 27=true := by decide +kernel
private theorem w0334_0006 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0334_0006_piece24 w0334_0006_piece25) (join_windows (step := 24) (j := 13) w0334_0006_piece26 w0334_0006_piece27))

private theorem w0334_0007_piece28 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 28=true := by decide +kernel
private theorem w0334_0007_piece29 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 29=true := by decide +kernel
private theorem w0334_0007_piece30 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 30=true := by decide +kernel
private theorem w0334_0007_piece31 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 31=true := by decide +kernel
private theorem w0334_0007 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0334_0007_piece28 w0334_0007_piece29) (join_windows (step := 24) (j := 15) w0334_0007_piece30 w0334_0007_piece31))

private theorem w0334_0008_piece32 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 32=true := by decide +kernel
private theorem w0334_0008_piece33 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 33=true := by decide +kernel
private theorem w0334_0008_piece34 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 34=true := by decide +kernel
private theorem w0334_0008_piece35 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 35=true := by decide +kernel
private theorem w0334_0008 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0334_0008_piece32 w0334_0008_piece33) (join_windows (step := 24) (j := 17) w0334_0008_piece34 w0334_0008_piece35))

private theorem w0334_0009_piece36 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 36=true := by decide +kernel
private theorem w0334_0009_piece37 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 37=true := by decide +kernel
private theorem w0334_0009_piece38 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 38=true := by decide +kernel
private theorem w0334_0009_piece39 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 39=true := by decide +kernel
private theorem w0334_0009 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0334_0009_piece36 w0334_0009_piece37) (join_windows (step := 24) (j := 19) w0334_0009_piece38 w0334_0009_piece39))

private theorem w0334_0010_piece40 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 40=true := by decide +kernel
private theorem w0334_0010_piece41 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 41=true := by decide +kernel
private theorem w0334_0010_piece42 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 42=true := by decide +kernel
private theorem w0334_0010_piece43 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 43=true := by decide +kernel
private theorem w0334_0010 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0334_0010_piece40 w0334_0010_piece41) (join_windows (step := 24) (j := 21) w0334_0010_piece42 w0334_0010_piece43))

private theorem w0334_0011_piece44 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 44=true := by decide +kernel
private theorem w0334_0011_piece45 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 45=true := by decide +kernel
private theorem w0334_0011_piece46 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 46=true := by decide +kernel
private theorem w0334_0011_piece47 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 24 47=true := by decide +kernel
private theorem w0334_0011 : Machine.window 11 0 Numbers.base0334 PriceData.ledger0334 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0334_0011_piece44 w0334_0011_piece45) (join_windows (step := 24) (j := 23) w0334_0011_piece46 w0334_0011_piece47))

theorem batch0334_0000 : Machine.batch 11 0 Numbers.base0334 PriceData.ledger0334 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0334_0000) w0334_0001) w0334_0002) w0334_0003) w0334_0004) w0334_0005) w0334_0006) w0334_0007) w0334_0008) w0334_0009) w0334_0010) w0334_0011)

private theorem w0326_0000_piece0 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 0=true := by decide +kernel
private theorem w0326_0000_piece1 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 1=true := by decide +kernel
private theorem w0326_0000_piece2 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 2=true := by decide +kernel
private theorem w0326_0000_piece3 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 3=true := by decide +kernel
private theorem w0326_0000 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0326_0000_piece0 w0326_0000_piece1) (join_windows (step := 24) (j := 1) w0326_0000_piece2 w0326_0000_piece3))

private theorem w0326_0001_piece4 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 4=true := by decide +kernel
private theorem w0326_0001_piece5 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 5=true := by decide +kernel
private theorem w0326_0001_piece6 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 6=true := by decide +kernel
private theorem w0326_0001_piece7 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 7=true := by decide +kernel
private theorem w0326_0001 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0326_0001_piece4 w0326_0001_piece5) (join_windows (step := 24) (j := 3) w0326_0001_piece6 w0326_0001_piece7))

private theorem w0326_0002_piece8 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 8=true := by decide +kernel
private theorem w0326_0002_piece9 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 9=true := by decide +kernel
private theorem w0326_0002_piece10 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 10=true := by decide +kernel
private theorem w0326_0002_piece11 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 11=true := by decide +kernel
private theorem w0326_0002 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0326_0002_piece8 w0326_0002_piece9) (join_windows (step := 24) (j := 5) w0326_0002_piece10 w0326_0002_piece11))

private theorem w0326_0003_piece12 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 12=true := by decide +kernel
private theorem w0326_0003_piece13 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 13=true := by decide +kernel
private theorem w0326_0003_piece14 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 14=true := by decide +kernel
private theorem w0326_0003_piece15 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 15=true := by decide +kernel
private theorem w0326_0003 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0326_0003_piece12 w0326_0003_piece13) (join_windows (step := 24) (j := 7) w0326_0003_piece14 w0326_0003_piece15))

private theorem w0326_0004_piece16 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 16=true := by decide +kernel
private theorem w0326_0004_piece17 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 17=true := by decide +kernel
private theorem w0326_0004_piece18 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 18=true := by decide +kernel
private theorem w0326_0004_piece19 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 19=true := by decide +kernel
private theorem w0326_0004 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0326_0004_piece16 w0326_0004_piece17) (join_windows (step := 24) (j := 9) w0326_0004_piece18 w0326_0004_piece19))

private theorem w0326_0005_piece20 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 20=true := by decide +kernel
private theorem w0326_0005_piece21 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 21=true := by decide +kernel
private theorem w0326_0005_piece22 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 22=true := by decide +kernel
private theorem w0326_0005_piece23 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 23=true := by decide +kernel
private theorem w0326_0005 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0326_0005_piece20 w0326_0005_piece21) (join_windows (step := 24) (j := 11) w0326_0005_piece22 w0326_0005_piece23))

private theorem w0326_0006_piece24 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 24=true := by decide +kernel
private theorem w0326_0006_piece25 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 25=true := by decide +kernel
private theorem w0326_0006_piece26 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 26=true := by decide +kernel
private theorem w0326_0006_piece27 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 27=true := by decide +kernel
private theorem w0326_0006 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0326_0006_piece24 w0326_0006_piece25) (join_windows (step := 24) (j := 13) w0326_0006_piece26 w0326_0006_piece27))

private theorem w0326_0007_piece28 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 28=true := by decide +kernel
private theorem w0326_0007_piece29 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 29=true := by decide +kernel
private theorem w0326_0007_piece30 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 30=true := by decide +kernel
private theorem w0326_0007_piece31 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 31=true := by decide +kernel
private theorem w0326_0007 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0326_0007_piece28 w0326_0007_piece29) (join_windows (step := 24) (j := 15) w0326_0007_piece30 w0326_0007_piece31))

private theorem w0326_0008_piece32 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 32=true := by decide +kernel
private theorem w0326_0008_piece33 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 33=true := by decide +kernel
private theorem w0326_0008_piece34 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 34=true := by decide +kernel
private theorem w0326_0008_piece35 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 35=true := by decide +kernel
private theorem w0326_0008 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0326_0008_piece32 w0326_0008_piece33) (join_windows (step := 24) (j := 17) w0326_0008_piece34 w0326_0008_piece35))

private theorem w0326_0009_piece36 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 36=true := by decide +kernel
private theorem w0326_0009_piece37 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 37=true := by decide +kernel
private theorem w0326_0009_piece38 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 38=true := by decide +kernel
private theorem w0326_0009_piece39 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 39=true := by decide +kernel
private theorem w0326_0009 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0326_0009_piece36 w0326_0009_piece37) (join_windows (step := 24) (j := 19) w0326_0009_piece38 w0326_0009_piece39))

private theorem w0326_0010_piece40 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 40=true := by decide +kernel
private theorem w0326_0010_piece41 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 41=true := by decide +kernel
private theorem w0326_0010_piece42 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 42=true := by decide +kernel
private theorem w0326_0010_piece43 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 43=true := by decide +kernel
private theorem w0326_0010 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0326_0010_piece40 w0326_0010_piece41) (join_windows (step := 24) (j := 21) w0326_0010_piece42 w0326_0010_piece43))

private theorem w0326_0011_piece44 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 44=true := by decide +kernel
private theorem w0326_0011_piece45 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 45=true := by decide +kernel
private theorem w0326_0011_piece46 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 46=true := by decide +kernel
private theorem w0326_0011_piece47 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 24 47=true := by decide +kernel
private theorem w0326_0011 : Machine.window 11 0 Numbers.base0326 PriceData.ledger0326 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0326_0011_piece44 w0326_0011_piece45) (join_windows (step := 24) (j := 23) w0326_0011_piece46 w0326_0011_piece47))

theorem batch0326_0000 : Machine.batch 11 0 Numbers.base0326 PriceData.ledger0326 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0326_0000) w0326_0001) w0326_0002) w0326_0003) w0326_0004) w0326_0005) w0326_0006) w0326_0007) w0326_0008) w0326_0009) w0326_0010) w0326_0011)

private theorem w0327_0000_piece0 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 0=true := by decide +kernel
private theorem w0327_0000_piece1 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 1=true := by decide +kernel
private theorem w0327_0000_piece2 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 2=true := by decide +kernel
private theorem w0327_0000_piece3 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 3=true := by decide +kernel
private theorem w0327_0000 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0327_0000_piece0 w0327_0000_piece1) (join_windows (step := 24) (j := 1) w0327_0000_piece2 w0327_0000_piece3))

private theorem w0327_0001_piece4 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 4=true := by decide +kernel
private theorem w0327_0001_piece5 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 5=true := by decide +kernel
private theorem w0327_0001_piece6 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 6=true := by decide +kernel
private theorem w0327_0001_piece7 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 7=true := by decide +kernel
private theorem w0327_0001 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0327_0001_piece4 w0327_0001_piece5) (join_windows (step := 24) (j := 3) w0327_0001_piece6 w0327_0001_piece7))

private theorem w0327_0002_piece8 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 8=true := by decide +kernel
private theorem w0327_0002_piece9 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 9=true := by decide +kernel
private theorem w0327_0002_piece10 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 10=true := by decide +kernel
private theorem w0327_0002_piece11 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 11=true := by decide +kernel
private theorem w0327_0002 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0327_0002_piece8 w0327_0002_piece9) (join_windows (step := 24) (j := 5) w0327_0002_piece10 w0327_0002_piece11))

private theorem w0327_0003_piece12 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 12=true := by decide +kernel
private theorem w0327_0003_piece13 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 13=true := by decide +kernel
private theorem w0327_0003_piece14 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 14=true := by decide +kernel
private theorem w0327_0003_piece15 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 15=true := by decide +kernel
private theorem w0327_0003 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0327_0003_piece12 w0327_0003_piece13) (join_windows (step := 24) (j := 7) w0327_0003_piece14 w0327_0003_piece15))

private theorem w0327_0004_piece16 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 16=true := by decide +kernel
private theorem w0327_0004_piece17 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 17=true := by decide +kernel
private theorem w0327_0004_piece18 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 18=true := by decide +kernel
private theorem w0327_0004_piece19 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 19=true := by decide +kernel
private theorem w0327_0004 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0327_0004_piece16 w0327_0004_piece17) (join_windows (step := 24) (j := 9) w0327_0004_piece18 w0327_0004_piece19))

private theorem w0327_0005_piece20 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 20=true := by decide +kernel
private theorem w0327_0005_piece21 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 21=true := by decide +kernel
private theorem w0327_0005_piece22 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 22=true := by decide +kernel
private theorem w0327_0005_piece23 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 23=true := by decide +kernel
private theorem w0327_0005 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0327_0005_piece20 w0327_0005_piece21) (join_windows (step := 24) (j := 11) w0327_0005_piece22 w0327_0005_piece23))

private theorem w0327_0006_piece24 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 24=true := by decide +kernel
private theorem w0327_0006_piece25 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 25=true := by decide +kernel
private theorem w0327_0006_piece26 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 26=true := by decide +kernel
private theorem w0327_0006_piece27 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 27=true := by decide +kernel
private theorem w0327_0006 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0327_0006_piece24 w0327_0006_piece25) (join_windows (step := 24) (j := 13) w0327_0006_piece26 w0327_0006_piece27))

private theorem w0327_0007_piece28 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 28=true := by decide +kernel
private theorem w0327_0007_piece29 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 29=true := by decide +kernel
private theorem w0327_0007_piece30 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 30=true := by decide +kernel
private theorem w0327_0007_piece31 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 31=true := by decide +kernel
private theorem w0327_0007 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0327_0007_piece28 w0327_0007_piece29) (join_windows (step := 24) (j := 15) w0327_0007_piece30 w0327_0007_piece31))

private theorem w0327_0008_piece32 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 32=true := by decide +kernel
private theorem w0327_0008_piece33 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 33=true := by decide +kernel
private theorem w0327_0008_piece34 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 34=true := by decide +kernel
private theorem w0327_0008_piece35 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 35=true := by decide +kernel
private theorem w0327_0008 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0327_0008_piece32 w0327_0008_piece33) (join_windows (step := 24) (j := 17) w0327_0008_piece34 w0327_0008_piece35))

private theorem w0327_0009_piece36 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 36=true := by decide +kernel
private theorem w0327_0009_piece37 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 37=true := by decide +kernel
private theorem w0327_0009_piece38 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 38=true := by decide +kernel
private theorem w0327_0009_piece39 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 39=true := by decide +kernel
private theorem w0327_0009 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0327_0009_piece36 w0327_0009_piece37) (join_windows (step := 24) (j := 19) w0327_0009_piece38 w0327_0009_piece39))

private theorem w0327_0010_piece40 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 40=true := by decide +kernel
private theorem w0327_0010_piece41 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 41=true := by decide +kernel
private theorem w0327_0010_piece42 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 42=true := by decide +kernel
private theorem w0327_0010_piece43 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 43=true := by decide +kernel
private theorem w0327_0010 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0327_0010_piece40 w0327_0010_piece41) (join_windows (step := 24) (j := 21) w0327_0010_piece42 w0327_0010_piece43))

private theorem w0327_0011_piece44 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 44=true := by decide +kernel
private theorem w0327_0011_piece45 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 45=true := by decide +kernel
private theorem w0327_0011_piece46 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 46=true := by decide +kernel
private theorem w0327_0011_piece47 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 24 47=true := by decide +kernel
private theorem w0327_0011 : Machine.window 11 0 Numbers.base0327 PriceData.ledger0327 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0327_0011_piece44 w0327_0011_piece45) (join_windows (step := 24) (j := 23) w0327_0011_piece46 w0327_0011_piece47))

theorem batch0327_0000 : Machine.batch 11 0 Numbers.base0327 PriceData.ledger0327 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0327_0000) w0327_0001) w0327_0002) w0327_0003) w0327_0004) w0327_0005) w0327_0006) w0327_0007) w0327_0008) w0327_0009) w0327_0010) w0327_0011)

private theorem w0329_0000_piece0 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 0=true := by decide +kernel
private theorem w0329_0000_piece1 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 1=true := by decide +kernel
private theorem w0329_0000_piece2 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 2=true := by decide +kernel
private theorem w0329_0000_piece3 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 3=true := by decide +kernel
private theorem w0329_0000 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0329_0000_piece0 w0329_0000_piece1) (join_windows (step := 24) (j := 1) w0329_0000_piece2 w0329_0000_piece3))

private theorem w0329_0001_piece4 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 4=true := by decide +kernel
private theorem w0329_0001_piece5 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 5=true := by decide +kernel
private theorem w0329_0001_piece6 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 6=true := by decide +kernel
private theorem w0329_0001_piece7 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 7=true := by decide +kernel
private theorem w0329_0001 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0329_0001_piece4 w0329_0001_piece5) (join_windows (step := 24) (j := 3) w0329_0001_piece6 w0329_0001_piece7))

private theorem w0329_0002_piece8 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 8=true := by decide +kernel
private theorem w0329_0002_piece9 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 9=true := by decide +kernel
private theorem w0329_0002_piece10 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 10=true := by decide +kernel
private theorem w0329_0002_piece11 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 11=true := by decide +kernel
private theorem w0329_0002 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0329_0002_piece8 w0329_0002_piece9) (join_windows (step := 24) (j := 5) w0329_0002_piece10 w0329_0002_piece11))

private theorem w0329_0003_piece12 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 12=true := by decide +kernel
private theorem w0329_0003_piece13 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 13=true := by decide +kernel
private theorem w0329_0003_piece14 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 14=true := by decide +kernel
private theorem w0329_0003_piece15 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 15=true := by decide +kernel
private theorem w0329_0003 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0329_0003_piece12 w0329_0003_piece13) (join_windows (step := 24) (j := 7) w0329_0003_piece14 w0329_0003_piece15))

private theorem w0329_0004_piece16 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 16=true := by decide +kernel
private theorem w0329_0004_piece17 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 17=true := by decide +kernel
private theorem w0329_0004_piece18 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 18=true := by decide +kernel
private theorem w0329_0004_piece19 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 19=true := by decide +kernel
private theorem w0329_0004 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0329_0004_piece16 w0329_0004_piece17) (join_windows (step := 24) (j := 9) w0329_0004_piece18 w0329_0004_piece19))

private theorem w0329_0005_piece20 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 20=true := by decide +kernel
private theorem w0329_0005_piece21 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 21=true := by decide +kernel
private theorem w0329_0005_piece22 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 22=true := by decide +kernel
private theorem w0329_0005_piece23 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 23=true := by decide +kernel
private theorem w0329_0005 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0329_0005_piece20 w0329_0005_piece21) (join_windows (step := 24) (j := 11) w0329_0005_piece22 w0329_0005_piece23))

private theorem w0329_0006_piece24 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 24=true := by decide +kernel
private theorem w0329_0006_piece25 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 25=true := by decide +kernel
private theorem w0329_0006_piece26 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 26=true := by decide +kernel
private theorem w0329_0006_piece27 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 27=true := by decide +kernel
private theorem w0329_0006 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0329_0006_piece24 w0329_0006_piece25) (join_windows (step := 24) (j := 13) w0329_0006_piece26 w0329_0006_piece27))

private theorem w0329_0007_piece28 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 28=true := by decide +kernel
private theorem w0329_0007_piece29 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 29=true := by decide +kernel
private theorem w0329_0007_piece30 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 30=true := by decide +kernel
private theorem w0329_0007_piece31 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 31=true := by decide +kernel
private theorem w0329_0007 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0329_0007_piece28 w0329_0007_piece29) (join_windows (step := 24) (j := 15) w0329_0007_piece30 w0329_0007_piece31))

private theorem w0329_0008_piece32 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 32=true := by decide +kernel
private theorem w0329_0008_piece33 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 33=true := by decide +kernel
private theorem w0329_0008_piece34 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 34=true := by decide +kernel
private theorem w0329_0008_piece35 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 35=true := by decide +kernel
private theorem w0329_0008 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0329_0008_piece32 w0329_0008_piece33) (join_windows (step := 24) (j := 17) w0329_0008_piece34 w0329_0008_piece35))

private theorem w0329_0009_piece36 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 36=true := by decide +kernel
private theorem w0329_0009_piece37 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 37=true := by decide +kernel
private theorem w0329_0009_piece38 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 38=true := by decide +kernel
private theorem w0329_0009_piece39 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 39=true := by decide +kernel
private theorem w0329_0009 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0329_0009_piece36 w0329_0009_piece37) (join_windows (step := 24) (j := 19) w0329_0009_piece38 w0329_0009_piece39))

private theorem w0329_0010_piece40 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 40=true := by decide +kernel
private theorem w0329_0010_piece41 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 41=true := by decide +kernel
private theorem w0329_0010_piece42 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 42=true := by decide +kernel
private theorem w0329_0010_piece43 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 43=true := by decide +kernel
private theorem w0329_0010 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0329_0010_piece40 w0329_0010_piece41) (join_windows (step := 24) (j := 21) w0329_0010_piece42 w0329_0010_piece43))

private theorem w0329_0011_piece44 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 44=true := by decide +kernel
private theorem w0329_0011_piece45 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 45=true := by decide +kernel
private theorem w0329_0011_piece46 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 46=true := by decide +kernel
private theorem w0329_0011_piece47 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 24 47=true := by decide +kernel
private theorem w0329_0011 : Machine.window 11 0 Numbers.base0329 PriceData.ledger0329 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0329_0011_piece44 w0329_0011_piece45) (join_windows (step := 24) (j := 23) w0329_0011_piece46 w0329_0011_piece47))

theorem batch0329_0000 : Machine.batch 11 0 Numbers.base0329 PriceData.ledger0329 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0329_0000) w0329_0001) w0329_0002) w0329_0003) w0329_0004) w0329_0005) w0329_0006) w0329_0007) w0329_0008) w0329_0009) w0329_0010) w0329_0011)

private theorem w0353_0000_piece0 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 0=true := by decide +kernel
private theorem w0353_0000_piece1 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 1=true := by decide +kernel
private theorem w0353_0000 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 0=true :=
  (join_windows (step := 48) (j := 0) w0353_0000_piece0 w0353_0000_piece1)

private theorem w0353_0001_piece2 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 2=true := by decide +kernel
private theorem w0353_0001_piece3 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 3=true := by decide +kernel
private theorem w0353_0001 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 1=true :=
  (join_windows (step := 48) (j := 1) w0353_0001_piece2 w0353_0001_piece3)

private theorem w0353_0002_piece4 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 4=true := by decide +kernel
private theorem w0353_0002_piece5 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 5=true := by decide +kernel
private theorem w0353_0002 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 2=true :=
  (join_windows (step := 48) (j := 2) w0353_0002_piece4 w0353_0002_piece5)

private theorem w0353_0003_piece6 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 6=true := by decide +kernel
private theorem w0353_0003_piece7 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 7=true := by decide +kernel
private theorem w0353_0003 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 3=true :=
  (join_windows (step := 48) (j := 3) w0353_0003_piece6 w0353_0003_piece7)

private theorem w0353_0004_piece8 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 8=true := by decide +kernel
private theorem w0353_0004_piece9 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 9=true := by decide +kernel
private theorem w0353_0004 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 4=true :=
  (join_windows (step := 48) (j := 4) w0353_0004_piece8 w0353_0004_piece9)

private theorem w0353_0005_piece10 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 10=true := by decide +kernel
private theorem w0353_0005_piece11 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 11=true := by decide +kernel
private theorem w0353_0005 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 5=true :=
  (join_windows (step := 48) (j := 5) w0353_0005_piece10 w0353_0005_piece11)

private theorem w0353_0006_piece12 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 12=true := by decide +kernel
private theorem w0353_0006_piece13 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 13=true := by decide +kernel
private theorem w0353_0006 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 6=true :=
  (join_windows (step := 48) (j := 6) w0353_0006_piece12 w0353_0006_piece13)

private theorem w0353_0007_piece14 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 14=true := by decide +kernel
private theorem w0353_0007_piece15 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 15=true := by decide +kernel
private theorem w0353_0007 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 7=true :=
  (join_windows (step := 48) (j := 7) w0353_0007_piece14 w0353_0007_piece15)

private theorem w0353_0008_piece16 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 16=true := by decide +kernel
private theorem w0353_0008_piece17 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 17=true := by decide +kernel
private theorem w0353_0008 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 8=true :=
  (join_windows (step := 48) (j := 8) w0353_0008_piece16 w0353_0008_piece17)

private theorem w0353_0009_piece18 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 18=true := by decide +kernel
private theorem w0353_0009_piece19 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 19=true := by decide +kernel
private theorem w0353_0009 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 9=true :=
  (join_windows (step := 48) (j := 9) w0353_0009_piece18 w0353_0009_piece19)

private theorem w0353_0010_piece20 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 20=true := by decide +kernel
private theorem w0353_0010_piece21 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 21=true := by decide +kernel
private theorem w0353_0010 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 10=true :=
  (join_windows (step := 48) (j := 10) w0353_0010_piece20 w0353_0010_piece21)

private theorem w0353_0011_piece22 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 22=true := by decide +kernel
private theorem w0353_0011_piece23 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 23=true := by decide +kernel
private theorem w0353_0011 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 11=true :=
  (join_windows (step := 48) (j := 11) w0353_0011_piece22 w0353_0011_piece23)

private theorem w0353_0012_piece24 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 24=true := by decide +kernel
private theorem w0353_0012_piece25 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 25=true := by decide +kernel
private theorem w0353_0012 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 12=true :=
  (join_windows (step := 48) (j := 12) w0353_0012_piece24 w0353_0012_piece25)

private theorem w0353_0013_piece26 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 26=true := by decide +kernel
private theorem w0353_0013_piece27 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 27=true := by decide +kernel
private theorem w0353_0013 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 13=true :=
  (join_windows (step := 48) (j := 13) w0353_0013_piece26 w0353_0013_piece27)

private theorem w0353_0014_piece28 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 28=true := by decide +kernel
private theorem w0353_0014_piece29 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 29=true := by decide +kernel
private theorem w0353_0014 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 14=true :=
  (join_windows (step := 48) (j := 14) w0353_0014_piece28 w0353_0014_piece29)

private theorem w0353_0015_piece30 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 30=true := by decide +kernel
private theorem w0353_0015_piece31 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 48 31=true := by decide +kernel
private theorem w0353_0015 : Machine.window 10 0 Numbers.base0353 PriceData.ledger0353 96 15=true :=
  (join_windows (step := 48) (j := 15) w0353_0015_piece30 w0353_0015_piece31)

theorem batch0353_0000 : Machine.batch 10 0 Numbers.base0353 PriceData.ledger0353 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0353_0000) w0353_0001) w0353_0002) w0353_0003) w0353_0004) w0353_0005) w0353_0006) w0353_0007) w0353_0008) w0353_0009) w0353_0010) w0353_0011) w0353_0012) w0353_0013) w0353_0014) w0353_0015)

end Levine.BookPair.IntegerChecks
