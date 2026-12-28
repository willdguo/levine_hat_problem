import Levine.BookPairNumbers.Part082
import Levine.BookPairPriceData.Part082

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

private theorem w8266_0000_piece0 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 0=true := by decide +kernel
private theorem w8266_0000_piece1 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 1=true := by decide +kernel
private theorem w8266_0000 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 0=true :=
  (join_windows (step := 48) (j := 0) w8266_0000_piece0 w8266_0000_piece1)

private theorem w8266_0001_piece2 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 2=true := by decide +kernel
private theorem w8266_0001_piece3 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 3=true := by decide +kernel
private theorem w8266_0001 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 1=true :=
  (join_windows (step := 48) (j := 1) w8266_0001_piece2 w8266_0001_piece3)

private theorem w8266_0002_piece4 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 4=true := by decide +kernel
private theorem w8266_0002_piece5 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 5=true := by decide +kernel
private theorem w8266_0002 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 2=true :=
  (join_windows (step := 48) (j := 2) w8266_0002_piece4 w8266_0002_piece5)

private theorem w8266_0003_piece6 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 6=true := by decide +kernel
private theorem w8266_0003_piece7 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 7=true := by decide +kernel
private theorem w8266_0003 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 3=true :=
  (join_windows (step := 48) (j := 3) w8266_0003_piece6 w8266_0003_piece7)

private theorem w8266_0004_piece8 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 8=true := by decide +kernel
private theorem w8266_0004_piece9 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 9=true := by decide +kernel
private theorem w8266_0004 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 4=true :=
  (join_windows (step := 48) (j := 4) w8266_0004_piece8 w8266_0004_piece9)

private theorem w8266_0005_piece10 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 10=true := by decide +kernel
private theorem w8266_0005_piece11 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 11=true := by decide +kernel
private theorem w8266_0005 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 5=true :=
  (join_windows (step := 48) (j := 5) w8266_0005_piece10 w8266_0005_piece11)

private theorem w8266_0006_piece12 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 12=true := by decide +kernel
private theorem w8266_0006_piece13 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 13=true := by decide +kernel
private theorem w8266_0006 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 6=true :=
  (join_windows (step := 48) (j := 6) w8266_0006_piece12 w8266_0006_piece13)

private theorem w8266_0007_piece14 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 14=true := by decide +kernel
private theorem w8266_0007_piece15 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 15=true := by decide +kernel
private theorem w8266_0007 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 7=true :=
  (join_windows (step := 48) (j := 7) w8266_0007_piece14 w8266_0007_piece15)

private theorem w8266_0008_piece16 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 16=true := by decide +kernel
private theorem w8266_0008_piece17 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 17=true := by decide +kernel
private theorem w8266_0008 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 8=true :=
  (join_windows (step := 48) (j := 8) w8266_0008_piece16 w8266_0008_piece17)

private theorem w8266_0009_piece18 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 18=true := by decide +kernel
private theorem w8266_0009_piece19 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 19=true := by decide +kernel
private theorem w8266_0009 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 9=true :=
  (join_windows (step := 48) (j := 9) w8266_0009_piece18 w8266_0009_piece19)

private theorem w8266_0010_piece20 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 20=true := by decide +kernel
private theorem w8266_0010_piece21 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 48 21=true := by decide +kernel
private theorem w8266_0010 : Machine.window 10 2 Numbers.base8266 PriceData.ledger8266 96 10=true :=
  (join_windows (step := 48) (j := 10) w8266_0010_piece20 w8266_0010_piece21)

theorem batch8266_0000 : Machine.batch 10 2 Numbers.base8266 PriceData.ledger8266 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8266_0000) w8266_0001) w8266_0002) w8266_0003) w8266_0004) w8266_0005) w8266_0006) w8266_0007) w8266_0008) w8266_0009) w8266_0010)

private theorem w8269_0000_piece0 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 0=true := by decide +kernel
private theorem w8269_0000_piece1 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 1=true := by decide +kernel
private theorem w8269_0000 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 0=true :=
  (join_windows (step := 48) (j := 0) w8269_0000_piece0 w8269_0000_piece1)

private theorem w8269_0001_piece2 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 2=true := by decide +kernel
private theorem w8269_0001_piece3 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 3=true := by decide +kernel
private theorem w8269_0001 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 1=true :=
  (join_windows (step := 48) (j := 1) w8269_0001_piece2 w8269_0001_piece3)

private theorem w8269_0002_piece4 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 4=true := by decide +kernel
private theorem w8269_0002_piece5 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 5=true := by decide +kernel
private theorem w8269_0002 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 2=true :=
  (join_windows (step := 48) (j := 2) w8269_0002_piece4 w8269_0002_piece5)

private theorem w8269_0003_piece6 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 6=true := by decide +kernel
private theorem w8269_0003_piece7 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 7=true := by decide +kernel
private theorem w8269_0003 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 3=true :=
  (join_windows (step := 48) (j := 3) w8269_0003_piece6 w8269_0003_piece7)

private theorem w8269_0004_piece8 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 8=true := by decide +kernel
private theorem w8269_0004_piece9 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 9=true := by decide +kernel
private theorem w8269_0004 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 4=true :=
  (join_windows (step := 48) (j := 4) w8269_0004_piece8 w8269_0004_piece9)

private theorem w8269_0005_piece10 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 10=true := by decide +kernel
private theorem w8269_0005_piece11 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 11=true := by decide +kernel
private theorem w8269_0005 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 5=true :=
  (join_windows (step := 48) (j := 5) w8269_0005_piece10 w8269_0005_piece11)

private theorem w8269_0006_piece12 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 12=true := by decide +kernel
private theorem w8269_0006_piece13 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 13=true := by decide +kernel
private theorem w8269_0006 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 6=true :=
  (join_windows (step := 48) (j := 6) w8269_0006_piece12 w8269_0006_piece13)

private theorem w8269_0007_piece14 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 14=true := by decide +kernel
private theorem w8269_0007_piece15 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 15=true := by decide +kernel
private theorem w8269_0007 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 7=true :=
  (join_windows (step := 48) (j := 7) w8269_0007_piece14 w8269_0007_piece15)

private theorem w8269_0008_piece16 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 16=true := by decide +kernel
private theorem w8269_0008_piece17 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 17=true := by decide +kernel
private theorem w8269_0008 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 8=true :=
  (join_windows (step := 48) (j := 8) w8269_0008_piece16 w8269_0008_piece17)

private theorem w8269_0009_piece18 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 18=true := by decide +kernel
private theorem w8269_0009_piece19 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 19=true := by decide +kernel
private theorem w8269_0009 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 9=true :=
  (join_windows (step := 48) (j := 9) w8269_0009_piece18 w8269_0009_piece19)

private theorem w8269_0010_piece20 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 20=true := by decide +kernel
private theorem w8269_0010_piece21 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 48 21=true := by decide +kernel
private theorem w8269_0010 : Machine.window 10 2 Numbers.base8269 PriceData.ledger8269 96 10=true :=
  (join_windows (step := 48) (j := 10) w8269_0010_piece20 w8269_0010_piece21)

theorem batch8269_0000 : Machine.batch 10 2 Numbers.base8269 PriceData.ledger8269 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8269_0000) w8269_0001) w8269_0002) w8269_0003) w8269_0004) w8269_0005) w8269_0006) w8269_0007) w8269_0008) w8269_0009) w8269_0010)

private theorem w8268_0000_piece0 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 0=true := by decide +kernel
private theorem w8268_0000_piece1 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 1=true := by decide +kernel
private theorem w8268_0000 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 0=true :=
  (join_windows (step := 48) (j := 0) w8268_0000_piece0 w8268_0000_piece1)

private theorem w8268_0001_piece2 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 2=true := by decide +kernel
private theorem w8268_0001_piece3 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 3=true := by decide +kernel
private theorem w8268_0001 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 1=true :=
  (join_windows (step := 48) (j := 1) w8268_0001_piece2 w8268_0001_piece3)

private theorem w8268_0002_piece4 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 4=true := by decide +kernel
private theorem w8268_0002_piece5 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 5=true := by decide +kernel
private theorem w8268_0002 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 2=true :=
  (join_windows (step := 48) (j := 2) w8268_0002_piece4 w8268_0002_piece5)

private theorem w8268_0003_piece6 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 6=true := by decide +kernel
private theorem w8268_0003_piece7 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 7=true := by decide +kernel
private theorem w8268_0003 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 3=true :=
  (join_windows (step := 48) (j := 3) w8268_0003_piece6 w8268_0003_piece7)

private theorem w8268_0004_piece8 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 8=true := by decide +kernel
private theorem w8268_0004_piece9 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 9=true := by decide +kernel
private theorem w8268_0004 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 4=true :=
  (join_windows (step := 48) (j := 4) w8268_0004_piece8 w8268_0004_piece9)

private theorem w8268_0005_piece10 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 10=true := by decide +kernel
private theorem w8268_0005_piece11 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 11=true := by decide +kernel
private theorem w8268_0005 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 5=true :=
  (join_windows (step := 48) (j := 5) w8268_0005_piece10 w8268_0005_piece11)

private theorem w8268_0006_piece12 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 12=true := by decide +kernel
private theorem w8268_0006_piece13 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 13=true := by decide +kernel
private theorem w8268_0006 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 6=true :=
  (join_windows (step := 48) (j := 6) w8268_0006_piece12 w8268_0006_piece13)

private theorem w8268_0007_piece14 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 14=true := by decide +kernel
private theorem w8268_0007_piece15 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 15=true := by decide +kernel
private theorem w8268_0007 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 7=true :=
  (join_windows (step := 48) (j := 7) w8268_0007_piece14 w8268_0007_piece15)

private theorem w8268_0008_piece16 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 16=true := by decide +kernel
private theorem w8268_0008_piece17 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 17=true := by decide +kernel
private theorem w8268_0008 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 8=true :=
  (join_windows (step := 48) (j := 8) w8268_0008_piece16 w8268_0008_piece17)

private theorem w8268_0009_piece18 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 18=true := by decide +kernel
private theorem w8268_0009_piece19 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 19=true := by decide +kernel
private theorem w8268_0009 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 9=true :=
  (join_windows (step := 48) (j := 9) w8268_0009_piece18 w8268_0009_piece19)

private theorem w8268_0010_piece20 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 20=true := by decide +kernel
private theorem w8268_0010_piece21 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 21=true := by decide +kernel
private theorem w8268_0010 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 10=true :=
  (join_windows (step := 48) (j := 10) w8268_0010_piece20 w8268_0010_piece21)

private theorem w8268_0011_piece22 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 22=true := by decide +kernel
private theorem w8268_0011_piece23 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 48 23=true := by decide +kernel
private theorem w8268_0011 : Machine.window 10 2 Numbers.base8268 PriceData.ledger8268 96 11=true :=
  (join_windows (step := 48) (j := 11) w8268_0011_piece22 w8268_0011_piece23)

theorem batch8268_0000 : Machine.batch 10 2 Numbers.base8268 PriceData.ledger8268 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8268_0000) w8268_0001) w8268_0002) w8268_0003) w8268_0004) w8268_0005) w8268_0006) w8268_0007) w8268_0008) w8268_0009) w8268_0010) w8268_0011)

private theorem w8271_0000_piece0 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 0=true := by decide +kernel
private theorem w8271_0000_piece1 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 1=true := by decide +kernel
private theorem w8271_0000 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 0=true :=
  (join_windows (step := 48) (j := 0) w8271_0000_piece0 w8271_0000_piece1)

private theorem w8271_0001_piece2 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 2=true := by decide +kernel
private theorem w8271_0001_piece3 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 3=true := by decide +kernel
private theorem w8271_0001 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 1=true :=
  (join_windows (step := 48) (j := 1) w8271_0001_piece2 w8271_0001_piece3)

private theorem w8271_0002_piece4 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 4=true := by decide +kernel
private theorem w8271_0002_piece5 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 5=true := by decide +kernel
private theorem w8271_0002 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 2=true :=
  (join_windows (step := 48) (j := 2) w8271_0002_piece4 w8271_0002_piece5)

private theorem w8271_0003_piece6 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 6=true := by decide +kernel
private theorem w8271_0003_piece7 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 7=true := by decide +kernel
private theorem w8271_0003 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 3=true :=
  (join_windows (step := 48) (j := 3) w8271_0003_piece6 w8271_0003_piece7)

private theorem w8271_0004_piece8 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 8=true := by decide +kernel
private theorem w8271_0004_piece9 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 9=true := by decide +kernel
private theorem w8271_0004 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 4=true :=
  (join_windows (step := 48) (j := 4) w8271_0004_piece8 w8271_0004_piece9)

private theorem w8271_0005_piece10 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 10=true := by decide +kernel
private theorem w8271_0005_piece11 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 11=true := by decide +kernel
private theorem w8271_0005 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 5=true :=
  (join_windows (step := 48) (j := 5) w8271_0005_piece10 w8271_0005_piece11)

private theorem w8271_0006_piece12 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 12=true := by decide +kernel
private theorem w8271_0006_piece13 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 13=true := by decide +kernel
private theorem w8271_0006 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 6=true :=
  (join_windows (step := 48) (j := 6) w8271_0006_piece12 w8271_0006_piece13)

private theorem w8271_0007_piece14 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 14=true := by decide +kernel
private theorem w8271_0007_piece15 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 15=true := by decide +kernel
private theorem w8271_0007 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 7=true :=
  (join_windows (step := 48) (j := 7) w8271_0007_piece14 w8271_0007_piece15)

private theorem w8271_0008_piece16 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 16=true := by decide +kernel
private theorem w8271_0008_piece17 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 17=true := by decide +kernel
private theorem w8271_0008 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 8=true :=
  (join_windows (step := 48) (j := 8) w8271_0008_piece16 w8271_0008_piece17)

private theorem w8271_0009_piece18 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 18=true := by decide +kernel
private theorem w8271_0009_piece19 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 19=true := by decide +kernel
private theorem w8271_0009 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 9=true :=
  (join_windows (step := 48) (j := 9) w8271_0009_piece18 w8271_0009_piece19)

private theorem w8271_0010_piece20 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 20=true := by decide +kernel
private theorem w8271_0010_piece21 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 21=true := by decide +kernel
private theorem w8271_0010 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 10=true :=
  (join_windows (step := 48) (j := 10) w8271_0010_piece20 w8271_0010_piece21)

private theorem w8271_0011_piece22 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 22=true := by decide +kernel
private theorem w8271_0011_piece23 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 48 23=true := by decide +kernel
private theorem w8271_0011 : Machine.window 10 2 Numbers.base8271 PriceData.ledger8271 96 11=true :=
  (join_windows (step := 48) (j := 11) w8271_0011_piece22 w8271_0011_piece23)

theorem batch8271_0000 : Machine.batch 10 2 Numbers.base8271 PriceData.ledger8271 96 0 12=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8271_0000) w8271_0001) w8271_0002) w8271_0003) w8271_0004) w8271_0005) w8271_0006) w8271_0007) w8271_0008) w8271_0009) w8271_0010) w8271_0011)

private theorem w8273_0000_piece0 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 0=true := by decide +kernel
private theorem w8273_0000_piece1 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 1=true := by decide +kernel
private theorem w8273_0000 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 0=true :=
  (join_windows (step := 48) (j := 0) w8273_0000_piece0 w8273_0000_piece1)

private theorem w8273_0001_piece2 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 2=true := by decide +kernel
private theorem w8273_0001_piece3 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 3=true := by decide +kernel
private theorem w8273_0001 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 1=true :=
  (join_windows (step := 48) (j := 1) w8273_0001_piece2 w8273_0001_piece3)

private theorem w8273_0002_piece4 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 4=true := by decide +kernel
private theorem w8273_0002_piece5 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 5=true := by decide +kernel
private theorem w8273_0002 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 2=true :=
  (join_windows (step := 48) (j := 2) w8273_0002_piece4 w8273_0002_piece5)

private theorem w8273_0003_piece6 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 6=true := by decide +kernel
private theorem w8273_0003_piece7 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 7=true := by decide +kernel
private theorem w8273_0003 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 3=true :=
  (join_windows (step := 48) (j := 3) w8273_0003_piece6 w8273_0003_piece7)

private theorem w8273_0004_piece8 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 8=true := by decide +kernel
private theorem w8273_0004_piece9 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 9=true := by decide +kernel
private theorem w8273_0004 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 4=true :=
  (join_windows (step := 48) (j := 4) w8273_0004_piece8 w8273_0004_piece9)

private theorem w8273_0005_piece10 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 10=true := by decide +kernel
private theorem w8273_0005_piece11 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 11=true := by decide +kernel
private theorem w8273_0005 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 5=true :=
  (join_windows (step := 48) (j := 5) w8273_0005_piece10 w8273_0005_piece11)

private theorem w8273_0006_piece12 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 12=true := by decide +kernel
private theorem w8273_0006_piece13 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 13=true := by decide +kernel
private theorem w8273_0006 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 6=true :=
  (join_windows (step := 48) (j := 6) w8273_0006_piece12 w8273_0006_piece13)

private theorem w8273_0007_piece14 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 14=true := by decide +kernel
private theorem w8273_0007_piece15 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 15=true := by decide +kernel
private theorem w8273_0007 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 7=true :=
  (join_windows (step := 48) (j := 7) w8273_0007_piece14 w8273_0007_piece15)

private theorem w8273_0008_piece16 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 16=true := by decide +kernel
private theorem w8273_0008_piece17 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 17=true := by decide +kernel
private theorem w8273_0008 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 8=true :=
  (join_windows (step := 48) (j := 8) w8273_0008_piece16 w8273_0008_piece17)

private theorem w8273_0009_piece18 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 18=true := by decide +kernel
private theorem w8273_0009_piece19 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 19=true := by decide +kernel
private theorem w8273_0009 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 9=true :=
  (join_windows (step := 48) (j := 9) w8273_0009_piece18 w8273_0009_piece19)

private theorem w8273_0010_piece20 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 20=true := by decide +kernel
private theorem w8273_0010_piece21 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 21=true := by decide +kernel
private theorem w8273_0010 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 10=true :=
  (join_windows (step := 48) (j := 10) w8273_0010_piece20 w8273_0010_piece21)

private theorem w8273_0011_piece22 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 22=true := by decide +kernel
private theorem w8273_0011_piece23 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 23=true := by decide +kernel
private theorem w8273_0011 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 11=true :=
  (join_windows (step := 48) (j := 11) w8273_0011_piece22 w8273_0011_piece23)

private theorem w8273_0012_piece24 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 24=true := by decide +kernel
private theorem w8273_0012_piece25 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 48 25=true := by decide +kernel
private theorem w8273_0012 : Machine.window 10 2 Numbers.base8273 PriceData.ledger8273 96 12=true :=
  (join_windows (step := 48) (j := 12) w8273_0012_piece24 w8273_0012_piece25)

theorem batch8273_0000 : Machine.batch 10 2 Numbers.base8273 PriceData.ledger8273 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8273_0000) w8273_0001) w8273_0002) w8273_0003) w8273_0004) w8273_0005) w8273_0006) w8273_0007) w8273_0008) w8273_0009) w8273_0010) w8273_0011) w8273_0012)

private theorem w8280_0000_piece0 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 0=true := by decide +kernel
private theorem w8280_0000_piece1 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 1=true := by decide +kernel
private theorem w8280_0000 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 0=true :=
  (join_windows (step := 48) (j := 0) w8280_0000_piece0 w8280_0000_piece1)

private theorem w8280_0001_piece2 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 2=true := by decide +kernel
private theorem w8280_0001_piece3 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 3=true := by decide +kernel
private theorem w8280_0001 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 1=true :=
  (join_windows (step := 48) (j := 1) w8280_0001_piece2 w8280_0001_piece3)

private theorem w8280_0002_piece4 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 4=true := by decide +kernel
private theorem w8280_0002_piece5 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 5=true := by decide +kernel
private theorem w8280_0002 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 2=true :=
  (join_windows (step := 48) (j := 2) w8280_0002_piece4 w8280_0002_piece5)

private theorem w8280_0003_piece6 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 6=true := by decide +kernel
private theorem w8280_0003_piece7 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 7=true := by decide +kernel
private theorem w8280_0003 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 3=true :=
  (join_windows (step := 48) (j := 3) w8280_0003_piece6 w8280_0003_piece7)

private theorem w8280_0004_piece8 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 8=true := by decide +kernel
private theorem w8280_0004_piece9 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 9=true := by decide +kernel
private theorem w8280_0004 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 4=true :=
  (join_windows (step := 48) (j := 4) w8280_0004_piece8 w8280_0004_piece9)

private theorem w8280_0005_piece10 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 10=true := by decide +kernel
private theorem w8280_0005_piece11 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 11=true := by decide +kernel
private theorem w8280_0005 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 5=true :=
  (join_windows (step := 48) (j := 5) w8280_0005_piece10 w8280_0005_piece11)

private theorem w8280_0006_piece12 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 12=true := by decide +kernel
private theorem w8280_0006_piece13 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 13=true := by decide +kernel
private theorem w8280_0006 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 6=true :=
  (join_windows (step := 48) (j := 6) w8280_0006_piece12 w8280_0006_piece13)

private theorem w8280_0007_piece14 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 14=true := by decide +kernel
private theorem w8280_0007_piece15 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 15=true := by decide +kernel
private theorem w8280_0007 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 7=true :=
  (join_windows (step := 48) (j := 7) w8280_0007_piece14 w8280_0007_piece15)

private theorem w8280_0008_piece16 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 16=true := by decide +kernel
private theorem w8280_0008_piece17 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 17=true := by decide +kernel
private theorem w8280_0008 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 8=true :=
  (join_windows (step := 48) (j := 8) w8280_0008_piece16 w8280_0008_piece17)

private theorem w8280_0009_piece18 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 18=true := by decide +kernel
private theorem w8280_0009_piece19 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 19=true := by decide +kernel
private theorem w8280_0009 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 9=true :=
  (join_windows (step := 48) (j := 9) w8280_0009_piece18 w8280_0009_piece19)

private theorem w8280_0010_piece20 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 20=true := by decide +kernel
private theorem w8280_0010_piece21 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 21=true := by decide +kernel
private theorem w8280_0010 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 10=true :=
  (join_windows (step := 48) (j := 10) w8280_0010_piece20 w8280_0010_piece21)

private theorem w8280_0011_piece22 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 22=true := by decide +kernel
private theorem w8280_0011_piece23 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 23=true := by decide +kernel
private theorem w8280_0011 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 11=true :=
  (join_windows (step := 48) (j := 11) w8280_0011_piece22 w8280_0011_piece23)

private theorem w8280_0012_piece24 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 24=true := by decide +kernel
private theorem w8280_0012_piece25 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 25=true := by decide +kernel
private theorem w8280_0012 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 12=true :=
  (join_windows (step := 48) (j := 12) w8280_0012_piece24 w8280_0012_piece25)

private theorem w8280_0013_piece26 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 26=true := by decide +kernel
private theorem w8280_0013_piece27 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 48 27=true := by decide +kernel
private theorem w8280_0013 : Machine.window 9 2 Numbers.base8280 PriceData.ledger8280 96 13=true :=
  (join_windows (step := 48) (j := 13) w8280_0013_piece26 w8280_0013_piece27)

theorem batch8280_0000 : Machine.batch 9 2 Numbers.base8280 PriceData.ledger8280 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8280_0000) w8280_0001) w8280_0002) w8280_0003) w8280_0004) w8280_0005) w8280_0006) w8280_0007) w8280_0008) w8280_0009) w8280_0010) w8280_0011) w8280_0012) w8280_0013)

end Levine.BookPair.IntegerChecks
