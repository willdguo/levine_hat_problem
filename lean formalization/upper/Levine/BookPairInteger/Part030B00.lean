import Levine.BookPairNumbers.Part030
import Levine.BookPairPriceData.Part030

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

private theorem w0224_0000_piece0 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 0=true := by decide +kernel
private theorem w0224_0000_piece1 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 1=true := by decide +kernel
private theorem w0224_0000 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 0=true :=
  (join_windows (step := 48) (j := 0) w0224_0000_piece0 w0224_0000_piece1)

private theorem w0224_0001_piece2 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 2=true := by decide +kernel
private theorem w0224_0001_piece3 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 3=true := by decide +kernel
private theorem w0224_0001 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 1=true :=
  (join_windows (step := 48) (j := 1) w0224_0001_piece2 w0224_0001_piece3)

private theorem w0224_0002_piece4 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 4=true := by decide +kernel
private theorem w0224_0002_piece5 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 5=true := by decide +kernel
private theorem w0224_0002 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 2=true :=
  (join_windows (step := 48) (j := 2) w0224_0002_piece4 w0224_0002_piece5)

private theorem w0224_0003_piece6 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 6=true := by decide +kernel
private theorem w0224_0003_piece7 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 7=true := by decide +kernel
private theorem w0224_0003 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 3=true :=
  (join_windows (step := 48) (j := 3) w0224_0003_piece6 w0224_0003_piece7)

private theorem w0224_0004_piece8 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 8=true := by decide +kernel
private theorem w0224_0004_piece9 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 9=true := by decide +kernel
private theorem w0224_0004 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 4=true :=
  (join_windows (step := 48) (j := 4) w0224_0004_piece8 w0224_0004_piece9)

private theorem w0224_0005_piece10 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 10=true := by decide +kernel
private theorem w0224_0005_piece11 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 11=true := by decide +kernel
private theorem w0224_0005 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 5=true :=
  (join_windows (step := 48) (j := 5) w0224_0005_piece10 w0224_0005_piece11)

private theorem w0224_0006_piece12 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 12=true := by decide +kernel
private theorem w0224_0006_piece13 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 13=true := by decide +kernel
private theorem w0224_0006 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 6=true :=
  (join_windows (step := 48) (j := 6) w0224_0006_piece12 w0224_0006_piece13)

private theorem w0224_0007_piece14 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 14=true := by decide +kernel
private theorem w0224_0007_piece15 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 15=true := by decide +kernel
private theorem w0224_0007 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 7=true :=
  (join_windows (step := 48) (j := 7) w0224_0007_piece14 w0224_0007_piece15)

private theorem w0224_0008_piece16 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 16=true := by decide +kernel
private theorem w0224_0008_piece17 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 17=true := by decide +kernel
private theorem w0224_0008 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 8=true :=
  (join_windows (step := 48) (j := 8) w0224_0008_piece16 w0224_0008_piece17)

private theorem w0224_0009_piece18 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 18=true := by decide +kernel
private theorem w0224_0009_piece19 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 19=true := by decide +kernel
private theorem w0224_0009 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 9=true :=
  (join_windows (step := 48) (j := 9) w0224_0009_piece18 w0224_0009_piece19)

private theorem w0224_0010_piece20 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 20=true := by decide +kernel
private theorem w0224_0010_piece21 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 21=true := by decide +kernel
private theorem w0224_0010 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 10=true :=
  (join_windows (step := 48) (j := 10) w0224_0010_piece20 w0224_0010_piece21)

private theorem w0224_0011_piece22 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 22=true := by decide +kernel
private theorem w0224_0011_piece23 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 23=true := by decide +kernel
private theorem w0224_0011 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 11=true :=
  (join_windows (step := 48) (j := 11) w0224_0011_piece22 w0224_0011_piece23)

private theorem w0224_0012_piece24 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 24=true := by decide +kernel
private theorem w0224_0012_piece25 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 48 25=true := by decide +kernel
private theorem w0224_0012 : Machine.window 9 0 Numbers.base0224 PriceData.ledger0224 96 12=true :=
  (join_windows (step := 48) (j := 12) w0224_0012_piece24 w0224_0012_piece25)

theorem batch0224_0000 : Machine.batch 9 0 Numbers.base0224 PriceData.ledger0224 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0224_0000) w0224_0001) w0224_0002) w0224_0003) w0224_0004) w0224_0005) w0224_0006) w0224_0007) w0224_0008) w0224_0009) w0224_0010) w0224_0011) w0224_0012)

private theorem w0221_0000_piece0 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 0=true := by decide +kernel
private theorem w0221_0000_piece1 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 1=true := by decide +kernel
private theorem w0221_0000 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 0=true :=
  (join_windows (step := 48) (j := 0) w0221_0000_piece0 w0221_0000_piece1)

private theorem w0221_0001_piece2 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 2=true := by decide +kernel
private theorem w0221_0001_piece3 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 3=true := by decide +kernel
private theorem w0221_0001 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 1=true :=
  (join_windows (step := 48) (j := 1) w0221_0001_piece2 w0221_0001_piece3)

private theorem w0221_0002_piece4 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 4=true := by decide +kernel
private theorem w0221_0002_piece5 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 5=true := by decide +kernel
private theorem w0221_0002 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 2=true :=
  (join_windows (step := 48) (j := 2) w0221_0002_piece4 w0221_0002_piece5)

private theorem w0221_0003_piece6 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 6=true := by decide +kernel
private theorem w0221_0003_piece7 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 7=true := by decide +kernel
private theorem w0221_0003 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 3=true :=
  (join_windows (step := 48) (j := 3) w0221_0003_piece6 w0221_0003_piece7)

private theorem w0221_0004_piece8 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 8=true := by decide +kernel
private theorem w0221_0004_piece9 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 9=true := by decide +kernel
private theorem w0221_0004 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 4=true :=
  (join_windows (step := 48) (j := 4) w0221_0004_piece8 w0221_0004_piece9)

private theorem w0221_0005_piece10 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 10=true := by decide +kernel
private theorem w0221_0005_piece11 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 11=true := by decide +kernel
private theorem w0221_0005 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 5=true :=
  (join_windows (step := 48) (j := 5) w0221_0005_piece10 w0221_0005_piece11)

private theorem w0221_0006_piece12 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 12=true := by decide +kernel
private theorem w0221_0006_piece13 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 13=true := by decide +kernel
private theorem w0221_0006 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 6=true :=
  (join_windows (step := 48) (j := 6) w0221_0006_piece12 w0221_0006_piece13)

private theorem w0221_0007_piece14 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 14=true := by decide +kernel
private theorem w0221_0007_piece15 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 15=true := by decide +kernel
private theorem w0221_0007 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 7=true :=
  (join_windows (step := 48) (j := 7) w0221_0007_piece14 w0221_0007_piece15)

private theorem w0221_0008_piece16 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 16=true := by decide +kernel
private theorem w0221_0008_piece17 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 17=true := by decide +kernel
private theorem w0221_0008 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 8=true :=
  (join_windows (step := 48) (j := 8) w0221_0008_piece16 w0221_0008_piece17)

private theorem w0221_0009_piece18 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 18=true := by decide +kernel
private theorem w0221_0009_piece19 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 19=true := by decide +kernel
private theorem w0221_0009 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 9=true :=
  (join_windows (step := 48) (j := 9) w0221_0009_piece18 w0221_0009_piece19)

private theorem w0221_0010_piece20 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 20=true := by decide +kernel
private theorem w0221_0010_piece21 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 21=true := by decide +kernel
private theorem w0221_0010 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 10=true :=
  (join_windows (step := 48) (j := 10) w0221_0010_piece20 w0221_0010_piece21)

private theorem w0221_0011_piece22 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 22=true := by decide +kernel
private theorem w0221_0011_piece23 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 23=true := by decide +kernel
private theorem w0221_0011 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 11=true :=
  (join_windows (step := 48) (j := 11) w0221_0011_piece22 w0221_0011_piece23)

private theorem w0221_0012_piece24 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 24=true := by decide +kernel
private theorem w0221_0012_piece25 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 25=true := by decide +kernel
private theorem w0221_0012 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 12=true :=
  (join_windows (step := 48) (j := 12) w0221_0012_piece24 w0221_0012_piece25)

private theorem w0221_0013_piece26 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 26=true := by decide +kernel
private theorem w0221_0013_piece27 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 27=true := by decide +kernel
private theorem w0221_0013 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 13=true :=
  (join_windows (step := 48) (j := 13) w0221_0013_piece26 w0221_0013_piece27)

private theorem w0221_0014_piece28 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 28=true := by decide +kernel
private theorem w0221_0014_piece29 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 29=true := by decide +kernel
private theorem w0221_0014 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 14=true :=
  (join_windows (step := 48) (j := 14) w0221_0014_piece28 w0221_0014_piece29)

private theorem w0221_0015_piece30 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 30=true := by decide +kernel
private theorem w0221_0015_piece31 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 31=true := by decide +kernel
private theorem w0221_0015 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 15=true :=
  (join_windows (step := 48) (j := 15) w0221_0015_piece30 w0221_0015_piece31)

private theorem w0221_0016_piece32 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 32=true := by decide +kernel
private theorem w0221_0016_piece33 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 33=true := by decide +kernel
private theorem w0221_0016 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 16=true :=
  (join_windows (step := 48) (j := 16) w0221_0016_piece32 w0221_0016_piece33)

private theorem w0221_0017_piece34 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 34=true := by decide +kernel
private theorem w0221_0017_piece35 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 35=true := by decide +kernel
private theorem w0221_0017 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 17=true :=
  (join_windows (step := 48) (j := 17) w0221_0017_piece34 w0221_0017_piece35)

private theorem w0221_0018_piece36 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 36=true := by decide +kernel
private theorem w0221_0018_piece37 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 48 37=true := by decide +kernel
private theorem w0221_0018 : Machine.window 9 0 Numbers.base0221 PriceData.ledger0221 96 18=true :=
  (join_windows (step := 48) (j := 18) w0221_0018_piece36 w0221_0018_piece37)

theorem batch0221_0000 : Machine.batch 9 0 Numbers.base0221 PriceData.ledger0221 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0221_0000) w0221_0001) w0221_0002) w0221_0003) w0221_0004) w0221_0005) w0221_0006) w0221_0007) w0221_0008) w0221_0009) w0221_0010) w0221_0011) w0221_0012) w0221_0013) w0221_0014) w0221_0015) w0221_0016) w0221_0017) w0221_0018)

end Levine.BookPair.IntegerChecks
