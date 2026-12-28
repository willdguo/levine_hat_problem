import Levine.BookPairNumbers.Part042
import Levine.BookPairPriceData.Part042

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

private theorem w0991_0000_piece0 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 0=true := by decide +kernel
private theorem w0991_0000_piece1 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 1=true := by decide +kernel
private theorem w0991_0000 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 0=true :=
  (join_windows (step := 48) (j := 0) w0991_0000_piece0 w0991_0000_piece1)

private theorem w0991_0001_piece2 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 2=true := by decide +kernel
private theorem w0991_0001_piece3 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 3=true := by decide +kernel
private theorem w0991_0001 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 1=true :=
  (join_windows (step := 48) (j := 1) w0991_0001_piece2 w0991_0001_piece3)

private theorem w0991_0002_piece4 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 4=true := by decide +kernel
private theorem w0991_0002_piece5 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 5=true := by decide +kernel
private theorem w0991_0002 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 2=true :=
  (join_windows (step := 48) (j := 2) w0991_0002_piece4 w0991_0002_piece5)

private theorem w0991_0003_piece6 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 6=true := by decide +kernel
private theorem w0991_0003_piece7 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 7=true := by decide +kernel
private theorem w0991_0003 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 3=true :=
  (join_windows (step := 48) (j := 3) w0991_0003_piece6 w0991_0003_piece7)

private theorem w0991_0004_piece8 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 8=true := by decide +kernel
private theorem w0991_0004_piece9 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 9=true := by decide +kernel
private theorem w0991_0004 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 4=true :=
  (join_windows (step := 48) (j := 4) w0991_0004_piece8 w0991_0004_piece9)

private theorem w0991_0005_piece10 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 10=true := by decide +kernel
private theorem w0991_0005_piece11 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 11=true := by decide +kernel
private theorem w0991_0005 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 5=true :=
  (join_windows (step := 48) (j := 5) w0991_0005_piece10 w0991_0005_piece11)

private theorem w0991_0006_piece12 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 12=true := by decide +kernel
private theorem w0991_0006_piece13 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 13=true := by decide +kernel
private theorem w0991_0006 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 6=true :=
  (join_windows (step := 48) (j := 6) w0991_0006_piece12 w0991_0006_piece13)

private theorem w0991_0007_piece14 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 14=true := by decide +kernel
private theorem w0991_0007_piece15 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 15=true := by decide +kernel
private theorem w0991_0007 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 7=true :=
  (join_windows (step := 48) (j := 7) w0991_0007_piece14 w0991_0007_piece15)

private theorem w0991_0008_piece16 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 16=true := by decide +kernel
private theorem w0991_0008_piece17 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 17=true := by decide +kernel
private theorem w0991_0008 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 8=true :=
  (join_windows (step := 48) (j := 8) w0991_0008_piece16 w0991_0008_piece17)

private theorem w0991_0009_piece18 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 18=true := by decide +kernel
private theorem w0991_0009_piece19 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 19=true := by decide +kernel
private theorem w0991_0009 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 9=true :=
  (join_windows (step := 48) (j := 9) w0991_0009_piece18 w0991_0009_piece19)

private theorem w0991_0010_piece20 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 20=true := by decide +kernel
private theorem w0991_0010_piece21 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 21=true := by decide +kernel
private theorem w0991_0010 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 10=true :=
  (join_windows (step := 48) (j := 10) w0991_0010_piece20 w0991_0010_piece21)

private theorem w0991_0011_piece22 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 22=true := by decide +kernel
private theorem w0991_0011_piece23 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 23=true := by decide +kernel
private theorem w0991_0011 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 11=true :=
  (join_windows (step := 48) (j := 11) w0991_0011_piece22 w0991_0011_piece23)

private theorem w0991_0012_piece24 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 24=true := by decide +kernel
private theorem w0991_0012_piece25 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 25=true := by decide +kernel
private theorem w0991_0012 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 12=true :=
  (join_windows (step := 48) (j := 12) w0991_0012_piece24 w0991_0012_piece25)

private theorem w0991_0013_piece26 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 26=true := by decide +kernel
private theorem w0991_0013_piece27 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 27=true := by decide +kernel
private theorem w0991_0013 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 13=true :=
  (join_windows (step := 48) (j := 13) w0991_0013_piece26 w0991_0013_piece27)

private theorem w0991_0014_piece28 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 28=true := by decide +kernel
private theorem w0991_0014_piece29 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 29=true := by decide +kernel
private theorem w0991_0014 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 14=true :=
  (join_windows (step := 48) (j := 14) w0991_0014_piece28 w0991_0014_piece29)

private theorem w0991_0015_piece30 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 30=true := by decide +kernel
private theorem w0991_0015_piece31 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 31=true := by decide +kernel
private theorem w0991_0015 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 15=true :=
  (join_windows (step := 48) (j := 15) w0991_0015_piece30 w0991_0015_piece31)

private theorem w0991_0016_piece32 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 32=true := by decide +kernel
private theorem w0991_0016_piece33 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 33=true := by decide +kernel
private theorem w0991_0016 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 16=true :=
  (join_windows (step := 48) (j := 16) w0991_0016_piece32 w0991_0016_piece33)

private theorem w0991_0017_piece34 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 34=true := by decide +kernel
private theorem w0991_0017_piece35 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 35=true := by decide +kernel
private theorem w0991_0017 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 17=true :=
  (join_windows (step := 48) (j := 17) w0991_0017_piece34 w0991_0017_piece35)

private theorem w0991_0018_piece36 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 36=true := by decide +kernel
private theorem w0991_0018_piece37 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 37=true := by decide +kernel
private theorem w0991_0018 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 18=true :=
  (join_windows (step := 48) (j := 18) w0991_0018_piece36 w0991_0018_piece37)

private theorem w0991_0019_piece38 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 38=true := by decide +kernel
private theorem w0991_0019_piece39 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 39=true := by decide +kernel
private theorem w0991_0019 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 19=true :=
  (join_windows (step := 48) (j := 19) w0991_0019_piece38 w0991_0019_piece39)

private theorem w0991_0020_piece40 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 40=true := by decide +kernel
private theorem w0991_0020_piece41 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 48 41=true := by decide +kernel
private theorem w0991_0020 : Machine.window 9 0 Numbers.base0991 PriceData.ledger0991 96 20=true :=
  (join_windows (step := 48) (j := 20) w0991_0020_piece40 w0991_0020_piece41)

theorem batch0991_0000 : Machine.batch 9 0 Numbers.base0991 PriceData.ledger0991 96 0 21=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0991_0000) w0991_0001) w0991_0002) w0991_0003) w0991_0004) w0991_0005) w0991_0006) w0991_0007) w0991_0008) w0991_0009) w0991_0010) w0991_0011) w0991_0012) w0991_0013) w0991_0014) w0991_0015) w0991_0016) w0991_0017) w0991_0018) w0991_0019) w0991_0020)

private theorem w0989_0000_piece0 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 0=true := by decide +kernel
private theorem w0989_0000_piece1 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 1=true := by decide +kernel
private theorem w0989_0000 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 0=true :=
  (join_windows (step := 48) (j := 0) w0989_0000_piece0 w0989_0000_piece1)

private theorem w0989_0001_piece2 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 2=true := by decide +kernel
private theorem w0989_0001_piece3 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 3=true := by decide +kernel
private theorem w0989_0001 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 1=true :=
  (join_windows (step := 48) (j := 1) w0989_0001_piece2 w0989_0001_piece3)

private theorem w0989_0002_piece4 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 4=true := by decide +kernel
private theorem w0989_0002_piece5 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 5=true := by decide +kernel
private theorem w0989_0002 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 2=true :=
  (join_windows (step := 48) (j := 2) w0989_0002_piece4 w0989_0002_piece5)

private theorem w0989_0003_piece6 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 6=true := by decide +kernel
private theorem w0989_0003_piece7 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 7=true := by decide +kernel
private theorem w0989_0003 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 3=true :=
  (join_windows (step := 48) (j := 3) w0989_0003_piece6 w0989_0003_piece7)

private theorem w0989_0004_piece8 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 8=true := by decide +kernel
private theorem w0989_0004_piece9 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 9=true := by decide +kernel
private theorem w0989_0004 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 4=true :=
  (join_windows (step := 48) (j := 4) w0989_0004_piece8 w0989_0004_piece9)

private theorem w0989_0005_piece10 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 10=true := by decide +kernel
private theorem w0989_0005_piece11 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 11=true := by decide +kernel
private theorem w0989_0005 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 5=true :=
  (join_windows (step := 48) (j := 5) w0989_0005_piece10 w0989_0005_piece11)

private theorem w0989_0006_piece12 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 12=true := by decide +kernel
private theorem w0989_0006_piece13 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 13=true := by decide +kernel
private theorem w0989_0006 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 6=true :=
  (join_windows (step := 48) (j := 6) w0989_0006_piece12 w0989_0006_piece13)

private theorem w0989_0007_piece14 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 14=true := by decide +kernel
private theorem w0989_0007_piece15 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 15=true := by decide +kernel
private theorem w0989_0007 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 7=true :=
  (join_windows (step := 48) (j := 7) w0989_0007_piece14 w0989_0007_piece15)

private theorem w0989_0008_piece16 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 16=true := by decide +kernel
private theorem w0989_0008_piece17 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 17=true := by decide +kernel
private theorem w0989_0008 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 8=true :=
  (join_windows (step := 48) (j := 8) w0989_0008_piece16 w0989_0008_piece17)

private theorem w0989_0009_piece18 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 18=true := by decide +kernel
private theorem w0989_0009_piece19 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 19=true := by decide +kernel
private theorem w0989_0009 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 9=true :=
  (join_windows (step := 48) (j := 9) w0989_0009_piece18 w0989_0009_piece19)

private theorem w0989_0010_piece20 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 20=true := by decide +kernel
private theorem w0989_0010_piece21 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 21=true := by decide +kernel
private theorem w0989_0010 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 10=true :=
  (join_windows (step := 48) (j := 10) w0989_0010_piece20 w0989_0010_piece21)

private theorem w0989_0011_piece22 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 22=true := by decide +kernel
private theorem w0989_0011_piece23 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 23=true := by decide +kernel
private theorem w0989_0011 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 11=true :=
  (join_windows (step := 48) (j := 11) w0989_0011_piece22 w0989_0011_piece23)

private theorem w0989_0012_piece24 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 24=true := by decide +kernel
private theorem w0989_0012_piece25 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 25=true := by decide +kernel
private theorem w0989_0012 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 12=true :=
  (join_windows (step := 48) (j := 12) w0989_0012_piece24 w0989_0012_piece25)

private theorem w0989_0013_piece26 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 26=true := by decide +kernel
private theorem w0989_0013_piece27 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 27=true := by decide +kernel
private theorem w0989_0013 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 13=true :=
  (join_windows (step := 48) (j := 13) w0989_0013_piece26 w0989_0013_piece27)

private theorem w0989_0014_piece28 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 28=true := by decide +kernel
private theorem w0989_0014_piece29 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 29=true := by decide +kernel
private theorem w0989_0014 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 14=true :=
  (join_windows (step := 48) (j := 14) w0989_0014_piece28 w0989_0014_piece29)

private theorem w0989_0015_piece30 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 30=true := by decide +kernel
private theorem w0989_0015_piece31 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 31=true := by decide +kernel
private theorem w0989_0015 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 15=true :=
  (join_windows (step := 48) (j := 15) w0989_0015_piece30 w0989_0015_piece31)

private theorem w0989_0016_piece32 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 32=true := by decide +kernel
private theorem w0989_0016_piece33 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 33=true := by decide +kernel
private theorem w0989_0016 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 16=true :=
  (join_windows (step := 48) (j := 16) w0989_0016_piece32 w0989_0016_piece33)

private theorem w0989_0017_piece34 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 34=true := by decide +kernel
private theorem w0989_0017_piece35 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 35=true := by decide +kernel
private theorem w0989_0017 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 17=true :=
  (join_windows (step := 48) (j := 17) w0989_0017_piece34 w0989_0017_piece35)

private theorem w0989_0018_piece36 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 36=true := by decide +kernel
private theorem w0989_0018_piece37 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 37=true := by decide +kernel
private theorem w0989_0018 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 18=true :=
  (join_windows (step := 48) (j := 18) w0989_0018_piece36 w0989_0018_piece37)

private theorem w0989_0019_piece38 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 38=true := by decide +kernel
private theorem w0989_0019_piece39 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 39=true := by decide +kernel
private theorem w0989_0019 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 19=true :=
  (join_windows (step := 48) (j := 19) w0989_0019_piece38 w0989_0019_piece39)

private theorem w0989_0020_piece40 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 40=true := by decide +kernel
private theorem w0989_0020_piece41 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 41=true := by decide +kernel
private theorem w0989_0020 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 20=true :=
  (join_windows (step := 48) (j := 20) w0989_0020_piece40 w0989_0020_piece41)

private theorem w0989_0021_piece42 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 42=true := by decide +kernel
private theorem w0989_0021_piece43 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 43=true := by decide +kernel
private theorem w0989_0021 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 21=true :=
  (join_windows (step := 48) (j := 21) w0989_0021_piece42 w0989_0021_piece43)

private theorem w0989_0022_piece44 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 44=true := by decide +kernel
private theorem w0989_0022_piece45 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 45=true := by decide +kernel
private theorem w0989_0022 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 22=true :=
  (join_windows (step := 48) (j := 22) w0989_0022_piece44 w0989_0022_piece45)

private theorem w0989_0023_piece46 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 46=true := by decide +kernel
private theorem w0989_0023_piece47 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 47=true := by decide +kernel
private theorem w0989_0023 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 23=true :=
  (join_windows (step := 48) (j := 23) w0989_0023_piece46 w0989_0023_piece47)

private theorem w0989_0024_piece48 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 48=true := by decide +kernel
private theorem w0989_0024_piece49 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 49=true := by decide +kernel
private theorem w0989_0024 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 24=true :=
  (join_windows (step := 48) (j := 24) w0989_0024_piece48 w0989_0024_piece49)

private theorem w0989_0025_piece50 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 50=true := by decide +kernel
private theorem w0989_0025_piece51 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 51=true := by decide +kernel
private theorem w0989_0025 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 25=true :=
  (join_windows (step := 48) (j := 25) w0989_0025_piece50 w0989_0025_piece51)

private theorem w0989_0026_piece52 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 52=true := by decide +kernel
private theorem w0989_0026_piece53 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 53=true := by decide +kernel
private theorem w0989_0026 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 26=true :=
  (join_windows (step := 48) (j := 26) w0989_0026_piece52 w0989_0026_piece53)

private theorem w0989_0027_piece54 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 54=true := by decide +kernel
private theorem w0989_0027_piece55 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 55=true := by decide +kernel
private theorem w0989_0027 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 27=true :=
  (join_windows (step := 48) (j := 27) w0989_0027_piece54 w0989_0027_piece55)

private theorem w0989_0028_piece56 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 56=true := by decide +kernel
private theorem w0989_0028_piece57 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 57=true := by decide +kernel
private theorem w0989_0028 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 28=true :=
  (join_windows (step := 48) (j := 28) w0989_0028_piece56 w0989_0028_piece57)

private theorem w0989_0029_piece58 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 58=true := by decide +kernel
private theorem w0989_0029_piece59 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 59=true := by decide +kernel
private theorem w0989_0029 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 29=true :=
  (join_windows (step := 48) (j := 29) w0989_0029_piece58 w0989_0029_piece59)

private theorem w0989_0030_piece60 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 60=true := by decide +kernel
private theorem w0989_0030_piece61 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 61=true := by decide +kernel
private theorem w0989_0030 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 30=true :=
  (join_windows (step := 48) (j := 30) w0989_0030_piece60 w0989_0030_piece61)

private theorem w0989_0031_piece62 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 62=true := by decide +kernel
private theorem w0989_0031_piece63 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 48 63=true := by decide +kernel
private theorem w0989_0031 : Machine.window 10 0 Numbers.base0989 PriceData.ledger0989 96 31=true :=
  (join_windows (step := 48) (j := 31) w0989_0031_piece62 w0989_0031_piece63)

theorem batch0989_0000 : Machine.batch 10 0 Numbers.base0989 PriceData.ledger0989 96 0 32=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0989_0000) w0989_0001) w0989_0002) w0989_0003) w0989_0004) w0989_0005) w0989_0006) w0989_0007) w0989_0008) w0989_0009) w0989_0010) w0989_0011) w0989_0012) w0989_0013) w0989_0014) w0989_0015) w0989_0016) w0989_0017) w0989_0018) w0989_0019) w0989_0020) w0989_0021) w0989_0022) w0989_0023) w0989_0024) w0989_0025) w0989_0026) w0989_0027) w0989_0028) w0989_0029) w0989_0030) w0989_0031)

end Levine.BookPair.IntegerChecks
