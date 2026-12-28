import Levine.BookPairNumbers.Part079
import Levine.BookPairPriceData.Part079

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

private theorem w8239_0000_piece0 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 0=true := by decide +kernel
private theorem w8239_0000_piece1 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 1=true := by decide +kernel
private theorem w8239_0000 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 0=true :=
  (join_windows (step := 48) (j := 0) w8239_0000_piece0 w8239_0000_piece1)

private theorem w8239_0001_piece2 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 2=true := by decide +kernel
private theorem w8239_0001_piece3 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 3=true := by decide +kernel
private theorem w8239_0001 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 1=true :=
  (join_windows (step := 48) (j := 1) w8239_0001_piece2 w8239_0001_piece3)

private theorem w8239_0002_piece4 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 4=true := by decide +kernel
private theorem w8239_0002_piece5 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 5=true := by decide +kernel
private theorem w8239_0002 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 2=true :=
  (join_windows (step := 48) (j := 2) w8239_0002_piece4 w8239_0002_piece5)

private theorem w8239_0003_piece6 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 6=true := by decide +kernel
private theorem w8239_0003_piece7 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 7=true := by decide +kernel
private theorem w8239_0003 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 3=true :=
  (join_windows (step := 48) (j := 3) w8239_0003_piece6 w8239_0003_piece7)

private theorem w8239_0004_piece8 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 8=true := by decide +kernel
private theorem w8239_0004_piece9 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 9=true := by decide +kernel
private theorem w8239_0004 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 4=true :=
  (join_windows (step := 48) (j := 4) w8239_0004_piece8 w8239_0004_piece9)

private theorem w8239_0005_piece10 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 10=true := by decide +kernel
private theorem w8239_0005_piece11 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 11=true := by decide +kernel
private theorem w8239_0005 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 5=true :=
  (join_windows (step := 48) (j := 5) w8239_0005_piece10 w8239_0005_piece11)

private theorem w8239_0006_piece12 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 12=true := by decide +kernel
private theorem w8239_0006_piece13 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 13=true := by decide +kernel
private theorem w8239_0006 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 6=true :=
  (join_windows (step := 48) (j := 6) w8239_0006_piece12 w8239_0006_piece13)

private theorem w8239_0007_piece14 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 14=true := by decide +kernel
private theorem w8239_0007_piece15 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 15=true := by decide +kernel
private theorem w8239_0007 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 7=true :=
  (join_windows (step := 48) (j := 7) w8239_0007_piece14 w8239_0007_piece15)

private theorem w8239_0008_piece16 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 16=true := by decide +kernel
private theorem w8239_0008_piece17 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 17=true := by decide +kernel
private theorem w8239_0008 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 8=true :=
  (join_windows (step := 48) (j := 8) w8239_0008_piece16 w8239_0008_piece17)

private theorem w8239_0009_piece18 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 18=true := by decide +kernel
private theorem w8239_0009_piece19 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 19=true := by decide +kernel
private theorem w8239_0009 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 9=true :=
  (join_windows (step := 48) (j := 9) w8239_0009_piece18 w8239_0009_piece19)

private theorem w8239_0010_piece20 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 20=true := by decide +kernel
private theorem w8239_0010_piece21 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 21=true := by decide +kernel
private theorem w8239_0010 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 10=true :=
  (join_windows (step := 48) (j := 10) w8239_0010_piece20 w8239_0010_piece21)

private theorem w8239_0011_piece22 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 22=true := by decide +kernel
private theorem w8239_0011_piece23 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 48 23=true := by decide +kernel
private theorem w8239_0011 : Machine.window 8 2 Numbers.base8239 PriceData.ledger8239 96 11=true :=
  (join_windows (step := 48) (j := 11) w8239_0011_piece22 w8239_0011_piece23)

theorem batch8239_0000 : Machine.batch 8 2 Numbers.base8239 PriceData.ledger8239 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8239_0000) w8239_0001) w8239_0002) w8239_0003) w8239_0004) w8239_0005) w8239_0006) w8239_0007) w8239_0008) w8239_0009) w8239_0010) w8239_0011)

private theorem w8236_0000_piece0 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 0=true := by decide +kernel
private theorem w8236_0000_piece1 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 1=true := by decide +kernel
private theorem w8236_0000 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 0=true :=
  (join_windows (step := 48) (j := 0) w8236_0000_piece0 w8236_0000_piece1)

private theorem w8236_0001_piece2 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 2=true := by decide +kernel
private theorem w8236_0001_piece3 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 3=true := by decide +kernel
private theorem w8236_0001 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 1=true :=
  (join_windows (step := 48) (j := 1) w8236_0001_piece2 w8236_0001_piece3)

private theorem w8236_0002_piece4 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 4=true := by decide +kernel
private theorem w8236_0002_piece5 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 5=true := by decide +kernel
private theorem w8236_0002 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 2=true :=
  (join_windows (step := 48) (j := 2) w8236_0002_piece4 w8236_0002_piece5)

private theorem w8236_0003_piece6 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 6=true := by decide +kernel
private theorem w8236_0003_piece7 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 7=true := by decide +kernel
private theorem w8236_0003 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 3=true :=
  (join_windows (step := 48) (j := 3) w8236_0003_piece6 w8236_0003_piece7)

private theorem w8236_0004_piece8 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 8=true := by decide +kernel
private theorem w8236_0004_piece9 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 9=true := by decide +kernel
private theorem w8236_0004 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 4=true :=
  (join_windows (step := 48) (j := 4) w8236_0004_piece8 w8236_0004_piece9)

private theorem w8236_0005_piece10 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 10=true := by decide +kernel
private theorem w8236_0005_piece11 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 11=true := by decide +kernel
private theorem w8236_0005 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 5=true :=
  (join_windows (step := 48) (j := 5) w8236_0005_piece10 w8236_0005_piece11)

private theorem w8236_0006_piece12 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 12=true := by decide +kernel
private theorem w8236_0006_piece13 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 13=true := by decide +kernel
private theorem w8236_0006 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 6=true :=
  (join_windows (step := 48) (j := 6) w8236_0006_piece12 w8236_0006_piece13)

private theorem w8236_0007_piece14 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 14=true := by decide +kernel
private theorem w8236_0007_piece15 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 15=true := by decide +kernel
private theorem w8236_0007 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 7=true :=
  (join_windows (step := 48) (j := 7) w8236_0007_piece14 w8236_0007_piece15)

private theorem w8236_0008_piece16 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 16=true := by decide +kernel
private theorem w8236_0008_piece17 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 17=true := by decide +kernel
private theorem w8236_0008 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 8=true :=
  (join_windows (step := 48) (j := 8) w8236_0008_piece16 w8236_0008_piece17)

private theorem w8236_0009_piece18 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 18=true := by decide +kernel
private theorem w8236_0009_piece19 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 19=true := by decide +kernel
private theorem w8236_0009 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 9=true :=
  (join_windows (step := 48) (j := 9) w8236_0009_piece18 w8236_0009_piece19)

private theorem w8236_0010_piece20 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 20=true := by decide +kernel
private theorem w8236_0010_piece21 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 21=true := by decide +kernel
private theorem w8236_0010 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 10=true :=
  (join_windows (step := 48) (j := 10) w8236_0010_piece20 w8236_0010_piece21)

private theorem w8236_0011_piece22 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 22=true := by decide +kernel
private theorem w8236_0011_piece23 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 23=true := by decide +kernel
private theorem w8236_0011 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 11=true :=
  (join_windows (step := 48) (j := 11) w8236_0011_piece22 w8236_0011_piece23)

private theorem w8236_0012_piece24 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 24=true := by decide +kernel
private theorem w8236_0012_piece25 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 25=true := by decide +kernel
private theorem w8236_0012 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 12=true :=
  (join_windows (step := 48) (j := 12) w8236_0012_piece24 w8236_0012_piece25)

private theorem w8236_0013_piece26 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 26=true := by decide +kernel
private theorem w8236_0013_piece27 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 48 27=true := by decide +kernel
private theorem w8236_0013 : Machine.window 8 2 Numbers.base8236 PriceData.ledger8236 96 13=true :=
  (join_windows (step := 48) (j := 13) w8236_0013_piece26 w8236_0013_piece27)

theorem batch8236_0000 : Machine.batch 8 2 Numbers.base8236 PriceData.ledger8236 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8236_0000) w8236_0001) w8236_0002) w8236_0003) w8236_0004) w8236_0005) w8236_0006) w8236_0007) w8236_0008) w8236_0009) w8236_0010) w8236_0011) w8236_0012) w8236_0013)

private theorem w8235_0000_piece0 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 0=true := by decide +kernel
private theorem w8235_0000_piece1 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 1=true := by decide +kernel
private theorem w8235_0000 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 0=true :=
  (join_windows (step := 48) (j := 0) w8235_0000_piece0 w8235_0000_piece1)

private theorem w8235_0001_piece2 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 2=true := by decide +kernel
private theorem w8235_0001_piece3 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 3=true := by decide +kernel
private theorem w8235_0001 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 1=true :=
  (join_windows (step := 48) (j := 1) w8235_0001_piece2 w8235_0001_piece3)

private theorem w8235_0002_piece4 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 4=true := by decide +kernel
private theorem w8235_0002_piece5 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 5=true := by decide +kernel
private theorem w8235_0002 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 2=true :=
  (join_windows (step := 48) (j := 2) w8235_0002_piece4 w8235_0002_piece5)

private theorem w8235_0003_piece6 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 6=true := by decide +kernel
private theorem w8235_0003_piece7 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 7=true := by decide +kernel
private theorem w8235_0003 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 3=true :=
  (join_windows (step := 48) (j := 3) w8235_0003_piece6 w8235_0003_piece7)

private theorem w8235_0004_piece8 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 8=true := by decide +kernel
private theorem w8235_0004_piece9 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 9=true := by decide +kernel
private theorem w8235_0004 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 4=true :=
  (join_windows (step := 48) (j := 4) w8235_0004_piece8 w8235_0004_piece9)

private theorem w8235_0005_piece10 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 10=true := by decide +kernel
private theorem w8235_0005_piece11 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 11=true := by decide +kernel
private theorem w8235_0005 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 5=true :=
  (join_windows (step := 48) (j := 5) w8235_0005_piece10 w8235_0005_piece11)

private theorem w8235_0006_piece12 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 12=true := by decide +kernel
private theorem w8235_0006_piece13 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 13=true := by decide +kernel
private theorem w8235_0006 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 6=true :=
  (join_windows (step := 48) (j := 6) w8235_0006_piece12 w8235_0006_piece13)

private theorem w8235_0007_piece14 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 14=true := by decide +kernel
private theorem w8235_0007_piece15 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 15=true := by decide +kernel
private theorem w8235_0007 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 7=true :=
  (join_windows (step := 48) (j := 7) w8235_0007_piece14 w8235_0007_piece15)

private theorem w8235_0008_piece16 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 16=true := by decide +kernel
private theorem w8235_0008_piece17 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 17=true := by decide +kernel
private theorem w8235_0008 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 8=true :=
  (join_windows (step := 48) (j := 8) w8235_0008_piece16 w8235_0008_piece17)

private theorem w8235_0009_piece18 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 18=true := by decide +kernel
private theorem w8235_0009_piece19 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 19=true := by decide +kernel
private theorem w8235_0009 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 9=true :=
  (join_windows (step := 48) (j := 9) w8235_0009_piece18 w8235_0009_piece19)

private theorem w8235_0010_piece20 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 20=true := by decide +kernel
private theorem w8235_0010_piece21 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 21=true := by decide +kernel
private theorem w8235_0010 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 10=true :=
  (join_windows (step := 48) (j := 10) w8235_0010_piece20 w8235_0010_piece21)

private theorem w8235_0011_piece22 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 22=true := by decide +kernel
private theorem w8235_0011_piece23 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 23=true := by decide +kernel
private theorem w8235_0011 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 11=true :=
  (join_windows (step := 48) (j := 11) w8235_0011_piece22 w8235_0011_piece23)

private theorem w8235_0012_piece24 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 24=true := by decide +kernel
private theorem w8235_0012_piece25 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 25=true := by decide +kernel
private theorem w8235_0012 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 12=true :=
  (join_windows (step := 48) (j := 12) w8235_0012_piece24 w8235_0012_piece25)

private theorem w8235_0013_piece26 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 26=true := by decide +kernel
private theorem w8235_0013_piece27 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 27=true := by decide +kernel
private theorem w8235_0013 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 13=true :=
  (join_windows (step := 48) (j := 13) w8235_0013_piece26 w8235_0013_piece27)

private theorem w8235_0014_piece28 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 28=true := by decide +kernel
private theorem w8235_0014_piece29 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 29=true := by decide +kernel
private theorem w8235_0014 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 14=true :=
  (join_windows (step := 48) (j := 14) w8235_0014_piece28 w8235_0014_piece29)

private theorem w8235_0015_piece30 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 30=true := by decide +kernel
private theorem w8235_0015_piece31 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 31=true := by decide +kernel
private theorem w8235_0015 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 15=true :=
  (join_windows (step := 48) (j := 15) w8235_0015_piece30 w8235_0015_piece31)

private theorem w8235_0016_piece32 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 32=true := by decide +kernel
private theorem w8235_0016_piece33 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 33=true := by decide +kernel
private theorem w8235_0016 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 16=true :=
  (join_windows (step := 48) (j := 16) w8235_0016_piece32 w8235_0016_piece33)

private theorem w8235_0017_piece34 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 34=true := by decide +kernel
private theorem w8235_0017_piece35 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 35=true := by decide +kernel
private theorem w8235_0017 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 17=true :=
  (join_windows (step := 48) (j := 17) w8235_0017_piece34 w8235_0017_piece35)

private theorem w8235_0018_piece36 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 36=true := by decide +kernel
private theorem w8235_0018_piece37 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 37=true := by decide +kernel
private theorem w8235_0018 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 18=true :=
  (join_windows (step := 48) (j := 18) w8235_0018_piece36 w8235_0018_piece37)

private theorem w8235_0019_piece38 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 38=true := by decide +kernel
private theorem w8235_0019_piece39 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 48 39=true := by decide +kernel
private theorem w8235_0019 : Machine.window 8 2 Numbers.base8235 PriceData.ledger8235 96 19=true :=
  (join_windows (step := 48) (j := 19) w8235_0019_piece38 w8235_0019_piece39)

theorem batch8235_0000 : Machine.batch 8 2 Numbers.base8235 PriceData.ledger8235 96 0 20=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8235_0000) w8235_0001) w8235_0002) w8235_0003) w8235_0004) w8235_0005) w8235_0006) w8235_0007) w8235_0008) w8235_0009) w8235_0010) w8235_0011) w8235_0012) w8235_0013) w8235_0014) w8235_0015) w8235_0016) w8235_0017) w8235_0018) w8235_0019)

private theorem w8238_0000_piece0 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 0=true := by decide +kernel
private theorem w8238_0000_piece1 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 1=true := by decide +kernel
private theorem w8238_0000 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 0=true :=
  (join_windows (step := 48) (j := 0) w8238_0000_piece0 w8238_0000_piece1)

private theorem w8238_0001_piece2 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 2=true := by decide +kernel
private theorem w8238_0001_piece3 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 3=true := by decide +kernel
private theorem w8238_0001 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 1=true :=
  (join_windows (step := 48) (j := 1) w8238_0001_piece2 w8238_0001_piece3)

private theorem w8238_0002_piece4 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 4=true := by decide +kernel
private theorem w8238_0002_piece5 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 5=true := by decide +kernel
private theorem w8238_0002 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 2=true :=
  (join_windows (step := 48) (j := 2) w8238_0002_piece4 w8238_0002_piece5)

private theorem w8238_0003_piece6 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 6=true := by decide +kernel
private theorem w8238_0003_piece7 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 7=true := by decide +kernel
private theorem w8238_0003 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 3=true :=
  (join_windows (step := 48) (j := 3) w8238_0003_piece6 w8238_0003_piece7)

private theorem w8238_0004_piece8 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 8=true := by decide +kernel
private theorem w8238_0004_piece9 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 9=true := by decide +kernel
private theorem w8238_0004 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 4=true :=
  (join_windows (step := 48) (j := 4) w8238_0004_piece8 w8238_0004_piece9)

private theorem w8238_0005_piece10 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 10=true := by decide +kernel
private theorem w8238_0005_piece11 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 11=true := by decide +kernel
private theorem w8238_0005 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 5=true :=
  (join_windows (step := 48) (j := 5) w8238_0005_piece10 w8238_0005_piece11)

private theorem w8238_0006_piece12 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 12=true := by decide +kernel
private theorem w8238_0006_piece13 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 13=true := by decide +kernel
private theorem w8238_0006 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 6=true :=
  (join_windows (step := 48) (j := 6) w8238_0006_piece12 w8238_0006_piece13)

private theorem w8238_0007_piece14 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 14=true := by decide +kernel
private theorem w8238_0007_piece15 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 15=true := by decide +kernel
private theorem w8238_0007 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 7=true :=
  (join_windows (step := 48) (j := 7) w8238_0007_piece14 w8238_0007_piece15)

private theorem w8238_0008_piece16 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 16=true := by decide +kernel
private theorem w8238_0008_piece17 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 17=true := by decide +kernel
private theorem w8238_0008 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 8=true :=
  (join_windows (step := 48) (j := 8) w8238_0008_piece16 w8238_0008_piece17)

private theorem w8238_0009_piece18 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 18=true := by decide +kernel
private theorem w8238_0009_piece19 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 19=true := by decide +kernel
private theorem w8238_0009 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 9=true :=
  (join_windows (step := 48) (j := 9) w8238_0009_piece18 w8238_0009_piece19)

private theorem w8238_0010_piece20 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 20=true := by decide +kernel
private theorem w8238_0010_piece21 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 21=true := by decide +kernel
private theorem w8238_0010 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 10=true :=
  (join_windows (step := 48) (j := 10) w8238_0010_piece20 w8238_0010_piece21)

private theorem w8238_0011_piece22 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 22=true := by decide +kernel
private theorem w8238_0011_piece23 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 23=true := by decide +kernel
private theorem w8238_0011 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 11=true :=
  (join_windows (step := 48) (j := 11) w8238_0011_piece22 w8238_0011_piece23)

private theorem w8238_0012_piece24 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 24=true := by decide +kernel
private theorem w8238_0012_piece25 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 25=true := by decide +kernel
private theorem w8238_0012 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 12=true :=
  (join_windows (step := 48) (j := 12) w8238_0012_piece24 w8238_0012_piece25)

private theorem w8238_0013_piece26 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 26=true := by decide +kernel
private theorem w8238_0013_piece27 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 27=true := by decide +kernel
private theorem w8238_0013 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 13=true :=
  (join_windows (step := 48) (j := 13) w8238_0013_piece26 w8238_0013_piece27)

private theorem w8238_0014_piece28 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 28=true := by decide +kernel
private theorem w8238_0014_piece29 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 29=true := by decide +kernel
private theorem w8238_0014 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 14=true :=
  (join_windows (step := 48) (j := 14) w8238_0014_piece28 w8238_0014_piece29)

private theorem w8238_0015_piece30 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 30=true := by decide +kernel
private theorem w8238_0015_piece31 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 31=true := by decide +kernel
private theorem w8238_0015 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 15=true :=
  (join_windows (step := 48) (j := 15) w8238_0015_piece30 w8238_0015_piece31)

private theorem w8238_0016_piece32 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 32=true := by decide +kernel
private theorem w8238_0016_piece33 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 33=true := by decide +kernel
private theorem w8238_0016 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 16=true :=
  (join_windows (step := 48) (j := 16) w8238_0016_piece32 w8238_0016_piece33)

private theorem w8238_0017_piece34 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 34=true := by decide +kernel
private theorem w8238_0017_piece35 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 35=true := by decide +kernel
private theorem w8238_0017 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 17=true :=
  (join_windows (step := 48) (j := 17) w8238_0017_piece34 w8238_0017_piece35)

private theorem w8238_0018_piece36 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 36=true := by decide +kernel
private theorem w8238_0018_piece37 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 37=true := by decide +kernel
private theorem w8238_0018 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 18=true :=
  (join_windows (step := 48) (j := 18) w8238_0018_piece36 w8238_0018_piece37)

private theorem w8238_0019_piece38 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 38=true := by decide +kernel
private theorem w8238_0019_piece39 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 39=true := by decide +kernel
private theorem w8238_0019 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 19=true :=
  (join_windows (step := 48) (j := 19) w8238_0019_piece38 w8238_0019_piece39)

private theorem w8238_0020_piece40 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 40=true := by decide +kernel
private theorem w8238_0020_piece41 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 48 41=true := by decide +kernel
private theorem w8238_0020 : Machine.window 9 2 Numbers.base8238 PriceData.ledger8238 96 20=true :=
  (join_windows (step := 48) (j := 20) w8238_0020_piece40 w8238_0020_piece41)

theorem batch8238_0000 : Machine.batch 9 2 Numbers.base8238 PriceData.ledger8238 96 0 21=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8238_0000) w8238_0001) w8238_0002) w8238_0003) w8238_0004) w8238_0005) w8238_0006) w8238_0007) w8238_0008) w8238_0009) w8238_0010) w8238_0011) w8238_0012) w8238_0013) w8238_0014) w8238_0015) w8238_0016) w8238_0017) w8238_0018) w8238_0019) w8238_0020)

end Levine.BookPair.IntegerChecks
