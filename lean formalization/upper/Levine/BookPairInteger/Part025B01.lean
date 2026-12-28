import Levine.BookPairNumbers.Part025
import Levine.BookPairPriceData.Part025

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

private theorem w0166_0000_piece0 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 0=true := by decide +kernel
private theorem w0166_0000_piece1 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 1=true := by decide +kernel
private theorem w0166_0000_piece2 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 2=true := by decide +kernel
private theorem w0166_0000_piece3 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 3=true := by decide +kernel
private theorem w0166_0000 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0166_0000_piece0 w0166_0000_piece1) (join_windows (step := 24) (j := 1) w0166_0000_piece2 w0166_0000_piece3))

private theorem w0166_0001_piece4 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 4=true := by decide +kernel
private theorem w0166_0001_piece5 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 5=true := by decide +kernel
private theorem w0166_0001_piece6 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 6=true := by decide +kernel
private theorem w0166_0001_piece7 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 7=true := by decide +kernel
private theorem w0166_0001 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0166_0001_piece4 w0166_0001_piece5) (join_windows (step := 24) (j := 3) w0166_0001_piece6 w0166_0001_piece7))

private theorem w0166_0002_piece8 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 8=true := by decide +kernel
private theorem w0166_0002_piece9 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 9=true := by decide +kernel
private theorem w0166_0002_piece10 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 10=true := by decide +kernel
private theorem w0166_0002_piece11 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 11=true := by decide +kernel
private theorem w0166_0002 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0166_0002_piece8 w0166_0002_piece9) (join_windows (step := 24) (j := 5) w0166_0002_piece10 w0166_0002_piece11))

private theorem w0166_0003_piece12 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 12=true := by decide +kernel
private theorem w0166_0003_piece13 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 13=true := by decide +kernel
private theorem w0166_0003_piece14 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 14=true := by decide +kernel
private theorem w0166_0003_piece15 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 15=true := by decide +kernel
private theorem w0166_0003 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0166_0003_piece12 w0166_0003_piece13) (join_windows (step := 24) (j := 7) w0166_0003_piece14 w0166_0003_piece15))

private theorem w0166_0004_piece16 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 16=true := by decide +kernel
private theorem w0166_0004_piece17 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 17=true := by decide +kernel
private theorem w0166_0004_piece18 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 18=true := by decide +kernel
private theorem w0166_0004_piece19 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 19=true := by decide +kernel
private theorem w0166_0004 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0166_0004_piece16 w0166_0004_piece17) (join_windows (step := 24) (j := 9) w0166_0004_piece18 w0166_0004_piece19))

private theorem w0166_0005_piece20 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 20=true := by decide +kernel
private theorem w0166_0005_piece21 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 21=true := by decide +kernel
private theorem w0166_0005_piece22 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 22=true := by decide +kernel
private theorem w0166_0005_piece23 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 23=true := by decide +kernel
private theorem w0166_0005 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0166_0005_piece20 w0166_0005_piece21) (join_windows (step := 24) (j := 11) w0166_0005_piece22 w0166_0005_piece23))

private theorem w0166_0006_piece24 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 24=true := by decide +kernel
private theorem w0166_0006_piece25 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 25=true := by decide +kernel
private theorem w0166_0006_piece26 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 26=true := by decide +kernel
private theorem w0166_0006_piece27 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 27=true := by decide +kernel
private theorem w0166_0006 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0166_0006_piece24 w0166_0006_piece25) (join_windows (step := 24) (j := 13) w0166_0006_piece26 w0166_0006_piece27))

private theorem w0166_0007_piece28 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 28=true := by decide +kernel
private theorem w0166_0007_piece29 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 29=true := by decide +kernel
private theorem w0166_0007_piece30 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 30=true := by decide +kernel
private theorem w0166_0007_piece31 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 31=true := by decide +kernel
private theorem w0166_0007 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0166_0007_piece28 w0166_0007_piece29) (join_windows (step := 24) (j := 15) w0166_0007_piece30 w0166_0007_piece31))

private theorem w0166_0008_piece32 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 32=true := by decide +kernel
private theorem w0166_0008_piece33 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 33=true := by decide +kernel
private theorem w0166_0008_piece34 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 34=true := by decide +kernel
private theorem w0166_0008_piece35 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 35=true := by decide +kernel
private theorem w0166_0008 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0166_0008_piece32 w0166_0008_piece33) (join_windows (step := 24) (j := 17) w0166_0008_piece34 w0166_0008_piece35))

private theorem w0166_0009_piece36 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 36=true := by decide +kernel
private theorem w0166_0009_piece37 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 37=true := by decide +kernel
private theorem w0166_0009_piece38 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 38=true := by decide +kernel
private theorem w0166_0009_piece39 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 39=true := by decide +kernel
private theorem w0166_0009 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0166_0009_piece36 w0166_0009_piece37) (join_windows (step := 24) (j := 19) w0166_0009_piece38 w0166_0009_piece39))

private theorem w0166_0010_piece40 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 40=true := by decide +kernel
private theorem w0166_0010_piece41 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 41=true := by decide +kernel
private theorem w0166_0010_piece42 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 42=true := by decide +kernel
private theorem w0166_0010_piece43 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 43=true := by decide +kernel
private theorem w0166_0010 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0166_0010_piece40 w0166_0010_piece41) (join_windows (step := 24) (j := 21) w0166_0010_piece42 w0166_0010_piece43))

private theorem w0166_0011_piece44 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 44=true := by decide +kernel
private theorem w0166_0011_piece45 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 45=true := by decide +kernel
private theorem w0166_0011_piece46 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 46=true := by decide +kernel
private theorem w0166_0011_piece47 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 24 47=true := by decide +kernel
private theorem w0166_0011 : Machine.window 11 0 Numbers.base0166 PriceData.ledger0166 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0166_0011_piece44 w0166_0011_piece45) (join_windows (step := 24) (j := 23) w0166_0011_piece46 w0166_0011_piece47))

theorem batch0166_0000 : Machine.batch 11 0 Numbers.base0166 PriceData.ledger0166 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0166_0000) w0166_0001) w0166_0002) w0166_0003) w0166_0004) w0166_0005) w0166_0006) w0166_0007) w0166_0008) w0166_0009) w0166_0010) w0166_0011)

private theorem w0167_0000_piece0 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 0=true := by decide +kernel
private theorem w0167_0000_piece1 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 1=true := by decide +kernel
private theorem w0167_0000_piece2 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 2=true := by decide +kernel
private theorem w0167_0000_piece3 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 3=true := by decide +kernel
private theorem w0167_0000 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0167_0000_piece0 w0167_0000_piece1) (join_windows (step := 24) (j := 1) w0167_0000_piece2 w0167_0000_piece3))

private theorem w0167_0001_piece4 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 4=true := by decide +kernel
private theorem w0167_0001_piece5 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 5=true := by decide +kernel
private theorem w0167_0001_piece6 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 6=true := by decide +kernel
private theorem w0167_0001_piece7 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 7=true := by decide +kernel
private theorem w0167_0001 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0167_0001_piece4 w0167_0001_piece5) (join_windows (step := 24) (j := 3) w0167_0001_piece6 w0167_0001_piece7))

private theorem w0167_0002_piece8 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 8=true := by decide +kernel
private theorem w0167_0002_piece9 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 9=true := by decide +kernel
private theorem w0167_0002_piece10 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 10=true := by decide +kernel
private theorem w0167_0002_piece11 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 11=true := by decide +kernel
private theorem w0167_0002 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0167_0002_piece8 w0167_0002_piece9) (join_windows (step := 24) (j := 5) w0167_0002_piece10 w0167_0002_piece11))

private theorem w0167_0003_piece12 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 12=true := by decide +kernel
private theorem w0167_0003_piece13 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 13=true := by decide +kernel
private theorem w0167_0003_piece14 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 14=true := by decide +kernel
private theorem w0167_0003_piece15 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 15=true := by decide +kernel
private theorem w0167_0003 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0167_0003_piece12 w0167_0003_piece13) (join_windows (step := 24) (j := 7) w0167_0003_piece14 w0167_0003_piece15))

private theorem w0167_0004_piece16 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 16=true := by decide +kernel
private theorem w0167_0004_piece17 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 17=true := by decide +kernel
private theorem w0167_0004_piece18 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 18=true := by decide +kernel
private theorem w0167_0004_piece19 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 19=true := by decide +kernel
private theorem w0167_0004 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0167_0004_piece16 w0167_0004_piece17) (join_windows (step := 24) (j := 9) w0167_0004_piece18 w0167_0004_piece19))

private theorem w0167_0005_piece20 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 20=true := by decide +kernel
private theorem w0167_0005_piece21 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 21=true := by decide +kernel
private theorem w0167_0005_piece22 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 22=true := by decide +kernel
private theorem w0167_0005_piece23 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 23=true := by decide +kernel
private theorem w0167_0005 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0167_0005_piece20 w0167_0005_piece21) (join_windows (step := 24) (j := 11) w0167_0005_piece22 w0167_0005_piece23))

private theorem w0167_0006_piece24 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 24=true := by decide +kernel
private theorem w0167_0006_piece25 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 25=true := by decide +kernel
private theorem w0167_0006_piece26 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 26=true := by decide +kernel
private theorem w0167_0006_piece27 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 27=true := by decide +kernel
private theorem w0167_0006 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0167_0006_piece24 w0167_0006_piece25) (join_windows (step := 24) (j := 13) w0167_0006_piece26 w0167_0006_piece27))

private theorem w0167_0007_piece28 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 28=true := by decide +kernel
private theorem w0167_0007_piece29 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 29=true := by decide +kernel
private theorem w0167_0007_piece30 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 30=true := by decide +kernel
private theorem w0167_0007_piece31 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 31=true := by decide +kernel
private theorem w0167_0007 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0167_0007_piece28 w0167_0007_piece29) (join_windows (step := 24) (j := 15) w0167_0007_piece30 w0167_0007_piece31))

private theorem w0167_0008_piece32 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 32=true := by decide +kernel
private theorem w0167_0008_piece33 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 33=true := by decide +kernel
private theorem w0167_0008_piece34 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 34=true := by decide +kernel
private theorem w0167_0008_piece35 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 35=true := by decide +kernel
private theorem w0167_0008 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0167_0008_piece32 w0167_0008_piece33) (join_windows (step := 24) (j := 17) w0167_0008_piece34 w0167_0008_piece35))

private theorem w0167_0009_piece36 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 36=true := by decide +kernel
private theorem w0167_0009_piece37 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 37=true := by decide +kernel
private theorem w0167_0009_piece38 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 38=true := by decide +kernel
private theorem w0167_0009_piece39 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 39=true := by decide +kernel
private theorem w0167_0009 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0167_0009_piece36 w0167_0009_piece37) (join_windows (step := 24) (j := 19) w0167_0009_piece38 w0167_0009_piece39))

private theorem w0167_0010_piece40 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 40=true := by decide +kernel
private theorem w0167_0010_piece41 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 41=true := by decide +kernel
private theorem w0167_0010_piece42 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 42=true := by decide +kernel
private theorem w0167_0010_piece43 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 43=true := by decide +kernel
private theorem w0167_0010 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0167_0010_piece40 w0167_0010_piece41) (join_windows (step := 24) (j := 21) w0167_0010_piece42 w0167_0010_piece43))

private theorem w0167_0011_piece44 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 44=true := by decide +kernel
private theorem w0167_0011_piece45 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 45=true := by decide +kernel
private theorem w0167_0011_piece46 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 46=true := by decide +kernel
private theorem w0167_0011_piece47 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 47=true := by decide +kernel
private theorem w0167_0011 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0167_0011_piece44 w0167_0011_piece45) (join_windows (step := 24) (j := 23) w0167_0011_piece46 w0167_0011_piece47))

private theorem w0167_0012_piece48 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 48=true := by decide +kernel
private theorem w0167_0012_piece49 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 49=true := by decide +kernel
private theorem w0167_0012_piece50 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 50=true := by decide +kernel
private theorem w0167_0012_piece51 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 24 51=true := by decide +kernel
private theorem w0167_0012 : Machine.window 11 0 Numbers.base0167 PriceData.ledger0167 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0167_0012_piece48 w0167_0012_piece49) (join_windows (step := 24) (j := 25) w0167_0012_piece50 w0167_0012_piece51))

theorem batch0167_0000 : Machine.batch 11 0 Numbers.base0167 PriceData.ledger0167 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0167_0000) w0167_0001) w0167_0002) w0167_0003) w0167_0004) w0167_0005) w0167_0006) w0167_0007) w0167_0008) w0167_0009) w0167_0010) w0167_0011) w0167_0012)

private theorem w0168_0000_piece0 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 0=true := by decide +kernel
private theorem w0168_0000_piece1 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 1=true := by decide +kernel
private theorem w0168_0000_piece2 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 2=true := by decide +kernel
private theorem w0168_0000_piece3 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 3=true := by decide +kernel
private theorem w0168_0000 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0168_0000_piece0 w0168_0000_piece1) (join_windows (step := 24) (j := 1) w0168_0000_piece2 w0168_0000_piece3))

private theorem w0168_0001_piece4 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 4=true := by decide +kernel
private theorem w0168_0001_piece5 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 5=true := by decide +kernel
private theorem w0168_0001_piece6 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 6=true := by decide +kernel
private theorem w0168_0001_piece7 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 7=true := by decide +kernel
private theorem w0168_0001 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0168_0001_piece4 w0168_0001_piece5) (join_windows (step := 24) (j := 3) w0168_0001_piece6 w0168_0001_piece7))

private theorem w0168_0002_piece8 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 8=true := by decide +kernel
private theorem w0168_0002_piece9 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 9=true := by decide +kernel
private theorem w0168_0002_piece10 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 10=true := by decide +kernel
private theorem w0168_0002_piece11 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 11=true := by decide +kernel
private theorem w0168_0002 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0168_0002_piece8 w0168_0002_piece9) (join_windows (step := 24) (j := 5) w0168_0002_piece10 w0168_0002_piece11))

private theorem w0168_0003_piece12 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 12=true := by decide +kernel
private theorem w0168_0003_piece13 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 13=true := by decide +kernel
private theorem w0168_0003_piece14 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 14=true := by decide +kernel
private theorem w0168_0003_piece15 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 15=true := by decide +kernel
private theorem w0168_0003 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0168_0003_piece12 w0168_0003_piece13) (join_windows (step := 24) (j := 7) w0168_0003_piece14 w0168_0003_piece15))

private theorem w0168_0004_piece16 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 16=true := by decide +kernel
private theorem w0168_0004_piece17 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 17=true := by decide +kernel
private theorem w0168_0004_piece18 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 18=true := by decide +kernel
private theorem w0168_0004_piece19 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 19=true := by decide +kernel
private theorem w0168_0004 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0168_0004_piece16 w0168_0004_piece17) (join_windows (step := 24) (j := 9) w0168_0004_piece18 w0168_0004_piece19))

private theorem w0168_0005_piece20 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 20=true := by decide +kernel
private theorem w0168_0005_piece21 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 21=true := by decide +kernel
private theorem w0168_0005_piece22 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 22=true := by decide +kernel
private theorem w0168_0005_piece23 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 23=true := by decide +kernel
private theorem w0168_0005 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0168_0005_piece20 w0168_0005_piece21) (join_windows (step := 24) (j := 11) w0168_0005_piece22 w0168_0005_piece23))

private theorem w0168_0006_piece24 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 24=true := by decide +kernel
private theorem w0168_0006_piece25 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 25=true := by decide +kernel
private theorem w0168_0006_piece26 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 26=true := by decide +kernel
private theorem w0168_0006_piece27 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 27=true := by decide +kernel
private theorem w0168_0006 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0168_0006_piece24 w0168_0006_piece25) (join_windows (step := 24) (j := 13) w0168_0006_piece26 w0168_0006_piece27))

private theorem w0168_0007_piece28 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 28=true := by decide +kernel
private theorem w0168_0007_piece29 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 29=true := by decide +kernel
private theorem w0168_0007_piece30 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 30=true := by decide +kernel
private theorem w0168_0007_piece31 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 31=true := by decide +kernel
private theorem w0168_0007 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0168_0007_piece28 w0168_0007_piece29) (join_windows (step := 24) (j := 15) w0168_0007_piece30 w0168_0007_piece31))

private theorem w0168_0008_piece32 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 32=true := by decide +kernel
private theorem w0168_0008_piece33 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 33=true := by decide +kernel
private theorem w0168_0008_piece34 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 34=true := by decide +kernel
private theorem w0168_0008_piece35 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 35=true := by decide +kernel
private theorem w0168_0008 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0168_0008_piece32 w0168_0008_piece33) (join_windows (step := 24) (j := 17) w0168_0008_piece34 w0168_0008_piece35))

private theorem w0168_0009_piece36 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 36=true := by decide +kernel
private theorem w0168_0009_piece37 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 37=true := by decide +kernel
private theorem w0168_0009_piece38 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 38=true := by decide +kernel
private theorem w0168_0009_piece39 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 39=true := by decide +kernel
private theorem w0168_0009 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0168_0009_piece36 w0168_0009_piece37) (join_windows (step := 24) (j := 19) w0168_0009_piece38 w0168_0009_piece39))

private theorem w0168_0010_piece40 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 40=true := by decide +kernel
private theorem w0168_0010_piece41 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 41=true := by decide +kernel
private theorem w0168_0010_piece42 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 42=true := by decide +kernel
private theorem w0168_0010_piece43 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 43=true := by decide +kernel
private theorem w0168_0010 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0168_0010_piece40 w0168_0010_piece41) (join_windows (step := 24) (j := 21) w0168_0010_piece42 w0168_0010_piece43))

private theorem w0168_0011_piece44 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 44=true := by decide +kernel
private theorem w0168_0011_piece45 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 45=true := by decide +kernel
private theorem w0168_0011_piece46 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 46=true := by decide +kernel
private theorem w0168_0011_piece47 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 47=true := by decide +kernel
private theorem w0168_0011 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0168_0011_piece44 w0168_0011_piece45) (join_windows (step := 24) (j := 23) w0168_0011_piece46 w0168_0011_piece47))

private theorem w0168_0012_piece48 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 48=true := by decide +kernel
private theorem w0168_0012_piece49 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 49=true := by decide +kernel
private theorem w0168_0012_piece50 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 50=true := by decide +kernel
private theorem w0168_0012_piece51 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 51=true := by decide +kernel
private theorem w0168_0012 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0168_0012_piece48 w0168_0012_piece49) (join_windows (step := 24) (j := 25) w0168_0012_piece50 w0168_0012_piece51))

private theorem w0168_0013_piece52 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 52=true := by decide +kernel
private theorem w0168_0013_piece53 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 53=true := by decide +kernel
private theorem w0168_0013_piece54 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 54=true := by decide +kernel
private theorem w0168_0013_piece55 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 24 55=true := by decide +kernel
private theorem w0168_0013 : Machine.window 11 0 Numbers.base0168 PriceData.ledger0168 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0168_0013_piece52 w0168_0013_piece53) (join_windows (step := 24) (j := 27) w0168_0013_piece54 w0168_0013_piece55))

theorem batch0168_0000 : Machine.batch 11 0 Numbers.base0168 PriceData.ledger0168 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0168_0000) w0168_0001) w0168_0002) w0168_0003) w0168_0004) w0168_0005) w0168_0006) w0168_0007) w0168_0008) w0168_0009) w0168_0010) w0168_0011) w0168_0012) w0168_0013)

private theorem w0165_0000_piece0 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 0=true := by decide +kernel
private theorem w0165_0000_piece1 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 1=true := by decide +kernel
private theorem w0165_0000_piece2 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 2=true := by decide +kernel
private theorem w0165_0000_piece3 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 3=true := by decide +kernel
private theorem w0165_0000 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0165_0000_piece0 w0165_0000_piece1) (join_windows (step := 24) (j := 1) w0165_0000_piece2 w0165_0000_piece3))

private theorem w0165_0001_piece4 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 4=true := by decide +kernel
private theorem w0165_0001_piece5 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 5=true := by decide +kernel
private theorem w0165_0001_piece6 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 6=true := by decide +kernel
private theorem w0165_0001_piece7 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 7=true := by decide +kernel
private theorem w0165_0001 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0165_0001_piece4 w0165_0001_piece5) (join_windows (step := 24) (j := 3) w0165_0001_piece6 w0165_0001_piece7))

private theorem w0165_0002_piece8 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 8=true := by decide +kernel
private theorem w0165_0002_piece9 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 9=true := by decide +kernel
private theorem w0165_0002_piece10 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 10=true := by decide +kernel
private theorem w0165_0002_piece11 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 11=true := by decide +kernel
private theorem w0165_0002 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0165_0002_piece8 w0165_0002_piece9) (join_windows (step := 24) (j := 5) w0165_0002_piece10 w0165_0002_piece11))

private theorem w0165_0003_piece12 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 12=true := by decide +kernel
private theorem w0165_0003_piece13 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 13=true := by decide +kernel
private theorem w0165_0003_piece14 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 14=true := by decide +kernel
private theorem w0165_0003_piece15 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 15=true := by decide +kernel
private theorem w0165_0003 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0165_0003_piece12 w0165_0003_piece13) (join_windows (step := 24) (j := 7) w0165_0003_piece14 w0165_0003_piece15))

private theorem w0165_0004_piece16 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 16=true := by decide +kernel
private theorem w0165_0004_piece17 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 17=true := by decide +kernel
private theorem w0165_0004_piece18 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 18=true := by decide +kernel
private theorem w0165_0004_piece19 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 19=true := by decide +kernel
private theorem w0165_0004 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0165_0004_piece16 w0165_0004_piece17) (join_windows (step := 24) (j := 9) w0165_0004_piece18 w0165_0004_piece19))

private theorem w0165_0005_piece20 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 20=true := by decide +kernel
private theorem w0165_0005_piece21 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 21=true := by decide +kernel
private theorem w0165_0005_piece22 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 22=true := by decide +kernel
private theorem w0165_0005_piece23 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 23=true := by decide +kernel
private theorem w0165_0005 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0165_0005_piece20 w0165_0005_piece21) (join_windows (step := 24) (j := 11) w0165_0005_piece22 w0165_0005_piece23))

private theorem w0165_0006_piece24 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 24=true := by decide +kernel
private theorem w0165_0006_piece25 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 25=true := by decide +kernel
private theorem w0165_0006_piece26 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 26=true := by decide +kernel
private theorem w0165_0006_piece27 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 27=true := by decide +kernel
private theorem w0165_0006 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0165_0006_piece24 w0165_0006_piece25) (join_windows (step := 24) (j := 13) w0165_0006_piece26 w0165_0006_piece27))

private theorem w0165_0007_piece28 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 28=true := by decide +kernel
private theorem w0165_0007_piece29 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 29=true := by decide +kernel
private theorem w0165_0007_piece30 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 30=true := by decide +kernel
private theorem w0165_0007_piece31 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 31=true := by decide +kernel
private theorem w0165_0007 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0165_0007_piece28 w0165_0007_piece29) (join_windows (step := 24) (j := 15) w0165_0007_piece30 w0165_0007_piece31))

private theorem w0165_0008_piece32 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 32=true := by decide +kernel
private theorem w0165_0008_piece33 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 33=true := by decide +kernel
private theorem w0165_0008_piece34 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 34=true := by decide +kernel
private theorem w0165_0008_piece35 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 35=true := by decide +kernel
private theorem w0165_0008 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0165_0008_piece32 w0165_0008_piece33) (join_windows (step := 24) (j := 17) w0165_0008_piece34 w0165_0008_piece35))

private theorem w0165_0009_piece36 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 36=true := by decide +kernel
private theorem w0165_0009_piece37 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 37=true := by decide +kernel
private theorem w0165_0009_piece38 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 38=true := by decide +kernel
private theorem w0165_0009_piece39 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 39=true := by decide +kernel
private theorem w0165_0009 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0165_0009_piece36 w0165_0009_piece37) (join_windows (step := 24) (j := 19) w0165_0009_piece38 w0165_0009_piece39))

private theorem w0165_0010_piece40 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 40=true := by decide +kernel
private theorem w0165_0010_piece41 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 41=true := by decide +kernel
private theorem w0165_0010_piece42 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 42=true := by decide +kernel
private theorem w0165_0010_piece43 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 43=true := by decide +kernel
private theorem w0165_0010 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0165_0010_piece40 w0165_0010_piece41) (join_windows (step := 24) (j := 21) w0165_0010_piece42 w0165_0010_piece43))

private theorem w0165_0011_piece44 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 44=true := by decide +kernel
private theorem w0165_0011_piece45 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 45=true := by decide +kernel
private theorem w0165_0011_piece46 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 46=true := by decide +kernel
private theorem w0165_0011_piece47 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 47=true := by decide +kernel
private theorem w0165_0011 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0165_0011_piece44 w0165_0011_piece45) (join_windows (step := 24) (j := 23) w0165_0011_piece46 w0165_0011_piece47))

private theorem w0165_0012_piece48 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 48=true := by decide +kernel
private theorem w0165_0012_piece49 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 49=true := by decide +kernel
private theorem w0165_0012_piece50 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 50=true := by decide +kernel
private theorem w0165_0012_piece51 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 51=true := by decide +kernel
private theorem w0165_0012 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0165_0012_piece48 w0165_0012_piece49) (join_windows (step := 24) (j := 25) w0165_0012_piece50 w0165_0012_piece51))

private theorem w0165_0013_piece52 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 52=true := by decide +kernel
private theorem w0165_0013_piece53 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 53=true := by decide +kernel
private theorem w0165_0013_piece54 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 54=true := by decide +kernel
private theorem w0165_0013_piece55 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 55=true := by decide +kernel
private theorem w0165_0013 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0165_0013_piece52 w0165_0013_piece53) (join_windows (step := 24) (j := 27) w0165_0013_piece54 w0165_0013_piece55))

private theorem w0165_0014_piece56 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 56=true := by decide +kernel
private theorem w0165_0014_piece57 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 57=true := by decide +kernel
private theorem w0165_0014_piece58 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 58=true := by decide +kernel
private theorem w0165_0014_piece59 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 24 59=true := by decide +kernel
private theorem w0165_0014 : Machine.window 11 0 Numbers.base0165 PriceData.ledger0165 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0165_0014_piece56 w0165_0014_piece57) (join_windows (step := 24) (j := 29) w0165_0014_piece58 w0165_0014_piece59))

theorem batch0165_0000 : Machine.batch 11 0 Numbers.base0165 PriceData.ledger0165 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0165_0000) w0165_0001) w0165_0002) w0165_0003) w0165_0004) w0165_0005) w0165_0006) w0165_0007) w0165_0008) w0165_0009) w0165_0010) w0165_0011) w0165_0012) w0165_0013) w0165_0014)

end Levine.BookPair.IntegerChecks
