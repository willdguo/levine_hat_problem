import Levine.BookPairNumbers.Part069
import Levine.BookPairPriceData.Part069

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

private theorem w8139_0000_piece0 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 0=true := by decide +kernel
private theorem w8139_0000_piece1 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 1=true := by decide +kernel
private theorem w8139_0000 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 0=true :=
  (join_windows (step := 48) (j := 0) w8139_0000_piece0 w8139_0000_piece1)

private theorem w8139_0001_piece2 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 2=true := by decide +kernel
private theorem w8139_0001_piece3 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 3=true := by decide +kernel
private theorem w8139_0001 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 1=true :=
  (join_windows (step := 48) (j := 1) w8139_0001_piece2 w8139_0001_piece3)

private theorem w8139_0002_piece4 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 4=true := by decide +kernel
private theorem w8139_0002_piece5 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 5=true := by decide +kernel
private theorem w8139_0002 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 2=true :=
  (join_windows (step := 48) (j := 2) w8139_0002_piece4 w8139_0002_piece5)

private theorem w8139_0003_piece6 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 6=true := by decide +kernel
private theorem w8139_0003_piece7 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 7=true := by decide +kernel
private theorem w8139_0003 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 3=true :=
  (join_windows (step := 48) (j := 3) w8139_0003_piece6 w8139_0003_piece7)

private theorem w8139_0004_piece8 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 8=true := by decide +kernel
private theorem w8139_0004_piece9 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 9=true := by decide +kernel
private theorem w8139_0004 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 4=true :=
  (join_windows (step := 48) (j := 4) w8139_0004_piece8 w8139_0004_piece9)

private theorem w8139_0005_piece10 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 10=true := by decide +kernel
private theorem w8139_0005_piece11 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 11=true := by decide +kernel
private theorem w8139_0005 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 5=true :=
  (join_windows (step := 48) (j := 5) w8139_0005_piece10 w8139_0005_piece11)

private theorem w8139_0006_piece12 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 12=true := by decide +kernel
private theorem w8139_0006_piece13 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 13=true := by decide +kernel
private theorem w8139_0006 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 6=true :=
  (join_windows (step := 48) (j := 6) w8139_0006_piece12 w8139_0006_piece13)

private theorem w8139_0007_piece14 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 14=true := by decide +kernel
private theorem w8139_0007_piece15 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 48 15=true := by decide +kernel
private theorem w8139_0007 : Machine.window 9 1 Numbers.base8139 PriceData.ledger8139 96 7=true :=
  (join_windows (step := 48) (j := 7) w8139_0007_piece14 w8139_0007_piece15)

theorem batch8139_0000 : Machine.batch 9 1 Numbers.base8139 PriceData.ledger8139 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8139_0000) w8139_0001) w8139_0002) w8139_0003) w8139_0004) w8139_0005) w8139_0006) w8139_0007)

private theorem w8141_0000_piece0 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 0=true := by decide +kernel
private theorem w8141_0000_piece1 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 1=true := by decide +kernel
private theorem w8141_0000 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 0=true :=
  (join_windows (step := 48) (j := 0) w8141_0000_piece0 w8141_0000_piece1)

private theorem w8141_0001_piece2 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 2=true := by decide +kernel
private theorem w8141_0001_piece3 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 3=true := by decide +kernel
private theorem w8141_0001 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 1=true :=
  (join_windows (step := 48) (j := 1) w8141_0001_piece2 w8141_0001_piece3)

private theorem w8141_0002_piece4 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 4=true := by decide +kernel
private theorem w8141_0002_piece5 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 5=true := by decide +kernel
private theorem w8141_0002 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 2=true :=
  (join_windows (step := 48) (j := 2) w8141_0002_piece4 w8141_0002_piece5)

private theorem w8141_0003_piece6 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 6=true := by decide +kernel
private theorem w8141_0003_piece7 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 7=true := by decide +kernel
private theorem w8141_0003 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 3=true :=
  (join_windows (step := 48) (j := 3) w8141_0003_piece6 w8141_0003_piece7)

private theorem w8141_0004_piece8 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 8=true := by decide +kernel
private theorem w8141_0004_piece9 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 9=true := by decide +kernel
private theorem w8141_0004 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 4=true :=
  (join_windows (step := 48) (j := 4) w8141_0004_piece8 w8141_0004_piece9)

private theorem w8141_0005_piece10 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 10=true := by decide +kernel
private theorem w8141_0005_piece11 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 11=true := by decide +kernel
private theorem w8141_0005 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 5=true :=
  (join_windows (step := 48) (j := 5) w8141_0005_piece10 w8141_0005_piece11)

private theorem w8141_0006_piece12 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 12=true := by decide +kernel
private theorem w8141_0006_piece13 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 13=true := by decide +kernel
private theorem w8141_0006 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 6=true :=
  (join_windows (step := 48) (j := 6) w8141_0006_piece12 w8141_0006_piece13)

private theorem w8141_0007_piece14 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 14=true := by decide +kernel
private theorem w8141_0007_piece15 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 48 15=true := by decide +kernel
private theorem w8141_0007 : Machine.window 9 1 Numbers.base8141 PriceData.ledger8141 96 7=true :=
  (join_windows (step := 48) (j := 7) w8141_0007_piece14 w8141_0007_piece15)

theorem batch8141_0000 : Machine.batch 9 1 Numbers.base8141 PriceData.ledger8141 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8141_0000) w8141_0001) w8141_0002) w8141_0003) w8141_0004) w8141_0005) w8141_0006) w8141_0007)

private theorem w8144_0000_piece0 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 0=true := by decide +kernel
private theorem w8144_0000_piece1 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 1=true := by decide +kernel
private theorem w8144_0000 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 0=true :=
  (join_windows (step := 48) (j := 0) w8144_0000_piece0 w8144_0000_piece1)

private theorem w8144_0001_piece2 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 2=true := by decide +kernel
private theorem w8144_0001_piece3 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 3=true := by decide +kernel
private theorem w8144_0001 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 1=true :=
  (join_windows (step := 48) (j := 1) w8144_0001_piece2 w8144_0001_piece3)

private theorem w8144_0002_piece4 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 4=true := by decide +kernel
private theorem w8144_0002_piece5 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 5=true := by decide +kernel
private theorem w8144_0002 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 2=true :=
  (join_windows (step := 48) (j := 2) w8144_0002_piece4 w8144_0002_piece5)

private theorem w8144_0003_piece6 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 6=true := by decide +kernel
private theorem w8144_0003_piece7 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 7=true := by decide +kernel
private theorem w8144_0003 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 3=true :=
  (join_windows (step := 48) (j := 3) w8144_0003_piece6 w8144_0003_piece7)

private theorem w8144_0004_piece8 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 8=true := by decide +kernel
private theorem w8144_0004_piece9 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 9=true := by decide +kernel
private theorem w8144_0004 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 4=true :=
  (join_windows (step := 48) (j := 4) w8144_0004_piece8 w8144_0004_piece9)

private theorem w8144_0005_piece10 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 10=true := by decide +kernel
private theorem w8144_0005_piece11 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 11=true := by decide +kernel
private theorem w8144_0005 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 5=true :=
  (join_windows (step := 48) (j := 5) w8144_0005_piece10 w8144_0005_piece11)

private theorem w8144_0006_piece12 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 12=true := by decide +kernel
private theorem w8144_0006_piece13 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 13=true := by decide +kernel
private theorem w8144_0006 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 6=true :=
  (join_windows (step := 48) (j := 6) w8144_0006_piece12 w8144_0006_piece13)

private theorem w8144_0007_piece14 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 14=true := by decide +kernel
private theorem w8144_0007_piece15 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 48 15=true := by decide +kernel
private theorem w8144_0007 : Machine.window 9 1 Numbers.base8144 PriceData.ledger8144 96 7=true :=
  (join_windows (step := 48) (j := 7) w8144_0007_piece14 w8144_0007_piece15)

theorem batch8144_0000 : Machine.batch 9 1 Numbers.base8144 PriceData.ledger8144 96 0 8=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8144_0000) w8144_0001) w8144_0002) w8144_0003) w8144_0004) w8144_0005) w8144_0006) w8144_0007)

private theorem w8137_0000_piece0 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 0=true := by decide +kernel
private theorem w8137_0000_piece1 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 1=true := by decide +kernel
private theorem w8137_0000 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 0=true :=
  (join_windows (step := 48) (j := 0) w8137_0000_piece0 w8137_0000_piece1)

private theorem w8137_0001_piece2 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 2=true := by decide +kernel
private theorem w8137_0001_piece3 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 3=true := by decide +kernel
private theorem w8137_0001 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 1=true :=
  (join_windows (step := 48) (j := 1) w8137_0001_piece2 w8137_0001_piece3)

private theorem w8137_0002_piece4 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 4=true := by decide +kernel
private theorem w8137_0002_piece5 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 5=true := by decide +kernel
private theorem w8137_0002 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 2=true :=
  (join_windows (step := 48) (j := 2) w8137_0002_piece4 w8137_0002_piece5)

private theorem w8137_0003_piece6 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 6=true := by decide +kernel
private theorem w8137_0003_piece7 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 7=true := by decide +kernel
private theorem w8137_0003 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 3=true :=
  (join_windows (step := 48) (j := 3) w8137_0003_piece6 w8137_0003_piece7)

private theorem w8137_0004_piece8 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 8=true := by decide +kernel
private theorem w8137_0004_piece9 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 9=true := by decide +kernel
private theorem w8137_0004 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 4=true :=
  (join_windows (step := 48) (j := 4) w8137_0004_piece8 w8137_0004_piece9)

private theorem w8137_0005_piece10 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 10=true := by decide +kernel
private theorem w8137_0005_piece11 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 11=true := by decide +kernel
private theorem w8137_0005 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 5=true :=
  (join_windows (step := 48) (j := 5) w8137_0005_piece10 w8137_0005_piece11)

private theorem w8137_0006_piece12 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 12=true := by decide +kernel
private theorem w8137_0006_piece13 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 13=true := by decide +kernel
private theorem w8137_0006 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 6=true :=
  (join_windows (step := 48) (j := 6) w8137_0006_piece12 w8137_0006_piece13)

private theorem w8137_0007_piece14 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 14=true := by decide +kernel
private theorem w8137_0007_piece15 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 15=true := by decide +kernel
private theorem w8137_0007 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 7=true :=
  (join_windows (step := 48) (j := 7) w8137_0007_piece14 w8137_0007_piece15)

private theorem w8137_0008_piece16 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 16=true := by decide +kernel
private theorem w8137_0008_piece17 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 17=true := by decide +kernel
private theorem w8137_0008 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 8=true :=
  (join_windows (step := 48) (j := 8) w8137_0008_piece16 w8137_0008_piece17)

private theorem w8137_0009_piece18 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 18=true := by decide +kernel
private theorem w8137_0009_piece19 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 48 19=true := by decide +kernel
private theorem w8137_0009 : Machine.window 10 1 Numbers.base8137 PriceData.ledger8137 96 9=true :=
  (join_windows (step := 48) (j := 9) w8137_0009_piece18 w8137_0009_piece19)

theorem batch8137_0000 : Machine.batch 10 1 Numbers.base8137 PriceData.ledger8137 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8137_0000) w8137_0001) w8137_0002) w8137_0003) w8137_0004) w8137_0005) w8137_0006) w8137_0007) w8137_0008) w8137_0009)

private theorem w8142_0000_piece0 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 0=true := by decide +kernel
private theorem w8142_0000_piece1 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 1=true := by decide +kernel
private theorem w8142_0000 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 0=true :=
  (join_windows (step := 48) (j := 0) w8142_0000_piece0 w8142_0000_piece1)

private theorem w8142_0001_piece2 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 2=true := by decide +kernel
private theorem w8142_0001_piece3 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 3=true := by decide +kernel
private theorem w8142_0001 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 1=true :=
  (join_windows (step := 48) (j := 1) w8142_0001_piece2 w8142_0001_piece3)

private theorem w8142_0002_piece4 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 4=true := by decide +kernel
private theorem w8142_0002_piece5 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 5=true := by decide +kernel
private theorem w8142_0002 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 2=true :=
  (join_windows (step := 48) (j := 2) w8142_0002_piece4 w8142_0002_piece5)

private theorem w8142_0003_piece6 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 6=true := by decide +kernel
private theorem w8142_0003_piece7 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 7=true := by decide +kernel
private theorem w8142_0003 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 3=true :=
  (join_windows (step := 48) (j := 3) w8142_0003_piece6 w8142_0003_piece7)

private theorem w8142_0004_piece8 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 8=true := by decide +kernel
private theorem w8142_0004_piece9 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 9=true := by decide +kernel
private theorem w8142_0004 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 4=true :=
  (join_windows (step := 48) (j := 4) w8142_0004_piece8 w8142_0004_piece9)

private theorem w8142_0005_piece10 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 10=true := by decide +kernel
private theorem w8142_0005_piece11 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 11=true := by decide +kernel
private theorem w8142_0005 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 5=true :=
  (join_windows (step := 48) (j := 5) w8142_0005_piece10 w8142_0005_piece11)

private theorem w8142_0006_piece12 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 12=true := by decide +kernel
private theorem w8142_0006_piece13 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 13=true := by decide +kernel
private theorem w8142_0006 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 6=true :=
  (join_windows (step := 48) (j := 6) w8142_0006_piece12 w8142_0006_piece13)

private theorem w8142_0007_piece14 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 14=true := by decide +kernel
private theorem w8142_0007_piece15 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 15=true := by decide +kernel
private theorem w8142_0007 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 7=true :=
  (join_windows (step := 48) (j := 7) w8142_0007_piece14 w8142_0007_piece15)

private theorem w8142_0008_piece16 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 16=true := by decide +kernel
private theorem w8142_0008_piece17 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 17=true := by decide +kernel
private theorem w8142_0008 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 8=true :=
  (join_windows (step := 48) (j := 8) w8142_0008_piece16 w8142_0008_piece17)

private theorem w8142_0009_piece18 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 18=true := by decide +kernel
private theorem w8142_0009_piece19 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 48 19=true := by decide +kernel
private theorem w8142_0009 : Machine.window 10 1 Numbers.base8142 PriceData.ledger8142 96 9=true :=
  (join_windows (step := 48) (j := 9) w8142_0009_piece18 w8142_0009_piece19)

theorem batch8142_0000 : Machine.batch 10 1 Numbers.base8142 PriceData.ledger8142 96 0 10=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8142_0000) w8142_0001) w8142_0002) w8142_0003) w8142_0004) w8142_0005) w8142_0006) w8142_0007) w8142_0008) w8142_0009)

private theorem w8147_0000_piece0 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 0=true := by decide +kernel
private theorem w8147_0000_piece1 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 1=true := by decide +kernel
private theorem w8147_0000 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 0=true :=
  (join_windows (step := 48) (j := 0) w8147_0000_piece0 w8147_0000_piece1)

private theorem w8147_0001_piece2 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 2=true := by decide +kernel
private theorem w8147_0001_piece3 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 3=true := by decide +kernel
private theorem w8147_0001 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 1=true :=
  (join_windows (step := 48) (j := 1) w8147_0001_piece2 w8147_0001_piece3)

private theorem w8147_0002_piece4 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 4=true := by decide +kernel
private theorem w8147_0002_piece5 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 5=true := by decide +kernel
private theorem w8147_0002 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 2=true :=
  (join_windows (step := 48) (j := 2) w8147_0002_piece4 w8147_0002_piece5)

private theorem w8147_0003_piece6 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 6=true := by decide +kernel
private theorem w8147_0003_piece7 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 7=true := by decide +kernel
private theorem w8147_0003 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 3=true :=
  (join_windows (step := 48) (j := 3) w8147_0003_piece6 w8147_0003_piece7)

private theorem w8147_0004_piece8 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 8=true := by decide +kernel
private theorem w8147_0004_piece9 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 9=true := by decide +kernel
private theorem w8147_0004 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 4=true :=
  (join_windows (step := 48) (j := 4) w8147_0004_piece8 w8147_0004_piece9)

private theorem w8147_0005_piece10 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 10=true := by decide +kernel
private theorem w8147_0005_piece11 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 11=true := by decide +kernel
private theorem w8147_0005 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 5=true :=
  (join_windows (step := 48) (j := 5) w8147_0005_piece10 w8147_0005_piece11)

private theorem w8147_0006_piece12 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 12=true := by decide +kernel
private theorem w8147_0006_piece13 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 13=true := by decide +kernel
private theorem w8147_0006 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 6=true :=
  (join_windows (step := 48) (j := 6) w8147_0006_piece12 w8147_0006_piece13)

private theorem w8147_0007_piece14 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 14=true := by decide +kernel
private theorem w8147_0007_piece15 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 15=true := by decide +kernel
private theorem w8147_0007 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 7=true :=
  (join_windows (step := 48) (j := 7) w8147_0007_piece14 w8147_0007_piece15)

private theorem w8147_0008_piece16 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 16=true := by decide +kernel
private theorem w8147_0008_piece17 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 17=true := by decide +kernel
private theorem w8147_0008 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 8=true :=
  (join_windows (step := 48) (j := 8) w8147_0008_piece16 w8147_0008_piece17)

private theorem w8147_0009_piece18 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 18=true := by decide +kernel
private theorem w8147_0009_piece19 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 19=true := by decide +kernel
private theorem w8147_0009 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 9=true :=
  (join_windows (step := 48) (j := 9) w8147_0009_piece18 w8147_0009_piece19)

private theorem w8147_0010_piece20 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 20=true := by decide +kernel
private theorem w8147_0010_piece21 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 48 21=true := by decide +kernel
private theorem w8147_0010 : Machine.window 10 1 Numbers.base8147 PriceData.ledger8147 96 10=true :=
  (join_windows (step := 48) (j := 10) w8147_0010_piece20 w8147_0010_piece21)

theorem batch8147_0000 : Machine.batch 10 1 Numbers.base8147 PriceData.ledger8147 96 0 11=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8147_0000) w8147_0001) w8147_0002) w8147_0003) w8147_0004) w8147_0005) w8147_0006) w8147_0007) w8147_0008) w8147_0009) w8147_0010)

private theorem w8143_0000_piece0 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 0=true := by decide +kernel
private theorem w8143_0000_piece1 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 1=true := by decide +kernel
private theorem w8143_0000 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 0=true :=
  (join_windows (step := 48) (j := 0) w8143_0000_piece0 w8143_0000_piece1)

private theorem w8143_0001_piece2 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 2=true := by decide +kernel
private theorem w8143_0001_piece3 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 3=true := by decide +kernel
private theorem w8143_0001 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 1=true :=
  (join_windows (step := 48) (j := 1) w8143_0001_piece2 w8143_0001_piece3)

private theorem w8143_0002_piece4 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 4=true := by decide +kernel
private theorem w8143_0002_piece5 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 5=true := by decide +kernel
private theorem w8143_0002 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 2=true :=
  (join_windows (step := 48) (j := 2) w8143_0002_piece4 w8143_0002_piece5)

private theorem w8143_0003_piece6 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 6=true := by decide +kernel
private theorem w8143_0003_piece7 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 7=true := by decide +kernel
private theorem w8143_0003 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 3=true :=
  (join_windows (step := 48) (j := 3) w8143_0003_piece6 w8143_0003_piece7)

private theorem w8143_0004_piece8 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 8=true := by decide +kernel
private theorem w8143_0004_piece9 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 9=true := by decide +kernel
private theorem w8143_0004 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 4=true :=
  (join_windows (step := 48) (j := 4) w8143_0004_piece8 w8143_0004_piece9)

private theorem w8143_0005_piece10 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 10=true := by decide +kernel
private theorem w8143_0005_piece11 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 11=true := by decide +kernel
private theorem w8143_0005 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 5=true :=
  (join_windows (step := 48) (j := 5) w8143_0005_piece10 w8143_0005_piece11)

private theorem w8143_0006_piece12 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 12=true := by decide +kernel
private theorem w8143_0006_piece13 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 13=true := by decide +kernel
private theorem w8143_0006 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 6=true :=
  (join_windows (step := 48) (j := 6) w8143_0006_piece12 w8143_0006_piece13)

private theorem w8143_0007_piece14 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 14=true := by decide +kernel
private theorem w8143_0007_piece15 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 15=true := by decide +kernel
private theorem w8143_0007 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 7=true :=
  (join_windows (step := 48) (j := 7) w8143_0007_piece14 w8143_0007_piece15)

private theorem w8143_0008_piece16 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 16=true := by decide +kernel
private theorem w8143_0008_piece17 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 17=true := by decide +kernel
private theorem w8143_0008 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 8=true :=
  (join_windows (step := 48) (j := 8) w8143_0008_piece16 w8143_0008_piece17)

private theorem w8143_0009_piece18 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 18=true := by decide +kernel
private theorem w8143_0009_piece19 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 19=true := by decide +kernel
private theorem w8143_0009 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 9=true :=
  (join_windows (step := 48) (j := 9) w8143_0009_piece18 w8143_0009_piece19)

private theorem w8143_0010_piece20 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 20=true := by decide +kernel
private theorem w8143_0010_piece21 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 21=true := by decide +kernel
private theorem w8143_0010 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 10=true :=
  (join_windows (step := 48) (j := 10) w8143_0010_piece20 w8143_0010_piece21)

private theorem w8143_0011_piece22 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 22=true := by decide +kernel
private theorem w8143_0011_piece23 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 23=true := by decide +kernel
private theorem w8143_0011 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 11=true :=
  (join_windows (step := 48) (j := 11) w8143_0011_piece22 w8143_0011_piece23)

private theorem w8143_0012_piece24 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 24=true := by decide +kernel
private theorem w8143_0012_piece25 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 48 25=true := by decide +kernel
private theorem w8143_0012 : Machine.window 8 1 Numbers.base8143 PriceData.ledger8143 96 12=true :=
  (join_windows (step := 48) (j := 12) w8143_0012_piece24 w8143_0012_piece25)

theorem batch8143_0000 : Machine.batch 8 1 Numbers.base8143 PriceData.ledger8143 96 0 13=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8143_0000) w8143_0001) w8143_0002) w8143_0003) w8143_0004) w8143_0005) w8143_0006) w8143_0007) w8143_0008) w8143_0009) w8143_0010) w8143_0011) w8143_0012)

end Levine.BookPair.IntegerChecks
