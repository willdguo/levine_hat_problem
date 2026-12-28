import Levine.BookPairNumbers.Part016
import Levine.BookPairPriceData.Part016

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

private theorem w0046_0000_piece0 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 0=true := by decide +kernel
private theorem w0046_0000_piece1 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 1=true := by decide +kernel
private theorem w0046_0000_piece2 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 2=true := by decide +kernel
private theorem w0046_0000_piece3 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 3=true := by decide +kernel
private theorem w0046_0000 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0046_0000_piece0 w0046_0000_piece1) (join_windows (step := 24) (j := 1) w0046_0000_piece2 w0046_0000_piece3))

private theorem w0046_0001_piece4 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 4=true := by decide +kernel
private theorem w0046_0001_piece5 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 5=true := by decide +kernel
private theorem w0046_0001_piece6 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 6=true := by decide +kernel
private theorem w0046_0001_piece7 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 7=true := by decide +kernel
private theorem w0046_0001 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0046_0001_piece4 w0046_0001_piece5) (join_windows (step := 24) (j := 3) w0046_0001_piece6 w0046_0001_piece7))

private theorem w0046_0002_piece8 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 8=true := by decide +kernel
private theorem w0046_0002_piece9 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 9=true := by decide +kernel
private theorem w0046_0002_piece10 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 10=true := by decide +kernel
private theorem w0046_0002_piece11 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 11=true := by decide +kernel
private theorem w0046_0002 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0046_0002_piece8 w0046_0002_piece9) (join_windows (step := 24) (j := 5) w0046_0002_piece10 w0046_0002_piece11))

private theorem w0046_0003_piece12 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 12=true := by decide +kernel
private theorem w0046_0003_piece13 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 13=true := by decide +kernel
private theorem w0046_0003_piece14 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 14=true := by decide +kernel
private theorem w0046_0003_piece15 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 15=true := by decide +kernel
private theorem w0046_0003 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0046_0003_piece12 w0046_0003_piece13) (join_windows (step := 24) (j := 7) w0046_0003_piece14 w0046_0003_piece15))

private theorem w0046_0004_piece16 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 16=true := by decide +kernel
private theorem w0046_0004_piece17 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 17=true := by decide +kernel
private theorem w0046_0004_piece18 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 18=true := by decide +kernel
private theorem w0046_0004_piece19 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 19=true := by decide +kernel
private theorem w0046_0004 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0046_0004_piece16 w0046_0004_piece17) (join_windows (step := 24) (j := 9) w0046_0004_piece18 w0046_0004_piece19))

private theorem w0046_0005_piece20 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 20=true := by decide +kernel
private theorem w0046_0005_piece21 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 21=true := by decide +kernel
private theorem w0046_0005_piece22 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 22=true := by decide +kernel
private theorem w0046_0005_piece23 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 23=true := by decide +kernel
private theorem w0046_0005 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0046_0005_piece20 w0046_0005_piece21) (join_windows (step := 24) (j := 11) w0046_0005_piece22 w0046_0005_piece23))

private theorem w0046_0006_piece24 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 24=true := by decide +kernel
private theorem w0046_0006_piece25 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 25=true := by decide +kernel
private theorem w0046_0006_piece26 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 26=true := by decide +kernel
private theorem w0046_0006_piece27 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 27=true := by decide +kernel
private theorem w0046_0006 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0046_0006_piece24 w0046_0006_piece25) (join_windows (step := 24) (j := 13) w0046_0006_piece26 w0046_0006_piece27))

private theorem w0046_0007_piece28 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 28=true := by decide +kernel
private theorem w0046_0007_piece29 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 29=true := by decide +kernel
private theorem w0046_0007_piece30 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 30=true := by decide +kernel
private theorem w0046_0007_piece31 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 31=true := by decide +kernel
private theorem w0046_0007 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0046_0007_piece28 w0046_0007_piece29) (join_windows (step := 24) (j := 15) w0046_0007_piece30 w0046_0007_piece31))

private theorem w0046_0008_piece32 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 32=true := by decide +kernel
private theorem w0046_0008_piece33 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 33=true := by decide +kernel
private theorem w0046_0008_piece34 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 34=true := by decide +kernel
private theorem w0046_0008_piece35 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 35=true := by decide +kernel
private theorem w0046_0008 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0046_0008_piece32 w0046_0008_piece33) (join_windows (step := 24) (j := 17) w0046_0008_piece34 w0046_0008_piece35))

private theorem w0046_0009_piece36 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 36=true := by decide +kernel
private theorem w0046_0009_piece37 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 37=true := by decide +kernel
private theorem w0046_0009_piece38 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 38=true := by decide +kernel
private theorem w0046_0009_piece39 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 39=true := by decide +kernel
private theorem w0046_0009 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0046_0009_piece36 w0046_0009_piece37) (join_windows (step := 24) (j := 19) w0046_0009_piece38 w0046_0009_piece39))

private theorem w0046_0010_piece40 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 40=true := by decide +kernel
private theorem w0046_0010_piece41 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 41=true := by decide +kernel
private theorem w0046_0010_piece42 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 42=true := by decide +kernel
private theorem w0046_0010_piece43 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 43=true := by decide +kernel
private theorem w0046_0010 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0046_0010_piece40 w0046_0010_piece41) (join_windows (step := 24) (j := 21) w0046_0010_piece42 w0046_0010_piece43))

private theorem w0046_0011_piece44 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 44=true := by decide +kernel
private theorem w0046_0011_piece45 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 45=true := by decide +kernel
private theorem w0046_0011_piece46 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 46=true := by decide +kernel
private theorem w0046_0011_piece47 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 47=true := by decide +kernel
private theorem w0046_0011 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0046_0011_piece44 w0046_0011_piece45) (join_windows (step := 24) (j := 23) w0046_0011_piece46 w0046_0011_piece47))

private theorem w0046_0012_piece48 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 48=true := by decide +kernel
private theorem w0046_0012_piece49 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 49=true := by decide +kernel
private theorem w0046_0012_piece50 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 50=true := by decide +kernel
private theorem w0046_0012_piece51 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 51=true := by decide +kernel
private theorem w0046_0012 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0046_0012_piece48 w0046_0012_piece49) (join_windows (step := 24) (j := 25) w0046_0012_piece50 w0046_0012_piece51))

private theorem w0046_0013_piece52 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 52=true := by decide +kernel
private theorem w0046_0013_piece53 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 53=true := by decide +kernel
private theorem w0046_0013_piece54 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 54=true := by decide +kernel
private theorem w0046_0013_piece55 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 55=true := by decide +kernel
private theorem w0046_0013 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0046_0013_piece52 w0046_0013_piece53) (join_windows (step := 24) (j := 27) w0046_0013_piece54 w0046_0013_piece55))

private theorem w0046_0014_piece56 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 56=true := by decide +kernel
private theorem w0046_0014_piece57 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 57=true := by decide +kernel
private theorem w0046_0014_piece58 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 58=true := by decide +kernel
private theorem w0046_0014_piece59 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 59=true := by decide +kernel
private theorem w0046_0014 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0046_0014_piece56 w0046_0014_piece57) (join_windows (step := 24) (j := 29) w0046_0014_piece58 w0046_0014_piece59))

private theorem w0046_0015_piece60 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 60=true := by decide +kernel
private theorem w0046_0015_piece61 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 61=true := by decide +kernel
private theorem w0046_0015_piece62 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 62=true := by decide +kernel
private theorem w0046_0015_piece63 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 63=true := by decide +kernel
private theorem w0046_0015 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0046_0015_piece60 w0046_0015_piece61) (join_windows (step := 24) (j := 31) w0046_0015_piece62 w0046_0015_piece63))

private theorem w0046_0016_piece64 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 64=true := by decide +kernel
private theorem w0046_0016_piece65 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 65=true := by decide +kernel
private theorem w0046_0016_piece66 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 66=true := by decide +kernel
private theorem w0046_0016_piece67 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 24 67=true := by decide +kernel
private theorem w0046_0016 : Machine.window 11 0 Numbers.base0046 PriceData.ledger0046 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w0046_0016_piece64 w0046_0016_piece65) (join_windows (step := 24) (j := 33) w0046_0016_piece66 w0046_0016_piece67))

theorem batch0046_0000 : Machine.batch 11 0 Numbers.base0046 PriceData.ledger0046 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0046_0000) w0046_0001) w0046_0002) w0046_0003) w0046_0004) w0046_0005) w0046_0006) w0046_0007) w0046_0008) w0046_0009) w0046_0010) w0046_0011) w0046_0012) w0046_0013) w0046_0014) w0046_0015) w0046_0016)

private theorem w0045_0000_piece0 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 0=true := by decide +kernel
private theorem w0045_0000_piece1 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 1=true := by decide +kernel
private theorem w0045_0000_piece2 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 2=true := by decide +kernel
private theorem w0045_0000_piece3 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 3=true := by decide +kernel
private theorem w0045_0000 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0045_0000_piece0 w0045_0000_piece1) (join_windows (step := 24) (j := 1) w0045_0000_piece2 w0045_0000_piece3))

private theorem w0045_0001_piece4 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 4=true := by decide +kernel
private theorem w0045_0001_piece5 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 5=true := by decide +kernel
private theorem w0045_0001_piece6 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 6=true := by decide +kernel
private theorem w0045_0001_piece7 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 7=true := by decide +kernel
private theorem w0045_0001 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0045_0001_piece4 w0045_0001_piece5) (join_windows (step := 24) (j := 3) w0045_0001_piece6 w0045_0001_piece7))

private theorem w0045_0002_piece8 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 8=true := by decide +kernel
private theorem w0045_0002_piece9 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 9=true := by decide +kernel
private theorem w0045_0002_piece10 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 10=true := by decide +kernel
private theorem w0045_0002_piece11 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 11=true := by decide +kernel
private theorem w0045_0002 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0045_0002_piece8 w0045_0002_piece9) (join_windows (step := 24) (j := 5) w0045_0002_piece10 w0045_0002_piece11))

private theorem w0045_0003_piece12 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 12=true := by decide +kernel
private theorem w0045_0003_piece13 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 13=true := by decide +kernel
private theorem w0045_0003_piece14 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 14=true := by decide +kernel
private theorem w0045_0003_piece15 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 15=true := by decide +kernel
private theorem w0045_0003 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0045_0003_piece12 w0045_0003_piece13) (join_windows (step := 24) (j := 7) w0045_0003_piece14 w0045_0003_piece15))

private theorem w0045_0004_piece16 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 16=true := by decide +kernel
private theorem w0045_0004_piece17 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 17=true := by decide +kernel
private theorem w0045_0004_piece18 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 18=true := by decide +kernel
private theorem w0045_0004_piece19 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 19=true := by decide +kernel
private theorem w0045_0004 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0045_0004_piece16 w0045_0004_piece17) (join_windows (step := 24) (j := 9) w0045_0004_piece18 w0045_0004_piece19))

private theorem w0045_0005_piece20 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 20=true := by decide +kernel
private theorem w0045_0005_piece21 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 21=true := by decide +kernel
private theorem w0045_0005_piece22 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 22=true := by decide +kernel
private theorem w0045_0005_piece23 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 23=true := by decide +kernel
private theorem w0045_0005 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0045_0005_piece20 w0045_0005_piece21) (join_windows (step := 24) (j := 11) w0045_0005_piece22 w0045_0005_piece23))

private theorem w0045_0006_piece24 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 24=true := by decide +kernel
private theorem w0045_0006_piece25 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 25=true := by decide +kernel
private theorem w0045_0006_piece26 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 26=true := by decide +kernel
private theorem w0045_0006_piece27 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 27=true := by decide +kernel
private theorem w0045_0006 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0045_0006_piece24 w0045_0006_piece25) (join_windows (step := 24) (j := 13) w0045_0006_piece26 w0045_0006_piece27))

private theorem w0045_0007_piece28 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 28=true := by decide +kernel
private theorem w0045_0007_piece29 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 29=true := by decide +kernel
private theorem w0045_0007_piece30 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 30=true := by decide +kernel
private theorem w0045_0007_piece31 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 31=true := by decide +kernel
private theorem w0045_0007 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0045_0007_piece28 w0045_0007_piece29) (join_windows (step := 24) (j := 15) w0045_0007_piece30 w0045_0007_piece31))

private theorem w0045_0008_piece32 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 32=true := by decide +kernel
private theorem w0045_0008_piece33 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 33=true := by decide +kernel
private theorem w0045_0008_piece34 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 34=true := by decide +kernel
private theorem w0045_0008_piece35 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 35=true := by decide +kernel
private theorem w0045_0008 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0045_0008_piece32 w0045_0008_piece33) (join_windows (step := 24) (j := 17) w0045_0008_piece34 w0045_0008_piece35))

private theorem w0045_0009_piece36 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 36=true := by decide +kernel
private theorem w0045_0009_piece37 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 37=true := by decide +kernel
private theorem w0045_0009_piece38 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 38=true := by decide +kernel
private theorem w0045_0009_piece39 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 39=true := by decide +kernel
private theorem w0045_0009 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0045_0009_piece36 w0045_0009_piece37) (join_windows (step := 24) (j := 19) w0045_0009_piece38 w0045_0009_piece39))

private theorem w0045_0010_piece40 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 40=true := by decide +kernel
private theorem w0045_0010_piece41 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 41=true := by decide +kernel
private theorem w0045_0010_piece42 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 42=true := by decide +kernel
private theorem w0045_0010_piece43 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 43=true := by decide +kernel
private theorem w0045_0010 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0045_0010_piece40 w0045_0010_piece41) (join_windows (step := 24) (j := 21) w0045_0010_piece42 w0045_0010_piece43))

private theorem w0045_0011_piece44 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 44=true := by decide +kernel
private theorem w0045_0011_piece45 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 45=true := by decide +kernel
private theorem w0045_0011_piece46 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 46=true := by decide +kernel
private theorem w0045_0011_piece47 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 47=true := by decide +kernel
private theorem w0045_0011 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0045_0011_piece44 w0045_0011_piece45) (join_windows (step := 24) (j := 23) w0045_0011_piece46 w0045_0011_piece47))

private theorem w0045_0012_piece48 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 48=true := by decide +kernel
private theorem w0045_0012_piece49 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 49=true := by decide +kernel
private theorem w0045_0012_piece50 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 50=true := by decide +kernel
private theorem w0045_0012_piece51 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 51=true := by decide +kernel
private theorem w0045_0012 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0045_0012_piece48 w0045_0012_piece49) (join_windows (step := 24) (j := 25) w0045_0012_piece50 w0045_0012_piece51))

private theorem w0045_0013_piece52 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 52=true := by decide +kernel
private theorem w0045_0013_piece53 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 53=true := by decide +kernel
private theorem w0045_0013_piece54 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 54=true := by decide +kernel
private theorem w0045_0013_piece55 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 55=true := by decide +kernel
private theorem w0045_0013 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0045_0013_piece52 w0045_0013_piece53) (join_windows (step := 24) (j := 27) w0045_0013_piece54 w0045_0013_piece55))

private theorem w0045_0014_piece56 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 56=true := by decide +kernel
private theorem w0045_0014_piece57 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 57=true := by decide +kernel
private theorem w0045_0014_piece58 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 58=true := by decide +kernel
private theorem w0045_0014_piece59 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 59=true := by decide +kernel
private theorem w0045_0014 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0045_0014_piece56 w0045_0014_piece57) (join_windows (step := 24) (j := 29) w0045_0014_piece58 w0045_0014_piece59))

private theorem w0045_0015_piece60 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 60=true := by decide +kernel
private theorem w0045_0015_piece61 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 61=true := by decide +kernel
private theorem w0045_0015_piece62 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 62=true := by decide +kernel
private theorem w0045_0015_piece63 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 63=true := by decide +kernel
private theorem w0045_0015 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0045_0015_piece60 w0045_0015_piece61) (join_windows (step := 24) (j := 31) w0045_0015_piece62 w0045_0015_piece63))

private theorem w0045_0016_piece64 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 64=true := by decide +kernel
private theorem w0045_0016_piece65 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 65=true := by decide +kernel
private theorem w0045_0016_piece66 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 66=true := by decide +kernel
private theorem w0045_0016_piece67 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 24 67=true := by decide +kernel
private theorem w0045_0016 : Machine.window 11 0 Numbers.base0045 PriceData.ledger0045 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w0045_0016_piece64 w0045_0016_piece65) (join_windows (step := 24) (j := 33) w0045_0016_piece66 w0045_0016_piece67))

theorem batch0045_0000 : Machine.batch 11 0 Numbers.base0045 PriceData.ledger0045 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0045_0000) w0045_0001) w0045_0002) w0045_0003) w0045_0004) w0045_0005) w0045_0006) w0045_0007) w0045_0008) w0045_0009) w0045_0010) w0045_0011) w0045_0012) w0045_0013) w0045_0014) w0045_0015) w0045_0016)

private theorem w0049_0000_piece0 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 0=true := by decide +kernel
private theorem w0049_0000_piece1 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 1=true := by decide +kernel
private theorem w0049_0000_piece2 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 2=true := by decide +kernel
private theorem w0049_0000_piece3 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 3=true := by decide +kernel
private theorem w0049_0000 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0049_0000_piece0 w0049_0000_piece1) (join_windows (step := 24) (j := 1) w0049_0000_piece2 w0049_0000_piece3))

private theorem w0049_0001_piece4 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 4=true := by decide +kernel
private theorem w0049_0001_piece5 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 5=true := by decide +kernel
private theorem w0049_0001_piece6 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 6=true := by decide +kernel
private theorem w0049_0001_piece7 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 7=true := by decide +kernel
private theorem w0049_0001 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0049_0001_piece4 w0049_0001_piece5) (join_windows (step := 24) (j := 3) w0049_0001_piece6 w0049_0001_piece7))

private theorem w0049_0002_piece8 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 8=true := by decide +kernel
private theorem w0049_0002_piece9 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 9=true := by decide +kernel
private theorem w0049_0002_piece10 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 10=true := by decide +kernel
private theorem w0049_0002_piece11 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 11=true := by decide +kernel
private theorem w0049_0002 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0049_0002_piece8 w0049_0002_piece9) (join_windows (step := 24) (j := 5) w0049_0002_piece10 w0049_0002_piece11))

private theorem w0049_0003_piece12 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 12=true := by decide +kernel
private theorem w0049_0003_piece13 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 13=true := by decide +kernel
private theorem w0049_0003_piece14 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 14=true := by decide +kernel
private theorem w0049_0003_piece15 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 15=true := by decide +kernel
private theorem w0049_0003 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0049_0003_piece12 w0049_0003_piece13) (join_windows (step := 24) (j := 7) w0049_0003_piece14 w0049_0003_piece15))

private theorem w0049_0004_piece16 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 16=true := by decide +kernel
private theorem w0049_0004_piece17 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 17=true := by decide +kernel
private theorem w0049_0004_piece18 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 18=true := by decide +kernel
private theorem w0049_0004_piece19 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 19=true := by decide +kernel
private theorem w0049_0004 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0049_0004_piece16 w0049_0004_piece17) (join_windows (step := 24) (j := 9) w0049_0004_piece18 w0049_0004_piece19))

private theorem w0049_0005_piece20 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 20=true := by decide +kernel
private theorem w0049_0005_piece21 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 21=true := by decide +kernel
private theorem w0049_0005_piece22 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 22=true := by decide +kernel
private theorem w0049_0005_piece23 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 23=true := by decide +kernel
private theorem w0049_0005 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0049_0005_piece20 w0049_0005_piece21) (join_windows (step := 24) (j := 11) w0049_0005_piece22 w0049_0005_piece23))

private theorem w0049_0006_piece24 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 24=true := by decide +kernel
private theorem w0049_0006_piece25 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 25=true := by decide +kernel
private theorem w0049_0006_piece26 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 26=true := by decide +kernel
private theorem w0049_0006_piece27 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 27=true := by decide +kernel
private theorem w0049_0006 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0049_0006_piece24 w0049_0006_piece25) (join_windows (step := 24) (j := 13) w0049_0006_piece26 w0049_0006_piece27))

private theorem w0049_0007_piece28 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 28=true := by decide +kernel
private theorem w0049_0007_piece29 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 29=true := by decide +kernel
private theorem w0049_0007_piece30 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 30=true := by decide +kernel
private theorem w0049_0007_piece31 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 31=true := by decide +kernel
private theorem w0049_0007 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0049_0007_piece28 w0049_0007_piece29) (join_windows (step := 24) (j := 15) w0049_0007_piece30 w0049_0007_piece31))

private theorem w0049_0008_piece32 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 32=true := by decide +kernel
private theorem w0049_0008_piece33 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 33=true := by decide +kernel
private theorem w0049_0008_piece34 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 34=true := by decide +kernel
private theorem w0049_0008_piece35 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 35=true := by decide +kernel
private theorem w0049_0008 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0049_0008_piece32 w0049_0008_piece33) (join_windows (step := 24) (j := 17) w0049_0008_piece34 w0049_0008_piece35))

private theorem w0049_0009_piece36 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 36=true := by decide +kernel
private theorem w0049_0009_piece37 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 37=true := by decide +kernel
private theorem w0049_0009_piece38 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 38=true := by decide +kernel
private theorem w0049_0009_piece39 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 39=true := by decide +kernel
private theorem w0049_0009 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0049_0009_piece36 w0049_0009_piece37) (join_windows (step := 24) (j := 19) w0049_0009_piece38 w0049_0009_piece39))

private theorem w0049_0010_piece40 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 40=true := by decide +kernel
private theorem w0049_0010_piece41 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 41=true := by decide +kernel
private theorem w0049_0010_piece42 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 42=true := by decide +kernel
private theorem w0049_0010_piece43 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 43=true := by decide +kernel
private theorem w0049_0010 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0049_0010_piece40 w0049_0010_piece41) (join_windows (step := 24) (j := 21) w0049_0010_piece42 w0049_0010_piece43))

private theorem w0049_0011_piece44 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 44=true := by decide +kernel
private theorem w0049_0011_piece45 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 45=true := by decide +kernel
private theorem w0049_0011_piece46 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 46=true := by decide +kernel
private theorem w0049_0011_piece47 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 47=true := by decide +kernel
private theorem w0049_0011 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0049_0011_piece44 w0049_0011_piece45) (join_windows (step := 24) (j := 23) w0049_0011_piece46 w0049_0011_piece47))

private theorem w0049_0012_piece48 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 48=true := by decide +kernel
private theorem w0049_0012_piece49 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 49=true := by decide +kernel
private theorem w0049_0012_piece50 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 50=true := by decide +kernel
private theorem w0049_0012_piece51 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 51=true := by decide +kernel
private theorem w0049_0012 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0049_0012_piece48 w0049_0012_piece49) (join_windows (step := 24) (j := 25) w0049_0012_piece50 w0049_0012_piece51))

private theorem w0049_0013_piece52 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 52=true := by decide +kernel
private theorem w0049_0013_piece53 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 53=true := by decide +kernel
private theorem w0049_0013_piece54 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 54=true := by decide +kernel
private theorem w0049_0013_piece55 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 55=true := by decide +kernel
private theorem w0049_0013 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0049_0013_piece52 w0049_0013_piece53) (join_windows (step := 24) (j := 27) w0049_0013_piece54 w0049_0013_piece55))

private theorem w0049_0014_piece56 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 56=true := by decide +kernel
private theorem w0049_0014_piece57 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 57=true := by decide +kernel
private theorem w0049_0014_piece58 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 58=true := by decide +kernel
private theorem w0049_0014_piece59 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 59=true := by decide +kernel
private theorem w0049_0014 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0049_0014_piece56 w0049_0014_piece57) (join_windows (step := 24) (j := 29) w0049_0014_piece58 w0049_0014_piece59))

private theorem w0049_0015_piece60 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 60=true := by decide +kernel
private theorem w0049_0015_piece61 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 61=true := by decide +kernel
private theorem w0049_0015_piece62 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 62=true := by decide +kernel
private theorem w0049_0015_piece63 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 63=true := by decide +kernel
private theorem w0049_0015 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0049_0015_piece60 w0049_0015_piece61) (join_windows (step := 24) (j := 31) w0049_0015_piece62 w0049_0015_piece63))

private theorem w0049_0016_piece64 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 64=true := by decide +kernel
private theorem w0049_0016_piece65 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 65=true := by decide +kernel
private theorem w0049_0016_piece66 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 66=true := by decide +kernel
private theorem w0049_0016_piece67 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 24 67=true := by decide +kernel
private theorem w0049_0016 : Machine.window 11 0 Numbers.base0049 PriceData.ledger0049 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w0049_0016_piece64 w0049_0016_piece65) (join_windows (step := 24) (j := 33) w0049_0016_piece66 w0049_0016_piece67))

theorem batch0049_0000 : Machine.batch 11 0 Numbers.base0049 PriceData.ledger0049 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0049_0000) w0049_0001) w0049_0002) w0049_0003) w0049_0004) w0049_0005) w0049_0006) w0049_0007) w0049_0008) w0049_0009) w0049_0010) w0049_0011) w0049_0012) w0049_0013) w0049_0014) w0049_0015) w0049_0016)

private theorem w0059_0000_piece0 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 0=true := by decide +kernel
private theorem w0059_0000_piece1 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 1=true := by decide +kernel
private theorem w0059_0000_piece2 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 2=true := by decide +kernel
private theorem w0059_0000_piece3 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 3=true := by decide +kernel
private theorem w0059_0000_piece4 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 4=true := by decide +kernel
private theorem w0059_0000_piece5 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 5=true := by decide +kernel
private theorem w0059_0000_piece6 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 6=true := by decide +kernel
private theorem w0059_0000_piece7 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 7=true := by decide +kernel
private theorem w0059_0000 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0059_0000_piece0 w0059_0000_piece1) (join_windows (step := 12) (j := 1) w0059_0000_piece2 w0059_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0059_0000_piece4 w0059_0000_piece5) (join_windows (step := 12) (j := 3) w0059_0000_piece6 w0059_0000_piece7)))

private theorem w0059_0001_piece8 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 8=true := by decide +kernel
private theorem w0059_0001_piece9 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 9=true := by decide +kernel
private theorem w0059_0001_piece10 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 10=true := by decide +kernel
private theorem w0059_0001_piece11 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 11=true := by decide +kernel
private theorem w0059_0001_piece12 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 12=true := by decide +kernel
private theorem w0059_0001_piece13 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 13=true := by decide +kernel
private theorem w0059_0001_piece14 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 14=true := by decide +kernel
private theorem w0059_0001_piece15 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 15=true := by decide +kernel
private theorem w0059_0001 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0059_0001_piece8 w0059_0001_piece9) (join_windows (step := 12) (j := 5) w0059_0001_piece10 w0059_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0059_0001_piece12 w0059_0001_piece13) (join_windows (step := 12) (j := 7) w0059_0001_piece14 w0059_0001_piece15)))

private theorem w0059_0002_piece16 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 16=true := by decide +kernel
private theorem w0059_0002_piece17 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 17=true := by decide +kernel
private theorem w0059_0002_piece18 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 18=true := by decide +kernel
private theorem w0059_0002_piece19 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 19=true := by decide +kernel
private theorem w0059_0002_piece20 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 20=true := by decide +kernel
private theorem w0059_0002_piece21 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 21=true := by decide +kernel
private theorem w0059_0002_piece22 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 22=true := by decide +kernel
private theorem w0059_0002_piece23 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 23=true := by decide +kernel
private theorem w0059_0002 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0059_0002_piece16 w0059_0002_piece17) (join_windows (step := 12) (j := 9) w0059_0002_piece18 w0059_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0059_0002_piece20 w0059_0002_piece21) (join_windows (step := 12) (j := 11) w0059_0002_piece22 w0059_0002_piece23)))

private theorem w0059_0003_piece24 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 24=true := by decide +kernel
private theorem w0059_0003_piece25 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 25=true := by decide +kernel
private theorem w0059_0003_piece26 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 26=true := by decide +kernel
private theorem w0059_0003_piece27 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 27=true := by decide +kernel
private theorem w0059_0003_piece28 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 28=true := by decide +kernel
private theorem w0059_0003_piece29 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 29=true := by decide +kernel
private theorem w0059_0003_piece30 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 30=true := by decide +kernel
private theorem w0059_0003_piece31 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 31=true := by decide +kernel
private theorem w0059_0003 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0059_0003_piece24 w0059_0003_piece25) (join_windows (step := 12) (j := 13) w0059_0003_piece26 w0059_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0059_0003_piece28 w0059_0003_piece29) (join_windows (step := 12) (j := 15) w0059_0003_piece30 w0059_0003_piece31)))

private theorem w0059_0004_piece32 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 32=true := by decide +kernel
private theorem w0059_0004_piece33 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 33=true := by decide +kernel
private theorem w0059_0004_piece34 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 34=true := by decide +kernel
private theorem w0059_0004_piece35 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 35=true := by decide +kernel
private theorem w0059_0004_piece36 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 36=true := by decide +kernel
private theorem w0059_0004_piece37 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 37=true := by decide +kernel
private theorem w0059_0004_piece38 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 38=true := by decide +kernel
private theorem w0059_0004_piece39 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 39=true := by decide +kernel
private theorem w0059_0004 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0059_0004_piece32 w0059_0004_piece33) (join_windows (step := 12) (j := 17) w0059_0004_piece34 w0059_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0059_0004_piece36 w0059_0004_piece37) (join_windows (step := 12) (j := 19) w0059_0004_piece38 w0059_0004_piece39)))

private theorem w0059_0005_piece40 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 40=true := by decide +kernel
private theorem w0059_0005_piece41 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 41=true := by decide +kernel
private theorem w0059_0005_piece42 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 42=true := by decide +kernel
private theorem w0059_0005_piece43 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 43=true := by decide +kernel
private theorem w0059_0005_piece44 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 44=true := by decide +kernel
private theorem w0059_0005_piece45 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 45=true := by decide +kernel
private theorem w0059_0005_piece46 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 46=true := by decide +kernel
private theorem w0059_0005_piece47 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 47=true := by decide +kernel
private theorem w0059_0005 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0059_0005_piece40 w0059_0005_piece41) (join_windows (step := 12) (j := 21) w0059_0005_piece42 w0059_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0059_0005_piece44 w0059_0005_piece45) (join_windows (step := 12) (j := 23) w0059_0005_piece46 w0059_0005_piece47)))

private theorem w0059_0006_piece48 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 48=true := by decide +kernel
private theorem w0059_0006_piece49 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 49=true := by decide +kernel
private theorem w0059_0006_piece50 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 50=true := by decide +kernel
private theorem w0059_0006_piece51 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 51=true := by decide +kernel
private theorem w0059_0006_piece52 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 52=true := by decide +kernel
private theorem w0059_0006_piece53 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 53=true := by decide +kernel
private theorem w0059_0006_piece54 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 54=true := by decide +kernel
private theorem w0059_0006_piece55 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 55=true := by decide +kernel
private theorem w0059_0006 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0059_0006_piece48 w0059_0006_piece49) (join_windows (step := 12) (j := 25) w0059_0006_piece50 w0059_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0059_0006_piece52 w0059_0006_piece53) (join_windows (step := 12) (j := 27) w0059_0006_piece54 w0059_0006_piece55)))

private theorem w0059_0007_piece56 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 56=true := by decide +kernel
private theorem w0059_0007_piece57 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 57=true := by decide +kernel
private theorem w0059_0007_piece58 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 58=true := by decide +kernel
private theorem w0059_0007_piece59 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 59=true := by decide +kernel
private theorem w0059_0007_piece60 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 60=true := by decide +kernel
private theorem w0059_0007_piece61 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 61=true := by decide +kernel
private theorem w0059_0007_piece62 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 62=true := by decide +kernel
private theorem w0059_0007_piece63 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 63=true := by decide +kernel
private theorem w0059_0007 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0059_0007_piece56 w0059_0007_piece57) (join_windows (step := 12) (j := 29) w0059_0007_piece58 w0059_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0059_0007_piece60 w0059_0007_piece61) (join_windows (step := 12) (j := 31) w0059_0007_piece62 w0059_0007_piece63)))

private theorem w0059_0008_piece64 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 64=true := by decide +kernel
private theorem w0059_0008_piece65 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 65=true := by decide +kernel
private theorem w0059_0008_piece66 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 66=true := by decide +kernel
private theorem w0059_0008_piece67 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 67=true := by decide +kernel
private theorem w0059_0008_piece68 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 68=true := by decide +kernel
private theorem w0059_0008_piece69 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 69=true := by decide +kernel
private theorem w0059_0008_piece70 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 70=true := by decide +kernel
private theorem w0059_0008_piece71 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 71=true := by decide +kernel
private theorem w0059_0008 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0059_0008_piece64 w0059_0008_piece65) (join_windows (step := 12) (j := 33) w0059_0008_piece66 w0059_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0059_0008_piece68 w0059_0008_piece69) (join_windows (step := 12) (j := 35) w0059_0008_piece70 w0059_0008_piece71)))

private theorem w0059_0009_piece72 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 72=true := by decide +kernel
private theorem w0059_0009_piece73 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 73=true := by decide +kernel
private theorem w0059_0009_piece74 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 74=true := by decide +kernel
private theorem w0059_0009_piece75 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 75=true := by decide +kernel
private theorem w0059_0009_piece76 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 76=true := by decide +kernel
private theorem w0059_0009_piece77 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 77=true := by decide +kernel
private theorem w0059_0009_piece78 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 78=true := by decide +kernel
private theorem w0059_0009_piece79 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 79=true := by decide +kernel
private theorem w0059_0009 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0059_0009_piece72 w0059_0009_piece73) (join_windows (step := 12) (j := 37) w0059_0009_piece74 w0059_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0059_0009_piece76 w0059_0009_piece77) (join_windows (step := 12) (j := 39) w0059_0009_piece78 w0059_0009_piece79)))

private theorem w0059_0010_piece80 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 80=true := by decide +kernel
private theorem w0059_0010_piece81 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 81=true := by decide +kernel
private theorem w0059_0010_piece82 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 82=true := by decide +kernel
private theorem w0059_0010_piece83 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 83=true := by decide +kernel
private theorem w0059_0010_piece84 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 84=true := by decide +kernel
private theorem w0059_0010_piece85 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 85=true := by decide +kernel
private theorem w0059_0010_piece86 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 86=true := by decide +kernel
private theorem w0059_0010_piece87 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 87=true := by decide +kernel
private theorem w0059_0010 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0059_0010_piece80 w0059_0010_piece81) (join_windows (step := 12) (j := 41) w0059_0010_piece82 w0059_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0059_0010_piece84 w0059_0010_piece85) (join_windows (step := 12) (j := 43) w0059_0010_piece86 w0059_0010_piece87)))

private theorem w0059_0011_piece88 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 88=true := by decide +kernel
private theorem w0059_0011_piece89 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 89=true := by decide +kernel
private theorem w0059_0011_piece90 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 90=true := by decide +kernel
private theorem w0059_0011_piece91 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 91=true := by decide +kernel
private theorem w0059_0011_piece92 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 92=true := by decide +kernel
private theorem w0059_0011_piece93 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 93=true := by decide +kernel
private theorem w0059_0011_piece94 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 94=true := by decide +kernel
private theorem w0059_0011_piece95 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 95=true := by decide +kernel
private theorem w0059_0011 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0059_0011_piece88 w0059_0011_piece89) (join_windows (step := 12) (j := 45) w0059_0011_piece90 w0059_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0059_0011_piece92 w0059_0011_piece93) (join_windows (step := 12) (j := 47) w0059_0011_piece94 w0059_0011_piece95)))

private theorem w0059_0012_piece96 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 96=true := by decide +kernel
private theorem w0059_0012_piece97 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 97=true := by decide +kernel
private theorem w0059_0012_piece98 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 98=true := by decide +kernel
private theorem w0059_0012_piece99 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 99=true := by decide +kernel
private theorem w0059_0012_piece100 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 100=true := by decide +kernel
private theorem w0059_0012_piece101 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 101=true := by decide +kernel
private theorem w0059_0012_piece102 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 102=true := by decide +kernel
private theorem w0059_0012_piece103 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 103=true := by decide +kernel
private theorem w0059_0012 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0059_0012_piece96 w0059_0012_piece97) (join_windows (step := 12) (j := 49) w0059_0012_piece98 w0059_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0059_0012_piece100 w0059_0012_piece101) (join_windows (step := 12) (j := 51) w0059_0012_piece102 w0059_0012_piece103)))

private theorem w0059_0013_piece104 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 104=true := by decide +kernel
private theorem w0059_0013_piece105 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 105=true := by decide +kernel
private theorem w0059_0013_piece106 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 106=true := by decide +kernel
private theorem w0059_0013_piece107 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 107=true := by decide +kernel
private theorem w0059_0013_piece108 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 108=true := by decide +kernel
private theorem w0059_0013_piece109 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 109=true := by decide +kernel
private theorem w0059_0013_piece110 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 110=true := by decide +kernel
private theorem w0059_0013_piece111 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 111=true := by decide +kernel
private theorem w0059_0013 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0059_0013_piece104 w0059_0013_piece105) (join_windows (step := 12) (j := 53) w0059_0013_piece106 w0059_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0059_0013_piece108 w0059_0013_piece109) (join_windows (step := 12) (j := 55) w0059_0013_piece110 w0059_0013_piece111)))

private theorem w0059_0014_piece112 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 112=true := by decide +kernel
private theorem w0059_0014_piece113 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 113=true := by decide +kernel
private theorem w0059_0014_piece114 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 114=true := by decide +kernel
private theorem w0059_0014_piece115 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 115=true := by decide +kernel
private theorem w0059_0014_piece116 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 116=true := by decide +kernel
private theorem w0059_0014_piece117 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 117=true := by decide +kernel
private theorem w0059_0014_piece118 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 118=true := by decide +kernel
private theorem w0059_0014_piece119 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 119=true := by decide +kernel
private theorem w0059_0014 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) w0059_0014_piece112 w0059_0014_piece113) (join_windows (step := 12) (j := 57) w0059_0014_piece114 w0059_0014_piece115)) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) w0059_0014_piece116 w0059_0014_piece117) (join_windows (step := 12) (j := 59) w0059_0014_piece118 w0059_0014_piece119)))

private theorem w0059_0015_piece120 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 120=true := by decide +kernel
private theorem w0059_0015_piece121 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 121=true := by decide +kernel
private theorem w0059_0015_piece122 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 122=true := by decide +kernel
private theorem w0059_0015_piece123 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 123=true := by decide +kernel
private theorem w0059_0015_piece124 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 124=true := by decide +kernel
private theorem w0059_0015_piece125 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 125=true := by decide +kernel
private theorem w0059_0015_piece126 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 126=true := by decide +kernel
private theorem w0059_0015_piece127 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 127=true := by decide +kernel
private theorem w0059_0015 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) (join_windows (step := 12) (j := 60) w0059_0015_piece120 w0059_0015_piece121) (join_windows (step := 12) (j := 61) w0059_0015_piece122 w0059_0015_piece123)) (join_windows (step := 24) (j := 31) (join_windows (step := 12) (j := 62) w0059_0015_piece124 w0059_0015_piece125) (join_windows (step := 12) (j := 63) w0059_0015_piece126 w0059_0015_piece127)))

private theorem w0059_0016_piece128 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 128=true := by decide +kernel
private theorem w0059_0016_piece129 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 129=true := by decide +kernel
private theorem w0059_0016_piece130 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 130=true := by decide +kernel
private theorem w0059_0016_piece131 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 131=true := by decide +kernel
private theorem w0059_0016_piece132 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 132=true := by decide +kernel
private theorem w0059_0016_piece133 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 133=true := by decide +kernel
private theorem w0059_0016_piece134 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 134=true := by decide +kernel
private theorem w0059_0016_piece135 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 135=true := by decide +kernel
private theorem w0059_0016 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) (join_windows (step := 12) (j := 64) w0059_0016_piece128 w0059_0016_piece129) (join_windows (step := 12) (j := 65) w0059_0016_piece130 w0059_0016_piece131)) (join_windows (step := 24) (j := 33) (join_windows (step := 12) (j := 66) w0059_0016_piece132 w0059_0016_piece133) (join_windows (step := 12) (j := 67) w0059_0016_piece134 w0059_0016_piece135)))

private theorem w0059_0017_piece136 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 136=true := by decide +kernel
private theorem w0059_0017_piece137 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 137=true := by decide +kernel
private theorem w0059_0017_piece138 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 138=true := by decide +kernel
private theorem w0059_0017_piece139 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 139=true := by decide +kernel
private theorem w0059_0017_piece140 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 140=true := by decide +kernel
private theorem w0059_0017_piece141 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 141=true := by decide +kernel
private theorem w0059_0017_piece142 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 142=true := by decide +kernel
private theorem w0059_0017_piece143 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 143=true := by decide +kernel
private theorem w0059_0017 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) (join_windows (step := 12) (j := 68) w0059_0017_piece136 w0059_0017_piece137) (join_windows (step := 12) (j := 69) w0059_0017_piece138 w0059_0017_piece139)) (join_windows (step := 24) (j := 35) (join_windows (step := 12) (j := 70) w0059_0017_piece140 w0059_0017_piece141) (join_windows (step := 12) (j := 71) w0059_0017_piece142 w0059_0017_piece143)))

private theorem w0059_0018_piece144 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 144=true := by decide +kernel
private theorem w0059_0018_piece145 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 145=true := by decide +kernel
private theorem w0059_0018_piece146 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 146=true := by decide +kernel
private theorem w0059_0018_piece147 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 147=true := by decide +kernel
private theorem w0059_0018_piece148 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 148=true := by decide +kernel
private theorem w0059_0018_piece149 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 149=true := by decide +kernel
private theorem w0059_0018_piece150 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 150=true := by decide +kernel
private theorem w0059_0018_piece151 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 151=true := by decide +kernel
private theorem w0059_0018 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) (join_windows (step := 12) (j := 72) w0059_0018_piece144 w0059_0018_piece145) (join_windows (step := 12) (j := 73) w0059_0018_piece146 w0059_0018_piece147)) (join_windows (step := 24) (j := 37) (join_windows (step := 12) (j := 74) w0059_0018_piece148 w0059_0018_piece149) (join_windows (step := 12) (j := 75) w0059_0018_piece150 w0059_0018_piece151)))

private theorem w0059_0019_piece152 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 152=true := by decide +kernel
private theorem w0059_0019_piece153 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 153=true := by decide +kernel
private theorem w0059_0019_piece154 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 154=true := by decide +kernel
private theorem w0059_0019_piece155 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 155=true := by decide +kernel
private theorem w0059_0019_piece156 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 156=true := by decide +kernel
private theorem w0059_0019_piece157 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 157=true := by decide +kernel
private theorem w0059_0019_piece158 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 158=true := by decide +kernel
private theorem w0059_0019_piece159 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 159=true := by decide +kernel
private theorem w0059_0019 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) (join_windows (step := 12) (j := 76) w0059_0019_piece152 w0059_0019_piece153) (join_windows (step := 12) (j := 77) w0059_0019_piece154 w0059_0019_piece155)) (join_windows (step := 24) (j := 39) (join_windows (step := 12) (j := 78) w0059_0019_piece156 w0059_0019_piece157) (join_windows (step := 12) (j := 79) w0059_0019_piece158 w0059_0019_piece159)))

private theorem w0059_0020_piece160 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 160=true := by decide +kernel
private theorem w0059_0020_piece161 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 161=true := by decide +kernel
private theorem w0059_0020_piece162 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 162=true := by decide +kernel
private theorem w0059_0020_piece163 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 163=true := by decide +kernel
private theorem w0059_0020_piece164 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 164=true := by decide +kernel
private theorem w0059_0020_piece165 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 165=true := by decide +kernel
private theorem w0059_0020_piece166 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 166=true := by decide +kernel
private theorem w0059_0020_piece167 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 167=true := by decide +kernel
private theorem w0059_0020 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) (join_windows (step := 12) (j := 80) w0059_0020_piece160 w0059_0020_piece161) (join_windows (step := 12) (j := 81) w0059_0020_piece162 w0059_0020_piece163)) (join_windows (step := 24) (j := 41) (join_windows (step := 12) (j := 82) w0059_0020_piece164 w0059_0020_piece165) (join_windows (step := 12) (j := 83) w0059_0020_piece166 w0059_0020_piece167)))

private theorem w0059_0021_piece168 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 168=true := by decide +kernel
private theorem w0059_0021_piece169 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 169=true := by decide +kernel
private theorem w0059_0021_piece170 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 170=true := by decide +kernel
private theorem w0059_0021_piece171 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 171=true := by decide +kernel
private theorem w0059_0021_piece172 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 172=true := by decide +kernel
private theorem w0059_0021_piece173 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 173=true := by decide +kernel
private theorem w0059_0021_piece174 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 174=true := by decide +kernel
private theorem w0059_0021_piece175 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 12 175=true := by decide +kernel
private theorem w0059_0021 : Machine.window 12 0 Numbers.base0059 PriceData.ledger0059 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) (join_windows (step := 12) (j := 84) w0059_0021_piece168 w0059_0021_piece169) (join_windows (step := 12) (j := 85) w0059_0021_piece170 w0059_0021_piece171)) (join_windows (step := 24) (j := 43) (join_windows (step := 12) (j := 86) w0059_0021_piece172 w0059_0021_piece173) (join_windows (step := 12) (j := 87) w0059_0021_piece174 w0059_0021_piece175)))

theorem batch0059_0000 : Machine.batch 12 0 Numbers.base0059 PriceData.ledger0059 96 0 22=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0059_0000) w0059_0001) w0059_0002) w0059_0003) w0059_0004) w0059_0005) w0059_0006) w0059_0007) w0059_0008) w0059_0009) w0059_0010) w0059_0011) w0059_0012) w0059_0013) w0059_0014) w0059_0015) w0059_0016) w0059_0017) w0059_0018) w0059_0019) w0059_0020) w0059_0021)

end Levine.BookPair.IntegerChecks
