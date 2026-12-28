import Levine.BookPairNumbers.Part034
import Levine.BookPairPriceData.Part034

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

private theorem w0282_0000_piece0 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 0=true := by decide +kernel
private theorem w0282_0000_piece1 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 1=true := by decide +kernel
private theorem w0282_0000 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 0=true :=
  (join_windows (step := 48) (j := 0) w0282_0000_piece0 w0282_0000_piece1)

private theorem w0282_0001_piece2 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 2=true := by decide +kernel
private theorem w0282_0001_piece3 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 3=true := by decide +kernel
private theorem w0282_0001 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 1=true :=
  (join_windows (step := 48) (j := 1) w0282_0001_piece2 w0282_0001_piece3)

private theorem w0282_0002_piece4 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 4=true := by decide +kernel
private theorem w0282_0002_piece5 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 5=true := by decide +kernel
private theorem w0282_0002 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 2=true :=
  (join_windows (step := 48) (j := 2) w0282_0002_piece4 w0282_0002_piece5)

private theorem w0282_0003_piece6 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 6=true := by decide +kernel
private theorem w0282_0003_piece7 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 7=true := by decide +kernel
private theorem w0282_0003 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 3=true :=
  (join_windows (step := 48) (j := 3) w0282_0003_piece6 w0282_0003_piece7)

private theorem w0282_0004_piece8 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 8=true := by decide +kernel
private theorem w0282_0004_piece9 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 9=true := by decide +kernel
private theorem w0282_0004 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 4=true :=
  (join_windows (step := 48) (j := 4) w0282_0004_piece8 w0282_0004_piece9)

private theorem w0282_0005_piece10 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 10=true := by decide +kernel
private theorem w0282_0005_piece11 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 11=true := by decide +kernel
private theorem w0282_0005 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 5=true :=
  (join_windows (step := 48) (j := 5) w0282_0005_piece10 w0282_0005_piece11)

private theorem w0282_0006_piece12 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 12=true := by decide +kernel
private theorem w0282_0006_piece13 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 13=true := by decide +kernel
private theorem w0282_0006 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 6=true :=
  (join_windows (step := 48) (j := 6) w0282_0006_piece12 w0282_0006_piece13)

private theorem w0282_0007_piece14 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 14=true := by decide +kernel
private theorem w0282_0007_piece15 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 15=true := by decide +kernel
private theorem w0282_0007 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 7=true :=
  (join_windows (step := 48) (j := 7) w0282_0007_piece14 w0282_0007_piece15)

private theorem w0282_0008_piece16 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 16=true := by decide +kernel
private theorem w0282_0008_piece17 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 17=true := by decide +kernel
private theorem w0282_0008 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 8=true :=
  (join_windows (step := 48) (j := 8) w0282_0008_piece16 w0282_0008_piece17)

private theorem w0282_0009_piece18 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 18=true := by decide +kernel
private theorem w0282_0009_piece19 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 19=true := by decide +kernel
private theorem w0282_0009 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 9=true :=
  (join_windows (step := 48) (j := 9) w0282_0009_piece18 w0282_0009_piece19)

private theorem w0282_0010_piece20 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 20=true := by decide +kernel
private theorem w0282_0010_piece21 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 21=true := by decide +kernel
private theorem w0282_0010 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 10=true :=
  (join_windows (step := 48) (j := 10) w0282_0010_piece20 w0282_0010_piece21)

private theorem w0282_0011_piece22 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 22=true := by decide +kernel
private theorem w0282_0011_piece23 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 23=true := by decide +kernel
private theorem w0282_0011 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 11=true :=
  (join_windows (step := 48) (j := 11) w0282_0011_piece22 w0282_0011_piece23)

private theorem w0282_0012_piece24 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 24=true := by decide +kernel
private theorem w0282_0012_piece25 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 25=true := by decide +kernel
private theorem w0282_0012 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 12=true :=
  (join_windows (step := 48) (j := 12) w0282_0012_piece24 w0282_0012_piece25)

private theorem w0282_0013_piece26 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 26=true := by decide +kernel
private theorem w0282_0013_piece27 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 27=true := by decide +kernel
private theorem w0282_0013 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 13=true :=
  (join_windows (step := 48) (j := 13) w0282_0013_piece26 w0282_0013_piece27)

private theorem w0282_0014_piece28 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 28=true := by decide +kernel
private theorem w0282_0014_piece29 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 48 29=true := by decide +kernel
private theorem w0282_0014 : Machine.window 9 0 Numbers.base0282 PriceData.ledger0282 96 14=true :=
  (join_windows (step := 48) (j := 14) w0282_0014_piece28 w0282_0014_piece29)

theorem batch0282_0000 : Machine.batch 9 0 Numbers.base0282 PriceData.ledger0282 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0282_0000) w0282_0001) w0282_0002) w0282_0003) w0282_0004) w0282_0005) w0282_0006) w0282_0007) w0282_0008) w0282_0009) w0282_0010) w0282_0011) w0282_0012) w0282_0013) w0282_0014)

private theorem w0292_0000_piece0 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 0=true := by decide +kernel
private theorem w0292_0000_piece1 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 1=true := by decide +kernel
private theorem w0292_0000 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 0=true :=
  (join_windows (step := 48) (j := 0) w0292_0000_piece0 w0292_0000_piece1)

private theorem w0292_0001_piece2 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 2=true := by decide +kernel
private theorem w0292_0001_piece3 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 3=true := by decide +kernel
private theorem w0292_0001 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 1=true :=
  (join_windows (step := 48) (j := 1) w0292_0001_piece2 w0292_0001_piece3)

private theorem w0292_0002_piece4 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 4=true := by decide +kernel
private theorem w0292_0002_piece5 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 5=true := by decide +kernel
private theorem w0292_0002 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 2=true :=
  (join_windows (step := 48) (j := 2) w0292_0002_piece4 w0292_0002_piece5)

private theorem w0292_0003_piece6 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 6=true := by decide +kernel
private theorem w0292_0003_piece7 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 7=true := by decide +kernel
private theorem w0292_0003 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 3=true :=
  (join_windows (step := 48) (j := 3) w0292_0003_piece6 w0292_0003_piece7)

private theorem w0292_0004_piece8 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 8=true := by decide +kernel
private theorem w0292_0004_piece9 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 9=true := by decide +kernel
private theorem w0292_0004 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 4=true :=
  (join_windows (step := 48) (j := 4) w0292_0004_piece8 w0292_0004_piece9)

private theorem w0292_0005_piece10 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 10=true := by decide +kernel
private theorem w0292_0005_piece11 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 11=true := by decide +kernel
private theorem w0292_0005 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 5=true :=
  (join_windows (step := 48) (j := 5) w0292_0005_piece10 w0292_0005_piece11)

private theorem w0292_0006_piece12 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 12=true := by decide +kernel
private theorem w0292_0006_piece13 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 13=true := by decide +kernel
private theorem w0292_0006 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 6=true :=
  (join_windows (step := 48) (j := 6) w0292_0006_piece12 w0292_0006_piece13)

private theorem w0292_0007_piece14 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 14=true := by decide +kernel
private theorem w0292_0007_piece15 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 15=true := by decide +kernel
private theorem w0292_0007 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 7=true :=
  (join_windows (step := 48) (j := 7) w0292_0007_piece14 w0292_0007_piece15)

private theorem w0292_0008_piece16 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 16=true := by decide +kernel
private theorem w0292_0008_piece17 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 17=true := by decide +kernel
private theorem w0292_0008 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 8=true :=
  (join_windows (step := 48) (j := 8) w0292_0008_piece16 w0292_0008_piece17)

private theorem w0292_0009_piece18 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 18=true := by decide +kernel
private theorem w0292_0009_piece19 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 19=true := by decide +kernel
private theorem w0292_0009 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 9=true :=
  (join_windows (step := 48) (j := 9) w0292_0009_piece18 w0292_0009_piece19)

private theorem w0292_0010_piece20 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 20=true := by decide +kernel
private theorem w0292_0010_piece21 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 21=true := by decide +kernel
private theorem w0292_0010 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 10=true :=
  (join_windows (step := 48) (j := 10) w0292_0010_piece20 w0292_0010_piece21)

private theorem w0292_0011_piece22 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 22=true := by decide +kernel
private theorem w0292_0011_piece23 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 23=true := by decide +kernel
private theorem w0292_0011 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 11=true :=
  (join_windows (step := 48) (j := 11) w0292_0011_piece22 w0292_0011_piece23)

private theorem w0292_0012_piece24 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 24=true := by decide +kernel
private theorem w0292_0012_piece25 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 25=true := by decide +kernel
private theorem w0292_0012 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 12=true :=
  (join_windows (step := 48) (j := 12) w0292_0012_piece24 w0292_0012_piece25)

private theorem w0292_0013_piece26 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 26=true := by decide +kernel
private theorem w0292_0013_piece27 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 27=true := by decide +kernel
private theorem w0292_0013 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 13=true :=
  (join_windows (step := 48) (j := 13) w0292_0013_piece26 w0292_0013_piece27)

private theorem w0292_0014_piece28 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 28=true := by decide +kernel
private theorem w0292_0014_piece29 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 48 29=true := by decide +kernel
private theorem w0292_0014 : Machine.window 9 0 Numbers.base0292 PriceData.ledger0292 96 14=true :=
  (join_windows (step := 48) (j := 14) w0292_0014_piece28 w0292_0014_piece29)

theorem batch0292_0000 : Machine.batch 9 0 Numbers.base0292 PriceData.ledger0292 96 0 15=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0292_0000) w0292_0001) w0292_0002) w0292_0003) w0292_0004) w0292_0005) w0292_0006) w0292_0007) w0292_0008) w0292_0009) w0292_0010) w0292_0011) w0292_0012) w0292_0013) w0292_0014)

private theorem w0293_0000_piece0 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 0=true := by decide +kernel
private theorem w0293_0000_piece1 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 1=true := by decide +kernel
private theorem w0293_0000 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 0=true :=
  (join_windows (step := 48) (j := 0) w0293_0000_piece0 w0293_0000_piece1)

private theorem w0293_0001_piece2 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 2=true := by decide +kernel
private theorem w0293_0001_piece3 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 3=true := by decide +kernel
private theorem w0293_0001 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 1=true :=
  (join_windows (step := 48) (j := 1) w0293_0001_piece2 w0293_0001_piece3)

private theorem w0293_0002_piece4 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 4=true := by decide +kernel
private theorem w0293_0002_piece5 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 5=true := by decide +kernel
private theorem w0293_0002 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 2=true :=
  (join_windows (step := 48) (j := 2) w0293_0002_piece4 w0293_0002_piece5)

private theorem w0293_0003_piece6 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 6=true := by decide +kernel
private theorem w0293_0003_piece7 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 7=true := by decide +kernel
private theorem w0293_0003 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 3=true :=
  (join_windows (step := 48) (j := 3) w0293_0003_piece6 w0293_0003_piece7)

private theorem w0293_0004_piece8 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 8=true := by decide +kernel
private theorem w0293_0004_piece9 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 9=true := by decide +kernel
private theorem w0293_0004 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 4=true :=
  (join_windows (step := 48) (j := 4) w0293_0004_piece8 w0293_0004_piece9)

private theorem w0293_0005_piece10 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 10=true := by decide +kernel
private theorem w0293_0005_piece11 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 11=true := by decide +kernel
private theorem w0293_0005 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 5=true :=
  (join_windows (step := 48) (j := 5) w0293_0005_piece10 w0293_0005_piece11)

private theorem w0293_0006_piece12 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 12=true := by decide +kernel
private theorem w0293_0006_piece13 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 13=true := by decide +kernel
private theorem w0293_0006 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 6=true :=
  (join_windows (step := 48) (j := 6) w0293_0006_piece12 w0293_0006_piece13)

private theorem w0293_0007_piece14 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 14=true := by decide +kernel
private theorem w0293_0007_piece15 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 15=true := by decide +kernel
private theorem w0293_0007 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 7=true :=
  (join_windows (step := 48) (j := 7) w0293_0007_piece14 w0293_0007_piece15)

private theorem w0293_0008_piece16 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 16=true := by decide +kernel
private theorem w0293_0008_piece17 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 17=true := by decide +kernel
private theorem w0293_0008 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 8=true :=
  (join_windows (step := 48) (j := 8) w0293_0008_piece16 w0293_0008_piece17)

private theorem w0293_0009_piece18 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 18=true := by decide +kernel
private theorem w0293_0009_piece19 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 19=true := by decide +kernel
private theorem w0293_0009 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 9=true :=
  (join_windows (step := 48) (j := 9) w0293_0009_piece18 w0293_0009_piece19)

private theorem w0293_0010_piece20 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 20=true := by decide +kernel
private theorem w0293_0010_piece21 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 21=true := by decide +kernel
private theorem w0293_0010 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 10=true :=
  (join_windows (step := 48) (j := 10) w0293_0010_piece20 w0293_0010_piece21)

private theorem w0293_0011_piece22 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 22=true := by decide +kernel
private theorem w0293_0011_piece23 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 23=true := by decide +kernel
private theorem w0293_0011 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 11=true :=
  (join_windows (step := 48) (j := 11) w0293_0011_piece22 w0293_0011_piece23)

private theorem w0293_0012_piece24 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 24=true := by decide +kernel
private theorem w0293_0012_piece25 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 25=true := by decide +kernel
private theorem w0293_0012 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 12=true :=
  (join_windows (step := 48) (j := 12) w0293_0012_piece24 w0293_0012_piece25)

private theorem w0293_0013_piece26 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 26=true := by decide +kernel
private theorem w0293_0013_piece27 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 27=true := by decide +kernel
private theorem w0293_0013 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 13=true :=
  (join_windows (step := 48) (j := 13) w0293_0013_piece26 w0293_0013_piece27)

private theorem w0293_0014_piece28 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 28=true := by decide +kernel
private theorem w0293_0014_piece29 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 29=true := by decide +kernel
private theorem w0293_0014 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 14=true :=
  (join_windows (step := 48) (j := 14) w0293_0014_piece28 w0293_0014_piece29)

private theorem w0293_0015_piece30 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 30=true := by decide +kernel
private theorem w0293_0015_piece31 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 48 31=true := by decide +kernel
private theorem w0293_0015 : Machine.window 9 0 Numbers.base0293 PriceData.ledger0293 96 15=true :=
  (join_windows (step := 48) (j := 15) w0293_0015_piece30 w0293_0015_piece31)

theorem batch0293_0000 : Machine.batch 9 0 Numbers.base0293 PriceData.ledger0293 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0293_0000) w0293_0001) w0293_0002) w0293_0003) w0293_0004) w0293_0005) w0293_0006) w0293_0007) w0293_0008) w0293_0009) w0293_0010) w0293_0011) w0293_0012) w0293_0013) w0293_0014) w0293_0015)

private theorem w0285_0000_piece0 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 0=true := by decide +kernel
private theorem w0285_0000_piece1 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 1=true := by decide +kernel
private theorem w0285_0000 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 0=true :=
  (join_windows (step := 48) (j := 0) w0285_0000_piece0 w0285_0000_piece1)

private theorem w0285_0001_piece2 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 2=true := by decide +kernel
private theorem w0285_0001_piece3 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 3=true := by decide +kernel
private theorem w0285_0001 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 1=true :=
  (join_windows (step := 48) (j := 1) w0285_0001_piece2 w0285_0001_piece3)

private theorem w0285_0002_piece4 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 4=true := by decide +kernel
private theorem w0285_0002_piece5 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 5=true := by decide +kernel
private theorem w0285_0002 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 2=true :=
  (join_windows (step := 48) (j := 2) w0285_0002_piece4 w0285_0002_piece5)

private theorem w0285_0003_piece6 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 6=true := by decide +kernel
private theorem w0285_0003_piece7 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 7=true := by decide +kernel
private theorem w0285_0003 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 3=true :=
  (join_windows (step := 48) (j := 3) w0285_0003_piece6 w0285_0003_piece7)

private theorem w0285_0004_piece8 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 8=true := by decide +kernel
private theorem w0285_0004_piece9 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 9=true := by decide +kernel
private theorem w0285_0004 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 4=true :=
  (join_windows (step := 48) (j := 4) w0285_0004_piece8 w0285_0004_piece9)

private theorem w0285_0005_piece10 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 10=true := by decide +kernel
private theorem w0285_0005_piece11 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 11=true := by decide +kernel
private theorem w0285_0005 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 5=true :=
  (join_windows (step := 48) (j := 5) w0285_0005_piece10 w0285_0005_piece11)

private theorem w0285_0006_piece12 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 12=true := by decide +kernel
private theorem w0285_0006_piece13 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 13=true := by decide +kernel
private theorem w0285_0006 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 6=true :=
  (join_windows (step := 48) (j := 6) w0285_0006_piece12 w0285_0006_piece13)

private theorem w0285_0007_piece14 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 14=true := by decide +kernel
private theorem w0285_0007_piece15 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 15=true := by decide +kernel
private theorem w0285_0007 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 7=true :=
  (join_windows (step := 48) (j := 7) w0285_0007_piece14 w0285_0007_piece15)

private theorem w0285_0008_piece16 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 16=true := by decide +kernel
private theorem w0285_0008_piece17 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 17=true := by decide +kernel
private theorem w0285_0008 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 8=true :=
  (join_windows (step := 48) (j := 8) w0285_0008_piece16 w0285_0008_piece17)

private theorem w0285_0009_piece18 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 18=true := by decide +kernel
private theorem w0285_0009_piece19 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 19=true := by decide +kernel
private theorem w0285_0009 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 9=true :=
  (join_windows (step := 48) (j := 9) w0285_0009_piece18 w0285_0009_piece19)

private theorem w0285_0010_piece20 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 20=true := by decide +kernel
private theorem w0285_0010_piece21 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 21=true := by decide +kernel
private theorem w0285_0010 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 10=true :=
  (join_windows (step := 48) (j := 10) w0285_0010_piece20 w0285_0010_piece21)

private theorem w0285_0011_piece22 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 22=true := by decide +kernel
private theorem w0285_0011_piece23 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 23=true := by decide +kernel
private theorem w0285_0011 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 11=true :=
  (join_windows (step := 48) (j := 11) w0285_0011_piece22 w0285_0011_piece23)

private theorem w0285_0012_piece24 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 24=true := by decide +kernel
private theorem w0285_0012_piece25 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 25=true := by decide +kernel
private theorem w0285_0012 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 12=true :=
  (join_windows (step := 48) (j := 12) w0285_0012_piece24 w0285_0012_piece25)

private theorem w0285_0013_piece26 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 26=true := by decide +kernel
private theorem w0285_0013_piece27 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 27=true := by decide +kernel
private theorem w0285_0013 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 13=true :=
  (join_windows (step := 48) (j := 13) w0285_0013_piece26 w0285_0013_piece27)

private theorem w0285_0014_piece28 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 28=true := by decide +kernel
private theorem w0285_0014_piece29 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 29=true := by decide +kernel
private theorem w0285_0014 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 14=true :=
  (join_windows (step := 48) (j := 14) w0285_0014_piece28 w0285_0014_piece29)

private theorem w0285_0015_piece30 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 30=true := by decide +kernel
private theorem w0285_0015_piece31 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 31=true := by decide +kernel
private theorem w0285_0015 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 15=true :=
  (join_windows (step := 48) (j := 15) w0285_0015_piece30 w0285_0015_piece31)

private theorem w0285_0016_piece32 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 32=true := by decide +kernel
private theorem w0285_0016_piece33 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 33=true := by decide +kernel
private theorem w0285_0016 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 16=true :=
  (join_windows (step := 48) (j := 16) w0285_0016_piece32 w0285_0016_piece33)

private theorem w0285_0017_piece34 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 34=true := by decide +kernel
private theorem w0285_0017_piece35 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 35=true := by decide +kernel
private theorem w0285_0017 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 17=true :=
  (join_windows (step := 48) (j := 17) w0285_0017_piece34 w0285_0017_piece35)

private theorem w0285_0018_piece36 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 36=true := by decide +kernel
private theorem w0285_0018_piece37 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 48 37=true := by decide +kernel
private theorem w0285_0018 : Machine.window 9 0 Numbers.base0285 PriceData.ledger0285 96 18=true :=
  (join_windows (step := 48) (j := 18) w0285_0018_piece36 w0285_0018_piece37)

theorem batch0285_0000 : Machine.batch 9 0 Numbers.base0285 PriceData.ledger0285 96 0 19=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0285_0000) w0285_0001) w0285_0002) w0285_0003) w0285_0004) w0285_0005) w0285_0006) w0285_0007) w0285_0008) w0285_0009) w0285_0010) w0285_0011) w0285_0012) w0285_0013) w0285_0014) w0285_0015) w0285_0016) w0285_0017) w0285_0018)

end Levine.BookPair.IntegerChecks
