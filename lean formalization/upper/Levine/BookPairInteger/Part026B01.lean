import Levine.BookPairNumbers.Part026
import Levine.BookPairPriceData.Part026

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

private theorem w0181_0000_piece0 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 0=true := by decide +kernel
private theorem w0181_0000_piece1 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 1=true := by decide +kernel
private theorem w0181_0000_piece2 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 2=true := by decide +kernel
private theorem w0181_0000_piece3 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 3=true := by decide +kernel
private theorem w0181_0000 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0181_0000_piece0 w0181_0000_piece1) (join_windows (step := 24) (j := 1) w0181_0000_piece2 w0181_0000_piece3))

private theorem w0181_0001_piece4 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 4=true := by decide +kernel
private theorem w0181_0001_piece5 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 5=true := by decide +kernel
private theorem w0181_0001_piece6 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 6=true := by decide +kernel
private theorem w0181_0001_piece7 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 7=true := by decide +kernel
private theorem w0181_0001 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0181_0001_piece4 w0181_0001_piece5) (join_windows (step := 24) (j := 3) w0181_0001_piece6 w0181_0001_piece7))

private theorem w0181_0002_piece8 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 8=true := by decide +kernel
private theorem w0181_0002_piece9 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 9=true := by decide +kernel
private theorem w0181_0002_piece10 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 10=true := by decide +kernel
private theorem w0181_0002_piece11 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 11=true := by decide +kernel
private theorem w0181_0002 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0181_0002_piece8 w0181_0002_piece9) (join_windows (step := 24) (j := 5) w0181_0002_piece10 w0181_0002_piece11))

private theorem w0181_0003_piece12 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 12=true := by decide +kernel
private theorem w0181_0003_piece13 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 13=true := by decide +kernel
private theorem w0181_0003_piece14 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 14=true := by decide +kernel
private theorem w0181_0003_piece15 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 15=true := by decide +kernel
private theorem w0181_0003 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0181_0003_piece12 w0181_0003_piece13) (join_windows (step := 24) (j := 7) w0181_0003_piece14 w0181_0003_piece15))

private theorem w0181_0004_piece16 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 16=true := by decide +kernel
private theorem w0181_0004_piece17 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 17=true := by decide +kernel
private theorem w0181_0004_piece18 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 18=true := by decide +kernel
private theorem w0181_0004_piece19 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 19=true := by decide +kernel
private theorem w0181_0004 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0181_0004_piece16 w0181_0004_piece17) (join_windows (step := 24) (j := 9) w0181_0004_piece18 w0181_0004_piece19))

private theorem w0181_0005_piece20 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 20=true := by decide +kernel
private theorem w0181_0005_piece21 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 21=true := by decide +kernel
private theorem w0181_0005_piece22 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 22=true := by decide +kernel
private theorem w0181_0005_piece23 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 23=true := by decide +kernel
private theorem w0181_0005 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0181_0005_piece20 w0181_0005_piece21) (join_windows (step := 24) (j := 11) w0181_0005_piece22 w0181_0005_piece23))

private theorem w0181_0006_piece24 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 24=true := by decide +kernel
private theorem w0181_0006_piece25 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 25=true := by decide +kernel
private theorem w0181_0006_piece26 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 26=true := by decide +kernel
private theorem w0181_0006_piece27 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 27=true := by decide +kernel
private theorem w0181_0006 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0181_0006_piece24 w0181_0006_piece25) (join_windows (step := 24) (j := 13) w0181_0006_piece26 w0181_0006_piece27))

private theorem w0181_0007_piece28 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 28=true := by decide +kernel
private theorem w0181_0007_piece29 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 29=true := by decide +kernel
private theorem w0181_0007_piece30 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 30=true := by decide +kernel
private theorem w0181_0007_piece31 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 31=true := by decide +kernel
private theorem w0181_0007 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0181_0007_piece28 w0181_0007_piece29) (join_windows (step := 24) (j := 15) w0181_0007_piece30 w0181_0007_piece31))

private theorem w0181_0008_piece32 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 32=true := by decide +kernel
private theorem w0181_0008_piece33 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 33=true := by decide +kernel
private theorem w0181_0008_piece34 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 34=true := by decide +kernel
private theorem w0181_0008_piece35 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 35=true := by decide +kernel
private theorem w0181_0008 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0181_0008_piece32 w0181_0008_piece33) (join_windows (step := 24) (j := 17) w0181_0008_piece34 w0181_0008_piece35))

private theorem w0181_0009_piece36 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 36=true := by decide +kernel
private theorem w0181_0009_piece37 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 37=true := by decide +kernel
private theorem w0181_0009_piece38 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 38=true := by decide +kernel
private theorem w0181_0009_piece39 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 39=true := by decide +kernel
private theorem w0181_0009 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0181_0009_piece36 w0181_0009_piece37) (join_windows (step := 24) (j := 19) w0181_0009_piece38 w0181_0009_piece39))

private theorem w0181_0010_piece40 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 40=true := by decide +kernel
private theorem w0181_0010_piece41 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 41=true := by decide +kernel
private theorem w0181_0010_piece42 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 42=true := by decide +kernel
private theorem w0181_0010_piece43 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 43=true := by decide +kernel
private theorem w0181_0010 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0181_0010_piece40 w0181_0010_piece41) (join_windows (step := 24) (j := 21) w0181_0010_piece42 w0181_0010_piece43))

private theorem w0181_0011_piece44 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 44=true := by decide +kernel
private theorem w0181_0011_piece45 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 45=true := by decide +kernel
private theorem w0181_0011_piece46 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 46=true := by decide +kernel
private theorem w0181_0011_piece47 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 24 47=true := by decide +kernel
private theorem w0181_0011 : Machine.window 11 0 Numbers.base0181 PriceData.ledger0181 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0181_0011_piece44 w0181_0011_piece45) (join_windows (step := 24) (j := 23) w0181_0011_piece46 w0181_0011_piece47))

theorem batch0181_0000 : Machine.batch 11 0 Numbers.base0181 PriceData.ledger0181 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0181_0000) w0181_0001) w0181_0002) w0181_0003) w0181_0004) w0181_0005) w0181_0006) w0181_0007) w0181_0008) w0181_0009) w0181_0010) w0181_0011)

private theorem w0182_0000_piece0 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 0=true := by decide +kernel
private theorem w0182_0000_piece1 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 1=true := by decide +kernel
private theorem w0182_0000_piece2 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 2=true := by decide +kernel
private theorem w0182_0000_piece3 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 3=true := by decide +kernel
private theorem w0182_0000 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0182_0000_piece0 w0182_0000_piece1) (join_windows (step := 24) (j := 1) w0182_0000_piece2 w0182_0000_piece3))

private theorem w0182_0001_piece4 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 4=true := by decide +kernel
private theorem w0182_0001_piece5 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 5=true := by decide +kernel
private theorem w0182_0001_piece6 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 6=true := by decide +kernel
private theorem w0182_0001_piece7 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 7=true := by decide +kernel
private theorem w0182_0001 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0182_0001_piece4 w0182_0001_piece5) (join_windows (step := 24) (j := 3) w0182_0001_piece6 w0182_0001_piece7))

private theorem w0182_0002_piece8 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 8=true := by decide +kernel
private theorem w0182_0002_piece9 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 9=true := by decide +kernel
private theorem w0182_0002_piece10 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 10=true := by decide +kernel
private theorem w0182_0002_piece11 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 11=true := by decide +kernel
private theorem w0182_0002 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0182_0002_piece8 w0182_0002_piece9) (join_windows (step := 24) (j := 5) w0182_0002_piece10 w0182_0002_piece11))

private theorem w0182_0003_piece12 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 12=true := by decide +kernel
private theorem w0182_0003_piece13 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 13=true := by decide +kernel
private theorem w0182_0003_piece14 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 14=true := by decide +kernel
private theorem w0182_0003_piece15 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 15=true := by decide +kernel
private theorem w0182_0003 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0182_0003_piece12 w0182_0003_piece13) (join_windows (step := 24) (j := 7) w0182_0003_piece14 w0182_0003_piece15))

private theorem w0182_0004_piece16 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 16=true := by decide +kernel
private theorem w0182_0004_piece17 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 17=true := by decide +kernel
private theorem w0182_0004_piece18 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 18=true := by decide +kernel
private theorem w0182_0004_piece19 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 19=true := by decide +kernel
private theorem w0182_0004 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0182_0004_piece16 w0182_0004_piece17) (join_windows (step := 24) (j := 9) w0182_0004_piece18 w0182_0004_piece19))

private theorem w0182_0005_piece20 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 20=true := by decide +kernel
private theorem w0182_0005_piece21 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 21=true := by decide +kernel
private theorem w0182_0005_piece22 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 22=true := by decide +kernel
private theorem w0182_0005_piece23 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 23=true := by decide +kernel
private theorem w0182_0005 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0182_0005_piece20 w0182_0005_piece21) (join_windows (step := 24) (j := 11) w0182_0005_piece22 w0182_0005_piece23))

private theorem w0182_0006_piece24 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 24=true := by decide +kernel
private theorem w0182_0006_piece25 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 25=true := by decide +kernel
private theorem w0182_0006_piece26 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 26=true := by decide +kernel
private theorem w0182_0006_piece27 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 27=true := by decide +kernel
private theorem w0182_0006 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0182_0006_piece24 w0182_0006_piece25) (join_windows (step := 24) (j := 13) w0182_0006_piece26 w0182_0006_piece27))

private theorem w0182_0007_piece28 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 28=true := by decide +kernel
private theorem w0182_0007_piece29 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 29=true := by decide +kernel
private theorem w0182_0007_piece30 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 30=true := by decide +kernel
private theorem w0182_0007_piece31 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 31=true := by decide +kernel
private theorem w0182_0007 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0182_0007_piece28 w0182_0007_piece29) (join_windows (step := 24) (j := 15) w0182_0007_piece30 w0182_0007_piece31))

private theorem w0182_0008_piece32 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 32=true := by decide +kernel
private theorem w0182_0008_piece33 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 33=true := by decide +kernel
private theorem w0182_0008_piece34 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 34=true := by decide +kernel
private theorem w0182_0008_piece35 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 35=true := by decide +kernel
private theorem w0182_0008 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0182_0008_piece32 w0182_0008_piece33) (join_windows (step := 24) (j := 17) w0182_0008_piece34 w0182_0008_piece35))

private theorem w0182_0009_piece36 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 36=true := by decide +kernel
private theorem w0182_0009_piece37 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 37=true := by decide +kernel
private theorem w0182_0009_piece38 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 38=true := by decide +kernel
private theorem w0182_0009_piece39 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 39=true := by decide +kernel
private theorem w0182_0009 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0182_0009_piece36 w0182_0009_piece37) (join_windows (step := 24) (j := 19) w0182_0009_piece38 w0182_0009_piece39))

private theorem w0182_0010_piece40 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 40=true := by decide +kernel
private theorem w0182_0010_piece41 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 41=true := by decide +kernel
private theorem w0182_0010_piece42 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 42=true := by decide +kernel
private theorem w0182_0010_piece43 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 43=true := by decide +kernel
private theorem w0182_0010 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0182_0010_piece40 w0182_0010_piece41) (join_windows (step := 24) (j := 21) w0182_0010_piece42 w0182_0010_piece43))

private theorem w0182_0011_piece44 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 44=true := by decide +kernel
private theorem w0182_0011_piece45 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 45=true := by decide +kernel
private theorem w0182_0011_piece46 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 46=true := by decide +kernel
private theorem w0182_0011_piece47 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 24 47=true := by decide +kernel
private theorem w0182_0011 : Machine.window 11 0 Numbers.base0182 PriceData.ledger0182 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0182_0011_piece44 w0182_0011_piece45) (join_windows (step := 24) (j := 23) w0182_0011_piece46 w0182_0011_piece47))

theorem batch0182_0000 : Machine.batch 11 0 Numbers.base0182 PriceData.ledger0182 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0182_0000) w0182_0001) w0182_0002) w0182_0003) w0182_0004) w0182_0005) w0182_0006) w0182_0007) w0182_0008) w0182_0009) w0182_0010) w0182_0011)

private theorem w0184_0000_piece0 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 0=true := by decide +kernel
private theorem w0184_0000_piece1 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 1=true := by decide +kernel
private theorem w0184_0000_piece2 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 2=true := by decide +kernel
private theorem w0184_0000_piece3 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 3=true := by decide +kernel
private theorem w0184_0000 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0184_0000_piece0 w0184_0000_piece1) (join_windows (step := 24) (j := 1) w0184_0000_piece2 w0184_0000_piece3))

private theorem w0184_0001_piece4 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 4=true := by decide +kernel
private theorem w0184_0001_piece5 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 5=true := by decide +kernel
private theorem w0184_0001_piece6 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 6=true := by decide +kernel
private theorem w0184_0001_piece7 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 7=true := by decide +kernel
private theorem w0184_0001 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0184_0001_piece4 w0184_0001_piece5) (join_windows (step := 24) (j := 3) w0184_0001_piece6 w0184_0001_piece7))

private theorem w0184_0002_piece8 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 8=true := by decide +kernel
private theorem w0184_0002_piece9 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 9=true := by decide +kernel
private theorem w0184_0002_piece10 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 10=true := by decide +kernel
private theorem w0184_0002_piece11 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 11=true := by decide +kernel
private theorem w0184_0002 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0184_0002_piece8 w0184_0002_piece9) (join_windows (step := 24) (j := 5) w0184_0002_piece10 w0184_0002_piece11))

private theorem w0184_0003_piece12 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 12=true := by decide +kernel
private theorem w0184_0003_piece13 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 13=true := by decide +kernel
private theorem w0184_0003_piece14 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 14=true := by decide +kernel
private theorem w0184_0003_piece15 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 15=true := by decide +kernel
private theorem w0184_0003 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0184_0003_piece12 w0184_0003_piece13) (join_windows (step := 24) (j := 7) w0184_0003_piece14 w0184_0003_piece15))

private theorem w0184_0004_piece16 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 16=true := by decide +kernel
private theorem w0184_0004_piece17 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 17=true := by decide +kernel
private theorem w0184_0004_piece18 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 18=true := by decide +kernel
private theorem w0184_0004_piece19 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 19=true := by decide +kernel
private theorem w0184_0004 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0184_0004_piece16 w0184_0004_piece17) (join_windows (step := 24) (j := 9) w0184_0004_piece18 w0184_0004_piece19))

private theorem w0184_0005_piece20 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 20=true := by decide +kernel
private theorem w0184_0005_piece21 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 21=true := by decide +kernel
private theorem w0184_0005_piece22 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 22=true := by decide +kernel
private theorem w0184_0005_piece23 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 23=true := by decide +kernel
private theorem w0184_0005 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0184_0005_piece20 w0184_0005_piece21) (join_windows (step := 24) (j := 11) w0184_0005_piece22 w0184_0005_piece23))

private theorem w0184_0006_piece24 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 24=true := by decide +kernel
private theorem w0184_0006_piece25 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 25=true := by decide +kernel
private theorem w0184_0006_piece26 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 26=true := by decide +kernel
private theorem w0184_0006_piece27 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 27=true := by decide +kernel
private theorem w0184_0006 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0184_0006_piece24 w0184_0006_piece25) (join_windows (step := 24) (j := 13) w0184_0006_piece26 w0184_0006_piece27))

private theorem w0184_0007_piece28 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 28=true := by decide +kernel
private theorem w0184_0007_piece29 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 29=true := by decide +kernel
private theorem w0184_0007_piece30 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 30=true := by decide +kernel
private theorem w0184_0007_piece31 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 31=true := by decide +kernel
private theorem w0184_0007 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0184_0007_piece28 w0184_0007_piece29) (join_windows (step := 24) (j := 15) w0184_0007_piece30 w0184_0007_piece31))

private theorem w0184_0008_piece32 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 32=true := by decide +kernel
private theorem w0184_0008_piece33 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 33=true := by decide +kernel
private theorem w0184_0008_piece34 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 34=true := by decide +kernel
private theorem w0184_0008_piece35 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 35=true := by decide +kernel
private theorem w0184_0008 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0184_0008_piece32 w0184_0008_piece33) (join_windows (step := 24) (j := 17) w0184_0008_piece34 w0184_0008_piece35))

private theorem w0184_0009_piece36 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 36=true := by decide +kernel
private theorem w0184_0009_piece37 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 37=true := by decide +kernel
private theorem w0184_0009_piece38 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 38=true := by decide +kernel
private theorem w0184_0009_piece39 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 39=true := by decide +kernel
private theorem w0184_0009 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0184_0009_piece36 w0184_0009_piece37) (join_windows (step := 24) (j := 19) w0184_0009_piece38 w0184_0009_piece39))

private theorem w0184_0010_piece40 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 40=true := by decide +kernel
private theorem w0184_0010_piece41 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 41=true := by decide +kernel
private theorem w0184_0010_piece42 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 42=true := by decide +kernel
private theorem w0184_0010_piece43 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 43=true := by decide +kernel
private theorem w0184_0010 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0184_0010_piece40 w0184_0010_piece41) (join_windows (step := 24) (j := 21) w0184_0010_piece42 w0184_0010_piece43))

private theorem w0184_0011_piece44 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 44=true := by decide +kernel
private theorem w0184_0011_piece45 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 45=true := by decide +kernel
private theorem w0184_0011_piece46 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 46=true := by decide +kernel
private theorem w0184_0011_piece47 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 24 47=true := by decide +kernel
private theorem w0184_0011 : Machine.window 11 0 Numbers.base0184 PriceData.ledger0184 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0184_0011_piece44 w0184_0011_piece45) (join_windows (step := 24) (j := 23) w0184_0011_piece46 w0184_0011_piece47))

theorem batch0184_0000 : Machine.batch 11 0 Numbers.base0184 PriceData.ledger0184 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0184_0000) w0184_0001) w0184_0002) w0184_0003) w0184_0004) w0184_0005) w0184_0006) w0184_0007) w0184_0008) w0184_0009) w0184_0010) w0184_0011)

private theorem w0198_0000_piece0 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 0=true := by decide +kernel
private theorem w0198_0000_piece1 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 1=true := by decide +kernel
private theorem w0198_0000 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 0=true :=
  (join_windows (step := 48) (j := 0) w0198_0000_piece0 w0198_0000_piece1)

private theorem w0198_0001_piece2 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 2=true := by decide +kernel
private theorem w0198_0001_piece3 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 3=true := by decide +kernel
private theorem w0198_0001 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 1=true :=
  (join_windows (step := 48) (j := 1) w0198_0001_piece2 w0198_0001_piece3)

private theorem w0198_0002_piece4 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 4=true := by decide +kernel
private theorem w0198_0002_piece5 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 5=true := by decide +kernel
private theorem w0198_0002 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 2=true :=
  (join_windows (step := 48) (j := 2) w0198_0002_piece4 w0198_0002_piece5)

private theorem w0198_0003_piece6 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 6=true := by decide +kernel
private theorem w0198_0003_piece7 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 7=true := by decide +kernel
private theorem w0198_0003 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 3=true :=
  (join_windows (step := 48) (j := 3) w0198_0003_piece6 w0198_0003_piece7)

private theorem w0198_0004_piece8 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 8=true := by decide +kernel
private theorem w0198_0004_piece9 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 9=true := by decide +kernel
private theorem w0198_0004 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 4=true :=
  (join_windows (step := 48) (j := 4) w0198_0004_piece8 w0198_0004_piece9)

private theorem w0198_0005_piece10 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 10=true := by decide +kernel
private theorem w0198_0005_piece11 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 11=true := by decide +kernel
private theorem w0198_0005 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 5=true :=
  (join_windows (step := 48) (j := 5) w0198_0005_piece10 w0198_0005_piece11)

private theorem w0198_0006_piece12 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 12=true := by decide +kernel
private theorem w0198_0006_piece13 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 13=true := by decide +kernel
private theorem w0198_0006 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 6=true :=
  (join_windows (step := 48) (j := 6) w0198_0006_piece12 w0198_0006_piece13)

private theorem w0198_0007_piece14 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 14=true := by decide +kernel
private theorem w0198_0007_piece15 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 15=true := by decide +kernel
private theorem w0198_0007 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 7=true :=
  (join_windows (step := 48) (j := 7) w0198_0007_piece14 w0198_0007_piece15)

private theorem w0198_0008_piece16 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 16=true := by decide +kernel
private theorem w0198_0008_piece17 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 17=true := by decide +kernel
private theorem w0198_0008 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 8=true :=
  (join_windows (step := 48) (j := 8) w0198_0008_piece16 w0198_0008_piece17)

private theorem w0198_0009_piece18 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 18=true := by decide +kernel
private theorem w0198_0009_piece19 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 19=true := by decide +kernel
private theorem w0198_0009 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 9=true :=
  (join_windows (step := 48) (j := 9) w0198_0009_piece18 w0198_0009_piece19)

private theorem w0198_0010_piece20 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 20=true := by decide +kernel
private theorem w0198_0010_piece21 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 21=true := by decide +kernel
private theorem w0198_0010 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 10=true :=
  (join_windows (step := 48) (j := 10) w0198_0010_piece20 w0198_0010_piece21)

private theorem w0198_0011_piece22 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 22=true := by decide +kernel
private theorem w0198_0011_piece23 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 48 23=true := by decide +kernel
private theorem w0198_0011 : Machine.window 10 0 Numbers.base0198 PriceData.ledger0198 96 11=true :=
  (join_windows (step := 48) (j := 11) w0198_0011_piece22 w0198_0011_piece23)

theorem batch0198_0000 : Machine.batch 10 0 Numbers.base0198 PriceData.ledger0198 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0198_0000) w0198_0001) w0198_0002) w0198_0003) w0198_0004) w0198_0005) w0198_0006) w0198_0007) w0198_0008) w0198_0009) w0198_0010) w0198_0011)

private theorem w0183_0000_piece0 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 0=true := by decide +kernel
private theorem w0183_0000_piece1 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 1=true := by decide +kernel
private theorem w0183_0000_piece2 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 2=true := by decide +kernel
private theorem w0183_0000_piece3 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 3=true := by decide +kernel
private theorem w0183_0000 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0183_0000_piece0 w0183_0000_piece1) (join_windows (step := 24) (j := 1) w0183_0000_piece2 w0183_0000_piece3))

private theorem w0183_0001_piece4 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 4=true := by decide +kernel
private theorem w0183_0001_piece5 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 5=true := by decide +kernel
private theorem w0183_0001_piece6 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 6=true := by decide +kernel
private theorem w0183_0001_piece7 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 7=true := by decide +kernel
private theorem w0183_0001 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0183_0001_piece4 w0183_0001_piece5) (join_windows (step := 24) (j := 3) w0183_0001_piece6 w0183_0001_piece7))

private theorem w0183_0002_piece8 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 8=true := by decide +kernel
private theorem w0183_0002_piece9 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 9=true := by decide +kernel
private theorem w0183_0002_piece10 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 10=true := by decide +kernel
private theorem w0183_0002_piece11 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 11=true := by decide +kernel
private theorem w0183_0002 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0183_0002_piece8 w0183_0002_piece9) (join_windows (step := 24) (j := 5) w0183_0002_piece10 w0183_0002_piece11))

private theorem w0183_0003_piece12 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 12=true := by decide +kernel
private theorem w0183_0003_piece13 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 13=true := by decide +kernel
private theorem w0183_0003_piece14 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 14=true := by decide +kernel
private theorem w0183_0003_piece15 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 15=true := by decide +kernel
private theorem w0183_0003 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0183_0003_piece12 w0183_0003_piece13) (join_windows (step := 24) (j := 7) w0183_0003_piece14 w0183_0003_piece15))

private theorem w0183_0004_piece16 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 16=true := by decide +kernel
private theorem w0183_0004_piece17 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 17=true := by decide +kernel
private theorem w0183_0004_piece18 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 18=true := by decide +kernel
private theorem w0183_0004_piece19 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 19=true := by decide +kernel
private theorem w0183_0004 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0183_0004_piece16 w0183_0004_piece17) (join_windows (step := 24) (j := 9) w0183_0004_piece18 w0183_0004_piece19))

private theorem w0183_0005_piece20 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 20=true := by decide +kernel
private theorem w0183_0005_piece21 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 21=true := by decide +kernel
private theorem w0183_0005_piece22 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 22=true := by decide +kernel
private theorem w0183_0005_piece23 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 23=true := by decide +kernel
private theorem w0183_0005 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0183_0005_piece20 w0183_0005_piece21) (join_windows (step := 24) (j := 11) w0183_0005_piece22 w0183_0005_piece23))

private theorem w0183_0006_piece24 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 24=true := by decide +kernel
private theorem w0183_0006_piece25 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 25=true := by decide +kernel
private theorem w0183_0006_piece26 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 26=true := by decide +kernel
private theorem w0183_0006_piece27 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 27=true := by decide +kernel
private theorem w0183_0006 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0183_0006_piece24 w0183_0006_piece25) (join_windows (step := 24) (j := 13) w0183_0006_piece26 w0183_0006_piece27))

private theorem w0183_0007_piece28 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 28=true := by decide +kernel
private theorem w0183_0007_piece29 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 29=true := by decide +kernel
private theorem w0183_0007_piece30 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 30=true := by decide +kernel
private theorem w0183_0007_piece31 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 31=true := by decide +kernel
private theorem w0183_0007 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0183_0007_piece28 w0183_0007_piece29) (join_windows (step := 24) (j := 15) w0183_0007_piece30 w0183_0007_piece31))

private theorem w0183_0008_piece32 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 32=true := by decide +kernel
private theorem w0183_0008_piece33 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 33=true := by decide +kernel
private theorem w0183_0008_piece34 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 34=true := by decide +kernel
private theorem w0183_0008_piece35 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 35=true := by decide +kernel
private theorem w0183_0008 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0183_0008_piece32 w0183_0008_piece33) (join_windows (step := 24) (j := 17) w0183_0008_piece34 w0183_0008_piece35))

private theorem w0183_0009_piece36 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 36=true := by decide +kernel
private theorem w0183_0009_piece37 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 37=true := by decide +kernel
private theorem w0183_0009_piece38 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 38=true := by decide +kernel
private theorem w0183_0009_piece39 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 39=true := by decide +kernel
private theorem w0183_0009 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0183_0009_piece36 w0183_0009_piece37) (join_windows (step := 24) (j := 19) w0183_0009_piece38 w0183_0009_piece39))

private theorem w0183_0010_piece40 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 40=true := by decide +kernel
private theorem w0183_0010_piece41 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 41=true := by decide +kernel
private theorem w0183_0010_piece42 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 42=true := by decide +kernel
private theorem w0183_0010_piece43 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 43=true := by decide +kernel
private theorem w0183_0010 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0183_0010_piece40 w0183_0010_piece41) (join_windows (step := 24) (j := 21) w0183_0010_piece42 w0183_0010_piece43))

private theorem w0183_0011_piece44 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 44=true := by decide +kernel
private theorem w0183_0011_piece45 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 45=true := by decide +kernel
private theorem w0183_0011_piece46 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 46=true := by decide +kernel
private theorem w0183_0011_piece47 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 47=true := by decide +kernel
private theorem w0183_0011 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0183_0011_piece44 w0183_0011_piece45) (join_windows (step := 24) (j := 23) w0183_0011_piece46 w0183_0011_piece47))

private theorem w0183_0012_piece48 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 48=true := by decide +kernel
private theorem w0183_0012_piece49 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 49=true := by decide +kernel
private theorem w0183_0012_piece50 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 50=true := by decide +kernel
private theorem w0183_0012_piece51 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 24 51=true := by decide +kernel
private theorem w0183_0012 : Machine.window 11 0 Numbers.base0183 PriceData.ledger0183 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0183_0012_piece48 w0183_0012_piece49) (join_windows (step := 24) (j := 25) w0183_0012_piece50 w0183_0012_piece51))

theorem batch0183_0000 : Machine.batch 11 0 Numbers.base0183 PriceData.ledger0183 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0183_0000) w0183_0001) w0183_0002) w0183_0003) w0183_0004) w0183_0005) w0183_0006) w0183_0007) w0183_0008) w0183_0009) w0183_0010) w0183_0011) w0183_0012)

private theorem w0187_0000_piece0 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 0=true := by decide +kernel
private theorem w0187_0000_piece1 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 1=true := by decide +kernel
private theorem w0187_0000_piece2 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 2=true := by decide +kernel
private theorem w0187_0000_piece3 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 3=true := by decide +kernel
private theorem w0187_0000_piece4 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 4=true := by decide +kernel
private theorem w0187_0000_piece5 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 5=true := by decide +kernel
private theorem w0187_0000_piece6 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 6=true := by decide +kernel
private theorem w0187_0000_piece7 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 7=true := by decide +kernel
private theorem w0187_0000 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0187_0000_piece0 w0187_0000_piece1) (join_windows (step := 12) (j := 1) w0187_0000_piece2 w0187_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0187_0000_piece4 w0187_0000_piece5) (join_windows (step := 12) (j := 3) w0187_0000_piece6 w0187_0000_piece7)))

private theorem w0187_0001_piece8 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 8=true := by decide +kernel
private theorem w0187_0001_piece9 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 9=true := by decide +kernel
private theorem w0187_0001_piece10 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 10=true := by decide +kernel
private theorem w0187_0001_piece11 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 11=true := by decide +kernel
private theorem w0187_0001_piece12 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 12=true := by decide +kernel
private theorem w0187_0001_piece13 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 13=true := by decide +kernel
private theorem w0187_0001_piece14 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 14=true := by decide +kernel
private theorem w0187_0001_piece15 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 15=true := by decide +kernel
private theorem w0187_0001 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0187_0001_piece8 w0187_0001_piece9) (join_windows (step := 12) (j := 5) w0187_0001_piece10 w0187_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0187_0001_piece12 w0187_0001_piece13) (join_windows (step := 12) (j := 7) w0187_0001_piece14 w0187_0001_piece15)))

private theorem w0187_0002_piece16 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 16=true := by decide +kernel
private theorem w0187_0002_piece17 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 17=true := by decide +kernel
private theorem w0187_0002_piece18 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 18=true := by decide +kernel
private theorem w0187_0002_piece19 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 19=true := by decide +kernel
private theorem w0187_0002_piece20 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 20=true := by decide +kernel
private theorem w0187_0002_piece21 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 21=true := by decide +kernel
private theorem w0187_0002_piece22 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 22=true := by decide +kernel
private theorem w0187_0002_piece23 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 23=true := by decide +kernel
private theorem w0187_0002 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0187_0002_piece16 w0187_0002_piece17) (join_windows (step := 12) (j := 9) w0187_0002_piece18 w0187_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0187_0002_piece20 w0187_0002_piece21) (join_windows (step := 12) (j := 11) w0187_0002_piece22 w0187_0002_piece23)))

private theorem w0187_0003_piece24 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 24=true := by decide +kernel
private theorem w0187_0003_piece25 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 25=true := by decide +kernel
private theorem w0187_0003_piece26 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 26=true := by decide +kernel
private theorem w0187_0003_piece27 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 27=true := by decide +kernel
private theorem w0187_0003_piece28 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 28=true := by decide +kernel
private theorem w0187_0003_piece29 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 29=true := by decide +kernel
private theorem w0187_0003_piece30 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 30=true := by decide +kernel
private theorem w0187_0003_piece31 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 31=true := by decide +kernel
private theorem w0187_0003 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0187_0003_piece24 w0187_0003_piece25) (join_windows (step := 12) (j := 13) w0187_0003_piece26 w0187_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0187_0003_piece28 w0187_0003_piece29) (join_windows (step := 12) (j := 15) w0187_0003_piece30 w0187_0003_piece31)))

private theorem w0187_0004_piece32 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 32=true := by decide +kernel
private theorem w0187_0004_piece33 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 33=true := by decide +kernel
private theorem w0187_0004_piece34 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 34=true := by decide +kernel
private theorem w0187_0004_piece35 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 35=true := by decide +kernel
private theorem w0187_0004_piece36 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 36=true := by decide +kernel
private theorem w0187_0004_piece37 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 37=true := by decide +kernel
private theorem w0187_0004_piece38 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 38=true := by decide +kernel
private theorem w0187_0004_piece39 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 39=true := by decide +kernel
private theorem w0187_0004 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0187_0004_piece32 w0187_0004_piece33) (join_windows (step := 12) (j := 17) w0187_0004_piece34 w0187_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0187_0004_piece36 w0187_0004_piece37) (join_windows (step := 12) (j := 19) w0187_0004_piece38 w0187_0004_piece39)))

private theorem w0187_0005_piece40 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 40=true := by decide +kernel
private theorem w0187_0005_piece41 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 41=true := by decide +kernel
private theorem w0187_0005_piece42 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 42=true := by decide +kernel
private theorem w0187_0005_piece43 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 43=true := by decide +kernel
private theorem w0187_0005_piece44 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 44=true := by decide +kernel
private theorem w0187_0005_piece45 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 45=true := by decide +kernel
private theorem w0187_0005_piece46 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 46=true := by decide +kernel
private theorem w0187_0005_piece47 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 47=true := by decide +kernel
private theorem w0187_0005 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0187_0005_piece40 w0187_0005_piece41) (join_windows (step := 12) (j := 21) w0187_0005_piece42 w0187_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0187_0005_piece44 w0187_0005_piece45) (join_windows (step := 12) (j := 23) w0187_0005_piece46 w0187_0005_piece47)))

private theorem w0187_0006_piece48 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 48=true := by decide +kernel
private theorem w0187_0006_piece49 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 49=true := by decide +kernel
private theorem w0187_0006_piece50 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 50=true := by decide +kernel
private theorem w0187_0006_piece51 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 51=true := by decide +kernel
private theorem w0187_0006_piece52 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 52=true := by decide +kernel
private theorem w0187_0006_piece53 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 53=true := by decide +kernel
private theorem w0187_0006_piece54 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 54=true := by decide +kernel
private theorem w0187_0006_piece55 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 55=true := by decide +kernel
private theorem w0187_0006 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0187_0006_piece48 w0187_0006_piece49) (join_windows (step := 12) (j := 25) w0187_0006_piece50 w0187_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0187_0006_piece52 w0187_0006_piece53) (join_windows (step := 12) (j := 27) w0187_0006_piece54 w0187_0006_piece55)))

private theorem w0187_0007_piece56 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 56=true := by decide +kernel
private theorem w0187_0007_piece57 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 57=true := by decide +kernel
private theorem w0187_0007_piece58 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 58=true := by decide +kernel
private theorem w0187_0007_piece59 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 59=true := by decide +kernel
private theorem w0187_0007_piece60 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 60=true := by decide +kernel
private theorem w0187_0007_piece61 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 61=true := by decide +kernel
private theorem w0187_0007_piece62 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 62=true := by decide +kernel
private theorem w0187_0007_piece63 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 63=true := by decide +kernel
private theorem w0187_0007 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0187_0007_piece56 w0187_0007_piece57) (join_windows (step := 12) (j := 29) w0187_0007_piece58 w0187_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0187_0007_piece60 w0187_0007_piece61) (join_windows (step := 12) (j := 31) w0187_0007_piece62 w0187_0007_piece63)))

private theorem w0187_0008_piece64 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 64=true := by decide +kernel
private theorem w0187_0008_piece65 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 65=true := by decide +kernel
private theorem w0187_0008_piece66 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 66=true := by decide +kernel
private theorem w0187_0008_piece67 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 67=true := by decide +kernel
private theorem w0187_0008_piece68 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 68=true := by decide +kernel
private theorem w0187_0008_piece69 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 69=true := by decide +kernel
private theorem w0187_0008_piece70 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 70=true := by decide +kernel
private theorem w0187_0008_piece71 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 71=true := by decide +kernel
private theorem w0187_0008 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0187_0008_piece64 w0187_0008_piece65) (join_windows (step := 12) (j := 33) w0187_0008_piece66 w0187_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0187_0008_piece68 w0187_0008_piece69) (join_windows (step := 12) (j := 35) w0187_0008_piece70 w0187_0008_piece71)))

private theorem w0187_0009_piece72 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 72=true := by decide +kernel
private theorem w0187_0009_piece73 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 73=true := by decide +kernel
private theorem w0187_0009_piece74 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 74=true := by decide +kernel
private theorem w0187_0009_piece75 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 75=true := by decide +kernel
private theorem w0187_0009_piece76 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 76=true := by decide +kernel
private theorem w0187_0009_piece77 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 77=true := by decide +kernel
private theorem w0187_0009_piece78 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 78=true := by decide +kernel
private theorem w0187_0009_piece79 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 79=true := by decide +kernel
private theorem w0187_0009 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0187_0009_piece72 w0187_0009_piece73) (join_windows (step := 12) (j := 37) w0187_0009_piece74 w0187_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0187_0009_piece76 w0187_0009_piece77) (join_windows (step := 12) (j := 39) w0187_0009_piece78 w0187_0009_piece79)))

private theorem w0187_0010_piece80 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 80=true := by decide +kernel
private theorem w0187_0010_piece81 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 81=true := by decide +kernel
private theorem w0187_0010_piece82 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 82=true := by decide +kernel
private theorem w0187_0010_piece83 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 83=true := by decide +kernel
private theorem w0187_0010_piece84 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 84=true := by decide +kernel
private theorem w0187_0010_piece85 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 85=true := by decide +kernel
private theorem w0187_0010_piece86 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 86=true := by decide +kernel
private theorem w0187_0010_piece87 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 87=true := by decide +kernel
private theorem w0187_0010 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0187_0010_piece80 w0187_0010_piece81) (join_windows (step := 12) (j := 41) w0187_0010_piece82 w0187_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0187_0010_piece84 w0187_0010_piece85) (join_windows (step := 12) (j := 43) w0187_0010_piece86 w0187_0010_piece87)))

private theorem w0187_0011_piece88 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 88=true := by decide +kernel
private theorem w0187_0011_piece89 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 89=true := by decide +kernel
private theorem w0187_0011_piece90 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 90=true := by decide +kernel
private theorem w0187_0011_piece91 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 91=true := by decide +kernel
private theorem w0187_0011_piece92 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 92=true := by decide +kernel
private theorem w0187_0011_piece93 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 93=true := by decide +kernel
private theorem w0187_0011_piece94 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 94=true := by decide +kernel
private theorem w0187_0011_piece95 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 95=true := by decide +kernel
private theorem w0187_0011 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0187_0011_piece88 w0187_0011_piece89) (join_windows (step := 12) (j := 45) w0187_0011_piece90 w0187_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0187_0011_piece92 w0187_0011_piece93) (join_windows (step := 12) (j := 47) w0187_0011_piece94 w0187_0011_piece95)))

private theorem w0187_0012_piece96 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 96=true := by decide +kernel
private theorem w0187_0012_piece97 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 97=true := by decide +kernel
private theorem w0187_0012_piece98 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 98=true := by decide +kernel
private theorem w0187_0012_piece99 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 99=true := by decide +kernel
private theorem w0187_0012_piece100 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 100=true := by decide +kernel
private theorem w0187_0012_piece101 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 101=true := by decide +kernel
private theorem w0187_0012_piece102 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 102=true := by decide +kernel
private theorem w0187_0012_piece103 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 103=true := by decide +kernel
private theorem w0187_0012 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0187_0012_piece96 w0187_0012_piece97) (join_windows (step := 12) (j := 49) w0187_0012_piece98 w0187_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0187_0012_piece100 w0187_0012_piece101) (join_windows (step := 12) (j := 51) w0187_0012_piece102 w0187_0012_piece103)))

private theorem w0187_0013_piece104 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 104=true := by decide +kernel
private theorem w0187_0013_piece105 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 105=true := by decide +kernel
private theorem w0187_0013_piece106 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 106=true := by decide +kernel
private theorem w0187_0013_piece107 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 107=true := by decide +kernel
private theorem w0187_0013_piece108 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 108=true := by decide +kernel
private theorem w0187_0013_piece109 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 109=true := by decide +kernel
private theorem w0187_0013_piece110 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 110=true := by decide +kernel
private theorem w0187_0013_piece111 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 12 111=true := by decide +kernel
private theorem w0187_0013 : Machine.window 12 0 Numbers.base0187 PriceData.ledger0187 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0187_0013_piece104 w0187_0013_piece105) (join_windows (step := 12) (j := 53) w0187_0013_piece106 w0187_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0187_0013_piece108 w0187_0013_piece109) (join_windows (step := 12) (j := 55) w0187_0013_piece110 w0187_0013_piece111)))

theorem batch0187_0000 : Machine.batch 12 0 Numbers.base0187 PriceData.ledger0187 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0187_0000) w0187_0001) w0187_0002) w0187_0003) w0187_0004) w0187_0005) w0187_0006) w0187_0007) w0187_0008) w0187_0009) w0187_0010) w0187_0011) w0187_0012) w0187_0013)

end Levine.BookPair.IntegerChecks
