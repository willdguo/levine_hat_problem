import Levine.BookPairNumbers.Part011
import Levine.BookPairPriceData.Part011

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

private theorem w0028_0000_piece0 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 0=true := by decide +kernel
private theorem w0028_0000_piece1 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 1=true := by decide +kernel
private theorem w0028_0000 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 0=true :=
  (join_windows (step := 48) (j := 0) w0028_0000_piece0 w0028_0000_piece1)

private theorem w0028_0001_piece2 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 2=true := by decide +kernel
private theorem w0028_0001_piece3 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 3=true := by decide +kernel
private theorem w0028_0001 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 1=true :=
  (join_windows (step := 48) (j := 1) w0028_0001_piece2 w0028_0001_piece3)

private theorem w0028_0002_piece4 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 4=true := by decide +kernel
private theorem w0028_0002_piece5 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 5=true := by decide +kernel
private theorem w0028_0002 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 2=true :=
  (join_windows (step := 48) (j := 2) w0028_0002_piece4 w0028_0002_piece5)

private theorem w0028_0003_piece6 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 6=true := by decide +kernel
private theorem w0028_0003_piece7 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 7=true := by decide +kernel
private theorem w0028_0003 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 3=true :=
  (join_windows (step := 48) (j := 3) w0028_0003_piece6 w0028_0003_piece7)

private theorem w0028_0004_piece8 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 8=true := by decide +kernel
private theorem w0028_0004_piece9 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 9=true := by decide +kernel
private theorem w0028_0004 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 4=true :=
  (join_windows (step := 48) (j := 4) w0028_0004_piece8 w0028_0004_piece9)

private theorem w0028_0005_piece10 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 10=true := by decide +kernel
private theorem w0028_0005_piece11 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 11=true := by decide +kernel
private theorem w0028_0005 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 5=true :=
  (join_windows (step := 48) (j := 5) w0028_0005_piece10 w0028_0005_piece11)

private theorem w0028_0006_piece12 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 12=true := by decide +kernel
private theorem w0028_0006_piece13 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 13=true := by decide +kernel
private theorem w0028_0006 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 6=true :=
  (join_windows (step := 48) (j := 6) w0028_0006_piece12 w0028_0006_piece13)

private theorem w0028_0007_piece14 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 14=true := by decide +kernel
private theorem w0028_0007_piece15 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 15=true := by decide +kernel
private theorem w0028_0007 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 7=true :=
  (join_windows (step := 48) (j := 7) w0028_0007_piece14 w0028_0007_piece15)

private theorem w0028_0008_piece16 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 16=true := by decide +kernel
private theorem w0028_0008_piece17 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 17=true := by decide +kernel
private theorem w0028_0008 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 8=true :=
  (join_windows (step := 48) (j := 8) w0028_0008_piece16 w0028_0008_piece17)

private theorem w0028_0009_piece18 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 18=true := by decide +kernel
private theorem w0028_0009_piece19 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 19=true := by decide +kernel
private theorem w0028_0009 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 9=true :=
  (join_windows (step := 48) (j := 9) w0028_0009_piece18 w0028_0009_piece19)

private theorem w0028_0010_piece20 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 20=true := by decide +kernel
private theorem w0028_0010_piece21 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 21=true := by decide +kernel
private theorem w0028_0010 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 10=true :=
  (join_windows (step := 48) (j := 10) w0028_0010_piece20 w0028_0010_piece21)

private theorem w0028_0011_piece22 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 22=true := by decide +kernel
private theorem w0028_0011_piece23 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 23=true := by decide +kernel
private theorem w0028_0011 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 11=true :=
  (join_windows (step := 48) (j := 11) w0028_0011_piece22 w0028_0011_piece23)

private theorem w0028_0012_piece24 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 24=true := by decide +kernel
private theorem w0028_0012_piece25 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 25=true := by decide +kernel
private theorem w0028_0012 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 12=true :=
  (join_windows (step := 48) (j := 12) w0028_0012_piece24 w0028_0012_piece25)

private theorem w0028_0013_piece26 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 26=true := by decide +kernel
private theorem w0028_0013_piece27 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 48 27=true := by decide +kernel
private theorem w0028_0013 : Machine.window 10 0 Numbers.base0028 PriceData.ledger0028 96 13=true :=
  (join_windows (step := 48) (j := 13) w0028_0013_piece26 w0028_0013_piece27)

theorem batch0028_0000 : Machine.batch 10 0 Numbers.base0028 PriceData.ledger0028 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0028_0000) w0028_0001) w0028_0002) w0028_0003) w0028_0004) w0028_0005) w0028_0006) w0028_0007) w0028_0008) w0028_0009) w0028_0010) w0028_0011) w0028_0012) w0028_0013)

private theorem w0030_0000_piece0 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 0=true := by decide +kernel
private theorem w0030_0000_piece1 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 1=true := by decide +kernel
private theorem w0030_0000_piece2 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 2=true := by decide +kernel
private theorem w0030_0000_piece3 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 3=true := by decide +kernel
private theorem w0030_0000_piece4 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 4=true := by decide +kernel
private theorem w0030_0000_piece5 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 5=true := by decide +kernel
private theorem w0030_0000_piece6 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 6=true := by decide +kernel
private theorem w0030_0000_piece7 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 7=true := by decide +kernel
private theorem w0030_0000 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w0030_0000_piece0 w0030_0000_piece1) (join_windows (step := 12) (j := 1) w0030_0000_piece2 w0030_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w0030_0000_piece4 w0030_0000_piece5) (join_windows (step := 12) (j := 3) w0030_0000_piece6 w0030_0000_piece7)))

private theorem w0030_0001_piece8 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 8=true := by decide +kernel
private theorem w0030_0001_piece9 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 9=true := by decide +kernel
private theorem w0030_0001_piece10 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 10=true := by decide +kernel
private theorem w0030_0001_piece11 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 11=true := by decide +kernel
private theorem w0030_0001_piece12 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 12=true := by decide +kernel
private theorem w0030_0001_piece13 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 13=true := by decide +kernel
private theorem w0030_0001_piece14 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 14=true := by decide +kernel
private theorem w0030_0001_piece15 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 15=true := by decide +kernel
private theorem w0030_0001 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w0030_0001_piece8 w0030_0001_piece9) (join_windows (step := 12) (j := 5) w0030_0001_piece10 w0030_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w0030_0001_piece12 w0030_0001_piece13) (join_windows (step := 12) (j := 7) w0030_0001_piece14 w0030_0001_piece15)))

private theorem w0030_0002_piece16 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 16=true := by decide +kernel
private theorem w0030_0002_piece17 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 17=true := by decide +kernel
private theorem w0030_0002_piece18 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 18=true := by decide +kernel
private theorem w0030_0002_piece19 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 19=true := by decide +kernel
private theorem w0030_0002_piece20 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 20=true := by decide +kernel
private theorem w0030_0002_piece21 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 21=true := by decide +kernel
private theorem w0030_0002_piece22 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 22=true := by decide +kernel
private theorem w0030_0002_piece23 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 23=true := by decide +kernel
private theorem w0030_0002 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w0030_0002_piece16 w0030_0002_piece17) (join_windows (step := 12) (j := 9) w0030_0002_piece18 w0030_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w0030_0002_piece20 w0030_0002_piece21) (join_windows (step := 12) (j := 11) w0030_0002_piece22 w0030_0002_piece23)))

private theorem w0030_0003_piece24 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 24=true := by decide +kernel
private theorem w0030_0003_piece25 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 25=true := by decide +kernel
private theorem w0030_0003_piece26 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 26=true := by decide +kernel
private theorem w0030_0003_piece27 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 27=true := by decide +kernel
private theorem w0030_0003_piece28 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 28=true := by decide +kernel
private theorem w0030_0003_piece29 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 29=true := by decide +kernel
private theorem w0030_0003_piece30 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 30=true := by decide +kernel
private theorem w0030_0003_piece31 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 31=true := by decide +kernel
private theorem w0030_0003 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w0030_0003_piece24 w0030_0003_piece25) (join_windows (step := 12) (j := 13) w0030_0003_piece26 w0030_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w0030_0003_piece28 w0030_0003_piece29) (join_windows (step := 12) (j := 15) w0030_0003_piece30 w0030_0003_piece31)))

private theorem w0030_0004_piece32 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 32=true := by decide +kernel
private theorem w0030_0004_piece33 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 33=true := by decide +kernel
private theorem w0030_0004_piece34 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 34=true := by decide +kernel
private theorem w0030_0004_piece35 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 35=true := by decide +kernel
private theorem w0030_0004_piece36 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 36=true := by decide +kernel
private theorem w0030_0004_piece37 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 37=true := by decide +kernel
private theorem w0030_0004_piece38 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 38=true := by decide +kernel
private theorem w0030_0004_piece39 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 39=true := by decide +kernel
private theorem w0030_0004 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w0030_0004_piece32 w0030_0004_piece33) (join_windows (step := 12) (j := 17) w0030_0004_piece34 w0030_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w0030_0004_piece36 w0030_0004_piece37) (join_windows (step := 12) (j := 19) w0030_0004_piece38 w0030_0004_piece39)))

private theorem w0030_0005_piece40 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 40=true := by decide +kernel
private theorem w0030_0005_piece41 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 41=true := by decide +kernel
private theorem w0030_0005_piece42 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 42=true := by decide +kernel
private theorem w0030_0005_piece43 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 43=true := by decide +kernel
private theorem w0030_0005_piece44 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 44=true := by decide +kernel
private theorem w0030_0005_piece45 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 45=true := by decide +kernel
private theorem w0030_0005_piece46 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 46=true := by decide +kernel
private theorem w0030_0005_piece47 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 47=true := by decide +kernel
private theorem w0030_0005 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w0030_0005_piece40 w0030_0005_piece41) (join_windows (step := 12) (j := 21) w0030_0005_piece42 w0030_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w0030_0005_piece44 w0030_0005_piece45) (join_windows (step := 12) (j := 23) w0030_0005_piece46 w0030_0005_piece47)))

private theorem w0030_0006_piece48 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 48=true := by decide +kernel
private theorem w0030_0006_piece49 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 49=true := by decide +kernel
private theorem w0030_0006_piece50 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 50=true := by decide +kernel
private theorem w0030_0006_piece51 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 51=true := by decide +kernel
private theorem w0030_0006_piece52 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 52=true := by decide +kernel
private theorem w0030_0006_piece53 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 53=true := by decide +kernel
private theorem w0030_0006_piece54 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 54=true := by decide +kernel
private theorem w0030_0006_piece55 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 55=true := by decide +kernel
private theorem w0030_0006 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w0030_0006_piece48 w0030_0006_piece49) (join_windows (step := 12) (j := 25) w0030_0006_piece50 w0030_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w0030_0006_piece52 w0030_0006_piece53) (join_windows (step := 12) (j := 27) w0030_0006_piece54 w0030_0006_piece55)))

private theorem w0030_0007_piece56 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 56=true := by decide +kernel
private theorem w0030_0007_piece57 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 57=true := by decide +kernel
private theorem w0030_0007_piece58 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 58=true := by decide +kernel
private theorem w0030_0007_piece59 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 59=true := by decide +kernel
private theorem w0030_0007_piece60 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 60=true := by decide +kernel
private theorem w0030_0007_piece61 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 61=true := by decide +kernel
private theorem w0030_0007_piece62 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 62=true := by decide +kernel
private theorem w0030_0007_piece63 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 63=true := by decide +kernel
private theorem w0030_0007 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w0030_0007_piece56 w0030_0007_piece57) (join_windows (step := 12) (j := 29) w0030_0007_piece58 w0030_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w0030_0007_piece60 w0030_0007_piece61) (join_windows (step := 12) (j := 31) w0030_0007_piece62 w0030_0007_piece63)))

private theorem w0030_0008_piece64 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 64=true := by decide +kernel
private theorem w0030_0008_piece65 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 65=true := by decide +kernel
private theorem w0030_0008_piece66 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 66=true := by decide +kernel
private theorem w0030_0008_piece67 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 67=true := by decide +kernel
private theorem w0030_0008_piece68 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 68=true := by decide +kernel
private theorem w0030_0008_piece69 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 69=true := by decide +kernel
private theorem w0030_0008_piece70 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 70=true := by decide +kernel
private theorem w0030_0008_piece71 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 71=true := by decide +kernel
private theorem w0030_0008 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w0030_0008_piece64 w0030_0008_piece65) (join_windows (step := 12) (j := 33) w0030_0008_piece66 w0030_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w0030_0008_piece68 w0030_0008_piece69) (join_windows (step := 12) (j := 35) w0030_0008_piece70 w0030_0008_piece71)))

private theorem w0030_0009_piece72 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 72=true := by decide +kernel
private theorem w0030_0009_piece73 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 73=true := by decide +kernel
private theorem w0030_0009_piece74 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 74=true := by decide +kernel
private theorem w0030_0009_piece75 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 75=true := by decide +kernel
private theorem w0030_0009_piece76 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 76=true := by decide +kernel
private theorem w0030_0009_piece77 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 77=true := by decide +kernel
private theorem w0030_0009_piece78 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 78=true := by decide +kernel
private theorem w0030_0009_piece79 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 79=true := by decide +kernel
private theorem w0030_0009 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w0030_0009_piece72 w0030_0009_piece73) (join_windows (step := 12) (j := 37) w0030_0009_piece74 w0030_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w0030_0009_piece76 w0030_0009_piece77) (join_windows (step := 12) (j := 39) w0030_0009_piece78 w0030_0009_piece79)))

private theorem w0030_0010_piece80 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 80=true := by decide +kernel
private theorem w0030_0010_piece81 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 81=true := by decide +kernel
private theorem w0030_0010_piece82 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 82=true := by decide +kernel
private theorem w0030_0010_piece83 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 83=true := by decide +kernel
private theorem w0030_0010_piece84 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 84=true := by decide +kernel
private theorem w0030_0010_piece85 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 85=true := by decide +kernel
private theorem w0030_0010_piece86 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 86=true := by decide +kernel
private theorem w0030_0010_piece87 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 87=true := by decide +kernel
private theorem w0030_0010 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w0030_0010_piece80 w0030_0010_piece81) (join_windows (step := 12) (j := 41) w0030_0010_piece82 w0030_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w0030_0010_piece84 w0030_0010_piece85) (join_windows (step := 12) (j := 43) w0030_0010_piece86 w0030_0010_piece87)))

private theorem w0030_0011_piece88 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 88=true := by decide +kernel
private theorem w0030_0011_piece89 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 89=true := by decide +kernel
private theorem w0030_0011_piece90 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 90=true := by decide +kernel
private theorem w0030_0011_piece91 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 91=true := by decide +kernel
private theorem w0030_0011_piece92 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 92=true := by decide +kernel
private theorem w0030_0011_piece93 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 93=true := by decide +kernel
private theorem w0030_0011_piece94 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 94=true := by decide +kernel
private theorem w0030_0011_piece95 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 95=true := by decide +kernel
private theorem w0030_0011 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w0030_0011_piece88 w0030_0011_piece89) (join_windows (step := 12) (j := 45) w0030_0011_piece90 w0030_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w0030_0011_piece92 w0030_0011_piece93) (join_windows (step := 12) (j := 47) w0030_0011_piece94 w0030_0011_piece95)))

private theorem w0030_0012_piece96 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 96=true := by decide +kernel
private theorem w0030_0012_piece97 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 97=true := by decide +kernel
private theorem w0030_0012_piece98 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 98=true := by decide +kernel
private theorem w0030_0012_piece99 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 99=true := by decide +kernel
private theorem w0030_0012_piece100 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 100=true := by decide +kernel
private theorem w0030_0012_piece101 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 101=true := by decide +kernel
private theorem w0030_0012_piece102 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 102=true := by decide +kernel
private theorem w0030_0012_piece103 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 103=true := by decide +kernel
private theorem w0030_0012 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w0030_0012_piece96 w0030_0012_piece97) (join_windows (step := 12) (j := 49) w0030_0012_piece98 w0030_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w0030_0012_piece100 w0030_0012_piece101) (join_windows (step := 12) (j := 51) w0030_0012_piece102 w0030_0012_piece103)))

private theorem w0030_0013_piece104 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 104=true := by decide +kernel
private theorem w0030_0013_piece105 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 105=true := by decide +kernel
private theorem w0030_0013_piece106 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 106=true := by decide +kernel
private theorem w0030_0013_piece107 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 107=true := by decide +kernel
private theorem w0030_0013_piece108 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 108=true := by decide +kernel
private theorem w0030_0013_piece109 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 109=true := by decide +kernel
private theorem w0030_0013_piece110 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 110=true := by decide +kernel
private theorem w0030_0013_piece111 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 111=true := by decide +kernel
private theorem w0030_0013 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w0030_0013_piece104 w0030_0013_piece105) (join_windows (step := 12) (j := 53) w0030_0013_piece106 w0030_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w0030_0013_piece108 w0030_0013_piece109) (join_windows (step := 12) (j := 55) w0030_0013_piece110 w0030_0013_piece111)))

private theorem w0030_0014_piece112 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 112=true := by decide +kernel
private theorem w0030_0014_piece113 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 113=true := by decide +kernel
private theorem w0030_0014_piece114 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 114=true := by decide +kernel
private theorem w0030_0014_piece115 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 115=true := by decide +kernel
private theorem w0030_0014_piece116 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 116=true := by decide +kernel
private theorem w0030_0014_piece117 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 117=true := by decide +kernel
private theorem w0030_0014_piece118 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 118=true := by decide +kernel
private theorem w0030_0014_piece119 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 12 119=true := by decide +kernel
private theorem w0030_0014 : Machine.window 12 0 Numbers.base0030 PriceData.ledger0030 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) w0030_0014_piece112 w0030_0014_piece113) (join_windows (step := 12) (j := 57) w0030_0014_piece114 w0030_0014_piece115)) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) w0030_0014_piece116 w0030_0014_piece117) (join_windows (step := 12) (j := 59) w0030_0014_piece118 w0030_0014_piece119)))

theorem batch0030_0000 : Machine.batch 12 0 Numbers.base0030 PriceData.ledger0030 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0030_0000) w0030_0001) w0030_0002) w0030_0003) w0030_0004) w0030_0005) w0030_0006) w0030_0007) w0030_0008) w0030_0009) w0030_0010) w0030_0011) w0030_0012) w0030_0013) w0030_0014)

private theorem w0029_0000_piece0 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 0=true := by decide +kernel
private theorem w0029_0000_piece1 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 1=true := by decide +kernel
private theorem w0029_0000_piece2 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 2=true := by decide +kernel
private theorem w0029_0000_piece3 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 3=true := by decide +kernel
private theorem w0029_0000 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0029_0000_piece0 w0029_0000_piece1) (join_windows (step := 24) (j := 1) w0029_0000_piece2 w0029_0000_piece3))

private theorem w0029_0001_piece4 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 4=true := by decide +kernel
private theorem w0029_0001_piece5 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 5=true := by decide +kernel
private theorem w0029_0001_piece6 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 6=true := by decide +kernel
private theorem w0029_0001_piece7 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 7=true := by decide +kernel
private theorem w0029_0001 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0029_0001_piece4 w0029_0001_piece5) (join_windows (step := 24) (j := 3) w0029_0001_piece6 w0029_0001_piece7))

private theorem w0029_0002_piece8 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 8=true := by decide +kernel
private theorem w0029_0002_piece9 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 9=true := by decide +kernel
private theorem w0029_0002_piece10 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 10=true := by decide +kernel
private theorem w0029_0002_piece11 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 11=true := by decide +kernel
private theorem w0029_0002 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0029_0002_piece8 w0029_0002_piece9) (join_windows (step := 24) (j := 5) w0029_0002_piece10 w0029_0002_piece11))

private theorem w0029_0003_piece12 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 12=true := by decide +kernel
private theorem w0029_0003_piece13 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 13=true := by decide +kernel
private theorem w0029_0003_piece14 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 14=true := by decide +kernel
private theorem w0029_0003_piece15 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 15=true := by decide +kernel
private theorem w0029_0003 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0029_0003_piece12 w0029_0003_piece13) (join_windows (step := 24) (j := 7) w0029_0003_piece14 w0029_0003_piece15))

private theorem w0029_0004_piece16 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 16=true := by decide +kernel
private theorem w0029_0004_piece17 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 17=true := by decide +kernel
private theorem w0029_0004_piece18 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 18=true := by decide +kernel
private theorem w0029_0004_piece19 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 19=true := by decide +kernel
private theorem w0029_0004 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0029_0004_piece16 w0029_0004_piece17) (join_windows (step := 24) (j := 9) w0029_0004_piece18 w0029_0004_piece19))

private theorem w0029_0005_piece20 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 20=true := by decide +kernel
private theorem w0029_0005_piece21 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 21=true := by decide +kernel
private theorem w0029_0005_piece22 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 22=true := by decide +kernel
private theorem w0029_0005_piece23 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 23=true := by decide +kernel
private theorem w0029_0005 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0029_0005_piece20 w0029_0005_piece21) (join_windows (step := 24) (j := 11) w0029_0005_piece22 w0029_0005_piece23))

private theorem w0029_0006_piece24 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 24=true := by decide +kernel
private theorem w0029_0006_piece25 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 25=true := by decide +kernel
private theorem w0029_0006_piece26 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 26=true := by decide +kernel
private theorem w0029_0006_piece27 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 27=true := by decide +kernel
private theorem w0029_0006 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0029_0006_piece24 w0029_0006_piece25) (join_windows (step := 24) (j := 13) w0029_0006_piece26 w0029_0006_piece27))

private theorem w0029_0007_piece28 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 28=true := by decide +kernel
private theorem w0029_0007_piece29 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 29=true := by decide +kernel
private theorem w0029_0007_piece30 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 30=true := by decide +kernel
private theorem w0029_0007_piece31 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 31=true := by decide +kernel
private theorem w0029_0007 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0029_0007_piece28 w0029_0007_piece29) (join_windows (step := 24) (j := 15) w0029_0007_piece30 w0029_0007_piece31))

private theorem w0029_0008_piece32 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 32=true := by decide +kernel
private theorem w0029_0008_piece33 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 33=true := by decide +kernel
private theorem w0029_0008_piece34 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 34=true := by decide +kernel
private theorem w0029_0008_piece35 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 35=true := by decide +kernel
private theorem w0029_0008 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0029_0008_piece32 w0029_0008_piece33) (join_windows (step := 24) (j := 17) w0029_0008_piece34 w0029_0008_piece35))

private theorem w0029_0009_piece36 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 36=true := by decide +kernel
private theorem w0029_0009_piece37 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 37=true := by decide +kernel
private theorem w0029_0009_piece38 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 38=true := by decide +kernel
private theorem w0029_0009_piece39 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 39=true := by decide +kernel
private theorem w0029_0009 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0029_0009_piece36 w0029_0009_piece37) (join_windows (step := 24) (j := 19) w0029_0009_piece38 w0029_0009_piece39))

private theorem w0029_0010_piece40 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 40=true := by decide +kernel
private theorem w0029_0010_piece41 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 41=true := by decide +kernel
private theorem w0029_0010_piece42 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 42=true := by decide +kernel
private theorem w0029_0010_piece43 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 43=true := by decide +kernel
private theorem w0029_0010 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0029_0010_piece40 w0029_0010_piece41) (join_windows (step := 24) (j := 21) w0029_0010_piece42 w0029_0010_piece43))

private theorem w0029_0011_piece44 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 44=true := by decide +kernel
private theorem w0029_0011_piece45 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 45=true := by decide +kernel
private theorem w0029_0011_piece46 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 46=true := by decide +kernel
private theorem w0029_0011_piece47 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 47=true := by decide +kernel
private theorem w0029_0011 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0029_0011_piece44 w0029_0011_piece45) (join_windows (step := 24) (j := 23) w0029_0011_piece46 w0029_0011_piece47))

private theorem w0029_0012_piece48 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 48=true := by decide +kernel
private theorem w0029_0012_piece49 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 49=true := by decide +kernel
private theorem w0029_0012_piece50 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 50=true := by decide +kernel
private theorem w0029_0012_piece51 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 51=true := by decide +kernel
private theorem w0029_0012 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0029_0012_piece48 w0029_0012_piece49) (join_windows (step := 24) (j := 25) w0029_0012_piece50 w0029_0012_piece51))

private theorem w0029_0013_piece52 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 52=true := by decide +kernel
private theorem w0029_0013_piece53 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 53=true := by decide +kernel
private theorem w0029_0013_piece54 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 54=true := by decide +kernel
private theorem w0029_0013_piece55 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 55=true := by decide +kernel
private theorem w0029_0013 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0029_0013_piece52 w0029_0013_piece53) (join_windows (step := 24) (j := 27) w0029_0013_piece54 w0029_0013_piece55))

private theorem w0029_0014_piece56 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 56=true := by decide +kernel
private theorem w0029_0014_piece57 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 57=true := by decide +kernel
private theorem w0029_0014_piece58 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 58=true := by decide +kernel
private theorem w0029_0014_piece59 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 59=true := by decide +kernel
private theorem w0029_0014 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0029_0014_piece56 w0029_0014_piece57) (join_windows (step := 24) (j := 29) w0029_0014_piece58 w0029_0014_piece59))

private theorem w0029_0015_piece60 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 60=true := by decide +kernel
private theorem w0029_0015_piece61 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 61=true := by decide +kernel
private theorem w0029_0015_piece62 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 62=true := by decide +kernel
private theorem w0029_0015_piece63 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 63=true := by decide +kernel
private theorem w0029_0015 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0029_0015_piece60 w0029_0015_piece61) (join_windows (step := 24) (j := 31) w0029_0015_piece62 w0029_0015_piece63))

private theorem w0029_0016_piece64 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 64=true := by decide +kernel
private theorem w0029_0016_piece65 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 65=true := by decide +kernel
private theorem w0029_0016_piece66 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 66=true := by decide +kernel
private theorem w0029_0016_piece67 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 67=true := by decide +kernel
private theorem w0029_0016 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w0029_0016_piece64 w0029_0016_piece65) (join_windows (step := 24) (j := 33) w0029_0016_piece66 w0029_0016_piece67))

private theorem w0029_0017_piece68 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 68=true := by decide +kernel
private theorem w0029_0017_piece69 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 69=true := by decide +kernel
private theorem w0029_0017_piece70 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 70=true := by decide +kernel
private theorem w0029_0017_piece71 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 71=true := by decide +kernel
private theorem w0029_0017 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w0029_0017_piece68 w0029_0017_piece69) (join_windows (step := 24) (j := 35) w0029_0017_piece70 w0029_0017_piece71))

private theorem w0029_0018_piece72 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 72=true := by decide +kernel
private theorem w0029_0018_piece73 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 73=true := by decide +kernel
private theorem w0029_0018_piece74 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 74=true := by decide +kernel
private theorem w0029_0018_piece75 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 75=true := by decide +kernel
private theorem w0029_0018 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w0029_0018_piece72 w0029_0018_piece73) (join_windows (step := 24) (j := 37) w0029_0018_piece74 w0029_0018_piece75))

private theorem w0029_0019_piece76 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 76=true := by decide +kernel
private theorem w0029_0019_piece77 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 77=true := by decide +kernel
private theorem w0029_0019_piece78 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 78=true := by decide +kernel
private theorem w0029_0019_piece79 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 79=true := by decide +kernel
private theorem w0029_0019 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w0029_0019_piece76 w0029_0019_piece77) (join_windows (step := 24) (j := 39) w0029_0019_piece78 w0029_0019_piece79))

private theorem w0029_0020_piece80 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 80=true := by decide +kernel
private theorem w0029_0020_piece81 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 81=true := by decide +kernel
private theorem w0029_0020_piece82 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 82=true := by decide +kernel
private theorem w0029_0020_piece83 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 83=true := by decide +kernel
private theorem w0029_0020 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w0029_0020_piece80 w0029_0020_piece81) (join_windows (step := 24) (j := 41) w0029_0020_piece82 w0029_0020_piece83))

private theorem w0029_0021_piece84 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 84=true := by decide +kernel
private theorem w0029_0021_piece85 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 85=true := by decide +kernel
private theorem w0029_0021_piece86 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 86=true := by decide +kernel
private theorem w0029_0021_piece87 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 24 87=true := by decide +kernel
private theorem w0029_0021 : Machine.window 11 0 Numbers.base0029 PriceData.ledger0029 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w0029_0021_piece84 w0029_0021_piece85) (join_windows (step := 24) (j := 43) w0029_0021_piece86 w0029_0021_piece87))

theorem batch0029_0000 : Machine.batch 11 0 Numbers.base0029 PriceData.ledger0029 96 0 22=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0029_0000) w0029_0001) w0029_0002) w0029_0003) w0029_0004) w0029_0005) w0029_0006) w0029_0007) w0029_0008) w0029_0009) w0029_0010) w0029_0011) w0029_0012) w0029_0013) w0029_0014) w0029_0015) w0029_0016) w0029_0017) w0029_0018) w0029_0019) w0029_0020) w0029_0021)

private theorem w0026_0000_piece0 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 0=true := by decide +kernel
private theorem w0026_0000_piece1 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 1=true := by decide +kernel
private theorem w0026_0000_piece2 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 2=true := by decide +kernel
private theorem w0026_0000_piece3 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 3=true := by decide +kernel
private theorem w0026_0000 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w0026_0000_piece0 w0026_0000_piece1) (join_windows (step := 24) (j := 1) w0026_0000_piece2 w0026_0000_piece3))

private theorem w0026_0001_piece4 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 4=true := by decide +kernel
private theorem w0026_0001_piece5 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 5=true := by decide +kernel
private theorem w0026_0001_piece6 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 6=true := by decide +kernel
private theorem w0026_0001_piece7 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 7=true := by decide +kernel
private theorem w0026_0001 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w0026_0001_piece4 w0026_0001_piece5) (join_windows (step := 24) (j := 3) w0026_0001_piece6 w0026_0001_piece7))

private theorem w0026_0002_piece8 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 8=true := by decide +kernel
private theorem w0026_0002_piece9 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 9=true := by decide +kernel
private theorem w0026_0002_piece10 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 10=true := by decide +kernel
private theorem w0026_0002_piece11 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 11=true := by decide +kernel
private theorem w0026_0002 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w0026_0002_piece8 w0026_0002_piece9) (join_windows (step := 24) (j := 5) w0026_0002_piece10 w0026_0002_piece11))

private theorem w0026_0003_piece12 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 12=true := by decide +kernel
private theorem w0026_0003_piece13 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 13=true := by decide +kernel
private theorem w0026_0003_piece14 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 14=true := by decide +kernel
private theorem w0026_0003_piece15 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 15=true := by decide +kernel
private theorem w0026_0003 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w0026_0003_piece12 w0026_0003_piece13) (join_windows (step := 24) (j := 7) w0026_0003_piece14 w0026_0003_piece15))

private theorem w0026_0004_piece16 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 16=true := by decide +kernel
private theorem w0026_0004_piece17 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 17=true := by decide +kernel
private theorem w0026_0004_piece18 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 18=true := by decide +kernel
private theorem w0026_0004_piece19 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 19=true := by decide +kernel
private theorem w0026_0004 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w0026_0004_piece16 w0026_0004_piece17) (join_windows (step := 24) (j := 9) w0026_0004_piece18 w0026_0004_piece19))

private theorem w0026_0005_piece20 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 20=true := by decide +kernel
private theorem w0026_0005_piece21 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 21=true := by decide +kernel
private theorem w0026_0005_piece22 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 22=true := by decide +kernel
private theorem w0026_0005_piece23 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 23=true := by decide +kernel
private theorem w0026_0005 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w0026_0005_piece20 w0026_0005_piece21) (join_windows (step := 24) (j := 11) w0026_0005_piece22 w0026_0005_piece23))

private theorem w0026_0006_piece24 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 24=true := by decide +kernel
private theorem w0026_0006_piece25 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 25=true := by decide +kernel
private theorem w0026_0006_piece26 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 26=true := by decide +kernel
private theorem w0026_0006_piece27 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 27=true := by decide +kernel
private theorem w0026_0006 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w0026_0006_piece24 w0026_0006_piece25) (join_windows (step := 24) (j := 13) w0026_0006_piece26 w0026_0006_piece27))

private theorem w0026_0007_piece28 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 28=true := by decide +kernel
private theorem w0026_0007_piece29 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 29=true := by decide +kernel
private theorem w0026_0007_piece30 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 30=true := by decide +kernel
private theorem w0026_0007_piece31 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 31=true := by decide +kernel
private theorem w0026_0007 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w0026_0007_piece28 w0026_0007_piece29) (join_windows (step := 24) (j := 15) w0026_0007_piece30 w0026_0007_piece31))

private theorem w0026_0008_piece32 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 32=true := by decide +kernel
private theorem w0026_0008_piece33 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 33=true := by decide +kernel
private theorem w0026_0008_piece34 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 34=true := by decide +kernel
private theorem w0026_0008_piece35 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 35=true := by decide +kernel
private theorem w0026_0008 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w0026_0008_piece32 w0026_0008_piece33) (join_windows (step := 24) (j := 17) w0026_0008_piece34 w0026_0008_piece35))

private theorem w0026_0009_piece36 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 36=true := by decide +kernel
private theorem w0026_0009_piece37 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 37=true := by decide +kernel
private theorem w0026_0009_piece38 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 38=true := by decide +kernel
private theorem w0026_0009_piece39 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 39=true := by decide +kernel
private theorem w0026_0009 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w0026_0009_piece36 w0026_0009_piece37) (join_windows (step := 24) (j := 19) w0026_0009_piece38 w0026_0009_piece39))

private theorem w0026_0010_piece40 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 40=true := by decide +kernel
private theorem w0026_0010_piece41 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 41=true := by decide +kernel
private theorem w0026_0010_piece42 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 42=true := by decide +kernel
private theorem w0026_0010_piece43 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 43=true := by decide +kernel
private theorem w0026_0010 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w0026_0010_piece40 w0026_0010_piece41) (join_windows (step := 24) (j := 21) w0026_0010_piece42 w0026_0010_piece43))

private theorem w0026_0011_piece44 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 44=true := by decide +kernel
private theorem w0026_0011_piece45 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 45=true := by decide +kernel
private theorem w0026_0011_piece46 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 46=true := by decide +kernel
private theorem w0026_0011_piece47 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 47=true := by decide +kernel
private theorem w0026_0011 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w0026_0011_piece44 w0026_0011_piece45) (join_windows (step := 24) (j := 23) w0026_0011_piece46 w0026_0011_piece47))

private theorem w0026_0012_piece48 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 48=true := by decide +kernel
private theorem w0026_0012_piece49 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 49=true := by decide +kernel
private theorem w0026_0012_piece50 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 50=true := by decide +kernel
private theorem w0026_0012_piece51 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 51=true := by decide +kernel
private theorem w0026_0012 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w0026_0012_piece48 w0026_0012_piece49) (join_windows (step := 24) (j := 25) w0026_0012_piece50 w0026_0012_piece51))

private theorem w0026_0013_piece52 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 52=true := by decide +kernel
private theorem w0026_0013_piece53 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 53=true := by decide +kernel
private theorem w0026_0013_piece54 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 54=true := by decide +kernel
private theorem w0026_0013_piece55 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 55=true := by decide +kernel
private theorem w0026_0013 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w0026_0013_piece52 w0026_0013_piece53) (join_windows (step := 24) (j := 27) w0026_0013_piece54 w0026_0013_piece55))

private theorem w0026_0014_piece56 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 56=true := by decide +kernel
private theorem w0026_0014_piece57 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 57=true := by decide +kernel
private theorem w0026_0014_piece58 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 58=true := by decide +kernel
private theorem w0026_0014_piece59 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 59=true := by decide +kernel
private theorem w0026_0014 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w0026_0014_piece56 w0026_0014_piece57) (join_windows (step := 24) (j := 29) w0026_0014_piece58 w0026_0014_piece59))

private theorem w0026_0015_piece60 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 60=true := by decide +kernel
private theorem w0026_0015_piece61 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 61=true := by decide +kernel
private theorem w0026_0015_piece62 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 62=true := by decide +kernel
private theorem w0026_0015_piece63 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 63=true := by decide +kernel
private theorem w0026_0015 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w0026_0015_piece60 w0026_0015_piece61) (join_windows (step := 24) (j := 31) w0026_0015_piece62 w0026_0015_piece63))

private theorem w0026_0016_piece64 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 64=true := by decide +kernel
private theorem w0026_0016_piece65 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 65=true := by decide +kernel
private theorem w0026_0016_piece66 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 66=true := by decide +kernel
private theorem w0026_0016_piece67 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 67=true := by decide +kernel
private theorem w0026_0016 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w0026_0016_piece64 w0026_0016_piece65) (join_windows (step := 24) (j := 33) w0026_0016_piece66 w0026_0016_piece67))

private theorem w0026_0017_piece68 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 68=true := by decide +kernel
private theorem w0026_0017_piece69 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 69=true := by decide +kernel
private theorem w0026_0017_piece70 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 70=true := by decide +kernel
private theorem w0026_0017_piece71 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 71=true := by decide +kernel
private theorem w0026_0017 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w0026_0017_piece68 w0026_0017_piece69) (join_windows (step := 24) (j := 35) w0026_0017_piece70 w0026_0017_piece71))

private theorem w0026_0018_piece72 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 72=true := by decide +kernel
private theorem w0026_0018_piece73 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 73=true := by decide +kernel
private theorem w0026_0018_piece74 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 74=true := by decide +kernel
private theorem w0026_0018_piece75 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 75=true := by decide +kernel
private theorem w0026_0018 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w0026_0018_piece72 w0026_0018_piece73) (join_windows (step := 24) (j := 37) w0026_0018_piece74 w0026_0018_piece75))

private theorem w0026_0019_piece76 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 76=true := by decide +kernel
private theorem w0026_0019_piece77 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 77=true := by decide +kernel
private theorem w0026_0019_piece78 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 78=true := by decide +kernel
private theorem w0026_0019_piece79 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 79=true := by decide +kernel
private theorem w0026_0019 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w0026_0019_piece76 w0026_0019_piece77) (join_windows (step := 24) (j := 39) w0026_0019_piece78 w0026_0019_piece79))

private theorem w0026_0020_piece80 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 80=true := by decide +kernel
private theorem w0026_0020_piece81 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 81=true := by decide +kernel
private theorem w0026_0020_piece82 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 82=true := by decide +kernel
private theorem w0026_0020_piece83 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 83=true := by decide +kernel
private theorem w0026_0020 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w0026_0020_piece80 w0026_0020_piece81) (join_windows (step := 24) (j := 41) w0026_0020_piece82 w0026_0020_piece83))

private theorem w0026_0021_piece84 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 84=true := by decide +kernel
private theorem w0026_0021_piece85 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 85=true := by decide +kernel
private theorem w0026_0021_piece86 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 86=true := by decide +kernel
private theorem w0026_0021_piece87 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 24 87=true := by decide +kernel
private theorem w0026_0021 : Machine.window 11 0 Numbers.base0026 PriceData.ledger0026 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w0026_0021_piece84 w0026_0021_piece85) (join_windows (step := 24) (j := 43) w0026_0021_piece86 w0026_0021_piece87))

theorem batch0026_0000 : Machine.batch 11 0 Numbers.base0026 PriceData.ledger0026 96 0 22=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0026_0000) w0026_0001) w0026_0002) w0026_0003) w0026_0004) w0026_0005) w0026_0006) w0026_0007) w0026_0008) w0026_0009) w0026_0010) w0026_0011) w0026_0012) w0026_0013) w0026_0014) w0026_0015) w0026_0016) w0026_0017) w0026_0018) w0026_0019) w0026_0020) w0026_0021)

end Levine.BookPair.IntegerChecks
