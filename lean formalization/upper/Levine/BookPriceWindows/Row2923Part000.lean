import Levine.BookPairClassNumbers.Part057
import Levine.BookPairPriceData.Part057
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


private theorem batch2923Part000_initial : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 0 = true := rfl
private theorem batch2923Part000_window0_piece0 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 0=true := by kernel_check_true
private theorem batch2923Part000_window0_piece1 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 1=true := by kernel_check_true
private theorem batch2923Part000_window0_piece2 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 2=true := by kernel_check_true
private theorem batch2923Part000_window0_piece3 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 3=true := by kernel_check_true
private theorem batch2923Part000_window0_piece4 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 4=true := by kernel_check_true
private theorem batch2923Part000_window0_piece5 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 5=true := by kernel_check_true
private theorem batch2923Part000_window0_piece6 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 6=true := by kernel_check_true
private theorem batch2923Part000_window0_piece7 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 7=true := by kernel_check_true
private theorem batch2923Part000_window0 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 = true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) batch2923Part000_window0_piece0 batch2923Part000_window0_piece1) (join_windows (step := 12) (j := 1) batch2923Part000_window0_piece2 batch2923Part000_window0_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) batch2923Part000_window0_piece4 batch2923Part000_window0_piece5) (join_windows (step := 12) (j := 3) batch2923Part000_window0_piece6 batch2923Part000_window0_piece7)))
private theorem batch2923Part000_through0 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 1 = true := Projected.grow batch2923Part000_initial batch2923Part000_window0
private theorem batch2923Part000_window1_piece8 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 8=true := by kernel_check_true
private theorem batch2923Part000_window1_piece9 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 9=true := by kernel_check_true
private theorem batch2923Part000_window1_piece10 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 10=true := by kernel_check_true
private theorem batch2923Part000_window1_piece11 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 11=true := by kernel_check_true
private theorem batch2923Part000_window1_piece12 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 12=true := by kernel_check_true
private theorem batch2923Part000_window1_piece13 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 13=true := by kernel_check_true
private theorem batch2923Part000_window1_piece14 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 14=true := by kernel_check_true
private theorem batch2923Part000_window1_piece15 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 15=true := by kernel_check_true
private theorem batch2923Part000_window1 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 1 = true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) batch2923Part000_window1_piece8 batch2923Part000_window1_piece9) (join_windows (step := 12) (j := 5) batch2923Part000_window1_piece10 batch2923Part000_window1_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) batch2923Part000_window1_piece12 batch2923Part000_window1_piece13) (join_windows (step := 12) (j := 7) batch2923Part000_window1_piece14 batch2923Part000_window1_piece15)))
private theorem batch2923Part000_through1 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 2 = true := Projected.grow batch2923Part000_through0 batch2923Part000_window1
private theorem batch2923Part000_window2_piece16 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 16=true := by kernel_check_true
private theorem batch2923Part000_window2_piece17 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 17=true := by kernel_check_true
private theorem batch2923Part000_window2_piece18 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 18=true := by kernel_check_true
private theorem batch2923Part000_window2_piece19 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 19=true := by kernel_check_true
private theorem batch2923Part000_window2_piece20 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 20=true := by kernel_check_true
private theorem batch2923Part000_window2_piece21 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 21=true := by kernel_check_true
private theorem batch2923Part000_window2_piece22 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 22=true := by kernel_check_true
private theorem batch2923Part000_window2_piece23 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 23=true := by kernel_check_true
private theorem batch2923Part000_window2 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 2 = true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) batch2923Part000_window2_piece16 batch2923Part000_window2_piece17) (join_windows (step := 12) (j := 9) batch2923Part000_window2_piece18 batch2923Part000_window2_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) batch2923Part000_window2_piece20 batch2923Part000_window2_piece21) (join_windows (step := 12) (j := 11) batch2923Part000_window2_piece22 batch2923Part000_window2_piece23)))
private theorem batch2923Part000_through2 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 3 = true := Projected.grow batch2923Part000_through1 batch2923Part000_window2
private theorem batch2923Part000_window3_piece24 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 24=true := by kernel_check_true
private theorem batch2923Part000_window3_piece25 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 25=true := by kernel_check_true
private theorem batch2923Part000_window3_piece26 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 26=true := by kernel_check_true
private theorem batch2923Part000_window3_piece27 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 27=true := by kernel_check_true
private theorem batch2923Part000_window3_piece28 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 28=true := by kernel_check_true
private theorem batch2923Part000_window3_piece29 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 29=true := by kernel_check_true
private theorem batch2923Part000_window3_piece30 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 30=true := by kernel_check_true
private theorem batch2923Part000_window3_piece31 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 31=true := by kernel_check_true
private theorem batch2923Part000_window3 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 3 = true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) batch2923Part000_window3_piece24 batch2923Part000_window3_piece25) (join_windows (step := 12) (j := 13) batch2923Part000_window3_piece26 batch2923Part000_window3_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) batch2923Part000_window3_piece28 batch2923Part000_window3_piece29) (join_windows (step := 12) (j := 15) batch2923Part000_window3_piece30 batch2923Part000_window3_piece31)))
private theorem batch2923Part000_through3 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 4 = true := Projected.grow batch2923Part000_through2 batch2923Part000_window3
private theorem batch2923Part000_window4_piece32 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 32=true := by kernel_check_true
private theorem batch2923Part000_window4_piece33 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 33=true := by kernel_check_true
private theorem batch2923Part000_window4_piece34 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 34=true := by kernel_check_true
private theorem batch2923Part000_window4_piece35 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 35=true := by kernel_check_true
private theorem batch2923Part000_window4_piece36 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 36=true := by kernel_check_true
private theorem batch2923Part000_window4_piece37 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 37=true := by kernel_check_true
private theorem batch2923Part000_window4_piece38 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 38=true := by kernel_check_true
private theorem batch2923Part000_window4_piece39 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 39=true := by kernel_check_true
private theorem batch2923Part000_window4 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 4 = true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) batch2923Part000_window4_piece32 batch2923Part000_window4_piece33) (join_windows (step := 12) (j := 17) batch2923Part000_window4_piece34 batch2923Part000_window4_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) batch2923Part000_window4_piece36 batch2923Part000_window4_piece37) (join_windows (step := 12) (j := 19) batch2923Part000_window4_piece38 batch2923Part000_window4_piece39)))
private theorem batch2923Part000_through4 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 5 = true := Projected.grow batch2923Part000_through3 batch2923Part000_window4
private theorem batch2923Part000_window5_piece40 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 40=true := by kernel_check_true
private theorem batch2923Part000_window5_piece41 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 41=true := by kernel_check_true
private theorem batch2923Part000_window5_piece42 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 42=true := by kernel_check_true
private theorem batch2923Part000_window5_piece43 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 43=true := by kernel_check_true
private theorem batch2923Part000_window5_piece44 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 44=true := by kernel_check_true
private theorem batch2923Part000_window5_piece45 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 45=true := by kernel_check_true
private theorem batch2923Part000_window5_piece46 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 46=true := by kernel_check_true
private theorem batch2923Part000_window5_piece47 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 47=true := by kernel_check_true
private theorem batch2923Part000_window5 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 5 = true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) batch2923Part000_window5_piece40 batch2923Part000_window5_piece41) (join_windows (step := 12) (j := 21) batch2923Part000_window5_piece42 batch2923Part000_window5_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) batch2923Part000_window5_piece44 batch2923Part000_window5_piece45) (join_windows (step := 12) (j := 23) batch2923Part000_window5_piece46 batch2923Part000_window5_piece47)))
private theorem batch2923Part000_through5 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 6 = true := Projected.grow batch2923Part000_through4 batch2923Part000_window5
private theorem batch2923Part000_window6_piece48 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 48=true := by kernel_check_true
private theorem batch2923Part000_window6_piece49 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 49=true := by kernel_check_true
private theorem batch2923Part000_window6_piece50 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 50=true := by kernel_check_true
private theorem batch2923Part000_window6_piece51 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 51=true := by kernel_check_true
private theorem batch2923Part000_window6_piece52 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 52=true := by kernel_check_true
private theorem batch2923Part000_window6_piece53 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 53=true := by kernel_check_true
private theorem batch2923Part000_window6_piece54 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 54=true := by kernel_check_true
private theorem batch2923Part000_window6_piece55 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 55=true := by kernel_check_true
private theorem batch2923Part000_window6 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 6 = true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) batch2923Part000_window6_piece48 batch2923Part000_window6_piece49) (join_windows (step := 12) (j := 25) batch2923Part000_window6_piece50 batch2923Part000_window6_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) batch2923Part000_window6_piece52 batch2923Part000_window6_piece53) (join_windows (step := 12) (j := 27) batch2923Part000_window6_piece54 batch2923Part000_window6_piece55)))
private theorem batch2923Part000_through6 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 7 = true := Projected.grow batch2923Part000_through5 batch2923Part000_window6
private theorem batch2923Part000_window7_piece56 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 56=true := by kernel_check_true
private theorem batch2923Part000_window7_piece57 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 57=true := by kernel_check_true
private theorem batch2923Part000_window7_piece58 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 58=true := by kernel_check_true
private theorem batch2923Part000_window7_piece59 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 59=true := by kernel_check_true
private theorem batch2923Part000_window7_piece60 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 60=true := by kernel_check_true
private theorem batch2923Part000_window7_piece61 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 61=true := by kernel_check_true
private theorem batch2923Part000_window7_piece62 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 62=true := by kernel_check_true
private theorem batch2923Part000_window7_piece63 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 63=true := by kernel_check_true
private theorem batch2923Part000_window7 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 7 = true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) batch2923Part000_window7_piece56 batch2923Part000_window7_piece57) (join_windows (step := 12) (j := 29) batch2923Part000_window7_piece58 batch2923Part000_window7_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) batch2923Part000_window7_piece60 batch2923Part000_window7_piece61) (join_windows (step := 12) (j := 31) batch2923Part000_window7_piece62 batch2923Part000_window7_piece63)))
private theorem batch2923Part000_through7 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 8 = true := Projected.grow batch2923Part000_through6 batch2923Part000_window7
private theorem batch2923Part000_window8_piece64 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 64=true := by kernel_check_true
private theorem batch2923Part000_window8_piece65 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 65=true := by kernel_check_true
private theorem batch2923Part000_window8_piece66 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 66=true := by kernel_check_true
private theorem batch2923Part000_window8_piece67 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 67=true := by kernel_check_true
private theorem batch2923Part000_window8_piece68 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 68=true := by kernel_check_true
private theorem batch2923Part000_window8_piece69 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 69=true := by kernel_check_true
private theorem batch2923Part000_window8_piece70 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 70=true := by kernel_check_true
private theorem batch2923Part000_window8_piece71 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 71=true := by kernel_check_true
private theorem batch2923Part000_window8 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 8 = true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) batch2923Part000_window8_piece64 batch2923Part000_window8_piece65) (join_windows (step := 12) (j := 33) batch2923Part000_window8_piece66 batch2923Part000_window8_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) batch2923Part000_window8_piece68 batch2923Part000_window8_piece69) (join_windows (step := 12) (j := 35) batch2923Part000_window8_piece70 batch2923Part000_window8_piece71)))
private theorem batch2923Part000_through8 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 9 = true := Projected.grow batch2923Part000_through7 batch2923Part000_window8
private theorem batch2923Part000_window9_piece72 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 72=true := by kernel_check_true
private theorem batch2923Part000_window9_piece73 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 73=true := by kernel_check_true
private theorem batch2923Part000_window9_piece74 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 74=true := by kernel_check_true
private theorem batch2923Part000_window9_piece75 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 75=true := by kernel_check_true
private theorem batch2923Part000_window9_piece76 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 76=true := by kernel_check_true
private theorem batch2923Part000_window9_piece77 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 77=true := by kernel_check_true
private theorem batch2923Part000_window9_piece78 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 78=true := by kernel_check_true
private theorem batch2923Part000_window9_piece79 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 79=true := by kernel_check_true
private theorem batch2923Part000_window9 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 9 = true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) batch2923Part000_window9_piece72 batch2923Part000_window9_piece73) (join_windows (step := 12) (j := 37) batch2923Part000_window9_piece74 batch2923Part000_window9_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) batch2923Part000_window9_piece76 batch2923Part000_window9_piece77) (join_windows (step := 12) (j := 39) batch2923Part000_window9_piece78 batch2923Part000_window9_piece79)))
private theorem batch2923Part000_through9 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 10 = true := Projected.grow batch2923Part000_through8 batch2923Part000_window9
private theorem batch2923Part000_window10_piece80 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 80=true := by kernel_check_true
private theorem batch2923Part000_window10_piece81 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 81=true := by kernel_check_true
private theorem batch2923Part000_window10_piece82 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 82=true := by kernel_check_true
private theorem batch2923Part000_window10_piece83 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 83=true := by kernel_check_true
private theorem batch2923Part000_window10_piece84 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 84=true := by kernel_check_true
private theorem batch2923Part000_window10_piece85 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 85=true := by kernel_check_true
private theorem batch2923Part000_window10_piece86 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 86=true := by kernel_check_true
private theorem batch2923Part000_window10_piece87 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 87=true := by kernel_check_true
private theorem batch2923Part000_window10 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 10 = true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) batch2923Part000_window10_piece80 batch2923Part000_window10_piece81) (join_windows (step := 12) (j := 41) batch2923Part000_window10_piece82 batch2923Part000_window10_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) batch2923Part000_window10_piece84 batch2923Part000_window10_piece85) (join_windows (step := 12) (j := 43) batch2923Part000_window10_piece86 batch2923Part000_window10_piece87)))
private theorem batch2923Part000_through10 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 11 = true := Projected.grow batch2923Part000_through9 batch2923Part000_window10
private theorem batch2923Part000_window11_piece88 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 88=true := by kernel_check_true
private theorem batch2923Part000_window11_piece89 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 89=true := by kernel_check_true
private theorem batch2923Part000_window11_piece90 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 90=true := by kernel_check_true
private theorem batch2923Part000_window11_piece91 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 91=true := by kernel_check_true
private theorem batch2923Part000_window11_piece92 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 92=true := by kernel_check_true
private theorem batch2923Part000_window11_piece93 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 93=true := by kernel_check_true
private theorem batch2923Part000_window11_piece94 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 94=true := by kernel_check_true
private theorem batch2923Part000_window11_piece95 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 95=true := by kernel_check_true
private theorem batch2923Part000_window11 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 11 = true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) batch2923Part000_window11_piece88 batch2923Part000_window11_piece89) (join_windows (step := 12) (j := 45) batch2923Part000_window11_piece90 batch2923Part000_window11_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) batch2923Part000_window11_piece92 batch2923Part000_window11_piece93) (join_windows (step := 12) (j := 47) batch2923Part000_window11_piece94 batch2923Part000_window11_piece95)))
private theorem batch2923Part000_through11 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 12 = true := Projected.grow batch2923Part000_through10 batch2923Part000_window11
private theorem batch2923Part000_window12_piece96 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 96=true := by kernel_check_true
private theorem batch2923Part000_window12_piece97 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 97=true := by kernel_check_true
private theorem batch2923Part000_window12_piece98 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 98=true := by kernel_check_true
private theorem batch2923Part000_window12_piece99 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 99=true := by kernel_check_true
private theorem batch2923Part000_window12_piece100 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 100=true := by kernel_check_true
private theorem batch2923Part000_window12_piece101 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 101=true := by kernel_check_true
private theorem batch2923Part000_window12_piece102 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 102=true := by kernel_check_true
private theorem batch2923Part000_window12_piece103 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 103=true := by kernel_check_true
private theorem batch2923Part000_window12 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 12 = true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) batch2923Part000_window12_piece96 batch2923Part000_window12_piece97) (join_windows (step := 12) (j := 49) batch2923Part000_window12_piece98 batch2923Part000_window12_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) batch2923Part000_window12_piece100 batch2923Part000_window12_piece101) (join_windows (step := 12) (j := 51) batch2923Part000_window12_piece102 batch2923Part000_window12_piece103)))
private theorem batch2923Part000_through12 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 13 = true := Projected.grow batch2923Part000_through11 batch2923Part000_window12
private theorem batch2923Part000_window13_piece104 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 104=true := by kernel_check_true
private theorem batch2923Part000_window13_piece105 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 105=true := by kernel_check_true
private theorem batch2923Part000_window13_piece106 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 106=true := by kernel_check_true
private theorem batch2923Part000_window13_piece107 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 107=true := by kernel_check_true
private theorem batch2923Part000_window13_piece108 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 108=true := by kernel_check_true
private theorem batch2923Part000_window13_piece109 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 109=true := by kernel_check_true
private theorem batch2923Part000_window13_piece110 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 110=true := by kernel_check_true
private theorem batch2923Part000_window13_piece111 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 111=true := by kernel_check_true
private theorem batch2923Part000_window13 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 13 = true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) batch2923Part000_window13_piece104 batch2923Part000_window13_piece105) (join_windows (step := 12) (j := 53) batch2923Part000_window13_piece106 batch2923Part000_window13_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) batch2923Part000_window13_piece108 batch2923Part000_window13_piece109) (join_windows (step := 12) (j := 55) batch2923Part000_window13_piece110 batch2923Part000_window13_piece111)))
private theorem batch2923Part000_through13 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 14 = true := Projected.grow batch2923Part000_through12 batch2923Part000_window13
private theorem batch2923Part000_window14_piece112 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 112=true := by kernel_check_true
private theorem batch2923Part000_window14_piece113 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 113=true := by kernel_check_true
private theorem batch2923Part000_window14_piece114 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 114=true := by kernel_check_true
private theorem batch2923Part000_window14_piece115 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 115=true := by kernel_check_true
private theorem batch2923Part000_window14_piece116 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 116=true := by kernel_check_true
private theorem batch2923Part000_window14_piece117 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 117=true := by kernel_check_true
private theorem batch2923Part000_window14_piece118 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 118=true := by kernel_check_true
private theorem batch2923Part000_window14_piece119 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 119=true := by kernel_check_true
private theorem batch2923Part000_window14 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 14 = true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) batch2923Part000_window14_piece112 batch2923Part000_window14_piece113) (join_windows (step := 12) (j := 57) batch2923Part000_window14_piece114 batch2923Part000_window14_piece115)) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) batch2923Part000_window14_piece116 batch2923Part000_window14_piece117) (join_windows (step := 12) (j := 59) batch2923Part000_window14_piece118 batch2923Part000_window14_piece119)))
private theorem batch2923Part000_through14 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 15 = true := Projected.grow batch2923Part000_through13 batch2923Part000_window14
private theorem batch2923Part000_window15_piece120 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 120=true := by kernel_check_true
private theorem batch2923Part000_window15_piece121 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 121=true := by kernel_check_true
private theorem batch2923Part000_window15_piece122 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 122=true := by kernel_check_true
private theorem batch2923Part000_window15_piece123 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 123=true := by kernel_check_true
private theorem batch2923Part000_window15_piece124 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 124=true := by kernel_check_true
private theorem batch2923Part000_window15_piece125 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 125=true := by kernel_check_true
private theorem batch2923Part000_window15_piece126 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 126=true := by kernel_check_true
private theorem batch2923Part000_window15_piece127 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 127=true := by kernel_check_true
private theorem batch2923Part000_window15 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 15 = true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) (join_windows (step := 12) (j := 60) batch2923Part000_window15_piece120 batch2923Part000_window15_piece121) (join_windows (step := 12) (j := 61) batch2923Part000_window15_piece122 batch2923Part000_window15_piece123)) (join_windows (step := 24) (j := 31) (join_windows (step := 12) (j := 62) batch2923Part000_window15_piece124 batch2923Part000_window15_piece125) (join_windows (step := 12) (j := 63) batch2923Part000_window15_piece126 batch2923Part000_window15_piece127)))
private theorem batch2923Part000_through15 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 16 = true := Projected.grow batch2923Part000_through14 batch2923Part000_window15
private theorem batch2923Part000_window16_piece128 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 128=true := by kernel_check_true
private theorem batch2923Part000_window16_piece129 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 129=true := by kernel_check_true
private theorem batch2923Part000_window16_piece130 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 130=true := by kernel_check_true
private theorem batch2923Part000_window16_piece131 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 131=true := by kernel_check_true
private theorem batch2923Part000_window16_piece132 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 132=true := by kernel_check_true
private theorem batch2923Part000_window16_piece133 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 133=true := by kernel_check_true
private theorem batch2923Part000_window16_piece134 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 134=true := by kernel_check_true
private theorem batch2923Part000_window16_piece135 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 135=true := by kernel_check_true
private theorem batch2923Part000_window16 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 16 = true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) (join_windows (step := 12) (j := 64) batch2923Part000_window16_piece128 batch2923Part000_window16_piece129) (join_windows (step := 12) (j := 65) batch2923Part000_window16_piece130 batch2923Part000_window16_piece131)) (join_windows (step := 24) (j := 33) (join_windows (step := 12) (j := 66) batch2923Part000_window16_piece132 batch2923Part000_window16_piece133) (join_windows (step := 12) (j := 67) batch2923Part000_window16_piece134 batch2923Part000_window16_piece135)))
private theorem batch2923Part000_through16 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 17 = true := Projected.grow batch2923Part000_through15 batch2923Part000_window16
private theorem batch2923Part000_window17_piece136 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 136=true := by kernel_check_true
private theorem batch2923Part000_window17_piece137 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 137=true := by kernel_check_true
private theorem batch2923Part000_window17_piece138 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 138=true := by kernel_check_true
private theorem batch2923Part000_window17_piece139 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 139=true := by kernel_check_true
private theorem batch2923Part000_window17_piece140 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 140=true := by kernel_check_true
private theorem batch2923Part000_window17_piece141 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 141=true := by kernel_check_true
private theorem batch2923Part000_window17_piece142 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 142=true := by kernel_check_true
private theorem batch2923Part000_window17_piece143 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 143=true := by kernel_check_true
private theorem batch2923Part000_window17 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 17 = true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) (join_windows (step := 12) (j := 68) batch2923Part000_window17_piece136 batch2923Part000_window17_piece137) (join_windows (step := 12) (j := 69) batch2923Part000_window17_piece138 batch2923Part000_window17_piece139)) (join_windows (step := 24) (j := 35) (join_windows (step := 12) (j := 70) batch2923Part000_window17_piece140 batch2923Part000_window17_piece141) (join_windows (step := 12) (j := 71) batch2923Part000_window17_piece142 batch2923Part000_window17_piece143)))
private theorem batch2923Part000_through17 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 18 = true := Projected.grow batch2923Part000_through16 batch2923Part000_window17
private theorem batch2923Part000_window18_piece144 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 144=true := by kernel_check_true
private theorem batch2923Part000_window18_piece145 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 145=true := by kernel_check_true
private theorem batch2923Part000_window18_piece146 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 146=true := by kernel_check_true
private theorem batch2923Part000_window18_piece147 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 147=true := by kernel_check_true
private theorem batch2923Part000_window18_piece148 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 148=true := by kernel_check_true
private theorem batch2923Part000_window18_piece149 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 149=true := by kernel_check_true
private theorem batch2923Part000_window18_piece150 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 150=true := by kernel_check_true
private theorem batch2923Part000_window18_piece151 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 151=true := by kernel_check_true
private theorem batch2923Part000_window18 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 18 = true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) (join_windows (step := 12) (j := 72) batch2923Part000_window18_piece144 batch2923Part000_window18_piece145) (join_windows (step := 12) (j := 73) batch2923Part000_window18_piece146 batch2923Part000_window18_piece147)) (join_windows (step := 24) (j := 37) (join_windows (step := 12) (j := 74) batch2923Part000_window18_piece148 batch2923Part000_window18_piece149) (join_windows (step := 12) (j := 75) batch2923Part000_window18_piece150 batch2923Part000_window18_piece151)))
private theorem batch2923Part000_through18 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 19 = true := Projected.grow batch2923Part000_through17 batch2923Part000_window18
private theorem batch2923Part000_window19_piece152 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 152=true := by kernel_check_true
private theorem batch2923Part000_window19_piece153 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 153=true := by kernel_check_true
private theorem batch2923Part000_window19_piece154 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 154=true := by kernel_check_true
private theorem batch2923Part000_window19_piece155 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 155=true := by kernel_check_true
private theorem batch2923Part000_window19_piece156 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 156=true := by kernel_check_true
private theorem batch2923Part000_window19_piece157 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 157=true := by kernel_check_true
private theorem batch2923Part000_window19_piece158 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 158=true := by kernel_check_true
private theorem batch2923Part000_window19_piece159 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 159=true := by kernel_check_true
private theorem batch2923Part000_window19 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 19 = true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) (join_windows (step := 12) (j := 76) batch2923Part000_window19_piece152 batch2923Part000_window19_piece153) (join_windows (step := 12) (j := 77) batch2923Part000_window19_piece154 batch2923Part000_window19_piece155)) (join_windows (step := 24) (j := 39) (join_windows (step := 12) (j := 78) batch2923Part000_window19_piece156 batch2923Part000_window19_piece157) (join_windows (step := 12) (j := 79) batch2923Part000_window19_piece158 batch2923Part000_window19_piece159)))
private theorem batch2923Part000_through19 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 20 = true := Projected.grow batch2923Part000_through18 batch2923Part000_window19
private theorem batch2923Part000_window20_piece160 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 160=true := by kernel_check_true
private theorem batch2923Part000_window20_piece161 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 161=true := by kernel_check_true
private theorem batch2923Part000_window20_piece162 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 162=true := by kernel_check_true
private theorem batch2923Part000_window20_piece163 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 163=true := by kernel_check_true
private theorem batch2923Part000_window20_piece164 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 164=true := by kernel_check_true
private theorem batch2923Part000_window20_piece165 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 165=true := by kernel_check_true
private theorem batch2923Part000_window20_piece166 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 166=true := by kernel_check_true
private theorem batch2923Part000_window20_piece167 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 167=true := by kernel_check_true
private theorem batch2923Part000_window20 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 20 = true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) (join_windows (step := 12) (j := 80) batch2923Part000_window20_piece160 batch2923Part000_window20_piece161) (join_windows (step := 12) (j := 81) batch2923Part000_window20_piece162 batch2923Part000_window20_piece163)) (join_windows (step := 24) (j := 41) (join_windows (step := 12) (j := 82) batch2923Part000_window20_piece164 batch2923Part000_window20_piece165) (join_windows (step := 12) (j := 83) batch2923Part000_window20_piece166 batch2923Part000_window20_piece167)))
private theorem batch2923Part000_through20 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 21 = true := Projected.grow batch2923Part000_through19 batch2923Part000_window20
private theorem batch2923Part000_window21_piece168 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 168=true := by kernel_check_true
private theorem batch2923Part000_window21_piece169 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 169=true := by kernel_check_true
private theorem batch2923Part000_window21_piece170 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 170=true := by kernel_check_true
private theorem batch2923Part000_window21_piece171 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 171=true := by kernel_check_true
private theorem batch2923Part000_window21_piece172 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 172=true := by kernel_check_true
private theorem batch2923Part000_window21_piece173 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 173=true := by kernel_check_true
private theorem batch2923Part000_window21_piece174 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 174=true := by kernel_check_true
private theorem batch2923Part000_window21_piece175 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 175=true := by kernel_check_true
private theorem batch2923Part000_window21 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 21 = true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) (join_windows (step := 12) (j := 84) batch2923Part000_window21_piece168 batch2923Part000_window21_piece169) (join_windows (step := 12) (j := 85) batch2923Part000_window21_piece170 batch2923Part000_window21_piece171)) (join_windows (step := 24) (j := 43) (join_windows (step := 12) (j := 86) batch2923Part000_window21_piece172 batch2923Part000_window21_piece173) (join_windows (step := 12) (j := 87) batch2923Part000_window21_piece174 batch2923Part000_window21_piece175)))
private theorem batch2923Part000_through21 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 22 = true := Projected.grow batch2923Part000_through20 batch2923Part000_window21
private theorem batch2923Part000_window22_piece176 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 176=true := by kernel_check_true
private theorem batch2923Part000_window22_piece177 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 177=true := by kernel_check_true
private theorem batch2923Part000_window22_piece178 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 178=true := by kernel_check_true
private theorem batch2923Part000_window22_piece179 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 179=true := by kernel_check_true
private theorem batch2923Part000_window22_piece180 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 180=true := by kernel_check_true
private theorem batch2923Part000_window22_piece181 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 181=true := by kernel_check_true
private theorem batch2923Part000_window22_piece182 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 182=true := by kernel_check_true
private theorem batch2923Part000_window22_piece183 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 183=true := by kernel_check_true
private theorem batch2923Part000_window22 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 22 = true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) (join_windows (step := 12) (j := 88) batch2923Part000_window22_piece176 batch2923Part000_window22_piece177) (join_windows (step := 12) (j := 89) batch2923Part000_window22_piece178 batch2923Part000_window22_piece179)) (join_windows (step := 24) (j := 45) (join_windows (step := 12) (j := 90) batch2923Part000_window22_piece180 batch2923Part000_window22_piece181) (join_windows (step := 12) (j := 91) batch2923Part000_window22_piece182 batch2923Part000_window22_piece183)))
private theorem batch2923Part000_through22 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 23 = true := Projected.grow batch2923Part000_through21 batch2923Part000_window22
private theorem batch2923Part000_window23_piece184 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 184=true := by kernel_check_true
private theorem batch2923Part000_window23_piece185 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 185=true := by kernel_check_true
private theorem batch2923Part000_window23_piece186 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 186=true := by kernel_check_true
private theorem batch2923Part000_window23_piece187 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 187=true := by kernel_check_true
private theorem batch2923Part000_window23_piece188 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 188=true := by kernel_check_true
private theorem batch2923Part000_window23_piece189 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 189=true := by kernel_check_true
private theorem batch2923Part000_window23_piece190 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 190=true := by kernel_check_true
private theorem batch2923Part000_window23_piece191 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 191=true := by kernel_check_true
private theorem batch2923Part000_window23 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 23 = true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) (join_windows (step := 12) (j := 92) batch2923Part000_window23_piece184 batch2923Part000_window23_piece185) (join_windows (step := 12) (j := 93) batch2923Part000_window23_piece186 batch2923Part000_window23_piece187)) (join_windows (step := 24) (j := 47) (join_windows (step := 12) (j := 94) batch2923Part000_window23_piece188 batch2923Part000_window23_piece189) (join_windows (step := 12) (j := 95) batch2923Part000_window23_piece190 batch2923Part000_window23_piece191)))
private theorem batch2923Part000_through23 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 24 = true := Projected.grow batch2923Part000_through22 batch2923Part000_window23
private theorem batch2923Part000_window24_piece192 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 192=true := by kernel_check_true
private theorem batch2923Part000_window24_piece193 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 193=true := by kernel_check_true
private theorem batch2923Part000_window24_piece194 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 194=true := by kernel_check_true
private theorem batch2923Part000_window24_piece195 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 195=true := by kernel_check_true
private theorem batch2923Part000_window24_piece196 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 196=true := by kernel_check_true
private theorem batch2923Part000_window24_piece197 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 197=true := by kernel_check_true
private theorem batch2923Part000_window24_piece198 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 198=true := by kernel_check_true
private theorem batch2923Part000_window24_piece199 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 199=true := by kernel_check_true
private theorem batch2923Part000_window24 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 24 = true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) (join_windows (step := 12) (j := 96) batch2923Part000_window24_piece192 batch2923Part000_window24_piece193) (join_windows (step := 12) (j := 97) batch2923Part000_window24_piece194 batch2923Part000_window24_piece195)) (join_windows (step := 24) (j := 49) (join_windows (step := 12) (j := 98) batch2923Part000_window24_piece196 batch2923Part000_window24_piece197) (join_windows (step := 12) (j := 99) batch2923Part000_window24_piece198 batch2923Part000_window24_piece199)))
private theorem batch2923Part000_through24 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 25 = true := Projected.grow batch2923Part000_through23 batch2923Part000_window24
private theorem batch2923Part000_window25_piece200 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 200=true := by kernel_check_true
private theorem batch2923Part000_window25_piece201 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 201=true := by kernel_check_true
private theorem batch2923Part000_window25_piece202 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 202=true := by kernel_check_true
private theorem batch2923Part000_window25_piece203 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 203=true := by kernel_check_true
private theorem batch2923Part000_window25_piece204 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 204=true := by kernel_check_true
private theorem batch2923Part000_window25_piece205 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 205=true := by kernel_check_true
private theorem batch2923Part000_window25_piece206 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 206=true := by kernel_check_true
private theorem batch2923Part000_window25_piece207 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 207=true := by kernel_check_true
private theorem batch2923Part000_window25 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 25 = true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) (join_windows (step := 12) (j := 100) batch2923Part000_window25_piece200 batch2923Part000_window25_piece201) (join_windows (step := 12) (j := 101) batch2923Part000_window25_piece202 batch2923Part000_window25_piece203)) (join_windows (step := 24) (j := 51) (join_windows (step := 12) (j := 102) batch2923Part000_window25_piece204 batch2923Part000_window25_piece205) (join_windows (step := 12) (j := 103) batch2923Part000_window25_piece206 batch2923Part000_window25_piece207)))
private theorem batch2923Part000_through25 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 26 = true := Projected.grow batch2923Part000_through24 batch2923Part000_window25
private theorem batch2923Part000_window26_piece208 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 208=true := by kernel_check_true
private theorem batch2923Part000_window26_piece209 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 209=true := by kernel_check_true
private theorem batch2923Part000_window26_piece210 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 210=true := by kernel_check_true
private theorem batch2923Part000_window26_piece211 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 211=true := by kernel_check_true
private theorem batch2923Part000_window26_piece212 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 212=true := by kernel_check_true
private theorem batch2923Part000_window26_piece213 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 213=true := by kernel_check_true
private theorem batch2923Part000_window26_piece214 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 214=true := by kernel_check_true
private theorem batch2923Part000_window26_piece215 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 215=true := by kernel_check_true
private theorem batch2923Part000_window26 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 26 = true :=
  (join_windows (step := 48) (j := 26) (join_windows (step := 24) (j := 52) (join_windows (step := 12) (j := 104) batch2923Part000_window26_piece208 batch2923Part000_window26_piece209) (join_windows (step := 12) (j := 105) batch2923Part000_window26_piece210 batch2923Part000_window26_piece211)) (join_windows (step := 24) (j := 53) (join_windows (step := 12) (j := 106) batch2923Part000_window26_piece212 batch2923Part000_window26_piece213) (join_windows (step := 12) (j := 107) batch2923Part000_window26_piece214 batch2923Part000_window26_piece215)))
private theorem batch2923Part000_through26 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 27 = true := Projected.grow batch2923Part000_through25 batch2923Part000_window26
private theorem batch2923Part000_window27_piece216 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 216=true := by kernel_check_true
private theorem batch2923Part000_window27_piece217 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 217=true := by kernel_check_true
private theorem batch2923Part000_window27_piece218 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 218=true := by kernel_check_true
private theorem batch2923Part000_window27_piece219 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 219=true := by kernel_check_true
private theorem batch2923Part000_window27_piece220 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 220=true := by kernel_check_true
private theorem batch2923Part000_window27_piece221 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 221=true := by kernel_check_true
private theorem batch2923Part000_window27_piece222 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 222=true := by kernel_check_true
private theorem batch2923Part000_window27_piece223 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 223=true := by kernel_check_true
private theorem batch2923Part000_window27 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 27 = true :=
  (join_windows (step := 48) (j := 27) (join_windows (step := 24) (j := 54) (join_windows (step := 12) (j := 108) batch2923Part000_window27_piece216 batch2923Part000_window27_piece217) (join_windows (step := 12) (j := 109) batch2923Part000_window27_piece218 batch2923Part000_window27_piece219)) (join_windows (step := 24) (j := 55) (join_windows (step := 12) (j := 110) batch2923Part000_window27_piece220 batch2923Part000_window27_piece221) (join_windows (step := 12) (j := 111) batch2923Part000_window27_piece222 batch2923Part000_window27_piece223)))
private theorem batch2923Part000_through27 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 28 = true := Projected.grow batch2923Part000_through26 batch2923Part000_window27
private theorem batch2923Part000_window28_piece224 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 224=true := by kernel_check_true
private theorem batch2923Part000_window28_piece225 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 225=true := by kernel_check_true
private theorem batch2923Part000_window28_piece226 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 226=true := by kernel_check_true
private theorem batch2923Part000_window28_piece227 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 227=true := by kernel_check_true
private theorem batch2923Part000_window28_piece228 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 228=true := by kernel_check_true
private theorem batch2923Part000_window28_piece229 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 229=true := by kernel_check_true
private theorem batch2923Part000_window28_piece230 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 230=true := by kernel_check_true
private theorem batch2923Part000_window28_piece231 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 231=true := by kernel_check_true
private theorem batch2923Part000_window28 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 28 = true :=
  (join_windows (step := 48) (j := 28) (join_windows (step := 24) (j := 56) (join_windows (step := 12) (j := 112) batch2923Part000_window28_piece224 batch2923Part000_window28_piece225) (join_windows (step := 12) (j := 113) batch2923Part000_window28_piece226 batch2923Part000_window28_piece227)) (join_windows (step := 24) (j := 57) (join_windows (step := 12) (j := 114) batch2923Part000_window28_piece228 batch2923Part000_window28_piece229) (join_windows (step := 12) (j := 115) batch2923Part000_window28_piece230 batch2923Part000_window28_piece231)))
private theorem batch2923Part000_through28 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 29 = true := Projected.grow batch2923Part000_through27 batch2923Part000_window28
private theorem batch2923Part000_window29_piece232 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 232=true := by kernel_check_true
private theorem batch2923Part000_window29_piece233 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 233=true := by kernel_check_true
private theorem batch2923Part000_window29_piece234 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 234=true := by kernel_check_true
private theorem batch2923Part000_window29_piece235 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 235=true := by kernel_check_true
private theorem batch2923Part000_window29_piece236 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 236=true := by kernel_check_true
private theorem batch2923Part000_window29_piece237 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 237=true := by kernel_check_true
private theorem batch2923Part000_window29_piece238 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 238=true := by kernel_check_true
private theorem batch2923Part000_window29_piece239 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 239=true := by kernel_check_true
private theorem batch2923Part000_window29 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 29 = true :=
  (join_windows (step := 48) (j := 29) (join_windows (step := 24) (j := 58) (join_windows (step := 12) (j := 116) batch2923Part000_window29_piece232 batch2923Part000_window29_piece233) (join_windows (step := 12) (j := 117) batch2923Part000_window29_piece234 batch2923Part000_window29_piece235)) (join_windows (step := 24) (j := 59) (join_windows (step := 12) (j := 118) batch2923Part000_window29_piece236 batch2923Part000_window29_piece237) (join_windows (step := 12) (j := 119) batch2923Part000_window29_piece238 batch2923Part000_window29_piece239)))
private theorem batch2923Part000_through29 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 30 = true := Projected.grow batch2923Part000_through28 batch2923Part000_window29
private theorem batch2923Part000_window30_piece240 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 240=true := by kernel_check_true
private theorem batch2923Part000_window30_piece241 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 241=true := by kernel_check_true
private theorem batch2923Part000_window30_piece242 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 242=true := by kernel_check_true
private theorem batch2923Part000_window30_piece243 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 243=true := by kernel_check_true
private theorem batch2923Part000_window30_piece244 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 244=true := by kernel_check_true
private theorem batch2923Part000_window30_piece245 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 245=true := by kernel_check_true
private theorem batch2923Part000_window30_piece246 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 246=true := by kernel_check_true
private theorem batch2923Part000_window30_piece247 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 247=true := by kernel_check_true
private theorem batch2923Part000_window30 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 30 = true :=
  (join_windows (step := 48) (j := 30) (join_windows (step := 24) (j := 60) (join_windows (step := 12) (j := 120) batch2923Part000_window30_piece240 batch2923Part000_window30_piece241) (join_windows (step := 12) (j := 121) batch2923Part000_window30_piece242 batch2923Part000_window30_piece243)) (join_windows (step := 24) (j := 61) (join_windows (step := 12) (j := 122) batch2923Part000_window30_piece244 batch2923Part000_window30_piece245) (join_windows (step := 12) (j := 123) batch2923Part000_window30_piece246 batch2923Part000_window30_piece247)))
private theorem batch2923Part000_through30 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 31 = true := Projected.grow batch2923Part000_through29 batch2923Part000_window30
private theorem batch2923Part000_window31_piece248 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 248=true := by kernel_check_true
private theorem batch2923Part000_window31_piece249 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 249=true := by kernel_check_true
private theorem batch2923Part000_window31_piece250 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 250=true := by kernel_check_true
private theorem batch2923Part000_window31_piece251 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 251=true := by kernel_check_true
private theorem batch2923Part000_window31_piece252 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 252=true := by kernel_check_true
private theorem batch2923Part000_window31_piece253 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 253=true := by kernel_check_true
private theorem batch2923Part000_window31_piece254 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 254=true := by kernel_check_true
private theorem batch2923Part000_window31_piece255 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 255=true := by kernel_check_true
private theorem batch2923Part000_window31 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 31 = true :=
  (join_windows (step := 48) (j := 31) (join_windows (step := 24) (j := 62) (join_windows (step := 12) (j := 124) batch2923Part000_window31_piece248 batch2923Part000_window31_piece249) (join_windows (step := 12) (j := 125) batch2923Part000_window31_piece250 batch2923Part000_window31_piece251)) (join_windows (step := 24) (j := 63) (join_windows (step := 12) (j := 126) batch2923Part000_window31_piece252 batch2923Part000_window31_piece253) (join_windows (step := 12) (j := 127) batch2923Part000_window31_piece254 batch2923Part000_window31_piece255)))
private theorem batch2923Part000_through31 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 32 = true := Projected.grow batch2923Part000_through30 batch2923Part000_window31
private theorem batch2923Part000_window32_piece256 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 256=true := by kernel_check_true
private theorem batch2923Part000_window32_piece257 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 257=true := by kernel_check_true
private theorem batch2923Part000_window32_piece258 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 258=true := by kernel_check_true
private theorem batch2923Part000_window32_piece259 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 259=true := by kernel_check_true
private theorem batch2923Part000_window32_piece260 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 260=true := by kernel_check_true
private theorem batch2923Part000_window32_piece261 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 261=true := by kernel_check_true
private theorem batch2923Part000_window32_piece262 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 262=true := by kernel_check_true
private theorem batch2923Part000_window32_piece263 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 263=true := by kernel_check_true
private theorem batch2923Part000_window32 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 32 = true :=
  (join_windows (step := 48) (j := 32) (join_windows (step := 24) (j := 64) (join_windows (step := 12) (j := 128) batch2923Part000_window32_piece256 batch2923Part000_window32_piece257) (join_windows (step := 12) (j := 129) batch2923Part000_window32_piece258 batch2923Part000_window32_piece259)) (join_windows (step := 24) (j := 65) (join_windows (step := 12) (j := 130) batch2923Part000_window32_piece260 batch2923Part000_window32_piece261) (join_windows (step := 12) (j := 131) batch2923Part000_window32_piece262 batch2923Part000_window32_piece263)))
private theorem batch2923Part000_through32 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 33 = true := Projected.grow batch2923Part000_through31 batch2923Part000_window32
private theorem batch2923Part000_window33_piece264 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 264=true := by kernel_check_true
private theorem batch2923Part000_window33_piece265 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 265=true := by kernel_check_true
private theorem batch2923Part000_window33_piece266 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 266=true := by kernel_check_true
private theorem batch2923Part000_window33_piece267 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 267=true := by kernel_check_true
private theorem batch2923Part000_window33_piece268 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 268=true := by kernel_check_true
private theorem batch2923Part000_window33_piece269 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 269=true := by kernel_check_true
private theorem batch2923Part000_window33_piece270 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 270=true := by kernel_check_true
private theorem batch2923Part000_window33_piece271 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 271=true := by kernel_check_true
private theorem batch2923Part000_window33 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 33 = true :=
  (join_windows (step := 48) (j := 33) (join_windows (step := 24) (j := 66) (join_windows (step := 12) (j := 132) batch2923Part000_window33_piece264 batch2923Part000_window33_piece265) (join_windows (step := 12) (j := 133) batch2923Part000_window33_piece266 batch2923Part000_window33_piece267)) (join_windows (step := 24) (j := 67) (join_windows (step := 12) (j := 134) batch2923Part000_window33_piece268 batch2923Part000_window33_piece269) (join_windows (step := 12) (j := 135) batch2923Part000_window33_piece270 batch2923Part000_window33_piece271)))
private theorem batch2923Part000_through33 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 34 = true := Projected.grow batch2923Part000_through32 batch2923Part000_window33
private theorem batch2923Part000_window34_piece272 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 272=true := by kernel_check_true
private theorem batch2923Part000_window34_piece273 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 273=true := by kernel_check_true
private theorem batch2923Part000_window34_piece274 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 274=true := by kernel_check_true
private theorem batch2923Part000_window34_piece275 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 275=true := by kernel_check_true
private theorem batch2923Part000_window34_piece276 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 276=true := by kernel_check_true
private theorem batch2923Part000_window34_piece277 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 277=true := by kernel_check_true
private theorem batch2923Part000_window34_piece278 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 278=true := by kernel_check_true
private theorem batch2923Part000_window34_piece279 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 279=true := by kernel_check_true
private theorem batch2923Part000_window34 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 34 = true :=
  (join_windows (step := 48) (j := 34) (join_windows (step := 24) (j := 68) (join_windows (step := 12) (j := 136) batch2923Part000_window34_piece272 batch2923Part000_window34_piece273) (join_windows (step := 12) (j := 137) batch2923Part000_window34_piece274 batch2923Part000_window34_piece275)) (join_windows (step := 24) (j := 69) (join_windows (step := 12) (j := 138) batch2923Part000_window34_piece276 batch2923Part000_window34_piece277) (join_windows (step := 12) (j := 139) batch2923Part000_window34_piece278 batch2923Part000_window34_piece279)))
private theorem batch2923Part000_through34 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 35 = true := Projected.grow batch2923Part000_through33 batch2923Part000_window34
private theorem batch2923Part000_window35_piece280 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 280=true := by kernel_check_true
private theorem batch2923Part000_window35_piece281 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 281=true := by kernel_check_true
private theorem batch2923Part000_window35_piece282 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 282=true := by kernel_check_true
private theorem batch2923Part000_window35_piece283 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 283=true := by kernel_check_true
private theorem batch2923Part000_window35_piece284 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 284=true := by kernel_check_true
private theorem batch2923Part000_window35_piece285 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 285=true := by kernel_check_true
private theorem batch2923Part000_window35_piece286 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 286=true := by kernel_check_true
private theorem batch2923Part000_window35_piece287 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 287=true := by kernel_check_true
private theorem batch2923Part000_window35 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 35 = true :=
  (join_windows (step := 48) (j := 35) (join_windows (step := 24) (j := 70) (join_windows (step := 12) (j := 140) batch2923Part000_window35_piece280 batch2923Part000_window35_piece281) (join_windows (step := 12) (j := 141) batch2923Part000_window35_piece282 batch2923Part000_window35_piece283)) (join_windows (step := 24) (j := 71) (join_windows (step := 12) (j := 142) batch2923Part000_window35_piece284 batch2923Part000_window35_piece285) (join_windows (step := 12) (j := 143) batch2923Part000_window35_piece286 batch2923Part000_window35_piece287)))
private theorem batch2923Part000_through35 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 36 = true := Projected.grow batch2923Part000_through34 batch2923Part000_window35
private theorem batch2923Part000_window36_piece288 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 288=true := by kernel_check_true
private theorem batch2923Part000_window36_piece289 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 289=true := by kernel_check_true
private theorem batch2923Part000_window36_piece290 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 290=true := by kernel_check_true
private theorem batch2923Part000_window36_piece291 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 291=true := by kernel_check_true
private theorem batch2923Part000_window36_piece292 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 292=true := by kernel_check_true
private theorem batch2923Part000_window36_piece293 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 293=true := by kernel_check_true
private theorem batch2923Part000_window36_piece294 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 294=true := by kernel_check_true
private theorem batch2923Part000_window36_piece295 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 295=true := by kernel_check_true
private theorem batch2923Part000_window36 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 36 = true :=
  (join_windows (step := 48) (j := 36) (join_windows (step := 24) (j := 72) (join_windows (step := 12) (j := 144) batch2923Part000_window36_piece288 batch2923Part000_window36_piece289) (join_windows (step := 12) (j := 145) batch2923Part000_window36_piece290 batch2923Part000_window36_piece291)) (join_windows (step := 24) (j := 73) (join_windows (step := 12) (j := 146) batch2923Part000_window36_piece292 batch2923Part000_window36_piece293) (join_windows (step := 12) (j := 147) batch2923Part000_window36_piece294 batch2923Part000_window36_piece295)))
private theorem batch2923Part000_through36 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 37 = true := Projected.grow batch2923Part000_through35 batch2923Part000_window36
private theorem batch2923Part000_window37_piece296 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 296=true := by kernel_check_true
private theorem batch2923Part000_window37_piece297 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 297=true := by kernel_check_true
private theorem batch2923Part000_window37_piece298 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 298=true := by kernel_check_true
private theorem batch2923Part000_window37_piece299 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 299=true := by kernel_check_true
private theorem batch2923Part000_window37_piece300 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 300=true := by kernel_check_true
private theorem batch2923Part000_window37_piece301 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 301=true := by kernel_check_true
private theorem batch2923Part000_window37_piece302 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 302=true := by kernel_check_true
private theorem batch2923Part000_window37_piece303 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 303=true := by kernel_check_true
private theorem batch2923Part000_window37 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 37 = true :=
  (join_windows (step := 48) (j := 37) (join_windows (step := 24) (j := 74) (join_windows (step := 12) (j := 148) batch2923Part000_window37_piece296 batch2923Part000_window37_piece297) (join_windows (step := 12) (j := 149) batch2923Part000_window37_piece298 batch2923Part000_window37_piece299)) (join_windows (step := 24) (j := 75) (join_windows (step := 12) (j := 150) batch2923Part000_window37_piece300 batch2923Part000_window37_piece301) (join_windows (step := 12) (j := 151) batch2923Part000_window37_piece302 batch2923Part000_window37_piece303)))
private theorem batch2923Part000_through37 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 38 = true := Projected.grow batch2923Part000_through36 batch2923Part000_window37
private theorem batch2923Part000_window38_piece304 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 304=true := by kernel_check_true
private theorem batch2923Part000_window38_piece305 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 305=true := by kernel_check_true
private theorem batch2923Part000_window38_piece306 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 306=true := by kernel_check_true
private theorem batch2923Part000_window38_piece307 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 307=true := by kernel_check_true
private theorem batch2923Part000_window38_piece308 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 308=true := by kernel_check_true
private theorem batch2923Part000_window38_piece309 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 309=true := by kernel_check_true
private theorem batch2923Part000_window38_piece310 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 310=true := by kernel_check_true
private theorem batch2923Part000_window38_piece311 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 311=true := by kernel_check_true
private theorem batch2923Part000_window38 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 38 = true :=
  (join_windows (step := 48) (j := 38) (join_windows (step := 24) (j := 76) (join_windows (step := 12) (j := 152) batch2923Part000_window38_piece304 batch2923Part000_window38_piece305) (join_windows (step := 12) (j := 153) batch2923Part000_window38_piece306 batch2923Part000_window38_piece307)) (join_windows (step := 24) (j := 77) (join_windows (step := 12) (j := 154) batch2923Part000_window38_piece308 batch2923Part000_window38_piece309) (join_windows (step := 12) (j := 155) batch2923Part000_window38_piece310 batch2923Part000_window38_piece311)))
private theorem batch2923Part000_through38 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 39 = true := Projected.grow batch2923Part000_through37 batch2923Part000_window38
private theorem batch2923Part000_window39_piece312 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 312=true := by kernel_check_true
private theorem batch2923Part000_window39_piece313 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 313=true := by kernel_check_true
private theorem batch2923Part000_window39_piece314 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 314=true := by kernel_check_true
private theorem batch2923Part000_window39_piece315 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 315=true := by kernel_check_true
private theorem batch2923Part000_window39_piece316 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 316=true := by kernel_check_true
private theorem batch2923Part000_window39_piece317 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 317=true := by kernel_check_true
private theorem batch2923Part000_window39_piece318 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 318=true := by kernel_check_true
private theorem batch2923Part000_window39_piece319 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 319=true := by kernel_check_true
private theorem batch2923Part000_window39 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 39 = true :=
  (join_windows (step := 48) (j := 39) (join_windows (step := 24) (j := 78) (join_windows (step := 12) (j := 156) batch2923Part000_window39_piece312 batch2923Part000_window39_piece313) (join_windows (step := 12) (j := 157) batch2923Part000_window39_piece314 batch2923Part000_window39_piece315)) (join_windows (step := 24) (j := 79) (join_windows (step := 12) (j := 158) batch2923Part000_window39_piece316 batch2923Part000_window39_piece317) (join_windows (step := 12) (j := 159) batch2923Part000_window39_piece318 batch2923Part000_window39_piece319)))
private theorem batch2923Part000_through39 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 40 = true := Projected.grow batch2923Part000_through38 batch2923Part000_window39
private theorem batch2923Part000_window40_piece320 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 320=true := by kernel_check_true
private theorem batch2923Part000_window40_piece321 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 321=true := by kernel_check_true
private theorem batch2923Part000_window40_piece322 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 322=true := by kernel_check_true
private theorem batch2923Part000_window40_piece323 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 323=true := by kernel_check_true
private theorem batch2923Part000_window40_piece324 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 324=true := by kernel_check_true
private theorem batch2923Part000_window40_piece325 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 325=true := by kernel_check_true
private theorem batch2923Part000_window40_piece326 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 326=true := by kernel_check_true
private theorem batch2923Part000_window40_piece327 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 327=true := by kernel_check_true
private theorem batch2923Part000_window40 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 40 = true :=
  (join_windows (step := 48) (j := 40) (join_windows (step := 24) (j := 80) (join_windows (step := 12) (j := 160) batch2923Part000_window40_piece320 batch2923Part000_window40_piece321) (join_windows (step := 12) (j := 161) batch2923Part000_window40_piece322 batch2923Part000_window40_piece323)) (join_windows (step := 24) (j := 81) (join_windows (step := 12) (j := 162) batch2923Part000_window40_piece324 batch2923Part000_window40_piece325) (join_windows (step := 12) (j := 163) batch2923Part000_window40_piece326 batch2923Part000_window40_piece327)))
private theorem batch2923Part000_through40 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 41 = true := Projected.grow batch2923Part000_through39 batch2923Part000_window40
private theorem batch2923Part000_window41_piece328 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 328=true := by kernel_check_true
private theorem batch2923Part000_window41_piece329 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 329=true := by kernel_check_true
private theorem batch2923Part000_window41_piece330 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 330=true := by kernel_check_true
private theorem batch2923Part000_window41_piece331 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 331=true := by kernel_check_true
private theorem batch2923Part000_window41_piece332 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 332=true := by kernel_check_true
private theorem batch2923Part000_window41_piece333 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 333=true := by kernel_check_true
private theorem batch2923Part000_window41_piece334 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 334=true := by kernel_check_true
private theorem batch2923Part000_window41_piece335 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 12 335=true := by kernel_check_true
private theorem batch2923Part000_window41 : Projected.window 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 41 = true :=
  (join_windows (step := 48) (j := 41) (join_windows (step := 24) (j := 82) (join_windows (step := 12) (j := 164) batch2923Part000_window41_piece328 batch2923Part000_window41_piece329) (join_windows (step := 12) (j := 165) batch2923Part000_window41_piece330 batch2923Part000_window41_piece331)) (join_windows (step := 24) (j := 83) (join_windows (step := 12) (j := 166) batch2923Part000_window41_piece332 batch2923Part000_window41_piece333) (join_windows (step := 12) (j := 167) batch2923Part000_window41_piece334 batch2923Part000_window41_piece335)))
private theorem batch2923Part000_through41 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 42 = true := Projected.grow batch2923Part000_through40 batch2923Part000_window41
theorem batch2923Part000 : Projected.batch 11 0 ClassNumbers.base2923 PriceData.ledger2923 96 0 42 = true := batch2923Part000_through41

end Levine.BookPair.IntegerChecks
