import Levine.BookPairNumbers.Part021
import Levine.BookPairPriceData.Part021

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

private theorem w0123_0000_piece0 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 0=true := by decide +kernel
private theorem w0123_0000_piece1 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 1=true := by decide +kernel
private theorem w0123_0000_piece2 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 2=true := by decide +kernel
private theorem w0123_0000_piece3 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 3=true := by decide +kernel
private theorem w0123_0000 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0123_0000_piece0 w0123_0000_piece1) (join_windows (step := 24) (j := 1) w0123_0000_piece2 w0123_0000_piece3))

private theorem w0123_0001_piece4 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 4=true := by decide +kernel
private theorem w0123_0001_piece5 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 5=true := by decide +kernel
private theorem w0123_0001_piece6 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 6=true := by decide +kernel
private theorem w0123_0001_piece7 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 7=true := by decide +kernel
private theorem w0123_0001 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0123_0001_piece4 w0123_0001_piece5) (join_windows (step := 24) (j := 3) w0123_0001_piece6 w0123_0001_piece7))

private theorem w0123_0002_piece8 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 8=true := by decide +kernel
private theorem w0123_0002_piece9 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 9=true := by decide +kernel
private theorem w0123_0002_piece10 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 10=true := by decide +kernel
private theorem w0123_0002_piece11 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 11=true := by decide +kernel
private theorem w0123_0002 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0123_0002_piece8 w0123_0002_piece9) (join_windows (step := 24) (j := 5) w0123_0002_piece10 w0123_0002_piece11))

private theorem w0123_0003_piece12 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 12=true := by decide +kernel
private theorem w0123_0003_piece13 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 13=true := by decide +kernel
private theorem w0123_0003_piece14 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 14=true := by decide +kernel
private theorem w0123_0003_piece15 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 15=true := by decide +kernel
private theorem w0123_0003 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0123_0003_piece12 w0123_0003_piece13) (join_windows (step := 24) (j := 7) w0123_0003_piece14 w0123_0003_piece15))

private theorem w0123_0004_piece16 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 16=true := by decide +kernel
private theorem w0123_0004_piece17 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 17=true := by decide +kernel
private theorem w0123_0004_piece18 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 18=true := by decide +kernel
private theorem w0123_0004_piece19 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 19=true := by decide +kernel
private theorem w0123_0004 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0123_0004_piece16 w0123_0004_piece17) (join_windows (step := 24) (j := 9) w0123_0004_piece18 w0123_0004_piece19))

private theorem w0123_0005_piece20 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 20=true := by decide +kernel
private theorem w0123_0005_piece21 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 21=true := by decide +kernel
private theorem w0123_0005_piece22 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 22=true := by decide +kernel
private theorem w0123_0005_piece23 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 23=true := by decide +kernel
private theorem w0123_0005 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0123_0005_piece20 w0123_0005_piece21) (join_windows (step := 24) (j := 11) w0123_0005_piece22 w0123_0005_piece23))

private theorem w0123_0006_piece24 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 24=true := by decide +kernel
private theorem w0123_0006_piece25 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 25=true := by decide +kernel
private theorem w0123_0006_piece26 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 26=true := by decide +kernel
private theorem w0123_0006_piece27 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 27=true := by decide +kernel
private theorem w0123_0006 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0123_0006_piece24 w0123_0006_piece25) (join_windows (step := 24) (j := 13) w0123_0006_piece26 w0123_0006_piece27))

private theorem w0123_0007_piece28 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 28=true := by decide +kernel
private theorem w0123_0007_piece29 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 29=true := by decide +kernel
private theorem w0123_0007_piece30 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 30=true := by decide +kernel
private theorem w0123_0007_piece31 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 31=true := by decide +kernel
private theorem w0123_0007 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0123_0007_piece28 w0123_0007_piece29) (join_windows (step := 24) (j := 15) w0123_0007_piece30 w0123_0007_piece31))

private theorem w0123_0008_piece32 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 32=true := by decide +kernel
private theorem w0123_0008_piece33 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 33=true := by decide +kernel
private theorem w0123_0008_piece34 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 34=true := by decide +kernel
private theorem w0123_0008_piece35 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 35=true := by decide +kernel
private theorem w0123_0008 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0123_0008_piece32 w0123_0008_piece33) (join_windows (step := 24) (j := 17) w0123_0008_piece34 w0123_0008_piece35))

private theorem w0123_0009_piece36 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 36=true := by decide +kernel
private theorem w0123_0009_piece37 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 37=true := by decide +kernel
private theorem w0123_0009_piece38 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 38=true := by decide +kernel
private theorem w0123_0009_piece39 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 39=true := by decide +kernel
private theorem w0123_0009 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0123_0009_piece36 w0123_0009_piece37) (join_windows (step := 24) (j := 19) w0123_0009_piece38 w0123_0009_piece39))

private theorem w0123_0010_piece40 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 40=true := by decide +kernel
private theorem w0123_0010_piece41 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 41=true := by decide +kernel
private theorem w0123_0010_piece42 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 42=true := by decide +kernel
private theorem w0123_0010_piece43 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 43=true := by decide +kernel
private theorem w0123_0010 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0123_0010_piece40 w0123_0010_piece41) (join_windows (step := 24) (j := 21) w0123_0010_piece42 w0123_0010_piece43))

private theorem w0123_0011_piece44 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 44=true := by decide +kernel
private theorem w0123_0011_piece45 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 45=true := by decide +kernel
private theorem w0123_0011_piece46 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 46=true := by decide +kernel
private theorem w0123_0011_piece47 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 24 47=true := by decide +kernel
private theorem w0123_0011 : Machine.window 11 0 Numbers.base0123 PriceData.ledger0123 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0123_0011_piece44 w0123_0011_piece45) (join_windows (step := 24) (j := 23) w0123_0011_piece46 w0123_0011_piece47))

theorem batch0123_0000 : Machine.batch 11 0 Numbers.base0123 PriceData.ledger0123 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0123_0000) w0123_0001) w0123_0002) w0123_0003) w0123_0004) w0123_0005) w0123_0006) w0123_0007) w0123_0008) w0123_0009) w0123_0010) w0123_0011)

private theorem w0114_0000_piece0 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 0=true := by decide +kernel
private theorem w0114_0000_piece1 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 1=true := by decide +kernel
private theorem w0114_0000_piece2 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 2=true := by decide +kernel
private theorem w0114_0000_piece3 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 3=true := by decide +kernel
private theorem w0114_0000 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0114_0000_piece0 w0114_0000_piece1) (join_windows (step := 24) (j := 1) w0114_0000_piece2 w0114_0000_piece3))

private theorem w0114_0001_piece4 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 4=true := by decide +kernel
private theorem w0114_0001_piece5 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 5=true := by decide +kernel
private theorem w0114_0001_piece6 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 6=true := by decide +kernel
private theorem w0114_0001_piece7 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 7=true := by decide +kernel
private theorem w0114_0001 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0114_0001_piece4 w0114_0001_piece5) (join_windows (step := 24) (j := 3) w0114_0001_piece6 w0114_0001_piece7))

private theorem w0114_0002_piece8 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 8=true := by decide +kernel
private theorem w0114_0002_piece9 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 9=true := by decide +kernel
private theorem w0114_0002_piece10 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 10=true := by decide +kernel
private theorem w0114_0002_piece11 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 11=true := by decide +kernel
private theorem w0114_0002 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0114_0002_piece8 w0114_0002_piece9) (join_windows (step := 24) (j := 5) w0114_0002_piece10 w0114_0002_piece11))

private theorem w0114_0003_piece12 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 12=true := by decide +kernel
private theorem w0114_0003_piece13 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 13=true := by decide +kernel
private theorem w0114_0003_piece14 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 14=true := by decide +kernel
private theorem w0114_0003_piece15 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 15=true := by decide +kernel
private theorem w0114_0003 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0114_0003_piece12 w0114_0003_piece13) (join_windows (step := 24) (j := 7) w0114_0003_piece14 w0114_0003_piece15))

private theorem w0114_0004_piece16 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 16=true := by decide +kernel
private theorem w0114_0004_piece17 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 17=true := by decide +kernel
private theorem w0114_0004_piece18 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 18=true := by decide +kernel
private theorem w0114_0004_piece19 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 19=true := by decide +kernel
private theorem w0114_0004 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0114_0004_piece16 w0114_0004_piece17) (join_windows (step := 24) (j := 9) w0114_0004_piece18 w0114_0004_piece19))

private theorem w0114_0005_piece20 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 20=true := by decide +kernel
private theorem w0114_0005_piece21 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 21=true := by decide +kernel
private theorem w0114_0005_piece22 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 22=true := by decide +kernel
private theorem w0114_0005_piece23 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 23=true := by decide +kernel
private theorem w0114_0005 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0114_0005_piece20 w0114_0005_piece21) (join_windows (step := 24) (j := 11) w0114_0005_piece22 w0114_0005_piece23))

private theorem w0114_0006_piece24 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 24=true := by decide +kernel
private theorem w0114_0006_piece25 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 25=true := by decide +kernel
private theorem w0114_0006_piece26 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 26=true := by decide +kernel
private theorem w0114_0006_piece27 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 27=true := by decide +kernel
private theorem w0114_0006 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0114_0006_piece24 w0114_0006_piece25) (join_windows (step := 24) (j := 13) w0114_0006_piece26 w0114_0006_piece27))

private theorem w0114_0007_piece28 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 28=true := by decide +kernel
private theorem w0114_0007_piece29 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 29=true := by decide +kernel
private theorem w0114_0007_piece30 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 30=true := by decide +kernel
private theorem w0114_0007_piece31 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 31=true := by decide +kernel
private theorem w0114_0007 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0114_0007_piece28 w0114_0007_piece29) (join_windows (step := 24) (j := 15) w0114_0007_piece30 w0114_0007_piece31))

private theorem w0114_0008_piece32 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 32=true := by decide +kernel
private theorem w0114_0008_piece33 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 33=true := by decide +kernel
private theorem w0114_0008_piece34 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 34=true := by decide +kernel
private theorem w0114_0008_piece35 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 35=true := by decide +kernel
private theorem w0114_0008 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0114_0008_piece32 w0114_0008_piece33) (join_windows (step := 24) (j := 17) w0114_0008_piece34 w0114_0008_piece35))

private theorem w0114_0009_piece36 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 36=true := by decide +kernel
private theorem w0114_0009_piece37 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 37=true := by decide +kernel
private theorem w0114_0009_piece38 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 38=true := by decide +kernel
private theorem w0114_0009_piece39 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 39=true := by decide +kernel
private theorem w0114_0009 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0114_0009_piece36 w0114_0009_piece37) (join_windows (step := 24) (j := 19) w0114_0009_piece38 w0114_0009_piece39))

private theorem w0114_0010_piece40 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 40=true := by decide +kernel
private theorem w0114_0010_piece41 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 41=true := by decide +kernel
private theorem w0114_0010_piece42 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 42=true := by decide +kernel
private theorem w0114_0010_piece43 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 43=true := by decide +kernel
private theorem w0114_0010 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0114_0010_piece40 w0114_0010_piece41) (join_windows (step := 24) (j := 21) w0114_0010_piece42 w0114_0010_piece43))

private theorem w0114_0011_piece44 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 44=true := by decide +kernel
private theorem w0114_0011_piece45 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 45=true := by decide +kernel
private theorem w0114_0011_piece46 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 46=true := by decide +kernel
private theorem w0114_0011_piece47 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 47=true := by decide +kernel
private theorem w0114_0011 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0114_0011_piece44 w0114_0011_piece45) (join_windows (step := 24) (j := 23) w0114_0011_piece46 w0114_0011_piece47))

private theorem w0114_0012_piece48 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 48=true := by decide +kernel
private theorem w0114_0012_piece49 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 49=true := by decide +kernel
private theorem w0114_0012_piece50 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 50=true := by decide +kernel
private theorem w0114_0012_piece51 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 24 51=true := by decide +kernel
private theorem w0114_0012 : Machine.window 11 0 Numbers.base0114 PriceData.ledger0114 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0114_0012_piece48 w0114_0012_piece49) (join_windows (step := 24) (j := 25) w0114_0012_piece50 w0114_0012_piece51))

theorem batch0114_0000 : Machine.batch 11 0 Numbers.base0114 PriceData.ledger0114 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0114_0000) w0114_0001) w0114_0002) w0114_0003) w0114_0004) w0114_0005) w0114_0006) w0114_0007) w0114_0008) w0114_0009) w0114_0010) w0114_0011) w0114_0012)

private theorem w0116_0000_piece0 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 0=true := by decide +kernel
private theorem w0116_0000_piece1 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 1=true := by decide +kernel
private theorem w0116_0000_piece2 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 2=true := by decide +kernel
private theorem w0116_0000_piece3 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 3=true := by decide +kernel
private theorem w0116_0000 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0116_0000_piece0 w0116_0000_piece1) (join_windows (step := 24) (j := 1) w0116_0000_piece2 w0116_0000_piece3))

private theorem w0116_0001_piece4 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 4=true := by decide +kernel
private theorem w0116_0001_piece5 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 5=true := by decide +kernel
private theorem w0116_0001_piece6 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 6=true := by decide +kernel
private theorem w0116_0001_piece7 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 7=true := by decide +kernel
private theorem w0116_0001 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0116_0001_piece4 w0116_0001_piece5) (join_windows (step := 24) (j := 3) w0116_0001_piece6 w0116_0001_piece7))

private theorem w0116_0002_piece8 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 8=true := by decide +kernel
private theorem w0116_0002_piece9 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 9=true := by decide +kernel
private theorem w0116_0002_piece10 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 10=true := by decide +kernel
private theorem w0116_0002_piece11 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 11=true := by decide +kernel
private theorem w0116_0002 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0116_0002_piece8 w0116_0002_piece9) (join_windows (step := 24) (j := 5) w0116_0002_piece10 w0116_0002_piece11))

private theorem w0116_0003_piece12 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 12=true := by decide +kernel
private theorem w0116_0003_piece13 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 13=true := by decide +kernel
private theorem w0116_0003_piece14 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 14=true := by decide +kernel
private theorem w0116_0003_piece15 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 15=true := by decide +kernel
private theorem w0116_0003 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0116_0003_piece12 w0116_0003_piece13) (join_windows (step := 24) (j := 7) w0116_0003_piece14 w0116_0003_piece15))

private theorem w0116_0004_piece16 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 16=true := by decide +kernel
private theorem w0116_0004_piece17 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 17=true := by decide +kernel
private theorem w0116_0004_piece18 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 18=true := by decide +kernel
private theorem w0116_0004_piece19 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 19=true := by decide +kernel
private theorem w0116_0004 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0116_0004_piece16 w0116_0004_piece17) (join_windows (step := 24) (j := 9) w0116_0004_piece18 w0116_0004_piece19))

private theorem w0116_0005_piece20 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 20=true := by decide +kernel
private theorem w0116_0005_piece21 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 21=true := by decide +kernel
private theorem w0116_0005_piece22 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 22=true := by decide +kernel
private theorem w0116_0005_piece23 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 23=true := by decide +kernel
private theorem w0116_0005 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0116_0005_piece20 w0116_0005_piece21) (join_windows (step := 24) (j := 11) w0116_0005_piece22 w0116_0005_piece23))

private theorem w0116_0006_piece24 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 24=true := by decide +kernel
private theorem w0116_0006_piece25 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 25=true := by decide +kernel
private theorem w0116_0006_piece26 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 26=true := by decide +kernel
private theorem w0116_0006_piece27 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 27=true := by decide +kernel
private theorem w0116_0006 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0116_0006_piece24 w0116_0006_piece25) (join_windows (step := 24) (j := 13) w0116_0006_piece26 w0116_0006_piece27))

private theorem w0116_0007_piece28 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 28=true := by decide +kernel
private theorem w0116_0007_piece29 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 29=true := by decide +kernel
private theorem w0116_0007_piece30 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 30=true := by decide +kernel
private theorem w0116_0007_piece31 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 31=true := by decide +kernel
private theorem w0116_0007 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0116_0007_piece28 w0116_0007_piece29) (join_windows (step := 24) (j := 15) w0116_0007_piece30 w0116_0007_piece31))

private theorem w0116_0008_piece32 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 32=true := by decide +kernel
private theorem w0116_0008_piece33 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 33=true := by decide +kernel
private theorem w0116_0008_piece34 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 34=true := by decide +kernel
private theorem w0116_0008_piece35 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 35=true := by decide +kernel
private theorem w0116_0008 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0116_0008_piece32 w0116_0008_piece33) (join_windows (step := 24) (j := 17) w0116_0008_piece34 w0116_0008_piece35))

private theorem w0116_0009_piece36 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 36=true := by decide +kernel
private theorem w0116_0009_piece37 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 37=true := by decide +kernel
private theorem w0116_0009_piece38 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 38=true := by decide +kernel
private theorem w0116_0009_piece39 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 39=true := by decide +kernel
private theorem w0116_0009 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0116_0009_piece36 w0116_0009_piece37) (join_windows (step := 24) (j := 19) w0116_0009_piece38 w0116_0009_piece39))

private theorem w0116_0010_piece40 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 40=true := by decide +kernel
private theorem w0116_0010_piece41 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 41=true := by decide +kernel
private theorem w0116_0010_piece42 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 42=true := by decide +kernel
private theorem w0116_0010_piece43 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 43=true := by decide +kernel
private theorem w0116_0010 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0116_0010_piece40 w0116_0010_piece41) (join_windows (step := 24) (j := 21) w0116_0010_piece42 w0116_0010_piece43))

private theorem w0116_0011_piece44 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 44=true := by decide +kernel
private theorem w0116_0011_piece45 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 45=true := by decide +kernel
private theorem w0116_0011_piece46 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 46=true := by decide +kernel
private theorem w0116_0011_piece47 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 47=true := by decide +kernel
private theorem w0116_0011 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0116_0011_piece44 w0116_0011_piece45) (join_windows (step := 24) (j := 23) w0116_0011_piece46 w0116_0011_piece47))

private theorem w0116_0012_piece48 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 48=true := by decide +kernel
private theorem w0116_0012_piece49 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 49=true := by decide +kernel
private theorem w0116_0012_piece50 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 50=true := by decide +kernel
private theorem w0116_0012_piece51 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 24 51=true := by decide +kernel
private theorem w0116_0012 : Machine.window 11 0 Numbers.base0116 PriceData.ledger0116 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0116_0012_piece48 w0116_0012_piece49) (join_windows (step := 24) (j := 25) w0116_0012_piece50 w0116_0012_piece51))

theorem batch0116_0000 : Machine.batch 11 0 Numbers.base0116 PriceData.ledger0116 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0116_0000) w0116_0001) w0116_0002) w0116_0003) w0116_0004) w0116_0005) w0116_0006) w0116_0007) w0116_0008) w0116_0009) w0116_0010) w0116_0011) w0116_0012)

private theorem w0120_0000_piece0 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 0=true := by decide +kernel
private theorem w0120_0000_piece1 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 1=true := by decide +kernel
private theorem w0120_0000_piece2 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 2=true := by decide +kernel
private theorem w0120_0000_piece3 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 3=true := by decide +kernel
private theorem w0120_0000 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0120_0000_piece0 w0120_0000_piece1) (join_windows (step := 24) (j := 1) w0120_0000_piece2 w0120_0000_piece3))

private theorem w0120_0001_piece4 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 4=true := by decide +kernel
private theorem w0120_0001_piece5 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 5=true := by decide +kernel
private theorem w0120_0001_piece6 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 6=true := by decide +kernel
private theorem w0120_0001_piece7 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 7=true := by decide +kernel
private theorem w0120_0001 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0120_0001_piece4 w0120_0001_piece5) (join_windows (step := 24) (j := 3) w0120_0001_piece6 w0120_0001_piece7))

private theorem w0120_0002_piece8 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 8=true := by decide +kernel
private theorem w0120_0002_piece9 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 9=true := by decide +kernel
private theorem w0120_0002_piece10 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 10=true := by decide +kernel
private theorem w0120_0002_piece11 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 11=true := by decide +kernel
private theorem w0120_0002 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0120_0002_piece8 w0120_0002_piece9) (join_windows (step := 24) (j := 5) w0120_0002_piece10 w0120_0002_piece11))

private theorem w0120_0003_piece12 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 12=true := by decide +kernel
private theorem w0120_0003_piece13 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 13=true := by decide +kernel
private theorem w0120_0003_piece14 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 14=true := by decide +kernel
private theorem w0120_0003_piece15 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 15=true := by decide +kernel
private theorem w0120_0003 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0120_0003_piece12 w0120_0003_piece13) (join_windows (step := 24) (j := 7) w0120_0003_piece14 w0120_0003_piece15))

private theorem w0120_0004_piece16 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 16=true := by decide +kernel
private theorem w0120_0004_piece17 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 17=true := by decide +kernel
private theorem w0120_0004_piece18 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 18=true := by decide +kernel
private theorem w0120_0004_piece19 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 19=true := by decide +kernel
private theorem w0120_0004 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0120_0004_piece16 w0120_0004_piece17) (join_windows (step := 24) (j := 9) w0120_0004_piece18 w0120_0004_piece19))

private theorem w0120_0005_piece20 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 20=true := by decide +kernel
private theorem w0120_0005_piece21 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 21=true := by decide +kernel
private theorem w0120_0005_piece22 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 22=true := by decide +kernel
private theorem w0120_0005_piece23 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 23=true := by decide +kernel
private theorem w0120_0005 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0120_0005_piece20 w0120_0005_piece21) (join_windows (step := 24) (j := 11) w0120_0005_piece22 w0120_0005_piece23))

private theorem w0120_0006_piece24 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 24=true := by decide +kernel
private theorem w0120_0006_piece25 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 25=true := by decide +kernel
private theorem w0120_0006_piece26 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 26=true := by decide +kernel
private theorem w0120_0006_piece27 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 27=true := by decide +kernel
private theorem w0120_0006 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0120_0006_piece24 w0120_0006_piece25) (join_windows (step := 24) (j := 13) w0120_0006_piece26 w0120_0006_piece27))

private theorem w0120_0007_piece28 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 28=true := by decide +kernel
private theorem w0120_0007_piece29 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 29=true := by decide +kernel
private theorem w0120_0007_piece30 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 30=true := by decide +kernel
private theorem w0120_0007_piece31 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 31=true := by decide +kernel
private theorem w0120_0007 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0120_0007_piece28 w0120_0007_piece29) (join_windows (step := 24) (j := 15) w0120_0007_piece30 w0120_0007_piece31))

private theorem w0120_0008_piece32 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 32=true := by decide +kernel
private theorem w0120_0008_piece33 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 33=true := by decide +kernel
private theorem w0120_0008_piece34 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 34=true := by decide +kernel
private theorem w0120_0008_piece35 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 35=true := by decide +kernel
private theorem w0120_0008 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0120_0008_piece32 w0120_0008_piece33) (join_windows (step := 24) (j := 17) w0120_0008_piece34 w0120_0008_piece35))

private theorem w0120_0009_piece36 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 36=true := by decide +kernel
private theorem w0120_0009_piece37 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 37=true := by decide +kernel
private theorem w0120_0009_piece38 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 38=true := by decide +kernel
private theorem w0120_0009_piece39 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 39=true := by decide +kernel
private theorem w0120_0009 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0120_0009_piece36 w0120_0009_piece37) (join_windows (step := 24) (j := 19) w0120_0009_piece38 w0120_0009_piece39))

private theorem w0120_0010_piece40 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 40=true := by decide +kernel
private theorem w0120_0010_piece41 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 41=true := by decide +kernel
private theorem w0120_0010_piece42 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 42=true := by decide +kernel
private theorem w0120_0010_piece43 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 43=true := by decide +kernel
private theorem w0120_0010 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0120_0010_piece40 w0120_0010_piece41) (join_windows (step := 24) (j := 21) w0120_0010_piece42 w0120_0010_piece43))

private theorem w0120_0011_piece44 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 44=true := by decide +kernel
private theorem w0120_0011_piece45 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 45=true := by decide +kernel
private theorem w0120_0011_piece46 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 46=true := by decide +kernel
private theorem w0120_0011_piece47 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 47=true := by decide +kernel
private theorem w0120_0011 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0120_0011_piece44 w0120_0011_piece45) (join_windows (step := 24) (j := 23) w0120_0011_piece46 w0120_0011_piece47))

private theorem w0120_0012_piece48 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 48=true := by decide +kernel
private theorem w0120_0012_piece49 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 49=true := by decide +kernel
private theorem w0120_0012_piece50 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 50=true := by decide +kernel
private theorem w0120_0012_piece51 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 51=true := by decide +kernel
private theorem w0120_0012 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0120_0012_piece48 w0120_0012_piece49) (join_windows (step := 24) (j := 25) w0120_0012_piece50 w0120_0012_piece51))

private theorem w0120_0013_piece52 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 52=true := by decide +kernel
private theorem w0120_0013_piece53 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 53=true := by decide +kernel
private theorem w0120_0013_piece54 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 54=true := by decide +kernel
private theorem w0120_0013_piece55 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 55=true := by decide +kernel
private theorem w0120_0013 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0120_0013_piece52 w0120_0013_piece53) (join_windows (step := 24) (j := 27) w0120_0013_piece54 w0120_0013_piece55))

private theorem w0120_0014_piece56 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 56=true := by decide +kernel
private theorem w0120_0014_piece57 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 57=true := by decide +kernel
private theorem w0120_0014_piece58 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 58=true := by decide +kernel
private theorem w0120_0014_piece59 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 24 59=true := by decide +kernel
private theorem w0120_0014 : Machine.window 11 0 Numbers.base0120 PriceData.ledger0120 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0120_0014_piece56 w0120_0014_piece57) (join_windows (step := 24) (j := 29) w0120_0014_piece58 w0120_0014_piece59))

theorem batch0120_0000 : Machine.batch 11 0 Numbers.base0120 PriceData.ledger0120 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0120_0000) w0120_0001) w0120_0002) w0120_0003) w0120_0004) w0120_0005) w0120_0006) w0120_0007) w0120_0008) w0120_0009) w0120_0010) w0120_0011) w0120_0012) w0120_0013) w0120_0014)

private theorem w0124_0000_piece0 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 0=true := by decide +kernel
private theorem w0124_0000_piece1 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 1=true := by decide +kernel
private theorem w0124_0000_piece2 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 2=true := by decide +kernel
private theorem w0124_0000_piece3 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 3=true := by decide +kernel
private theorem w0124_0000 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0124_0000_piece0 w0124_0000_piece1) (join_windows (step := 24) (j := 1) w0124_0000_piece2 w0124_0000_piece3))

private theorem w0124_0001_piece4 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 4=true := by decide +kernel
private theorem w0124_0001_piece5 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 5=true := by decide +kernel
private theorem w0124_0001_piece6 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 6=true := by decide +kernel
private theorem w0124_0001_piece7 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 7=true := by decide +kernel
private theorem w0124_0001 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0124_0001_piece4 w0124_0001_piece5) (join_windows (step := 24) (j := 3) w0124_0001_piece6 w0124_0001_piece7))

private theorem w0124_0002_piece8 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 8=true := by decide +kernel
private theorem w0124_0002_piece9 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 9=true := by decide +kernel
private theorem w0124_0002_piece10 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 10=true := by decide +kernel
private theorem w0124_0002_piece11 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 11=true := by decide +kernel
private theorem w0124_0002 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0124_0002_piece8 w0124_0002_piece9) (join_windows (step := 24) (j := 5) w0124_0002_piece10 w0124_0002_piece11))

private theorem w0124_0003_piece12 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 12=true := by decide +kernel
private theorem w0124_0003_piece13 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 13=true := by decide +kernel
private theorem w0124_0003_piece14 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 14=true := by decide +kernel
private theorem w0124_0003_piece15 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 15=true := by decide +kernel
private theorem w0124_0003 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0124_0003_piece12 w0124_0003_piece13) (join_windows (step := 24) (j := 7) w0124_0003_piece14 w0124_0003_piece15))

private theorem w0124_0004_piece16 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 16=true := by decide +kernel
private theorem w0124_0004_piece17 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 17=true := by decide +kernel
private theorem w0124_0004_piece18 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 18=true := by decide +kernel
private theorem w0124_0004_piece19 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 19=true := by decide +kernel
private theorem w0124_0004 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0124_0004_piece16 w0124_0004_piece17) (join_windows (step := 24) (j := 9) w0124_0004_piece18 w0124_0004_piece19))

private theorem w0124_0005_piece20 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 20=true := by decide +kernel
private theorem w0124_0005_piece21 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 21=true := by decide +kernel
private theorem w0124_0005_piece22 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 22=true := by decide +kernel
private theorem w0124_0005_piece23 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 23=true := by decide +kernel
private theorem w0124_0005 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0124_0005_piece20 w0124_0005_piece21) (join_windows (step := 24) (j := 11) w0124_0005_piece22 w0124_0005_piece23))

private theorem w0124_0006_piece24 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 24=true := by decide +kernel
private theorem w0124_0006_piece25 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 25=true := by decide +kernel
private theorem w0124_0006_piece26 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 26=true := by decide +kernel
private theorem w0124_0006_piece27 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 27=true := by decide +kernel
private theorem w0124_0006 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0124_0006_piece24 w0124_0006_piece25) (join_windows (step := 24) (j := 13) w0124_0006_piece26 w0124_0006_piece27))

private theorem w0124_0007_piece28 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 28=true := by decide +kernel
private theorem w0124_0007_piece29 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 29=true := by decide +kernel
private theorem w0124_0007_piece30 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 30=true := by decide +kernel
private theorem w0124_0007_piece31 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 31=true := by decide +kernel
private theorem w0124_0007 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0124_0007_piece28 w0124_0007_piece29) (join_windows (step := 24) (j := 15) w0124_0007_piece30 w0124_0007_piece31))

private theorem w0124_0008_piece32 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 32=true := by decide +kernel
private theorem w0124_0008_piece33 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 33=true := by decide +kernel
private theorem w0124_0008_piece34 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 34=true := by decide +kernel
private theorem w0124_0008_piece35 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 35=true := by decide +kernel
private theorem w0124_0008 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0124_0008_piece32 w0124_0008_piece33) (join_windows (step := 24) (j := 17) w0124_0008_piece34 w0124_0008_piece35))

private theorem w0124_0009_piece36 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 36=true := by decide +kernel
private theorem w0124_0009_piece37 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 37=true := by decide +kernel
private theorem w0124_0009_piece38 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 38=true := by decide +kernel
private theorem w0124_0009_piece39 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 39=true := by decide +kernel
private theorem w0124_0009 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0124_0009_piece36 w0124_0009_piece37) (join_windows (step := 24) (j := 19) w0124_0009_piece38 w0124_0009_piece39))

private theorem w0124_0010_piece40 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 40=true := by decide +kernel
private theorem w0124_0010_piece41 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 41=true := by decide +kernel
private theorem w0124_0010_piece42 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 42=true := by decide +kernel
private theorem w0124_0010_piece43 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 43=true := by decide +kernel
private theorem w0124_0010 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0124_0010_piece40 w0124_0010_piece41) (join_windows (step := 24) (j := 21) w0124_0010_piece42 w0124_0010_piece43))

private theorem w0124_0011_piece44 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 44=true := by decide +kernel
private theorem w0124_0011_piece45 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 45=true := by decide +kernel
private theorem w0124_0011_piece46 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 46=true := by decide +kernel
private theorem w0124_0011_piece47 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 47=true := by decide +kernel
private theorem w0124_0011 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0124_0011_piece44 w0124_0011_piece45) (join_windows (step := 24) (j := 23) w0124_0011_piece46 w0124_0011_piece47))

private theorem w0124_0012_piece48 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 48=true := by decide +kernel
private theorem w0124_0012_piece49 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 49=true := by decide +kernel
private theorem w0124_0012_piece50 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 50=true := by decide +kernel
private theorem w0124_0012_piece51 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 51=true := by decide +kernel
private theorem w0124_0012 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0124_0012_piece48 w0124_0012_piece49) (join_windows (step := 24) (j := 25) w0124_0012_piece50 w0124_0012_piece51))

private theorem w0124_0013_piece52 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 52=true := by decide +kernel
private theorem w0124_0013_piece53 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 53=true := by decide +kernel
private theorem w0124_0013_piece54 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 54=true := by decide +kernel
private theorem w0124_0013_piece55 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 55=true := by decide +kernel
private theorem w0124_0013 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0124_0013_piece52 w0124_0013_piece53) (join_windows (step := 24) (j := 27) w0124_0013_piece54 w0124_0013_piece55))

private theorem w0124_0014_piece56 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 56=true := by decide +kernel
private theorem w0124_0014_piece57 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 57=true := by decide +kernel
private theorem w0124_0014_piece58 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 58=true := by decide +kernel
private theorem w0124_0014_piece59 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 24 59=true := by decide +kernel
private theorem w0124_0014 : Machine.window 11 0 Numbers.base0124 PriceData.ledger0124 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0124_0014_piece56 w0124_0014_piece57) (join_windows (step := 24) (j := 29) w0124_0014_piece58 w0124_0014_piece59))

theorem batch0124_0000 : Machine.batch 11 0 Numbers.base0124 PriceData.ledger0124 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0124_0000) w0124_0001) w0124_0002) w0124_0003) w0124_0004) w0124_0005) w0124_0006) w0124_0007) w0124_0008) w0124_0009) w0124_0010) w0124_0011) w0124_0012) w0124_0013) w0124_0014)

end Levine.BookPair.IntegerChecks
