import Levine.BookPairNumbers.Part018
import Levine.BookPairPriceData.Part018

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

private theorem w0070_0000_piece0 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 0=true := by decide +kernel
private theorem w0070_0000_piece1 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 1=true := by decide +kernel
private theorem w0070_0000_piece2 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 2=true := by decide +kernel
private theorem w0070_0000_piece3 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 3=true := by decide +kernel
private theorem w0070_0000 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0070_0000_piece0 w0070_0000_piece1) (join_windows (step := 24) (j := 1) w0070_0000_piece2 w0070_0000_piece3))

private theorem w0070_0001_piece4 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 4=true := by decide +kernel
private theorem w0070_0001_piece5 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 5=true := by decide +kernel
private theorem w0070_0001_piece6 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 6=true := by decide +kernel
private theorem w0070_0001_piece7 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 7=true := by decide +kernel
private theorem w0070_0001 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0070_0001_piece4 w0070_0001_piece5) (join_windows (step := 24) (j := 3) w0070_0001_piece6 w0070_0001_piece7))

private theorem w0070_0002_piece8 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 8=true := by decide +kernel
private theorem w0070_0002_piece9 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 9=true := by decide +kernel
private theorem w0070_0002_piece10 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 10=true := by decide +kernel
private theorem w0070_0002_piece11 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 11=true := by decide +kernel
private theorem w0070_0002 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0070_0002_piece8 w0070_0002_piece9) (join_windows (step := 24) (j := 5) w0070_0002_piece10 w0070_0002_piece11))

private theorem w0070_0003_piece12 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 12=true := by decide +kernel
private theorem w0070_0003_piece13 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 13=true := by decide +kernel
private theorem w0070_0003_piece14 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 14=true := by decide +kernel
private theorem w0070_0003_piece15 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 15=true := by decide +kernel
private theorem w0070_0003 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0070_0003_piece12 w0070_0003_piece13) (join_windows (step := 24) (j := 7) w0070_0003_piece14 w0070_0003_piece15))

private theorem w0070_0004_piece16 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 16=true := by decide +kernel
private theorem w0070_0004_piece17 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 17=true := by decide +kernel
private theorem w0070_0004_piece18 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 18=true := by decide +kernel
private theorem w0070_0004_piece19 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 19=true := by decide +kernel
private theorem w0070_0004 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0070_0004_piece16 w0070_0004_piece17) (join_windows (step := 24) (j := 9) w0070_0004_piece18 w0070_0004_piece19))

private theorem w0070_0005_piece20 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 20=true := by decide +kernel
private theorem w0070_0005_piece21 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 21=true := by decide +kernel
private theorem w0070_0005_piece22 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 22=true := by decide +kernel
private theorem w0070_0005_piece23 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 23=true := by decide +kernel
private theorem w0070_0005 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0070_0005_piece20 w0070_0005_piece21) (join_windows (step := 24) (j := 11) w0070_0005_piece22 w0070_0005_piece23))

private theorem w0070_0006_piece24 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 24=true := by decide +kernel
private theorem w0070_0006_piece25 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 25=true := by decide +kernel
private theorem w0070_0006_piece26 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 26=true := by decide +kernel
private theorem w0070_0006_piece27 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 27=true := by decide +kernel
private theorem w0070_0006 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0070_0006_piece24 w0070_0006_piece25) (join_windows (step := 24) (j := 13) w0070_0006_piece26 w0070_0006_piece27))

private theorem w0070_0007_piece28 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 28=true := by decide +kernel
private theorem w0070_0007_piece29 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 29=true := by decide +kernel
private theorem w0070_0007_piece30 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 30=true := by decide +kernel
private theorem w0070_0007_piece31 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 31=true := by decide +kernel
private theorem w0070_0007 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0070_0007_piece28 w0070_0007_piece29) (join_windows (step := 24) (j := 15) w0070_0007_piece30 w0070_0007_piece31))

private theorem w0070_0008_piece32 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 32=true := by decide +kernel
private theorem w0070_0008_piece33 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 33=true := by decide +kernel
private theorem w0070_0008_piece34 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 34=true := by decide +kernel
private theorem w0070_0008_piece35 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 35=true := by decide +kernel
private theorem w0070_0008 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0070_0008_piece32 w0070_0008_piece33) (join_windows (step := 24) (j := 17) w0070_0008_piece34 w0070_0008_piece35))

private theorem w0070_0009_piece36 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 36=true := by decide +kernel
private theorem w0070_0009_piece37 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 37=true := by decide +kernel
private theorem w0070_0009_piece38 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 38=true := by decide +kernel
private theorem w0070_0009_piece39 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 39=true := by decide +kernel
private theorem w0070_0009 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0070_0009_piece36 w0070_0009_piece37) (join_windows (step := 24) (j := 19) w0070_0009_piece38 w0070_0009_piece39))

private theorem w0070_0010_piece40 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 40=true := by decide +kernel
private theorem w0070_0010_piece41 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 41=true := by decide +kernel
private theorem w0070_0010_piece42 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 42=true := by decide +kernel
private theorem w0070_0010_piece43 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 43=true := by decide +kernel
private theorem w0070_0010 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0070_0010_piece40 w0070_0010_piece41) (join_windows (step := 24) (j := 21) w0070_0010_piece42 w0070_0010_piece43))

private theorem w0070_0011_piece44 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 44=true := by decide +kernel
private theorem w0070_0011_piece45 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 45=true := by decide +kernel
private theorem w0070_0011_piece46 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 46=true := by decide +kernel
private theorem w0070_0011_piece47 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 47=true := by decide +kernel
private theorem w0070_0011 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0070_0011_piece44 w0070_0011_piece45) (join_windows (step := 24) (j := 23) w0070_0011_piece46 w0070_0011_piece47))

private theorem w0070_0012_piece48 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 48=true := by decide +kernel
private theorem w0070_0012_piece49 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 49=true := by decide +kernel
private theorem w0070_0012_piece50 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 50=true := by decide +kernel
private theorem w0070_0012_piece51 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 51=true := by decide +kernel
private theorem w0070_0012 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0070_0012_piece48 w0070_0012_piece49) (join_windows (step := 24) (j := 25) w0070_0012_piece50 w0070_0012_piece51))

private theorem w0070_0013_piece52 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 52=true := by decide +kernel
private theorem w0070_0013_piece53 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 53=true := by decide +kernel
private theorem w0070_0013_piece54 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 54=true := by decide +kernel
private theorem w0070_0013_piece55 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 55=true := by decide +kernel
private theorem w0070_0013 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0070_0013_piece52 w0070_0013_piece53) (join_windows (step := 24) (j := 27) w0070_0013_piece54 w0070_0013_piece55))

private theorem w0070_0014_piece56 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 56=true := by decide +kernel
private theorem w0070_0014_piece57 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 57=true := by decide +kernel
private theorem w0070_0014_piece58 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 58=true := by decide +kernel
private theorem w0070_0014_piece59 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 59=true := by decide +kernel
private theorem w0070_0014 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0070_0014_piece56 w0070_0014_piece57) (join_windows (step := 24) (j := 29) w0070_0014_piece58 w0070_0014_piece59))

private theorem w0070_0015_piece60 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 60=true := by decide +kernel
private theorem w0070_0015_piece61 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 61=true := by decide +kernel
private theorem w0070_0015_piece62 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 62=true := by decide +kernel
private theorem w0070_0015_piece63 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 24 63=true := by decide +kernel
private theorem w0070_0015 : Machine.window 11 0 Numbers.base0070 PriceData.ledger0070 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0070_0015_piece60 w0070_0015_piece61) (join_windows (step := 24) (j := 31) w0070_0015_piece62 w0070_0015_piece63))

theorem batch0070_0000 : Machine.batch 11 0 Numbers.base0070 PriceData.ledger0070 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0070_0000) w0070_0001) w0070_0002) w0070_0003) w0070_0004) w0070_0005) w0070_0006) w0070_0007) w0070_0008) w0070_0009) w0070_0010) w0070_0011) w0070_0012) w0070_0013) w0070_0014) w0070_0015)

private theorem w0081_0000_piece0 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 0=true := by decide +kernel
private theorem w0081_0000_piece1 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 1=true := by decide +kernel
private theorem w0081_0000 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 0=true :=
  (join_windows (step := 48) (j := 0) w0081_0000_piece0 w0081_0000_piece1)

private theorem w0081_0001_piece2 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 2=true := by decide +kernel
private theorem w0081_0001_piece3 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 3=true := by decide +kernel
private theorem w0081_0001 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 1=true :=
  (join_windows (step := 48) (j := 1) w0081_0001_piece2 w0081_0001_piece3)

private theorem w0081_0002_piece4 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 4=true := by decide +kernel
private theorem w0081_0002_piece5 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 5=true := by decide +kernel
private theorem w0081_0002 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 2=true :=
  (join_windows (step := 48) (j := 2) w0081_0002_piece4 w0081_0002_piece5)

private theorem w0081_0003_piece6 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 6=true := by decide +kernel
private theorem w0081_0003_piece7 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 7=true := by decide +kernel
private theorem w0081_0003 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 3=true :=
  (join_windows (step := 48) (j := 3) w0081_0003_piece6 w0081_0003_piece7)

private theorem w0081_0004_piece8 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 8=true := by decide +kernel
private theorem w0081_0004_piece9 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 9=true := by decide +kernel
private theorem w0081_0004 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 4=true :=
  (join_windows (step := 48) (j := 4) w0081_0004_piece8 w0081_0004_piece9)

private theorem w0081_0005_piece10 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 10=true := by decide +kernel
private theorem w0081_0005_piece11 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 11=true := by decide +kernel
private theorem w0081_0005 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 5=true :=
  (join_windows (step := 48) (j := 5) w0081_0005_piece10 w0081_0005_piece11)

private theorem w0081_0006_piece12 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 12=true := by decide +kernel
private theorem w0081_0006_piece13 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 13=true := by decide +kernel
private theorem w0081_0006 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 6=true :=
  (join_windows (step := 48) (j := 6) w0081_0006_piece12 w0081_0006_piece13)

private theorem w0081_0007_piece14 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 14=true := by decide +kernel
private theorem w0081_0007_piece15 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 15=true := by decide +kernel
private theorem w0081_0007 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 7=true :=
  (join_windows (step := 48) (j := 7) w0081_0007_piece14 w0081_0007_piece15)

private theorem w0081_0008_piece16 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 16=true := by decide +kernel
private theorem w0081_0008_piece17 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 17=true := by decide +kernel
private theorem w0081_0008 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 8=true :=
  (join_windows (step := 48) (j := 8) w0081_0008_piece16 w0081_0008_piece17)

private theorem w0081_0009_piece18 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 18=true := by decide +kernel
private theorem w0081_0009_piece19 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 19=true := by decide +kernel
private theorem w0081_0009 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 9=true :=
  (join_windows (step := 48) (j := 9) w0081_0009_piece18 w0081_0009_piece19)

private theorem w0081_0010_piece20 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 20=true := by decide +kernel
private theorem w0081_0010_piece21 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 21=true := by decide +kernel
private theorem w0081_0010 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 10=true :=
  (join_windows (step := 48) (j := 10) w0081_0010_piece20 w0081_0010_piece21)

private theorem w0081_0011_piece22 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 22=true := by decide +kernel
private theorem w0081_0011_piece23 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 23=true := by decide +kernel
private theorem w0081_0011 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 11=true :=
  (join_windows (step := 48) (j := 11) w0081_0011_piece22 w0081_0011_piece23)

private theorem w0081_0012_piece24 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 24=true := by decide +kernel
private theorem w0081_0012_piece25 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 25=true := by decide +kernel
private theorem w0081_0012 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 12=true :=
  (join_windows (step := 48) (j := 12) w0081_0012_piece24 w0081_0012_piece25)

private theorem w0081_0013_piece26 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 26=true := by decide +kernel
private theorem w0081_0013_piece27 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 27=true := by decide +kernel
private theorem w0081_0013 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 13=true :=
  (join_windows (step := 48) (j := 13) w0081_0013_piece26 w0081_0013_piece27)

private theorem w0081_0014_piece28 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 28=true := by decide +kernel
private theorem w0081_0014_piece29 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 29=true := by decide +kernel
private theorem w0081_0014 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 14=true :=
  (join_windows (step := 48) (j := 14) w0081_0014_piece28 w0081_0014_piece29)

private theorem w0081_0015_piece30 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 30=true := by decide +kernel
private theorem w0081_0015_piece31 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 31=true := by decide +kernel
private theorem w0081_0015 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 15=true :=
  (join_windows (step := 48) (j := 15) w0081_0015_piece30 w0081_0015_piece31)

private theorem w0081_0016_piece32 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 32=true := by decide +kernel
private theorem w0081_0016_piece33 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 33=true := by decide +kernel
private theorem w0081_0016 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 16=true :=
  (join_windows (step := 48) (j := 16) w0081_0016_piece32 w0081_0016_piece33)

private theorem w0081_0017_piece34 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 34=true := by decide +kernel
private theorem w0081_0017_piece35 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 35=true := by decide +kernel
private theorem w0081_0017 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 17=true :=
  (join_windows (step := 48) (j := 17) w0081_0017_piece34 w0081_0017_piece35)

private theorem w0081_0018_piece36 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 36=true := by decide +kernel
private theorem w0081_0018_piece37 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 37=true := by decide +kernel
private theorem w0081_0018 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 18=true :=
  (join_windows (step := 48) (j := 18) w0081_0018_piece36 w0081_0018_piece37)

private theorem w0081_0019_piece38 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 38=true := by decide +kernel
private theorem w0081_0019_piece39 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 39=true := by decide +kernel
private theorem w0081_0019 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 19=true :=
  (join_windows (step := 48) (j := 19) w0081_0019_piece38 w0081_0019_piece39)

private theorem w0081_0020_piece40 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 40=true := by decide +kernel
private theorem w0081_0020_piece41 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 41=true := by decide +kernel
private theorem w0081_0020 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 20=true :=
  (join_windows (step := 48) (j := 20) w0081_0020_piece40 w0081_0020_piece41)

private theorem w0081_0021_piece42 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 42=true := by decide +kernel
private theorem w0081_0021_piece43 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 43=true := by decide +kernel
private theorem w0081_0021 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 21=true :=
  (join_windows (step := 48) (j := 21) w0081_0021_piece42 w0081_0021_piece43)

private theorem w0081_0022_piece44 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 44=true := by decide +kernel
private theorem w0081_0022_piece45 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 45=true := by decide +kernel
private theorem w0081_0022 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 22=true :=
  (join_windows (step := 48) (j := 22) w0081_0022_piece44 w0081_0022_piece45)

private theorem w0081_0023_piece46 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 46=true := by decide +kernel
private theorem w0081_0023_piece47 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 47=true := by decide +kernel
private theorem w0081_0023 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 23=true :=
  (join_windows (step := 48) (j := 23) w0081_0023_piece46 w0081_0023_piece47)

private theorem w0081_0024_piece48 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 48=true := by decide +kernel
private theorem w0081_0024_piece49 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 49=true := by decide +kernel
private theorem w0081_0024 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 24=true :=
  (join_windows (step := 48) (j := 24) w0081_0024_piece48 w0081_0024_piece49)

private theorem w0081_0025_piece50 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 50=true := by decide +kernel
private theorem w0081_0025_piece51 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 51=true := by decide +kernel
private theorem w0081_0025 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 25=true :=
  (join_windows (step := 48) (j := 25) w0081_0025_piece50 w0081_0025_piece51)

private theorem w0081_0026_piece52 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 52=true := by decide +kernel
private theorem w0081_0026_piece53 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 53=true := by decide +kernel
private theorem w0081_0026 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 26=true :=
  (join_windows (step := 48) (j := 26) w0081_0026_piece52 w0081_0026_piece53)

private theorem w0081_0027_piece54 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 54=true := by decide +kernel
private theorem w0081_0027_piece55 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 55=true := by decide +kernel
private theorem w0081_0027 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 27=true :=
  (join_windows (step := 48) (j := 27) w0081_0027_piece54 w0081_0027_piece55)

private theorem w0081_0028_piece56 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 56=true := by decide +kernel
private theorem w0081_0028_piece57 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 57=true := by decide +kernel
private theorem w0081_0028 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 28=true :=
  (join_windows (step := 48) (j := 28) w0081_0028_piece56 w0081_0028_piece57)

private theorem w0081_0029_piece58 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 58=true := by decide +kernel
private theorem w0081_0029_piece59 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 59=true := by decide +kernel
private theorem w0081_0029 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 29=true :=
  (join_windows (step := 48) (j := 29) w0081_0029_piece58 w0081_0029_piece59)

private theorem w0081_0030_piece60 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 60=true := by decide +kernel
private theorem w0081_0030_piece61 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 61=true := by decide +kernel
private theorem w0081_0030 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 30=true :=
  (join_windows (step := 48) (j := 30) w0081_0030_piece60 w0081_0030_piece61)

private theorem w0081_0031_piece62 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 62=true := by decide +kernel
private theorem w0081_0031_piece63 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 63=true := by decide +kernel
private theorem w0081_0031 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 31=true :=
  (join_windows (step := 48) (j := 31) w0081_0031_piece62 w0081_0031_piece63)

private theorem w0081_0032_piece64 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 64=true := by decide +kernel
private theorem w0081_0032_piece65 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 65=true := by decide +kernel
private theorem w0081_0032 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 32=true :=
  (join_windows (step := 48) (j := 32) w0081_0032_piece64 w0081_0032_piece65)

private theorem w0081_0033_piece66 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 66=true := by decide +kernel
private theorem w0081_0033_piece67 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 67=true := by decide +kernel
private theorem w0081_0033 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 33=true :=
  (join_windows (step := 48) (j := 33) w0081_0033_piece66 w0081_0033_piece67)

private theorem w0081_0034_piece68 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 68=true := by decide +kernel
private theorem w0081_0034_piece69 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 69=true := by decide +kernel
private theorem w0081_0034 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 34=true :=
  (join_windows (step := 48) (j := 34) w0081_0034_piece68 w0081_0034_piece69)

private theorem w0081_0035_piece70 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 70=true := by decide +kernel
private theorem w0081_0035_piece71 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 71=true := by decide +kernel
private theorem w0081_0035 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 35=true :=
  (join_windows (step := 48) (j := 35) w0081_0035_piece70 w0081_0035_piece71)

private theorem w0081_0036_piece72 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 72=true := by decide +kernel
private theorem w0081_0036_piece73 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 48 73=true := by decide +kernel
private theorem w0081_0036 : Machine.window 10 0 Numbers.base0081 PriceData.ledger0081 96 36=true :=
  (join_windows (step := 48) (j := 36) w0081_0036_piece72 w0081_0036_piece73)

theorem batch0081_0000 : Machine.batch 10 0 Numbers.base0081 PriceData.ledger0081 96 0 37=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0081_0000) w0081_0001) w0081_0002) w0081_0003) w0081_0004) w0081_0005) w0081_0006) w0081_0007) w0081_0008) w0081_0009) w0081_0010) w0081_0011) w0081_0012) w0081_0013) w0081_0014) w0081_0015) w0081_0016) w0081_0017) w0081_0018) w0081_0019) w0081_0020) w0081_0021) w0081_0022) w0081_0023) w0081_0024) w0081_0025) w0081_0026) w0081_0027) w0081_0028) w0081_0029) w0081_0030) w0081_0031) w0081_0032) w0081_0033) w0081_0034) w0081_0035) w0081_0036)

end Levine.BookPair.IntegerChecks
