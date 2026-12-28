import Levine.BookPairNumbers.Part032
import Levine.BookPairPriceData.Part032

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

private theorem w0241_0000_piece0 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 0=true := by decide +kernel
private theorem w0241_0000_piece1 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 1=true := by decide +kernel
private theorem w0241_0000 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 0=true :=
  (join_windows (step := 48) (j := 0) w0241_0000_piece0 w0241_0000_piece1)

private theorem w0241_0001_piece2 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 2=true := by decide +kernel
private theorem w0241_0001_piece3 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 3=true := by decide +kernel
private theorem w0241_0001 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 1=true :=
  (join_windows (step := 48) (j := 1) w0241_0001_piece2 w0241_0001_piece3)

private theorem w0241_0002_piece4 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 4=true := by decide +kernel
private theorem w0241_0002_piece5 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 5=true := by decide +kernel
private theorem w0241_0002 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 2=true :=
  (join_windows (step := 48) (j := 2) w0241_0002_piece4 w0241_0002_piece5)

private theorem w0241_0003_piece6 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 6=true := by decide +kernel
private theorem w0241_0003_piece7 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 7=true := by decide +kernel
private theorem w0241_0003 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 3=true :=
  (join_windows (step := 48) (j := 3) w0241_0003_piece6 w0241_0003_piece7)

private theorem w0241_0004_piece8 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 8=true := by decide +kernel
private theorem w0241_0004_piece9 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 9=true := by decide +kernel
private theorem w0241_0004 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 4=true :=
  (join_windows (step := 48) (j := 4) w0241_0004_piece8 w0241_0004_piece9)

private theorem w0241_0005_piece10 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 10=true := by decide +kernel
private theorem w0241_0005_piece11 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 11=true := by decide +kernel
private theorem w0241_0005 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 5=true :=
  (join_windows (step := 48) (j := 5) w0241_0005_piece10 w0241_0005_piece11)

private theorem w0241_0006_piece12 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 12=true := by decide +kernel
private theorem w0241_0006_piece13 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 13=true := by decide +kernel
private theorem w0241_0006 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 6=true :=
  (join_windows (step := 48) (j := 6) w0241_0006_piece12 w0241_0006_piece13)

private theorem w0241_0007_piece14 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 14=true := by decide +kernel
private theorem w0241_0007_piece15 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 15=true := by decide +kernel
private theorem w0241_0007 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 7=true :=
  (join_windows (step := 48) (j := 7) w0241_0007_piece14 w0241_0007_piece15)

private theorem w0241_0008_piece16 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 16=true := by decide +kernel
private theorem w0241_0008_piece17 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 48 17=true := by decide +kernel
private theorem w0241_0008 : Machine.window 9 0 Numbers.base0241 PriceData.ledger0241 96 8=true :=
  (join_windows (step := 48) (j := 8) w0241_0008_piece16 w0241_0008_piece17)

theorem batch0241_0000 : Machine.batch 9 0 Numbers.base0241 PriceData.ledger0241 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0241_0000) w0241_0001) w0241_0002) w0241_0003) w0241_0004) w0241_0005) w0241_0006) w0241_0007) w0241_0008)

private theorem w0262_0000_piece0 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 0=true := by decide +kernel
private theorem w0262_0000_piece1 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 1=true := by decide +kernel
private theorem w0262_0000 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 0=true :=
  (join_windows (step := 48) (j := 0) w0262_0000_piece0 w0262_0000_piece1)

private theorem w0262_0001_piece2 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 2=true := by decide +kernel
private theorem w0262_0001_piece3 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 3=true := by decide +kernel
private theorem w0262_0001 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 1=true :=
  (join_windows (step := 48) (j := 1) w0262_0001_piece2 w0262_0001_piece3)

private theorem w0262_0002_piece4 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 4=true := by decide +kernel
private theorem w0262_0002_piece5 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 5=true := by decide +kernel
private theorem w0262_0002 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 2=true :=
  (join_windows (step := 48) (j := 2) w0262_0002_piece4 w0262_0002_piece5)

private theorem w0262_0003_piece6 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 6=true := by decide +kernel
private theorem w0262_0003_piece7 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 7=true := by decide +kernel
private theorem w0262_0003 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 3=true :=
  (join_windows (step := 48) (j := 3) w0262_0003_piece6 w0262_0003_piece7)

private theorem w0262_0004_piece8 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 8=true := by decide +kernel
private theorem w0262_0004_piece9 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 9=true := by decide +kernel
private theorem w0262_0004 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 4=true :=
  (join_windows (step := 48) (j := 4) w0262_0004_piece8 w0262_0004_piece9)

private theorem w0262_0005_piece10 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 10=true := by decide +kernel
private theorem w0262_0005_piece11 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 11=true := by decide +kernel
private theorem w0262_0005 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 5=true :=
  (join_windows (step := 48) (j := 5) w0262_0005_piece10 w0262_0005_piece11)

private theorem w0262_0006_piece12 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 12=true := by decide +kernel
private theorem w0262_0006_piece13 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 13=true := by decide +kernel
private theorem w0262_0006 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 6=true :=
  (join_windows (step := 48) (j := 6) w0262_0006_piece12 w0262_0006_piece13)

private theorem w0262_0007_piece14 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 14=true := by decide +kernel
private theorem w0262_0007_piece15 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 15=true := by decide +kernel
private theorem w0262_0007 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 7=true :=
  (join_windows (step := 48) (j := 7) w0262_0007_piece14 w0262_0007_piece15)

private theorem w0262_0008_piece16 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 16=true := by decide +kernel
private theorem w0262_0008_piece17 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 48 17=true := by decide +kernel
private theorem w0262_0008 : Machine.window 9 0 Numbers.base0262 PriceData.ledger0262 96 8=true :=
  (join_windows (step := 48) (j := 8) w0262_0008_piece16 w0262_0008_piece17)

theorem batch0262_0000 : Machine.batch 9 0 Numbers.base0262 PriceData.ledger0262 96 0 9=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0262_0000) w0262_0001) w0262_0002) w0262_0003) w0262_0004) w0262_0005) w0262_0006) w0262_0007) w0262_0008)

private theorem w0240_0000_piece0 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 0=true := by decide +kernel
private theorem w0240_0000_piece1 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 1=true := by decide +kernel
private theorem w0240_0000 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 0=true :=
  (join_windows (step := 48) (j := 0) w0240_0000_piece0 w0240_0000_piece1)

private theorem w0240_0001_piece2 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 2=true := by decide +kernel
private theorem w0240_0001_piece3 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 3=true := by decide +kernel
private theorem w0240_0001 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 1=true :=
  (join_windows (step := 48) (j := 1) w0240_0001_piece2 w0240_0001_piece3)

private theorem w0240_0002_piece4 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 4=true := by decide +kernel
private theorem w0240_0002_piece5 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 5=true := by decide +kernel
private theorem w0240_0002 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 2=true :=
  (join_windows (step := 48) (j := 2) w0240_0002_piece4 w0240_0002_piece5)

private theorem w0240_0003_piece6 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 6=true := by decide +kernel
private theorem w0240_0003_piece7 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 7=true := by decide +kernel
private theorem w0240_0003 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 3=true :=
  (join_windows (step := 48) (j := 3) w0240_0003_piece6 w0240_0003_piece7)

private theorem w0240_0004_piece8 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 8=true := by decide +kernel
private theorem w0240_0004_piece9 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 9=true := by decide +kernel
private theorem w0240_0004 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 4=true :=
  (join_windows (step := 48) (j := 4) w0240_0004_piece8 w0240_0004_piece9)

private theorem w0240_0005_piece10 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 10=true := by decide +kernel
private theorem w0240_0005_piece11 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 11=true := by decide +kernel
private theorem w0240_0005 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 5=true :=
  (join_windows (step := 48) (j := 5) w0240_0005_piece10 w0240_0005_piece11)

private theorem w0240_0006_piece12 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 12=true := by decide +kernel
private theorem w0240_0006_piece13 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 13=true := by decide +kernel
private theorem w0240_0006 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 6=true :=
  (join_windows (step := 48) (j := 6) w0240_0006_piece12 w0240_0006_piece13)

private theorem w0240_0007_piece14 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 14=true := by decide +kernel
private theorem w0240_0007_piece15 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 15=true := by decide +kernel
private theorem w0240_0007 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 7=true :=
  (join_windows (step := 48) (j := 7) w0240_0007_piece14 w0240_0007_piece15)

private theorem w0240_0008_piece16 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 16=true := by decide +kernel
private theorem w0240_0008_piece17 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 17=true := by decide +kernel
private theorem w0240_0008 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 8=true :=
  (join_windows (step := 48) (j := 8) w0240_0008_piece16 w0240_0008_piece17)

private theorem w0240_0009_piece18 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 18=true := by decide +kernel
private theorem w0240_0009_piece19 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 19=true := by decide +kernel
private theorem w0240_0009 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 9=true :=
  (join_windows (step := 48) (j := 9) w0240_0009_piece18 w0240_0009_piece19)

private theorem w0240_0010_piece20 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 20=true := by decide +kernel
private theorem w0240_0010_piece21 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 21=true := by decide +kernel
private theorem w0240_0010 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 10=true :=
  (join_windows (step := 48) (j := 10) w0240_0010_piece20 w0240_0010_piece21)

private theorem w0240_0011_piece22 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 22=true := by decide +kernel
private theorem w0240_0011_piece23 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 23=true := by decide +kernel
private theorem w0240_0011 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 11=true :=
  (join_windows (step := 48) (j := 11) w0240_0011_piece22 w0240_0011_piece23)

private theorem w0240_0012_piece24 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 24=true := by decide +kernel
private theorem w0240_0012_piece25 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 25=true := by decide +kernel
private theorem w0240_0012 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 12=true :=
  (join_windows (step := 48) (j := 12) w0240_0012_piece24 w0240_0012_piece25)

private theorem w0240_0013_piece26 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 26=true := by decide +kernel
private theorem w0240_0013_piece27 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 27=true := by decide +kernel
private theorem w0240_0013 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 13=true :=
  (join_windows (step := 48) (j := 13) w0240_0013_piece26 w0240_0013_piece27)

private theorem w0240_0014_piece28 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 28=true := by decide +kernel
private theorem w0240_0014_piece29 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 29=true := by decide +kernel
private theorem w0240_0014 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 14=true :=
  (join_windows (step := 48) (j := 14) w0240_0014_piece28 w0240_0014_piece29)

private theorem w0240_0015_piece30 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 30=true := by decide +kernel
private theorem w0240_0015_piece31 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 31=true := by decide +kernel
private theorem w0240_0015 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 15=true :=
  (join_windows (step := 48) (j := 15) w0240_0015_piece30 w0240_0015_piece31)

private theorem w0240_0016_piece32 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 32=true := by decide +kernel
private theorem w0240_0016_piece33 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 33=true := by decide +kernel
private theorem w0240_0016 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 16=true :=
  (join_windows (step := 48) (j := 16) w0240_0016_piece32 w0240_0016_piece33)

private theorem w0240_0017_piece34 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 34=true := by decide +kernel
private theorem w0240_0017_piece35 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 35=true := by decide +kernel
private theorem w0240_0017 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 17=true :=
  (join_windows (step := 48) (j := 17) w0240_0017_piece34 w0240_0017_piece35)

private theorem w0240_0018_piece36 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 36=true := by decide +kernel
private theorem w0240_0018_piece37 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 37=true := by decide +kernel
private theorem w0240_0018 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 18=true :=
  (join_windows (step := 48) (j := 18) w0240_0018_piece36 w0240_0018_piece37)

private theorem w0240_0019_piece38 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 38=true := by decide +kernel
private theorem w0240_0019_piece39 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 39=true := by decide +kernel
private theorem w0240_0019 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 19=true :=
  (join_windows (step := 48) (j := 19) w0240_0019_piece38 w0240_0019_piece39)

private theorem w0240_0020_piece40 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 40=true := by decide +kernel
private theorem w0240_0020_piece41 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 41=true := by decide +kernel
private theorem w0240_0020 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 20=true :=
  (join_windows (step := 48) (j := 20) w0240_0020_piece40 w0240_0020_piece41)

private theorem w0240_0021_piece42 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 42=true := by decide +kernel
private theorem w0240_0021_piece43 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 48 43=true := by decide +kernel
private theorem w0240_0021 : Machine.window 8 0 Numbers.base0240 PriceData.ledger0240 96 21=true :=
  (join_windows (step := 48) (j := 21) w0240_0021_piece42 w0240_0021_piece43)

theorem batch0240_0000 : Machine.batch 8 0 Numbers.base0240 PriceData.ledger0240 96 0 22=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0240_0000) w0240_0001) w0240_0002) w0240_0003) w0240_0004) w0240_0005) w0240_0006) w0240_0007) w0240_0008) w0240_0009) w0240_0010) w0240_0011) w0240_0012) w0240_0013) w0240_0014) w0240_0015) w0240_0016) w0240_0017) w0240_0018) w0240_0019) w0240_0020) w0240_0021)

private theorem w0254_0000_piece0 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 0=true := by decide +kernel
private theorem w0254_0000_piece1 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 1=true := by decide +kernel
private theorem w0254_0000 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 0=true :=
  (join_windows (step := 48) (j := 0) w0254_0000_piece0 w0254_0000_piece1)

private theorem w0254_0001_piece2 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 2=true := by decide +kernel
private theorem w0254_0001_piece3 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 3=true := by decide +kernel
private theorem w0254_0001 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 1=true :=
  (join_windows (step := 48) (j := 1) w0254_0001_piece2 w0254_0001_piece3)

private theorem w0254_0002_piece4 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 4=true := by decide +kernel
private theorem w0254_0002_piece5 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 5=true := by decide +kernel
private theorem w0254_0002 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 2=true :=
  (join_windows (step := 48) (j := 2) w0254_0002_piece4 w0254_0002_piece5)

private theorem w0254_0003_piece6 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 6=true := by decide +kernel
private theorem w0254_0003_piece7 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 7=true := by decide +kernel
private theorem w0254_0003 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 3=true :=
  (join_windows (step := 48) (j := 3) w0254_0003_piece6 w0254_0003_piece7)

private theorem w0254_0004_piece8 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 8=true := by decide +kernel
private theorem w0254_0004_piece9 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 9=true := by decide +kernel
private theorem w0254_0004 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 4=true :=
  (join_windows (step := 48) (j := 4) w0254_0004_piece8 w0254_0004_piece9)

private theorem w0254_0005_piece10 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 10=true := by decide +kernel
private theorem w0254_0005_piece11 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 11=true := by decide +kernel
private theorem w0254_0005 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 5=true :=
  (join_windows (step := 48) (j := 5) w0254_0005_piece10 w0254_0005_piece11)

private theorem w0254_0006_piece12 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 12=true := by decide +kernel
private theorem w0254_0006_piece13 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 13=true := by decide +kernel
private theorem w0254_0006 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 6=true :=
  (join_windows (step := 48) (j := 6) w0254_0006_piece12 w0254_0006_piece13)

private theorem w0254_0007_piece14 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 14=true := by decide +kernel
private theorem w0254_0007_piece15 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 15=true := by decide +kernel
private theorem w0254_0007 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 7=true :=
  (join_windows (step := 48) (j := 7) w0254_0007_piece14 w0254_0007_piece15)

private theorem w0254_0008_piece16 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 16=true := by decide +kernel
private theorem w0254_0008_piece17 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 17=true := by decide +kernel
private theorem w0254_0008 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 8=true :=
  (join_windows (step := 48) (j := 8) w0254_0008_piece16 w0254_0008_piece17)

private theorem w0254_0009_piece18 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 18=true := by decide +kernel
private theorem w0254_0009_piece19 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 19=true := by decide +kernel
private theorem w0254_0009 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 9=true :=
  (join_windows (step := 48) (j := 9) w0254_0009_piece18 w0254_0009_piece19)

private theorem w0254_0010_piece20 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 20=true := by decide +kernel
private theorem w0254_0010_piece21 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 21=true := by decide +kernel
private theorem w0254_0010 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 10=true :=
  (join_windows (step := 48) (j := 10) w0254_0010_piece20 w0254_0010_piece21)

private theorem w0254_0011_piece22 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 22=true := by decide +kernel
private theorem w0254_0011_piece23 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 23=true := by decide +kernel
private theorem w0254_0011 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 11=true :=
  (join_windows (step := 48) (j := 11) w0254_0011_piece22 w0254_0011_piece23)

private theorem w0254_0012_piece24 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 24=true := by decide +kernel
private theorem w0254_0012_piece25 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 25=true := by decide +kernel
private theorem w0254_0012 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 12=true :=
  (join_windows (step := 48) (j := 12) w0254_0012_piece24 w0254_0012_piece25)

private theorem w0254_0013_piece26 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 26=true := by decide +kernel
private theorem w0254_0013_piece27 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 27=true := by decide +kernel
private theorem w0254_0013 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 13=true :=
  (join_windows (step := 48) (j := 13) w0254_0013_piece26 w0254_0013_piece27)

private theorem w0254_0014_piece28 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 28=true := by decide +kernel
private theorem w0254_0014_piece29 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 29=true := by decide +kernel
private theorem w0254_0014 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 14=true :=
  (join_windows (step := 48) (j := 14) w0254_0014_piece28 w0254_0014_piece29)

private theorem w0254_0015_piece30 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 30=true := by decide +kernel
private theorem w0254_0015_piece31 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 31=true := by decide +kernel
private theorem w0254_0015 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 15=true :=
  (join_windows (step := 48) (j := 15) w0254_0015_piece30 w0254_0015_piece31)

private theorem w0254_0016_piece32 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 32=true := by decide +kernel
private theorem w0254_0016_piece33 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 33=true := by decide +kernel
private theorem w0254_0016 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 16=true :=
  (join_windows (step := 48) (j := 16) w0254_0016_piece32 w0254_0016_piece33)

private theorem w0254_0017_piece34 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 34=true := by decide +kernel
private theorem w0254_0017_piece35 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 35=true := by decide +kernel
private theorem w0254_0017 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 17=true :=
  (join_windows (step := 48) (j := 17) w0254_0017_piece34 w0254_0017_piece35)

private theorem w0254_0018_piece36 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 36=true := by decide +kernel
private theorem w0254_0018_piece37 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 37=true := by decide +kernel
private theorem w0254_0018 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 18=true :=
  (join_windows (step := 48) (j := 18) w0254_0018_piece36 w0254_0018_piece37)

private theorem w0254_0019_piece38 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 38=true := by decide +kernel
private theorem w0254_0019_piece39 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 39=true := by decide +kernel
private theorem w0254_0019 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 19=true :=
  (join_windows (step := 48) (j := 19) w0254_0019_piece38 w0254_0019_piece39)

private theorem w0254_0020_piece40 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 40=true := by decide +kernel
private theorem w0254_0020_piece41 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 41=true := by decide +kernel
private theorem w0254_0020 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 20=true :=
  (join_windows (step := 48) (j := 20) w0254_0020_piece40 w0254_0020_piece41)

private theorem w0254_0021_piece42 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 42=true := by decide +kernel
private theorem w0254_0021_piece43 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 43=true := by decide +kernel
private theorem w0254_0021 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 21=true :=
  (join_windows (step := 48) (j := 21) w0254_0021_piece42 w0254_0021_piece43)

private theorem w0254_0022_piece44 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 44=true := by decide +kernel
private theorem w0254_0022_piece45 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 48 45=true := by decide +kernel
private theorem w0254_0022 : Machine.window 8 0 Numbers.base0254 PriceData.ledger0254 96 22=true :=
  (join_windows (step := 48) (j := 22) w0254_0022_piece44 w0254_0022_piece45)

theorem batch0254_0000 : Machine.batch 8 0 Numbers.base0254 PriceData.ledger0254 96 0 23=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0254_0000) w0254_0001) w0254_0002) w0254_0003) w0254_0004) w0254_0005) w0254_0006) w0254_0007) w0254_0008) w0254_0009) w0254_0010) w0254_0011) w0254_0012) w0254_0013) w0254_0014) w0254_0015) w0254_0016) w0254_0017) w0254_0018) w0254_0019) w0254_0020) w0254_0021) w0254_0022)

end Levine.BookPair.IntegerChecks
