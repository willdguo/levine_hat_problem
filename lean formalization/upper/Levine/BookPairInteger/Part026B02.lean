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

private theorem w0197_0000_piece0 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 0=true := by decide +kernel
private theorem w0197_0000_piece1 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 1=true := by decide +kernel
private theorem w0197_0000 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 0=true :=
  (join_windows (step := 48) (j := 0) w0197_0000_piece0 w0197_0000_piece1)

private theorem w0197_0001_piece2 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 2=true := by decide +kernel
private theorem w0197_0001_piece3 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 3=true := by decide +kernel
private theorem w0197_0001 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 1=true :=
  (join_windows (step := 48) (j := 1) w0197_0001_piece2 w0197_0001_piece3)

private theorem w0197_0002_piece4 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 4=true := by decide +kernel
private theorem w0197_0002_piece5 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 5=true := by decide +kernel
private theorem w0197_0002 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 2=true :=
  (join_windows (step := 48) (j := 2) w0197_0002_piece4 w0197_0002_piece5)

private theorem w0197_0003_piece6 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 6=true := by decide +kernel
private theorem w0197_0003_piece7 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 7=true := by decide +kernel
private theorem w0197_0003 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 3=true :=
  (join_windows (step := 48) (j := 3) w0197_0003_piece6 w0197_0003_piece7)

private theorem w0197_0004_piece8 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 8=true := by decide +kernel
private theorem w0197_0004_piece9 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 9=true := by decide +kernel
private theorem w0197_0004 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 4=true :=
  (join_windows (step := 48) (j := 4) w0197_0004_piece8 w0197_0004_piece9)

private theorem w0197_0005_piece10 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 10=true := by decide +kernel
private theorem w0197_0005_piece11 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 11=true := by decide +kernel
private theorem w0197_0005 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 5=true :=
  (join_windows (step := 48) (j := 5) w0197_0005_piece10 w0197_0005_piece11)

private theorem w0197_0006_piece12 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 12=true := by decide +kernel
private theorem w0197_0006_piece13 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 13=true := by decide +kernel
private theorem w0197_0006 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 6=true :=
  (join_windows (step := 48) (j := 6) w0197_0006_piece12 w0197_0006_piece13)

private theorem w0197_0007_piece14 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 14=true := by decide +kernel
private theorem w0197_0007_piece15 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 15=true := by decide +kernel
private theorem w0197_0007 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 7=true :=
  (join_windows (step := 48) (j := 7) w0197_0007_piece14 w0197_0007_piece15)

private theorem w0197_0008_piece16 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 16=true := by decide +kernel
private theorem w0197_0008_piece17 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 17=true := by decide +kernel
private theorem w0197_0008 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 8=true :=
  (join_windows (step := 48) (j := 8) w0197_0008_piece16 w0197_0008_piece17)

private theorem w0197_0009_piece18 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 18=true := by decide +kernel
private theorem w0197_0009_piece19 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 19=true := by decide +kernel
private theorem w0197_0009 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 9=true :=
  (join_windows (step := 48) (j := 9) w0197_0009_piece18 w0197_0009_piece19)

private theorem w0197_0010_piece20 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 20=true := by decide +kernel
private theorem w0197_0010_piece21 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 21=true := by decide +kernel
private theorem w0197_0010 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 10=true :=
  (join_windows (step := 48) (j := 10) w0197_0010_piece20 w0197_0010_piece21)

private theorem w0197_0011_piece22 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 22=true := by decide +kernel
private theorem w0197_0011_piece23 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 23=true := by decide +kernel
private theorem w0197_0011 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 11=true :=
  (join_windows (step := 48) (j := 11) w0197_0011_piece22 w0197_0011_piece23)

private theorem w0197_0012_piece24 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 24=true := by decide +kernel
private theorem w0197_0012_piece25 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 25=true := by decide +kernel
private theorem w0197_0012 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 12=true :=
  (join_windows (step := 48) (j := 12) w0197_0012_piece24 w0197_0012_piece25)

private theorem w0197_0013_piece26 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 26=true := by decide +kernel
private theorem w0197_0013_piece27 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 27=true := by decide +kernel
private theorem w0197_0013 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 13=true :=
  (join_windows (step := 48) (j := 13) w0197_0013_piece26 w0197_0013_piece27)

private theorem w0197_0014_piece28 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 28=true := by decide +kernel
private theorem w0197_0014_piece29 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 48 29=true := by decide +kernel
private theorem w0197_0014 : Machine.window 9 0 Numbers.base0197 PriceData.ledger0197 96 14=true :=
  (join_windows (step := 48) (j := 14) w0197_0014_piece28 w0197_0014_piece29)

theorem batch0197_0000 : Machine.batch 9 0 Numbers.base0197 PriceData.ledger0197 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0197_0000) w0197_0001) w0197_0002) w0197_0003) w0197_0004) w0197_0005) w0197_0006) w0197_0007) w0197_0008) w0197_0009) w0197_0010) w0197_0011) w0197_0012) w0197_0013) w0197_0014)

private theorem w0171_0000_piece0 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 0=true := by decide +kernel
private theorem w0171_0000_piece1 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 1=true := by decide +kernel
private theorem w0171_0000_piece2 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 2=true := by decide +kernel
private theorem w0171_0000_piece3 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 3=true := by decide +kernel
private theorem w0171_0000 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0171_0000_piece0 w0171_0000_piece1) (join_windows (step := 24) (j := 1) w0171_0000_piece2 w0171_0000_piece3))

private theorem w0171_0001_piece4 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 4=true := by decide +kernel
private theorem w0171_0001_piece5 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 5=true := by decide +kernel
private theorem w0171_0001_piece6 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 6=true := by decide +kernel
private theorem w0171_0001_piece7 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 7=true := by decide +kernel
private theorem w0171_0001 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0171_0001_piece4 w0171_0001_piece5) (join_windows (step := 24) (j := 3) w0171_0001_piece6 w0171_0001_piece7))

private theorem w0171_0002_piece8 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 8=true := by decide +kernel
private theorem w0171_0002_piece9 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 9=true := by decide +kernel
private theorem w0171_0002_piece10 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 10=true := by decide +kernel
private theorem w0171_0002_piece11 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 11=true := by decide +kernel
private theorem w0171_0002 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0171_0002_piece8 w0171_0002_piece9) (join_windows (step := 24) (j := 5) w0171_0002_piece10 w0171_0002_piece11))

private theorem w0171_0003_piece12 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 12=true := by decide +kernel
private theorem w0171_0003_piece13 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 13=true := by decide +kernel
private theorem w0171_0003_piece14 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 14=true := by decide +kernel
private theorem w0171_0003_piece15 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 15=true := by decide +kernel
private theorem w0171_0003 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0171_0003_piece12 w0171_0003_piece13) (join_windows (step := 24) (j := 7) w0171_0003_piece14 w0171_0003_piece15))

private theorem w0171_0004_piece16 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 16=true := by decide +kernel
private theorem w0171_0004_piece17 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 17=true := by decide +kernel
private theorem w0171_0004_piece18 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 18=true := by decide +kernel
private theorem w0171_0004_piece19 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 19=true := by decide +kernel
private theorem w0171_0004 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0171_0004_piece16 w0171_0004_piece17) (join_windows (step := 24) (j := 9) w0171_0004_piece18 w0171_0004_piece19))

private theorem w0171_0005_piece20 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 20=true := by decide +kernel
private theorem w0171_0005_piece21 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 21=true := by decide +kernel
private theorem w0171_0005_piece22 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 22=true := by decide +kernel
private theorem w0171_0005_piece23 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 23=true := by decide +kernel
private theorem w0171_0005 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0171_0005_piece20 w0171_0005_piece21) (join_windows (step := 24) (j := 11) w0171_0005_piece22 w0171_0005_piece23))

private theorem w0171_0006_piece24 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 24=true := by decide +kernel
private theorem w0171_0006_piece25 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 25=true := by decide +kernel
private theorem w0171_0006_piece26 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 26=true := by decide +kernel
private theorem w0171_0006_piece27 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 27=true := by decide +kernel
private theorem w0171_0006 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0171_0006_piece24 w0171_0006_piece25) (join_windows (step := 24) (j := 13) w0171_0006_piece26 w0171_0006_piece27))

private theorem w0171_0007_piece28 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 28=true := by decide +kernel
private theorem w0171_0007_piece29 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 29=true := by decide +kernel
private theorem w0171_0007_piece30 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 30=true := by decide +kernel
private theorem w0171_0007_piece31 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 31=true := by decide +kernel
private theorem w0171_0007 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0171_0007_piece28 w0171_0007_piece29) (join_windows (step := 24) (j := 15) w0171_0007_piece30 w0171_0007_piece31))

private theorem w0171_0008_piece32 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 32=true := by decide +kernel
private theorem w0171_0008_piece33 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 33=true := by decide +kernel
private theorem w0171_0008_piece34 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 34=true := by decide +kernel
private theorem w0171_0008_piece35 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 35=true := by decide +kernel
private theorem w0171_0008 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0171_0008_piece32 w0171_0008_piece33) (join_windows (step := 24) (j := 17) w0171_0008_piece34 w0171_0008_piece35))

private theorem w0171_0009_piece36 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 36=true := by decide +kernel
private theorem w0171_0009_piece37 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 37=true := by decide +kernel
private theorem w0171_0009_piece38 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 38=true := by decide +kernel
private theorem w0171_0009_piece39 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 39=true := by decide +kernel
private theorem w0171_0009 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0171_0009_piece36 w0171_0009_piece37) (join_windows (step := 24) (j := 19) w0171_0009_piece38 w0171_0009_piece39))

private theorem w0171_0010_piece40 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 40=true := by decide +kernel
private theorem w0171_0010_piece41 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 41=true := by decide +kernel
private theorem w0171_0010_piece42 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 42=true := by decide +kernel
private theorem w0171_0010_piece43 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 43=true := by decide +kernel
private theorem w0171_0010 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0171_0010_piece40 w0171_0010_piece41) (join_windows (step := 24) (j := 21) w0171_0010_piece42 w0171_0010_piece43))

private theorem w0171_0011_piece44 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 44=true := by decide +kernel
private theorem w0171_0011_piece45 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 45=true := by decide +kernel
private theorem w0171_0011_piece46 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 46=true := by decide +kernel
private theorem w0171_0011_piece47 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 47=true := by decide +kernel
private theorem w0171_0011 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0171_0011_piece44 w0171_0011_piece45) (join_windows (step := 24) (j := 23) w0171_0011_piece46 w0171_0011_piece47))

private theorem w0171_0012_piece48 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 48=true := by decide +kernel
private theorem w0171_0012_piece49 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 49=true := by decide +kernel
private theorem w0171_0012_piece50 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 50=true := by decide +kernel
private theorem w0171_0012_piece51 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 51=true := by decide +kernel
private theorem w0171_0012 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0171_0012_piece48 w0171_0012_piece49) (join_windows (step := 24) (j := 25) w0171_0012_piece50 w0171_0012_piece51))

private theorem w0171_0013_piece52 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 52=true := by decide +kernel
private theorem w0171_0013_piece53 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 53=true := by decide +kernel
private theorem w0171_0013_piece54 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 54=true := by decide +kernel
private theorem w0171_0013_piece55 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 55=true := by decide +kernel
private theorem w0171_0013 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0171_0013_piece52 w0171_0013_piece53) (join_windows (step := 24) (j := 27) w0171_0013_piece54 w0171_0013_piece55))

private theorem w0171_0014_piece56 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 56=true := by decide +kernel
private theorem w0171_0014_piece57 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 57=true := by decide +kernel
private theorem w0171_0014_piece58 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 58=true := by decide +kernel
private theorem w0171_0014_piece59 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 24 59=true := by decide +kernel
private theorem w0171_0014 : Machine.window 11 0 Numbers.base0171 PriceData.ledger0171 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0171_0014_piece56 w0171_0014_piece57) (join_windows (step := 24) (j := 29) w0171_0014_piece58 w0171_0014_piece59))

theorem batch0171_0000 : Machine.batch 11 0 Numbers.base0171 PriceData.ledger0171 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0171_0000) w0171_0001) w0171_0002) w0171_0003) w0171_0004) w0171_0005) w0171_0006) w0171_0007) w0171_0008) w0171_0009) w0171_0010) w0171_0011) w0171_0012) w0171_0013) w0171_0014)

private theorem w0194_0000_piece0 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 0=true := by decide +kernel
private theorem w0194_0000_piece1 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 1=true := by decide +kernel
private theorem w0194_0000 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 0=true :=
  (join_windows (step := 48) (j := 0) w0194_0000_piece0 w0194_0000_piece1)

private theorem w0194_0001_piece2 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 2=true := by decide +kernel
private theorem w0194_0001_piece3 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 3=true := by decide +kernel
private theorem w0194_0001 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 1=true :=
  (join_windows (step := 48) (j := 1) w0194_0001_piece2 w0194_0001_piece3)

private theorem w0194_0002_piece4 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 4=true := by decide +kernel
private theorem w0194_0002_piece5 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 5=true := by decide +kernel
private theorem w0194_0002 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 2=true :=
  (join_windows (step := 48) (j := 2) w0194_0002_piece4 w0194_0002_piece5)

private theorem w0194_0003_piece6 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 6=true := by decide +kernel
private theorem w0194_0003_piece7 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 7=true := by decide +kernel
private theorem w0194_0003 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 3=true :=
  (join_windows (step := 48) (j := 3) w0194_0003_piece6 w0194_0003_piece7)

private theorem w0194_0004_piece8 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 8=true := by decide +kernel
private theorem w0194_0004_piece9 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 9=true := by decide +kernel
private theorem w0194_0004 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 4=true :=
  (join_windows (step := 48) (j := 4) w0194_0004_piece8 w0194_0004_piece9)

private theorem w0194_0005_piece10 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 10=true := by decide +kernel
private theorem w0194_0005_piece11 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 11=true := by decide +kernel
private theorem w0194_0005 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 5=true :=
  (join_windows (step := 48) (j := 5) w0194_0005_piece10 w0194_0005_piece11)

private theorem w0194_0006_piece12 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 12=true := by decide +kernel
private theorem w0194_0006_piece13 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 13=true := by decide +kernel
private theorem w0194_0006 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 6=true :=
  (join_windows (step := 48) (j := 6) w0194_0006_piece12 w0194_0006_piece13)

private theorem w0194_0007_piece14 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 14=true := by decide +kernel
private theorem w0194_0007_piece15 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 15=true := by decide +kernel
private theorem w0194_0007 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 7=true :=
  (join_windows (step := 48) (j := 7) w0194_0007_piece14 w0194_0007_piece15)

private theorem w0194_0008_piece16 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 16=true := by decide +kernel
private theorem w0194_0008_piece17 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 17=true := by decide +kernel
private theorem w0194_0008 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 8=true :=
  (join_windows (step := 48) (j := 8) w0194_0008_piece16 w0194_0008_piece17)

private theorem w0194_0009_piece18 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 18=true := by decide +kernel
private theorem w0194_0009_piece19 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 19=true := by decide +kernel
private theorem w0194_0009 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 9=true :=
  (join_windows (step := 48) (j := 9) w0194_0009_piece18 w0194_0009_piece19)

private theorem w0194_0010_piece20 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 20=true := by decide +kernel
private theorem w0194_0010_piece21 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 21=true := by decide +kernel
private theorem w0194_0010 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 10=true :=
  (join_windows (step := 48) (j := 10) w0194_0010_piece20 w0194_0010_piece21)

private theorem w0194_0011_piece22 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 22=true := by decide +kernel
private theorem w0194_0011_piece23 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 23=true := by decide +kernel
private theorem w0194_0011 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 11=true :=
  (join_windows (step := 48) (j := 11) w0194_0011_piece22 w0194_0011_piece23)

private theorem w0194_0012_piece24 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 24=true := by decide +kernel
private theorem w0194_0012_piece25 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 25=true := by decide +kernel
private theorem w0194_0012 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 12=true :=
  (join_windows (step := 48) (j := 12) w0194_0012_piece24 w0194_0012_piece25)

private theorem w0194_0013_piece26 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 26=true := by decide +kernel
private theorem w0194_0013_piece27 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 27=true := by decide +kernel
private theorem w0194_0013 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 13=true :=
  (join_windows (step := 48) (j := 13) w0194_0013_piece26 w0194_0013_piece27)

private theorem w0194_0014_piece28 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 28=true := by decide +kernel
private theorem w0194_0014_piece29 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 29=true := by decide +kernel
private theorem w0194_0014 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 14=true :=
  (join_windows (step := 48) (j := 14) w0194_0014_piece28 w0194_0014_piece29)

private theorem w0194_0015_piece30 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 30=true := by decide +kernel
private theorem w0194_0015_piece31 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 31=true := by decide +kernel
private theorem w0194_0015 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 15=true :=
  (join_windows (step := 48) (j := 15) w0194_0015_piece30 w0194_0015_piece31)

private theorem w0194_0016_piece32 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 32=true := by decide +kernel
private theorem w0194_0016_piece33 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 33=true := by decide +kernel
private theorem w0194_0016 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 16=true :=
  (join_windows (step := 48) (j := 16) w0194_0016_piece32 w0194_0016_piece33)

private theorem w0194_0017_piece34 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 34=true := by decide +kernel
private theorem w0194_0017_piece35 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 35=true := by decide +kernel
private theorem w0194_0017 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 17=true :=
  (join_windows (step := 48) (j := 17) w0194_0017_piece34 w0194_0017_piece35)

private theorem w0194_0018_piece36 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 36=true := by decide +kernel
private theorem w0194_0018_piece37 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 37=true := by decide +kernel
private theorem w0194_0018 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 18=true :=
  (join_windows (step := 48) (j := 18) w0194_0018_piece36 w0194_0018_piece37)

private theorem w0194_0019_piece38 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 38=true := by decide +kernel
private theorem w0194_0019_piece39 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 48 39=true := by decide +kernel
private theorem w0194_0019 : Machine.window 9 0 Numbers.base0194 PriceData.ledger0194 96 19=true :=
  (join_windows (step := 48) (j := 19) w0194_0019_piece38 w0194_0019_piece39)

theorem batch0194_0000 : Machine.batch 9 0 Numbers.base0194 PriceData.ledger0194 96 0 20=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0194_0000) w0194_0001) w0194_0002) w0194_0003) w0194_0004) w0194_0005) w0194_0006) w0194_0007) w0194_0008) w0194_0009) w0194_0010) w0194_0011) w0194_0012) w0194_0013) w0194_0014) w0194_0015) w0194_0016) w0194_0017) w0194_0018) w0194_0019)

end Levine.BookPair.IntegerChecks
