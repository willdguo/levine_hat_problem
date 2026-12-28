import Levine.BookPairNumbers.Part037
import Levine.BookPairPriceData.Part037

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

private theorem w0683_0000_piece0 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 0=true := by decide +kernel
private theorem w0683_0000_piece1 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 1=true := by decide +kernel
private theorem w0683_0000 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 0=true :=
  (join_windows (step := 48) (j := 0) w0683_0000_piece0 w0683_0000_piece1)

private theorem w0683_0001_piece2 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 2=true := by decide +kernel
private theorem w0683_0001_piece3 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 3=true := by decide +kernel
private theorem w0683_0001 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 1=true :=
  (join_windows (step := 48) (j := 1) w0683_0001_piece2 w0683_0001_piece3)

private theorem w0683_0002_piece4 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 4=true := by decide +kernel
private theorem w0683_0002_piece5 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 5=true := by decide +kernel
private theorem w0683_0002 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 2=true :=
  (join_windows (step := 48) (j := 2) w0683_0002_piece4 w0683_0002_piece5)

private theorem w0683_0003_piece6 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 6=true := by decide +kernel
private theorem w0683_0003_piece7 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 7=true := by decide +kernel
private theorem w0683_0003 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 3=true :=
  (join_windows (step := 48) (j := 3) w0683_0003_piece6 w0683_0003_piece7)

private theorem w0683_0004_piece8 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 8=true := by decide +kernel
private theorem w0683_0004_piece9 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 9=true := by decide +kernel
private theorem w0683_0004 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 4=true :=
  (join_windows (step := 48) (j := 4) w0683_0004_piece8 w0683_0004_piece9)

private theorem w0683_0005_piece10 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 10=true := by decide +kernel
private theorem w0683_0005_piece11 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 11=true := by decide +kernel
private theorem w0683_0005 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 5=true :=
  (join_windows (step := 48) (j := 5) w0683_0005_piece10 w0683_0005_piece11)

private theorem w0683_0006_piece12 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 12=true := by decide +kernel
private theorem w0683_0006_piece13 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 13=true := by decide +kernel
private theorem w0683_0006 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 6=true :=
  (join_windows (step := 48) (j := 6) w0683_0006_piece12 w0683_0006_piece13)

private theorem w0683_0007_piece14 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 14=true := by decide +kernel
private theorem w0683_0007_piece15 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 15=true := by decide +kernel
private theorem w0683_0007 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 7=true :=
  (join_windows (step := 48) (j := 7) w0683_0007_piece14 w0683_0007_piece15)

private theorem w0683_0008_piece16 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 16=true := by decide +kernel
private theorem w0683_0008_piece17 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 17=true := by decide +kernel
private theorem w0683_0008 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 8=true :=
  (join_windows (step := 48) (j := 8) w0683_0008_piece16 w0683_0008_piece17)

private theorem w0683_0009_piece18 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 18=true := by decide +kernel
private theorem w0683_0009_piece19 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 19=true := by decide +kernel
private theorem w0683_0009 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 9=true :=
  (join_windows (step := 48) (j := 9) w0683_0009_piece18 w0683_0009_piece19)

private theorem w0683_0010_piece20 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 20=true := by decide +kernel
private theorem w0683_0010_piece21 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 21=true := by decide +kernel
private theorem w0683_0010 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 10=true :=
  (join_windows (step := 48) (j := 10) w0683_0010_piece20 w0683_0010_piece21)

private theorem w0683_0011_piece22 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 22=true := by decide +kernel
private theorem w0683_0011_piece23 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 23=true := by decide +kernel
private theorem w0683_0011 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 11=true :=
  (join_windows (step := 48) (j := 11) w0683_0011_piece22 w0683_0011_piece23)

private theorem w0683_0012_piece24 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 24=true := by decide +kernel
private theorem w0683_0012_piece25 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 25=true := by decide +kernel
private theorem w0683_0012 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 12=true :=
  (join_windows (step := 48) (j := 12) w0683_0012_piece24 w0683_0012_piece25)

private theorem w0683_0013_piece26 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 26=true := by decide +kernel
private theorem w0683_0013_piece27 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 48 27=true := by decide +kernel
private theorem w0683_0013 : Machine.window 10 0 Numbers.base0683 PriceData.ledger0683 96 13=true :=
  (join_windows (step := 48) (j := 13) w0683_0013_piece26 w0683_0013_piece27)

theorem batch0683_0000 : Machine.batch 10 0 Numbers.base0683 PriceData.ledger0683 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0683_0000) w0683_0001) w0683_0002) w0683_0003) w0683_0004) w0683_0005) w0683_0006) w0683_0007) w0683_0008) w0683_0009) w0683_0010) w0683_0011) w0683_0012) w0683_0013)

private theorem w0608_0000_piece0 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 0=true := by decide +kernel
private theorem w0608_0000_piece1 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 1=true := by decide +kernel
private theorem w0608_0000 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 0=true :=
  (join_windows (step := 48) (j := 0) w0608_0000_piece0 w0608_0000_piece1)

private theorem w0608_0001_piece2 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 2=true := by decide +kernel
private theorem w0608_0001_piece3 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 3=true := by decide +kernel
private theorem w0608_0001 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 1=true :=
  (join_windows (step := 48) (j := 1) w0608_0001_piece2 w0608_0001_piece3)

private theorem w0608_0002_piece4 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 4=true := by decide +kernel
private theorem w0608_0002_piece5 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 5=true := by decide +kernel
private theorem w0608_0002 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 2=true :=
  (join_windows (step := 48) (j := 2) w0608_0002_piece4 w0608_0002_piece5)

private theorem w0608_0003_piece6 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 6=true := by decide +kernel
private theorem w0608_0003_piece7 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 7=true := by decide +kernel
private theorem w0608_0003 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 3=true :=
  (join_windows (step := 48) (j := 3) w0608_0003_piece6 w0608_0003_piece7)

private theorem w0608_0004_piece8 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 8=true := by decide +kernel
private theorem w0608_0004_piece9 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 9=true := by decide +kernel
private theorem w0608_0004 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 4=true :=
  (join_windows (step := 48) (j := 4) w0608_0004_piece8 w0608_0004_piece9)

private theorem w0608_0005_piece10 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 10=true := by decide +kernel
private theorem w0608_0005_piece11 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 11=true := by decide +kernel
private theorem w0608_0005 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 5=true :=
  (join_windows (step := 48) (j := 5) w0608_0005_piece10 w0608_0005_piece11)

private theorem w0608_0006_piece12 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 12=true := by decide +kernel
private theorem w0608_0006_piece13 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 13=true := by decide +kernel
private theorem w0608_0006 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 6=true :=
  (join_windows (step := 48) (j := 6) w0608_0006_piece12 w0608_0006_piece13)

private theorem w0608_0007_piece14 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 14=true := by decide +kernel
private theorem w0608_0007_piece15 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 15=true := by decide +kernel
private theorem w0608_0007 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 7=true :=
  (join_windows (step := 48) (j := 7) w0608_0007_piece14 w0608_0007_piece15)

private theorem w0608_0008_piece16 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 16=true := by decide +kernel
private theorem w0608_0008_piece17 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 17=true := by decide +kernel
private theorem w0608_0008 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 8=true :=
  (join_windows (step := 48) (j := 8) w0608_0008_piece16 w0608_0008_piece17)

private theorem w0608_0009_piece18 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 18=true := by decide +kernel
private theorem w0608_0009_piece19 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 19=true := by decide +kernel
private theorem w0608_0009 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 9=true :=
  (join_windows (step := 48) (j := 9) w0608_0009_piece18 w0608_0009_piece19)

private theorem w0608_0010_piece20 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 20=true := by decide +kernel
private theorem w0608_0010_piece21 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 21=true := by decide +kernel
private theorem w0608_0010 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 10=true :=
  (join_windows (step := 48) (j := 10) w0608_0010_piece20 w0608_0010_piece21)

private theorem w0608_0011_piece22 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 22=true := by decide +kernel
private theorem w0608_0011_piece23 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 23=true := by decide +kernel
private theorem w0608_0011 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 11=true :=
  (join_windows (step := 48) (j := 11) w0608_0011_piece22 w0608_0011_piece23)

private theorem w0608_0012_piece24 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 24=true := by decide +kernel
private theorem w0608_0012_piece25 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 25=true := by decide +kernel
private theorem w0608_0012 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 12=true :=
  (join_windows (step := 48) (j := 12) w0608_0012_piece24 w0608_0012_piece25)

private theorem w0608_0013_piece26 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 26=true := by decide +kernel
private theorem w0608_0013_piece27 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 27=true := by decide +kernel
private theorem w0608_0013 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 13=true :=
  (join_windows (step := 48) (j := 13) w0608_0013_piece26 w0608_0013_piece27)

private theorem w0608_0014_piece28 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 28=true := by decide +kernel
private theorem w0608_0014_piece29 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 29=true := by decide +kernel
private theorem w0608_0014 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 14=true :=
  (join_windows (step := 48) (j := 14) w0608_0014_piece28 w0608_0014_piece29)

private theorem w0608_0015_piece30 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 30=true := by decide +kernel
private theorem w0608_0015_piece31 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 31=true := by decide +kernel
private theorem w0608_0015 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 15=true :=
  (join_windows (step := 48) (j := 15) w0608_0015_piece30 w0608_0015_piece31)

private theorem w0608_0016_piece32 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 32=true := by decide +kernel
private theorem w0608_0016_piece33 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 48 33=true := by decide +kernel
private theorem w0608_0016 : Machine.window 9 0 Numbers.base0608 PriceData.ledger0608 96 16=true :=
  (join_windows (step := 48) (j := 16) w0608_0016_piece32 w0608_0016_piece33)

theorem batch0608_0000 : Machine.batch 9 0 Numbers.base0608 PriceData.ledger0608 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0608_0000) w0608_0001) w0608_0002) w0608_0003) w0608_0004) w0608_0005) w0608_0006) w0608_0007) w0608_0008) w0608_0009) w0608_0010) w0608_0011) w0608_0012) w0608_0013) w0608_0014) w0608_0015) w0608_0016)

end Levine.BookPair.IntegerChecks
