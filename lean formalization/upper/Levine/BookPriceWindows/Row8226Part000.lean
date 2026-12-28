import Levine.BookPairClassNumbers.Part073
import Levine.BookPairPriceData.Part073
import Levine.BookPairProjectedBatch
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false


private theorem join_windows {n : Nat} {a : Fin 3} {b : Int} {L : PriceSearch.PriceLedger}
    {step j : Nat}
    (x : Projected.window n a b L step (2*j) = true)
    (y : Projected.window n a b L step (2*j+1) = true) :
    Projected.window n a b L (2*step) j = true := by
  simp only [Projected.window, List.all_eq_true, List.mem_range] at x y ⊢
  intro i hi
  by_cases h : i < step
  · rw [show 2*step*j = step*(2*j) by rw [Nat.mul_comm 2 step, Nat.mul_assoc]]
    exact x i h
  · rw [show 2*step*j+i = step*(2*j+1)+(i-step) by
          rw [Nat.mul_add, Nat.mul_one, ← Nat.mul_assoc, Nat.mul_comm step 2]
          omega]
    exact y (i-step) (by omega)


private theorem batch8226Part000_initial : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 0 = true := rfl
private theorem batch8226Part000_window0_piece0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 0=true := by kernel_check_true
private theorem batch8226Part000_window0_piece1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 1=true := by kernel_check_true
private theorem batch8226Part000_window0_piece2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 2=true := by kernel_check_true
private theorem batch8226Part000_window0_piece3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 3=true := by kernel_check_true
private theorem batch8226Part000_window0 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 = true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) batch8226Part000_window0_piece0 batch8226Part000_window0_piece1) (join_windows (step := 24) (j := 1) batch8226Part000_window0_piece2 batch8226Part000_window0_piece3))
private theorem batch8226Part000_through0 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 1 = true := Projected.grow batch8226Part000_initial batch8226Part000_window0
private theorem batch8226Part000_window1_piece4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 4=true := by kernel_check_true
private theorem batch8226Part000_window1_piece5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 5=true := by kernel_check_true
private theorem batch8226Part000_window1_piece6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 6=true := by kernel_check_true
private theorem batch8226Part000_window1_piece7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 7=true := by kernel_check_true
private theorem batch8226Part000_window1 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 1 = true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) batch8226Part000_window1_piece4 batch8226Part000_window1_piece5) (join_windows (step := 24) (j := 3) batch8226Part000_window1_piece6 batch8226Part000_window1_piece7))
private theorem batch8226Part000_through1 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 2 = true := Projected.grow batch8226Part000_through0 batch8226Part000_window1
private theorem batch8226Part000_window2_piece8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 8=true := by kernel_check_true
private theorem batch8226Part000_window2_piece9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 9=true := by kernel_check_true
private theorem batch8226Part000_window2_piece10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 10=true := by kernel_check_true
private theorem batch8226Part000_window2_piece11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 11=true := by kernel_check_true
private theorem batch8226Part000_window2 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 2 = true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) batch8226Part000_window2_piece8 batch8226Part000_window2_piece9) (join_windows (step := 24) (j := 5) batch8226Part000_window2_piece10 batch8226Part000_window2_piece11))
private theorem batch8226Part000_through2 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 3 = true := Projected.grow batch8226Part000_through1 batch8226Part000_window2
private theorem batch8226Part000_window3_piece12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 12=true := by kernel_check_true
private theorem batch8226Part000_window3_piece13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 13=true := by kernel_check_true
private theorem batch8226Part000_window3_piece14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 14=true := by kernel_check_true
private theorem batch8226Part000_window3_piece15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 15=true := by kernel_check_true
private theorem batch8226Part000_window3 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 3 = true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) batch8226Part000_window3_piece12 batch8226Part000_window3_piece13) (join_windows (step := 24) (j := 7) batch8226Part000_window3_piece14 batch8226Part000_window3_piece15))
private theorem batch8226Part000_through3 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 4 = true := Projected.grow batch8226Part000_through2 batch8226Part000_window3
private theorem batch8226Part000_window4_piece16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 16=true := by kernel_check_true
private theorem batch8226Part000_window4_piece17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 17=true := by kernel_check_true
private theorem batch8226Part000_window4_piece18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 18=true := by kernel_check_true
private theorem batch8226Part000_window4_piece19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 19=true := by kernel_check_true
private theorem batch8226Part000_window4 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 4 = true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) batch8226Part000_window4_piece16 batch8226Part000_window4_piece17) (join_windows (step := 24) (j := 9) batch8226Part000_window4_piece18 batch8226Part000_window4_piece19))
private theorem batch8226Part000_through4 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 5 = true := Projected.grow batch8226Part000_through3 batch8226Part000_window4
private theorem batch8226Part000_window5_piece20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 20=true := by kernel_check_true
private theorem batch8226Part000_window5_piece21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 21=true := by kernel_check_true
private theorem batch8226Part000_window5_piece22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 22=true := by kernel_check_true
private theorem batch8226Part000_window5_piece23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 23=true := by kernel_check_true
private theorem batch8226Part000_window5 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 5 = true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) batch8226Part000_window5_piece20 batch8226Part000_window5_piece21) (join_windows (step := 24) (j := 11) batch8226Part000_window5_piece22 batch8226Part000_window5_piece23))
private theorem batch8226Part000_through5 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 6 = true := Projected.grow batch8226Part000_through4 batch8226Part000_window5
private theorem batch8226Part000_window6_piece24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 24=true := by kernel_check_true
private theorem batch8226Part000_window6_piece25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 25=true := by kernel_check_true
private theorem batch8226Part000_window6_piece26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 26=true := by kernel_check_true
private theorem batch8226Part000_window6_piece27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 27=true := by kernel_check_true
private theorem batch8226Part000_window6 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 6 = true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) batch8226Part000_window6_piece24 batch8226Part000_window6_piece25) (join_windows (step := 24) (j := 13) batch8226Part000_window6_piece26 batch8226Part000_window6_piece27))
private theorem batch8226Part000_through6 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 7 = true := Projected.grow batch8226Part000_through5 batch8226Part000_window6
private theorem batch8226Part000_window7_piece28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 28=true := by kernel_check_true
private theorem batch8226Part000_window7_piece29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 29=true := by kernel_check_true
private theorem batch8226Part000_window7_piece30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 30=true := by kernel_check_true
private theorem batch8226Part000_window7_piece31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 31=true := by kernel_check_true
private theorem batch8226Part000_window7 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 7 = true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) batch8226Part000_window7_piece28 batch8226Part000_window7_piece29) (join_windows (step := 24) (j := 15) batch8226Part000_window7_piece30 batch8226Part000_window7_piece31))
private theorem batch8226Part000_through7 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 8 = true := Projected.grow batch8226Part000_through6 batch8226Part000_window7
private theorem batch8226Part000_window8_piece32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 32=true := by kernel_check_true
private theorem batch8226Part000_window8_piece33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 33=true := by kernel_check_true
private theorem batch8226Part000_window8_piece34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 34=true := by kernel_check_true
private theorem batch8226Part000_window8_piece35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 35=true := by kernel_check_true
private theorem batch8226Part000_window8 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 8 = true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) batch8226Part000_window8_piece32 batch8226Part000_window8_piece33) (join_windows (step := 24) (j := 17) batch8226Part000_window8_piece34 batch8226Part000_window8_piece35))
private theorem batch8226Part000_through8 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 9 = true := Projected.grow batch8226Part000_through7 batch8226Part000_window8
private theorem batch8226Part000_window9_piece36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 36=true := by kernel_check_true
private theorem batch8226Part000_window9_piece37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 37=true := by kernel_check_true
private theorem batch8226Part000_window9_piece38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 38=true := by kernel_check_true
private theorem batch8226Part000_window9_piece39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 39=true := by kernel_check_true
private theorem batch8226Part000_window9 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 9 = true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) batch8226Part000_window9_piece36 batch8226Part000_window9_piece37) (join_windows (step := 24) (j := 19) batch8226Part000_window9_piece38 batch8226Part000_window9_piece39))
private theorem batch8226Part000_through9 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 10 = true := Projected.grow batch8226Part000_through8 batch8226Part000_window9
private theorem batch8226Part000_window10_piece40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 40=true := by kernel_check_true
private theorem batch8226Part000_window10_piece41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 41=true := by kernel_check_true
private theorem batch8226Part000_window10_piece42 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 42=true := by kernel_check_true
private theorem batch8226Part000_window10_piece43 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 43=true := by kernel_check_true
private theorem batch8226Part000_window10 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 10 = true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) batch8226Part000_window10_piece40 batch8226Part000_window10_piece41) (join_windows (step := 24) (j := 21) batch8226Part000_window10_piece42 batch8226Part000_window10_piece43))
private theorem batch8226Part000_through10 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 11 = true := Projected.grow batch8226Part000_through9 batch8226Part000_window10
private theorem batch8226Part000_window11_piece44 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 44=true := by kernel_check_true
private theorem batch8226Part000_window11_piece45 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 45=true := by kernel_check_true
private theorem batch8226Part000_window11_piece46 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 46=true := by kernel_check_true
private theorem batch8226Part000_window11_piece47 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 47=true := by kernel_check_true
private theorem batch8226Part000_window11 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 11 = true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) batch8226Part000_window11_piece44 batch8226Part000_window11_piece45) (join_windows (step := 24) (j := 23) batch8226Part000_window11_piece46 batch8226Part000_window11_piece47))
private theorem batch8226Part000_through11 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 12 = true := Projected.grow batch8226Part000_through10 batch8226Part000_window11
private theorem batch8226Part000_window12_piece48 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 48=true := by kernel_check_true
private theorem batch8226Part000_window12_piece49 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 49=true := by kernel_check_true
private theorem batch8226Part000_window12_piece50 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 50=true := by kernel_check_true
private theorem batch8226Part000_window12_piece51 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 51=true := by kernel_check_true
private theorem batch8226Part000_window12 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 12 = true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) batch8226Part000_window12_piece48 batch8226Part000_window12_piece49) (join_windows (step := 24) (j := 25) batch8226Part000_window12_piece50 batch8226Part000_window12_piece51))
private theorem batch8226Part000_through12 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 13 = true := Projected.grow batch8226Part000_through11 batch8226Part000_window12
private theorem batch8226Part000_window13_piece52 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 52=true := by kernel_check_true
private theorem batch8226Part000_window13_piece53 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 53=true := by kernel_check_true
private theorem batch8226Part000_window13_piece54 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 54=true := by kernel_check_true
private theorem batch8226Part000_window13_piece55 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 55=true := by kernel_check_true
private theorem batch8226Part000_window13 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 13 = true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) batch8226Part000_window13_piece52 batch8226Part000_window13_piece53) (join_windows (step := 24) (j := 27) batch8226Part000_window13_piece54 batch8226Part000_window13_piece55))
private theorem batch8226Part000_through13 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 14 = true := Projected.grow batch8226Part000_through12 batch8226Part000_window13
private theorem batch8226Part000_window14_piece56 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 56=true := by kernel_check_true
private theorem batch8226Part000_window14_piece57 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 57=true := by kernel_check_true
private theorem batch8226Part000_window14_piece58 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 58=true := by kernel_check_true
private theorem batch8226Part000_window14_piece59 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 59=true := by kernel_check_true
private theorem batch8226Part000_window14 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 14 = true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) batch8226Part000_window14_piece56 batch8226Part000_window14_piece57) (join_windows (step := 24) (j := 29) batch8226Part000_window14_piece58 batch8226Part000_window14_piece59))
private theorem batch8226Part000_through14 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 15 = true := Projected.grow batch8226Part000_through13 batch8226Part000_window14
private theorem batch8226Part000_window15_piece60 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 60=true := by kernel_check_true
private theorem batch8226Part000_window15_piece61 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 61=true := by kernel_check_true
private theorem batch8226Part000_window15_piece62 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 62=true := by kernel_check_true
private theorem batch8226Part000_window15_piece63 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 63=true := by kernel_check_true
private theorem batch8226Part000_window15 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 15 = true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) batch8226Part000_window15_piece60 batch8226Part000_window15_piece61) (join_windows (step := 24) (j := 31) batch8226Part000_window15_piece62 batch8226Part000_window15_piece63))
private theorem batch8226Part000_through15 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 16 = true := Projected.grow batch8226Part000_through14 batch8226Part000_window15
private theorem batch8226Part000_window16_piece64 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 64=true := by kernel_check_true
private theorem batch8226Part000_window16_piece65 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 65=true := by kernel_check_true
private theorem batch8226Part000_window16_piece66 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 66=true := by kernel_check_true
private theorem batch8226Part000_window16_piece67 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 67=true := by kernel_check_true
private theorem batch8226Part000_window16 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 16 = true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) batch8226Part000_window16_piece64 batch8226Part000_window16_piece65) (join_windows (step := 24) (j := 33) batch8226Part000_window16_piece66 batch8226Part000_window16_piece67))
private theorem batch8226Part000_through16 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 17 = true := Projected.grow batch8226Part000_through15 batch8226Part000_window16
private theorem batch8226Part000_window17_piece68 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 68=true := by kernel_check_true
private theorem batch8226Part000_window17_piece69 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 69=true := by kernel_check_true
private theorem batch8226Part000_window17_piece70 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 70=true := by kernel_check_true
private theorem batch8226Part000_window17_piece71 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 71=true := by kernel_check_true
private theorem batch8226Part000_window17 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 17 = true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) batch8226Part000_window17_piece68 batch8226Part000_window17_piece69) (join_windows (step := 24) (j := 35) batch8226Part000_window17_piece70 batch8226Part000_window17_piece71))
private theorem batch8226Part000_through17 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 18 = true := Projected.grow batch8226Part000_through16 batch8226Part000_window17
private theorem batch8226Part000_window18_piece72 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 72=true := by kernel_check_true
private theorem batch8226Part000_window18_piece73 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 73=true := by kernel_check_true
private theorem batch8226Part000_window18_piece74 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 74=true := by kernel_check_true
private theorem batch8226Part000_window18_piece75 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 75=true := by kernel_check_true
private theorem batch8226Part000_window18 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 18 = true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) batch8226Part000_window18_piece72 batch8226Part000_window18_piece73) (join_windows (step := 24) (j := 37) batch8226Part000_window18_piece74 batch8226Part000_window18_piece75))
private theorem batch8226Part000_through18 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 19 = true := Projected.grow batch8226Part000_through17 batch8226Part000_window18
private theorem batch8226Part000_window19_piece76 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 76=true := by kernel_check_true
private theorem batch8226Part000_window19_piece77 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 77=true := by kernel_check_true
private theorem batch8226Part000_window19_piece78 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 78=true := by kernel_check_true
private theorem batch8226Part000_window19_piece79 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 79=true := by kernel_check_true
private theorem batch8226Part000_window19 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 19 = true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) batch8226Part000_window19_piece76 batch8226Part000_window19_piece77) (join_windows (step := 24) (j := 39) batch8226Part000_window19_piece78 batch8226Part000_window19_piece79))
private theorem batch8226Part000_through19 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 20 = true := Projected.grow batch8226Part000_through18 batch8226Part000_window19
private theorem batch8226Part000_window20_piece80 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 80=true := by kernel_check_true
private theorem batch8226Part000_window20_piece81 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 81=true := by kernel_check_true
private theorem batch8226Part000_window20_piece82 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 82=true := by kernel_check_true
private theorem batch8226Part000_window20_piece83 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 83=true := by kernel_check_true
private theorem batch8226Part000_window20 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 20 = true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) batch8226Part000_window20_piece80 batch8226Part000_window20_piece81) (join_windows (step := 24) (j := 41) batch8226Part000_window20_piece82 batch8226Part000_window20_piece83))
private theorem batch8226Part000_through20 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 21 = true := Projected.grow batch8226Part000_through19 batch8226Part000_window20
private theorem batch8226Part000_window21_piece84 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 84=true := by kernel_check_true
private theorem batch8226Part000_window21_piece85 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 85=true := by kernel_check_true
private theorem batch8226Part000_window21_piece86 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 86=true := by kernel_check_true
private theorem batch8226Part000_window21_piece87 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 87=true := by kernel_check_true
private theorem batch8226Part000_window21 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 21 = true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) batch8226Part000_window21_piece84 batch8226Part000_window21_piece85) (join_windows (step := 24) (j := 43) batch8226Part000_window21_piece86 batch8226Part000_window21_piece87))
private theorem batch8226Part000_through21 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 22 = true := Projected.grow batch8226Part000_through20 batch8226Part000_window21
private theorem batch8226Part000_window22_piece88 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 88=true := by kernel_check_true
private theorem batch8226Part000_window22_piece89 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 89=true := by kernel_check_true
private theorem batch8226Part000_window22_piece90 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 90=true := by kernel_check_true
private theorem batch8226Part000_window22_piece91 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 91=true := by kernel_check_true
private theorem batch8226Part000_window22 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 22 = true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) batch8226Part000_window22_piece88 batch8226Part000_window22_piece89) (join_windows (step := 24) (j := 45) batch8226Part000_window22_piece90 batch8226Part000_window22_piece91))
private theorem batch8226Part000_through22 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 23 = true := Projected.grow batch8226Part000_through21 batch8226Part000_window22
private theorem batch8226Part000_window23_piece92 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 92=true := by kernel_check_true
private theorem batch8226Part000_window23_piece93 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 93=true := by kernel_check_true
private theorem batch8226Part000_window23_piece94 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 94=true := by kernel_check_true
private theorem batch8226Part000_window23_piece95 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 95=true := by kernel_check_true
private theorem batch8226Part000_window23 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 23 = true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) batch8226Part000_window23_piece92 batch8226Part000_window23_piece93) (join_windows (step := 24) (j := 47) batch8226Part000_window23_piece94 batch8226Part000_window23_piece95))
private theorem batch8226Part000_through23 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 24 = true := Projected.grow batch8226Part000_through22 batch8226Part000_window23
private theorem batch8226Part000_window24_piece96 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 96=true := by kernel_check_true
private theorem batch8226Part000_window24_piece97 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 97=true := by kernel_check_true
private theorem batch8226Part000_window24_piece98 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 98=true := by kernel_check_true
private theorem batch8226Part000_window24_piece99 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 99=true := by kernel_check_true
private theorem batch8226Part000_window24 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 24 = true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) batch8226Part000_window24_piece96 batch8226Part000_window24_piece97) (join_windows (step := 24) (j := 49) batch8226Part000_window24_piece98 batch8226Part000_window24_piece99))
private theorem batch8226Part000_through24 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 25 = true := Projected.grow batch8226Part000_through23 batch8226Part000_window24
private theorem batch8226Part000_window25_piece100 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 100=true := by kernel_check_true
private theorem batch8226Part000_window25_piece101 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 101=true := by kernel_check_true
private theorem batch8226Part000_window25_piece102 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 102=true := by kernel_check_true
private theorem batch8226Part000_window25_piece103 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 103=true := by kernel_check_true
private theorem batch8226Part000_window25 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 25 = true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) batch8226Part000_window25_piece100 batch8226Part000_window25_piece101) (join_windows (step := 24) (j := 51) batch8226Part000_window25_piece102 batch8226Part000_window25_piece103))
private theorem batch8226Part000_through25 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 26 = true := Projected.grow batch8226Part000_through24 batch8226Part000_window25
private theorem batch8226Part000_window26_piece104 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 104=true := by kernel_check_true
private theorem batch8226Part000_window26_piece105 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 105=true := by kernel_check_true
private theorem batch8226Part000_window26_piece106 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 106=true := by kernel_check_true
private theorem batch8226Part000_window26_piece107 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 107=true := by kernel_check_true
private theorem batch8226Part000_window26 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 26 = true :=
  (join_windows (step := 48) (j := 26) (join_windows (step := 24) (j := 52) batch8226Part000_window26_piece104 batch8226Part000_window26_piece105) (join_windows (step := 24) (j := 53) batch8226Part000_window26_piece106 batch8226Part000_window26_piece107))
private theorem batch8226Part000_through26 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 27 = true := Projected.grow batch8226Part000_through25 batch8226Part000_window26
private theorem batch8226Part000_window27_piece108 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 108=true := by kernel_check_true
private theorem batch8226Part000_window27_piece109 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 109=true := by kernel_check_true
private theorem batch8226Part000_window27_piece110 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 110=true := by kernel_check_true
private theorem batch8226Part000_window27_piece111 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 111=true := by kernel_check_true
private theorem batch8226Part000_window27 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 27 = true :=
  (join_windows (step := 48) (j := 27) (join_windows (step := 24) (j := 54) batch8226Part000_window27_piece108 batch8226Part000_window27_piece109) (join_windows (step := 24) (j := 55) batch8226Part000_window27_piece110 batch8226Part000_window27_piece111))
private theorem batch8226Part000_through27 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 28 = true := Projected.grow batch8226Part000_through26 batch8226Part000_window27
private theorem batch8226Part000_window28_piece112 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 112=true := by kernel_check_true
private theorem batch8226Part000_window28_piece113 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 113=true := by kernel_check_true
private theorem batch8226Part000_window28_piece114 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 114=true := by kernel_check_true
private theorem batch8226Part000_window28_piece115 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 115=true := by kernel_check_true
private theorem batch8226Part000_window28 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 28 = true :=
  (join_windows (step := 48) (j := 28) (join_windows (step := 24) (j := 56) batch8226Part000_window28_piece112 batch8226Part000_window28_piece113) (join_windows (step := 24) (j := 57) batch8226Part000_window28_piece114 batch8226Part000_window28_piece115))
private theorem batch8226Part000_through28 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 29 = true := Projected.grow batch8226Part000_through27 batch8226Part000_window28
private theorem batch8226Part000_window29_piece116 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 116=true := by kernel_check_true
private theorem batch8226Part000_window29_piece117 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 117=true := by kernel_check_true
private theorem batch8226Part000_window29_piece118 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 118=true := by kernel_check_true
private theorem batch8226Part000_window29_piece119 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 119=true := by kernel_check_true
private theorem batch8226Part000_window29 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 29 = true :=
  (join_windows (step := 48) (j := 29) (join_windows (step := 24) (j := 58) batch8226Part000_window29_piece116 batch8226Part000_window29_piece117) (join_windows (step := 24) (j := 59) batch8226Part000_window29_piece118 batch8226Part000_window29_piece119))
private theorem batch8226Part000_through29 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 30 = true := Projected.grow batch8226Part000_through28 batch8226Part000_window29
private theorem batch8226Part000_window30_piece120 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 120=true := by kernel_check_true
private theorem batch8226Part000_window30_piece121 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 121=true := by kernel_check_true
private theorem batch8226Part000_window30_piece122 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 122=true := by kernel_check_true
private theorem batch8226Part000_window30_piece123 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 123=true := by kernel_check_true
private theorem batch8226Part000_window30 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 30 = true :=
  (join_windows (step := 48) (j := 30) (join_windows (step := 24) (j := 60) batch8226Part000_window30_piece120 batch8226Part000_window30_piece121) (join_windows (step := 24) (j := 61) batch8226Part000_window30_piece122 batch8226Part000_window30_piece123))
private theorem batch8226Part000_through30 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 31 = true := Projected.grow batch8226Part000_through29 batch8226Part000_window30
private theorem batch8226Part000_window31_piece124 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 124=true := by kernel_check_true
private theorem batch8226Part000_window31_piece125 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 125=true := by kernel_check_true
private theorem batch8226Part000_window31_piece126 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 126=true := by kernel_check_true
private theorem batch8226Part000_window31_piece127 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 127=true := by kernel_check_true
private theorem batch8226Part000_window31 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 31 = true :=
  (join_windows (step := 48) (j := 31) (join_windows (step := 24) (j := 62) batch8226Part000_window31_piece124 batch8226Part000_window31_piece125) (join_windows (step := 24) (j := 63) batch8226Part000_window31_piece126 batch8226Part000_window31_piece127))
private theorem batch8226Part000_through31 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 32 = true := Projected.grow batch8226Part000_through30 batch8226Part000_window31
private theorem batch8226Part000_window32_piece128 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 128=true := by kernel_check_true
private theorem batch8226Part000_window32_piece129 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 129=true := by kernel_check_true
private theorem batch8226Part000_window32_piece130 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 130=true := by kernel_check_true
private theorem batch8226Part000_window32_piece131 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 131=true := by kernel_check_true
private theorem batch8226Part000_window32 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 32 = true :=
  (join_windows (step := 48) (j := 32) (join_windows (step := 24) (j := 64) batch8226Part000_window32_piece128 batch8226Part000_window32_piece129) (join_windows (step := 24) (j := 65) batch8226Part000_window32_piece130 batch8226Part000_window32_piece131))
private theorem batch8226Part000_through32 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 33 = true := Projected.grow batch8226Part000_through31 batch8226Part000_window32
private theorem batch8226Part000_window33_piece132 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 132=true := by kernel_check_true
private theorem batch8226Part000_window33_piece133 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 133=true := by kernel_check_true
private theorem batch8226Part000_window33_piece134 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 134=true := by kernel_check_true
private theorem batch8226Part000_window33_piece135 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 135=true := by kernel_check_true
private theorem batch8226Part000_window33 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 33 = true :=
  (join_windows (step := 48) (j := 33) (join_windows (step := 24) (j := 66) batch8226Part000_window33_piece132 batch8226Part000_window33_piece133) (join_windows (step := 24) (j := 67) batch8226Part000_window33_piece134 batch8226Part000_window33_piece135))
private theorem batch8226Part000_through33 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 34 = true := Projected.grow batch8226Part000_through32 batch8226Part000_window33
private theorem batch8226Part000_window34_piece136 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 136=true := by kernel_check_true
private theorem batch8226Part000_window34_piece137 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 137=true := by kernel_check_true
private theorem batch8226Part000_window34_piece138 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 138=true := by kernel_check_true
private theorem batch8226Part000_window34_piece139 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 139=true := by kernel_check_true
private theorem batch8226Part000_window34 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 34 = true :=
  (join_windows (step := 48) (j := 34) (join_windows (step := 24) (j := 68) batch8226Part000_window34_piece136 batch8226Part000_window34_piece137) (join_windows (step := 24) (j := 69) batch8226Part000_window34_piece138 batch8226Part000_window34_piece139))
private theorem batch8226Part000_through34 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 35 = true := Projected.grow batch8226Part000_through33 batch8226Part000_window34
private theorem batch8226Part000_window35_piece140 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 140=true := by kernel_check_true
private theorem batch8226Part000_window35_piece141 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 141=true := by kernel_check_true
private theorem batch8226Part000_window35_piece142 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 142=true := by kernel_check_true
private theorem batch8226Part000_window35_piece143 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 143=true := by kernel_check_true
private theorem batch8226Part000_window35 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 35 = true :=
  (join_windows (step := 48) (j := 35) (join_windows (step := 24) (j := 70) batch8226Part000_window35_piece140 batch8226Part000_window35_piece141) (join_windows (step := 24) (j := 71) batch8226Part000_window35_piece142 batch8226Part000_window35_piece143))
private theorem batch8226Part000_through35 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 36 = true := Projected.grow batch8226Part000_through34 batch8226Part000_window35
private theorem batch8226Part000_window36_piece144 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 144=true := by kernel_check_true
private theorem batch8226Part000_window36_piece145 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 145=true := by kernel_check_true
private theorem batch8226Part000_window36_piece146 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 146=true := by kernel_check_true
private theorem batch8226Part000_window36_piece147 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 147=true := by kernel_check_true
private theorem batch8226Part000_window36 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 36 = true :=
  (join_windows (step := 48) (j := 36) (join_windows (step := 24) (j := 72) batch8226Part000_window36_piece144 batch8226Part000_window36_piece145) (join_windows (step := 24) (j := 73) batch8226Part000_window36_piece146 batch8226Part000_window36_piece147))
private theorem batch8226Part000_through36 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 37 = true := Projected.grow batch8226Part000_through35 batch8226Part000_window36
private theorem batch8226Part000_window37_piece148 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 148=true := by kernel_check_true
private theorem batch8226Part000_window37_piece149 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 149=true := by kernel_check_true
private theorem batch8226Part000_window37_piece150 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 150=true := by kernel_check_true
private theorem batch8226Part000_window37_piece151 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 151=true := by kernel_check_true
private theorem batch8226Part000_window37 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 37 = true :=
  (join_windows (step := 48) (j := 37) (join_windows (step := 24) (j := 74) batch8226Part000_window37_piece148 batch8226Part000_window37_piece149) (join_windows (step := 24) (j := 75) batch8226Part000_window37_piece150 batch8226Part000_window37_piece151))
private theorem batch8226Part000_through37 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 38 = true := Projected.grow batch8226Part000_through36 batch8226Part000_window37
private theorem batch8226Part000_window38_piece152 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 152=true := by kernel_check_true
private theorem batch8226Part000_window38_piece153 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 153=true := by kernel_check_true
private theorem batch8226Part000_window38_piece154 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 154=true := by kernel_check_true
private theorem batch8226Part000_window38_piece155 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 155=true := by kernel_check_true
private theorem batch8226Part000_window38 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 38 = true :=
  (join_windows (step := 48) (j := 38) (join_windows (step := 24) (j := 76) batch8226Part000_window38_piece152 batch8226Part000_window38_piece153) (join_windows (step := 24) (j := 77) batch8226Part000_window38_piece154 batch8226Part000_window38_piece155))
private theorem batch8226Part000_through38 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 39 = true := Projected.grow batch8226Part000_through37 batch8226Part000_window38
private theorem batch8226Part000_window39_piece156 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 156=true := by kernel_check_true
private theorem batch8226Part000_window39_piece157 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 157=true := by kernel_check_true
private theorem batch8226Part000_window39_piece158 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 158=true := by kernel_check_true
private theorem batch8226Part000_window39_piece159 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 159=true := by kernel_check_true
private theorem batch8226Part000_window39 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 39 = true :=
  (join_windows (step := 48) (j := 39) (join_windows (step := 24) (j := 78) batch8226Part000_window39_piece156 batch8226Part000_window39_piece157) (join_windows (step := 24) (j := 79) batch8226Part000_window39_piece158 batch8226Part000_window39_piece159))
private theorem batch8226Part000_through39 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 40 = true := Projected.grow batch8226Part000_through38 batch8226Part000_window39
private theorem batch8226Part000_window40_piece160 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 160=true := by kernel_check_true
private theorem batch8226Part000_window40_piece161 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 161=true := by kernel_check_true
private theorem batch8226Part000_window40_piece162 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 162=true := by kernel_check_true
private theorem batch8226Part000_window40_piece163 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 163=true := by kernel_check_true
private theorem batch8226Part000_window40 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 40 = true :=
  (join_windows (step := 48) (j := 40) (join_windows (step := 24) (j := 80) batch8226Part000_window40_piece160 batch8226Part000_window40_piece161) (join_windows (step := 24) (j := 81) batch8226Part000_window40_piece162 batch8226Part000_window40_piece163))
private theorem batch8226Part000_through40 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 41 = true := Projected.grow batch8226Part000_through39 batch8226Part000_window40
private theorem batch8226Part000_window41_piece164 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 164=true := by kernel_check_true
private theorem batch8226Part000_window41_piece165 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 165=true := by kernel_check_true
private theorem batch8226Part000_window41_piece166 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 166=true := by kernel_check_true
private theorem batch8226Part000_window41_piece167 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 24 167=true := by kernel_check_true
private theorem batch8226Part000_window41 : Projected.window 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 41 = true :=
  (join_windows (step := 48) (j := 41) (join_windows (step := 24) (j := 82) batch8226Part000_window41_piece164 batch8226Part000_window41_piece165) (join_windows (step := 24) (j := 83) batch8226Part000_window41_piece166 batch8226Part000_window41_piece167))
private theorem batch8226Part000_through41 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 42 = true := Projected.grow batch8226Part000_through40 batch8226Part000_window41
theorem batch8226Part000 : Projected.batch 10 2 ClassNumbers.base8226 PriceData.ledger8226 96 0 42 = true := batch8226Part000_through41

end Levine.BookPair.IntegerChecks
