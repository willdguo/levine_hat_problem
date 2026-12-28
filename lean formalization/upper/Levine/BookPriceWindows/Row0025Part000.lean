import Levine.BookPairNumbers.Part011
import Levine.BookPairPriceData.Part011
import Levine.ResidualTransfers.WindowRanges

namespace Levine.BookPair.IntegerChecks

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false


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


private theorem batch0025Part000_initial : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 0 = true := rfl
private theorem batch0025Part000_window0_piece0 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 0=true := by kernel_check_true
private theorem batch0025Part000_window0_piece1 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 1=true := by kernel_check_true
private theorem batch0025Part000_window0_piece2 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 2=true := by kernel_check_true
private theorem batch0025Part000_window0_piece3 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 3=true := by kernel_check_true
private theorem batch0025Part000_window0 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 0 = true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) batch0025Part000_window0_piece0 batch0025Part000_window0_piece1) (join_windows (step := 24) (j := 1) batch0025Part000_window0_piece2 batch0025Part000_window0_piece3))
private theorem batch0025Part000_through0 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 1 = true := Machine.grow batch0025Part000_initial batch0025Part000_window0
private theorem batch0025Part000_window1_piece4 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 4=true := by kernel_check_true
private theorem batch0025Part000_window1_piece5 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 5=true := by kernel_check_true
private theorem batch0025Part000_window1_piece6 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 6=true := by kernel_check_true
private theorem batch0025Part000_window1_piece7 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 7=true := by kernel_check_true
private theorem batch0025Part000_window1 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 1 = true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) batch0025Part000_window1_piece4 batch0025Part000_window1_piece5) (join_windows (step := 24) (j := 3) batch0025Part000_window1_piece6 batch0025Part000_window1_piece7))
private theorem batch0025Part000_through1 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 2 = true := Machine.grow batch0025Part000_through0 batch0025Part000_window1
private theorem batch0025Part000_window2_piece8 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 8=true := by kernel_check_true
private theorem batch0025Part000_window2_piece9 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 9=true := by kernel_check_true
private theorem batch0025Part000_window2_piece10 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 10=true := by kernel_check_true
private theorem batch0025Part000_window2_piece11 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 11=true := by kernel_check_true
private theorem batch0025Part000_window2 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 2 = true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) batch0025Part000_window2_piece8 batch0025Part000_window2_piece9) (join_windows (step := 24) (j := 5) batch0025Part000_window2_piece10 batch0025Part000_window2_piece11))
private theorem batch0025Part000_through2 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 3 = true := Machine.grow batch0025Part000_through1 batch0025Part000_window2
private theorem batch0025Part000_window3_piece12 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 12=true := by kernel_check_true
private theorem batch0025Part000_window3_piece13 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 13=true := by kernel_check_true
private theorem batch0025Part000_window3_piece14 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 14=true := by kernel_check_true
private theorem batch0025Part000_window3_piece15 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 15=true := by kernel_check_true
private theorem batch0025Part000_window3 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 3 = true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) batch0025Part000_window3_piece12 batch0025Part000_window3_piece13) (join_windows (step := 24) (j := 7) batch0025Part000_window3_piece14 batch0025Part000_window3_piece15))
private theorem batch0025Part000_through3 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 4 = true := Machine.grow batch0025Part000_through2 batch0025Part000_window3
private theorem batch0025Part000_window4_piece16 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 16=true := by kernel_check_true
private theorem batch0025Part000_window4_piece17 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 17=true := by kernel_check_true
private theorem batch0025Part000_window4_piece18 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 18=true := by kernel_check_true
private theorem batch0025Part000_window4_piece19 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 19=true := by kernel_check_true
private theorem batch0025Part000_window4 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 4 = true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) batch0025Part000_window4_piece16 batch0025Part000_window4_piece17) (join_windows (step := 24) (j := 9) batch0025Part000_window4_piece18 batch0025Part000_window4_piece19))
private theorem batch0025Part000_through4 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 5 = true := Machine.grow batch0025Part000_through3 batch0025Part000_window4
private theorem batch0025Part000_window5_piece20 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 20=true := by kernel_check_true
private theorem batch0025Part000_window5_piece21 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 21=true := by kernel_check_true
private theorem batch0025Part000_window5_piece22 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 22=true := by kernel_check_true
private theorem batch0025Part000_window5_piece23 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 23=true := by kernel_check_true
private theorem batch0025Part000_window5 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 5 = true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) batch0025Part000_window5_piece20 batch0025Part000_window5_piece21) (join_windows (step := 24) (j := 11) batch0025Part000_window5_piece22 batch0025Part000_window5_piece23))
private theorem batch0025Part000_through5 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 6 = true := Machine.grow batch0025Part000_through4 batch0025Part000_window5
private theorem batch0025Part000_window6_piece24 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 24=true := by kernel_check_true
private theorem batch0025Part000_window6_piece25 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 25=true := by kernel_check_true
private theorem batch0025Part000_window6_piece26 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 26=true := by kernel_check_true
private theorem batch0025Part000_window6_piece27 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 27=true := by kernel_check_true
private theorem batch0025Part000_window6 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 6 = true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) batch0025Part000_window6_piece24 batch0025Part000_window6_piece25) (join_windows (step := 24) (j := 13) batch0025Part000_window6_piece26 batch0025Part000_window6_piece27))
private theorem batch0025Part000_through6 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 7 = true := Machine.grow batch0025Part000_through5 batch0025Part000_window6
private theorem batch0025Part000_window7_piece28 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 28=true := by kernel_check_true
private theorem batch0025Part000_window7_piece29 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 29=true := by kernel_check_true
private theorem batch0025Part000_window7_piece30 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 30=true := by kernel_check_true
private theorem batch0025Part000_window7_piece31 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 31=true := by kernel_check_true
private theorem batch0025Part000_window7 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 7 = true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) batch0025Part000_window7_piece28 batch0025Part000_window7_piece29) (join_windows (step := 24) (j := 15) batch0025Part000_window7_piece30 batch0025Part000_window7_piece31))
private theorem batch0025Part000_through7 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 8 = true := Machine.grow batch0025Part000_through6 batch0025Part000_window7
private theorem batch0025Part000_window8_piece32 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 32=true := by kernel_check_true
private theorem batch0025Part000_window8_piece33 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 33=true := by kernel_check_true
private theorem batch0025Part000_window8_piece34 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 34=true := by kernel_check_true
private theorem batch0025Part000_window8_piece35 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 35=true := by kernel_check_true
private theorem batch0025Part000_window8 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 8 = true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) batch0025Part000_window8_piece32 batch0025Part000_window8_piece33) (join_windows (step := 24) (j := 17) batch0025Part000_window8_piece34 batch0025Part000_window8_piece35))
private theorem batch0025Part000_through8 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 9 = true := Machine.grow batch0025Part000_through7 batch0025Part000_window8
private theorem batch0025Part000_window9_piece36 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 36=true := by kernel_check_true
private theorem batch0025Part000_window9_piece37 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 37=true := by kernel_check_true
private theorem batch0025Part000_window9_piece38 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 38=true := by kernel_check_true
private theorem batch0025Part000_window9_piece39 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 39=true := by kernel_check_true
private theorem batch0025Part000_window9 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 9 = true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) batch0025Part000_window9_piece36 batch0025Part000_window9_piece37) (join_windows (step := 24) (j := 19) batch0025Part000_window9_piece38 batch0025Part000_window9_piece39))
private theorem batch0025Part000_through9 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 10 = true := Machine.grow batch0025Part000_through8 batch0025Part000_window9
private theorem batch0025Part000_window10_piece40 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 40=true := by kernel_check_true
private theorem batch0025Part000_window10_piece41 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 41=true := by kernel_check_true
private theorem batch0025Part000_window10_piece42 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 42=true := by kernel_check_true
private theorem batch0025Part000_window10_piece43 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 43=true := by kernel_check_true
private theorem batch0025Part000_window10 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 10 = true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) batch0025Part000_window10_piece40 batch0025Part000_window10_piece41) (join_windows (step := 24) (j := 21) batch0025Part000_window10_piece42 batch0025Part000_window10_piece43))
private theorem batch0025Part000_through10 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 11 = true := Machine.grow batch0025Part000_through9 batch0025Part000_window10
private theorem batch0025Part000_window11_piece44 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 44=true := by kernel_check_true
private theorem batch0025Part000_window11_piece45 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 45=true := by kernel_check_true
private theorem batch0025Part000_window11_piece46 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 46=true := by kernel_check_true
private theorem batch0025Part000_window11_piece47 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 47=true := by kernel_check_true
private theorem batch0025Part000_window11 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 11 = true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) batch0025Part000_window11_piece44 batch0025Part000_window11_piece45) (join_windows (step := 24) (j := 23) batch0025Part000_window11_piece46 batch0025Part000_window11_piece47))
private theorem batch0025Part000_through11 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 12 = true := Machine.grow batch0025Part000_through10 batch0025Part000_window11
private theorem batch0025Part000_window12_piece48 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 48=true := by kernel_check_true
private theorem batch0025Part000_window12_piece49 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 49=true := by kernel_check_true
private theorem batch0025Part000_window12_piece50 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 50=true := by kernel_check_true
private theorem batch0025Part000_window12_piece51 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 51=true := by kernel_check_true
private theorem batch0025Part000_window12 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 12 = true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) batch0025Part000_window12_piece48 batch0025Part000_window12_piece49) (join_windows (step := 24) (j := 25) batch0025Part000_window12_piece50 batch0025Part000_window12_piece51))
private theorem batch0025Part000_through12 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 13 = true := Machine.grow batch0025Part000_through11 batch0025Part000_window12
private theorem batch0025Part000_window13_piece52 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 52=true := by kernel_check_true
private theorem batch0025Part000_window13_piece53 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 53=true := by kernel_check_true
private theorem batch0025Part000_window13_piece54 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 54=true := by kernel_check_true
private theorem batch0025Part000_window13_piece55 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 55=true := by kernel_check_true
private theorem batch0025Part000_window13 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 13 = true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) batch0025Part000_window13_piece52 batch0025Part000_window13_piece53) (join_windows (step := 24) (j := 27) batch0025Part000_window13_piece54 batch0025Part000_window13_piece55))
private theorem batch0025Part000_through13 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 14 = true := Machine.grow batch0025Part000_through12 batch0025Part000_window13
private theorem batch0025Part000_window14_piece56 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 56=true := by kernel_check_true
private theorem batch0025Part000_window14_piece57 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 57=true := by kernel_check_true
private theorem batch0025Part000_window14_piece58 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 58=true := by kernel_check_true
private theorem batch0025Part000_window14_piece59 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 59=true := by kernel_check_true
private theorem batch0025Part000_window14 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 14 = true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) batch0025Part000_window14_piece56 batch0025Part000_window14_piece57) (join_windows (step := 24) (j := 29) batch0025Part000_window14_piece58 batch0025Part000_window14_piece59))
private theorem batch0025Part000_through14 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 15 = true := Machine.grow batch0025Part000_through13 batch0025Part000_window14
private theorem batch0025Part000_window15_piece60 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 60=true := by kernel_check_true
private theorem batch0025Part000_window15_piece61 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 61=true := by kernel_check_true
private theorem batch0025Part000_window15_piece62 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 62=true := by kernel_check_true
private theorem batch0025Part000_window15_piece63 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 63=true := by kernel_check_true
private theorem batch0025Part000_window15 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 15 = true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) batch0025Part000_window15_piece60 batch0025Part000_window15_piece61) (join_windows (step := 24) (j := 31) batch0025Part000_window15_piece62 batch0025Part000_window15_piece63))
private theorem batch0025Part000_through15 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 16 = true := Machine.grow batch0025Part000_through14 batch0025Part000_window15
private theorem batch0025Part000_window16_piece64 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 64=true := by kernel_check_true
private theorem batch0025Part000_window16_piece65 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 65=true := by kernel_check_true
private theorem batch0025Part000_window16_piece66 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 66=true := by kernel_check_true
private theorem batch0025Part000_window16_piece67 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 67=true := by kernel_check_true
private theorem batch0025Part000_window16 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 16 = true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) batch0025Part000_window16_piece64 batch0025Part000_window16_piece65) (join_windows (step := 24) (j := 33) batch0025Part000_window16_piece66 batch0025Part000_window16_piece67))
private theorem batch0025Part000_through16 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 17 = true := Machine.grow batch0025Part000_through15 batch0025Part000_window16
private theorem batch0025Part000_window17_piece68 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 68=true := by kernel_check_true
private theorem batch0025Part000_window17_piece69 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 69=true := by kernel_check_true
private theorem batch0025Part000_window17_piece70 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 70=true := by kernel_check_true
private theorem batch0025Part000_window17_piece71 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 71=true := by kernel_check_true
private theorem batch0025Part000_window17 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 17 = true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) batch0025Part000_window17_piece68 batch0025Part000_window17_piece69) (join_windows (step := 24) (j := 35) batch0025Part000_window17_piece70 batch0025Part000_window17_piece71))
private theorem batch0025Part000_through17 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 18 = true := Machine.grow batch0025Part000_through16 batch0025Part000_window17
private theorem batch0025Part000_window18_piece72 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 72=true := by kernel_check_true
private theorem batch0025Part000_window18_piece73 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 73=true := by kernel_check_true
private theorem batch0025Part000_window18_piece74 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 74=true := by kernel_check_true
private theorem batch0025Part000_window18_piece75 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 75=true := by kernel_check_true
private theorem batch0025Part000_window18 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 18 = true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) batch0025Part000_window18_piece72 batch0025Part000_window18_piece73) (join_windows (step := 24) (j := 37) batch0025Part000_window18_piece74 batch0025Part000_window18_piece75))
private theorem batch0025Part000_through18 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 19 = true := Machine.grow batch0025Part000_through17 batch0025Part000_window18
private theorem batch0025Part000_window19_piece76 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 76=true := by kernel_check_true
private theorem batch0025Part000_window19_piece77 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 77=true := by kernel_check_true
private theorem batch0025Part000_window19_piece78 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 78=true := by kernel_check_true
private theorem batch0025Part000_window19_piece79 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 79=true := by kernel_check_true
private theorem batch0025Part000_window19 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 19 = true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) batch0025Part000_window19_piece76 batch0025Part000_window19_piece77) (join_windows (step := 24) (j := 39) batch0025Part000_window19_piece78 batch0025Part000_window19_piece79))
private theorem batch0025Part000_through19 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 20 = true := Machine.grow batch0025Part000_through18 batch0025Part000_window19
private theorem batch0025Part000_window20_piece80 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 80=true := by kernel_check_true
private theorem batch0025Part000_window20_piece81 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 81=true := by kernel_check_true
private theorem batch0025Part000_window20_piece82 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 82=true := by kernel_check_true
private theorem batch0025Part000_window20_piece83 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 83=true := by kernel_check_true
private theorem batch0025Part000_window20 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 20 = true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) batch0025Part000_window20_piece80 batch0025Part000_window20_piece81) (join_windows (step := 24) (j := 41) batch0025Part000_window20_piece82 batch0025Part000_window20_piece83))
private theorem batch0025Part000_through20 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 21 = true := Machine.grow batch0025Part000_through19 batch0025Part000_window20
private theorem batch0025Part000_window21_piece84 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 84=true := by kernel_check_true
private theorem batch0025Part000_window21_piece85 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 85=true := by kernel_check_true
private theorem batch0025Part000_window21_piece86 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 86=true := by kernel_check_true
private theorem batch0025Part000_window21_piece87 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 87=true := by kernel_check_true
private theorem batch0025Part000_window21 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 21 = true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) batch0025Part000_window21_piece84 batch0025Part000_window21_piece85) (join_windows (step := 24) (j := 43) batch0025Part000_window21_piece86 batch0025Part000_window21_piece87))
private theorem batch0025Part000_through21 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 22 = true := Machine.grow batch0025Part000_through20 batch0025Part000_window21
private theorem batch0025Part000_window22_piece88 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 88=true := by kernel_check_true
private theorem batch0025Part000_window22_piece89 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 89=true := by kernel_check_true
private theorem batch0025Part000_window22_piece90 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 90=true := by kernel_check_true
private theorem batch0025Part000_window22_piece91 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 91=true := by kernel_check_true
private theorem batch0025Part000_window22 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 22 = true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) batch0025Part000_window22_piece88 batch0025Part000_window22_piece89) (join_windows (step := 24) (j := 45) batch0025Part000_window22_piece90 batch0025Part000_window22_piece91))
private theorem batch0025Part000_through22 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 23 = true := Machine.grow batch0025Part000_through21 batch0025Part000_window22
private theorem batch0025Part000_window23_piece92 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 92=true := by kernel_check_true
private theorem batch0025Part000_window23_piece93 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 93=true := by kernel_check_true
private theorem batch0025Part000_window23_piece94 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 94=true := by kernel_check_true
private theorem batch0025Part000_window23_piece95 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 95=true := by kernel_check_true
private theorem batch0025Part000_window23 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 23 = true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) batch0025Part000_window23_piece92 batch0025Part000_window23_piece93) (join_windows (step := 24) (j := 47) batch0025Part000_window23_piece94 batch0025Part000_window23_piece95))
private theorem batch0025Part000_through23 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 24 = true := Machine.grow batch0025Part000_through22 batch0025Part000_window23
private theorem batch0025Part000_window24_piece96 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 96=true := by kernel_check_true
private theorem batch0025Part000_window24_piece97 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 97=true := by kernel_check_true
private theorem batch0025Part000_window24_piece98 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 98=true := by kernel_check_true
private theorem batch0025Part000_window24_piece99 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 99=true := by kernel_check_true
private theorem batch0025Part000_window24 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 24 = true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) batch0025Part000_window24_piece96 batch0025Part000_window24_piece97) (join_windows (step := 24) (j := 49) batch0025Part000_window24_piece98 batch0025Part000_window24_piece99))
private theorem batch0025Part000_through24 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 25 = true := Machine.grow batch0025Part000_through23 batch0025Part000_window24
private theorem batch0025Part000_window25_piece100 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 100=true := by kernel_check_true
private theorem batch0025Part000_window25_piece101 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 101=true := by kernel_check_true
private theorem batch0025Part000_window25_piece102 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 102=true := by kernel_check_true
private theorem batch0025Part000_window25_piece103 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 103=true := by kernel_check_true
private theorem batch0025Part000_window25 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 25 = true :=
  (join_windows (step := 48) (j := 25) (join_windows (step := 24) (j := 50) batch0025Part000_window25_piece100 batch0025Part000_window25_piece101) (join_windows (step := 24) (j := 51) batch0025Part000_window25_piece102 batch0025Part000_window25_piece103))
private theorem batch0025Part000_through25 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 26 = true := Machine.grow batch0025Part000_through24 batch0025Part000_window25
private theorem batch0025Part000_window26_piece104 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 104=true := by kernel_check_true
private theorem batch0025Part000_window26_piece105 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 105=true := by kernel_check_true
private theorem batch0025Part000_window26_piece106 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 106=true := by kernel_check_true
private theorem batch0025Part000_window26_piece107 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 107=true := by kernel_check_true
private theorem batch0025Part000_window26 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 26 = true :=
  (join_windows (step := 48) (j := 26) (join_windows (step := 24) (j := 52) batch0025Part000_window26_piece104 batch0025Part000_window26_piece105) (join_windows (step := 24) (j := 53) batch0025Part000_window26_piece106 batch0025Part000_window26_piece107))
private theorem batch0025Part000_through26 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 27 = true := Machine.grow batch0025Part000_through25 batch0025Part000_window26
private theorem batch0025Part000_window27_piece108 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 108=true := by kernel_check_true
private theorem batch0025Part000_window27_piece109 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 109=true := by kernel_check_true
private theorem batch0025Part000_window27_piece110 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 110=true := by kernel_check_true
private theorem batch0025Part000_window27_piece111 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 111=true := by kernel_check_true
private theorem batch0025Part000_window27 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 27 = true :=
  (join_windows (step := 48) (j := 27) (join_windows (step := 24) (j := 54) batch0025Part000_window27_piece108 batch0025Part000_window27_piece109) (join_windows (step := 24) (j := 55) batch0025Part000_window27_piece110 batch0025Part000_window27_piece111))
private theorem batch0025Part000_through27 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 28 = true := Machine.grow batch0025Part000_through26 batch0025Part000_window27
private theorem batch0025Part000_window28_piece112 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 112=true := by kernel_check_true
private theorem batch0025Part000_window28_piece113 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 113=true := by kernel_check_true
private theorem batch0025Part000_window28_piece114 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 114=true := by kernel_check_true
private theorem batch0025Part000_window28_piece115 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 115=true := by kernel_check_true
private theorem batch0025Part000_window28 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 28 = true :=
  (join_windows (step := 48) (j := 28) (join_windows (step := 24) (j := 56) batch0025Part000_window28_piece112 batch0025Part000_window28_piece113) (join_windows (step := 24) (j := 57) batch0025Part000_window28_piece114 batch0025Part000_window28_piece115))
private theorem batch0025Part000_through28 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 29 = true := Machine.grow batch0025Part000_through27 batch0025Part000_window28
private theorem batch0025Part000_window29_piece116 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 116=true := by kernel_check_true
private theorem batch0025Part000_window29_piece117 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 117=true := by kernel_check_true
private theorem batch0025Part000_window29_piece118 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 118=true := by kernel_check_true
private theorem batch0025Part000_window29_piece119 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 119=true := by kernel_check_true
private theorem batch0025Part000_window29 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 29 = true :=
  (join_windows (step := 48) (j := 29) (join_windows (step := 24) (j := 58) batch0025Part000_window29_piece116 batch0025Part000_window29_piece117) (join_windows (step := 24) (j := 59) batch0025Part000_window29_piece118 batch0025Part000_window29_piece119))
private theorem batch0025Part000_through29 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 30 = true := Machine.grow batch0025Part000_through28 batch0025Part000_window29
private theorem batch0025Part000_window30_piece120 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 120=true := by kernel_check_true
private theorem batch0025Part000_window30_piece121 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 121=true := by kernel_check_true
private theorem batch0025Part000_window30_piece122 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 122=true := by kernel_check_true
private theorem batch0025Part000_window30_piece123 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 123=true := by kernel_check_true
private theorem batch0025Part000_window30 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 30 = true :=
  (join_windows (step := 48) (j := 30) (join_windows (step := 24) (j := 60) batch0025Part000_window30_piece120 batch0025Part000_window30_piece121) (join_windows (step := 24) (j := 61) batch0025Part000_window30_piece122 batch0025Part000_window30_piece123))
private theorem batch0025Part000_through30 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 31 = true := Machine.grow batch0025Part000_through29 batch0025Part000_window30
private theorem batch0025Part000_window31_piece124 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 124=true := by kernel_check_true
private theorem batch0025Part000_window31_piece125 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 125=true := by kernel_check_true
private theorem batch0025Part000_window31_piece126 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 126=true := by kernel_check_true
private theorem batch0025Part000_window31_piece127 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 127=true := by kernel_check_true
private theorem batch0025Part000_window31 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 31 = true :=
  (join_windows (step := 48) (j := 31) (join_windows (step := 24) (j := 62) batch0025Part000_window31_piece124 batch0025Part000_window31_piece125) (join_windows (step := 24) (j := 63) batch0025Part000_window31_piece126 batch0025Part000_window31_piece127))
private theorem batch0025Part000_through31 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 32 = true := Machine.grow batch0025Part000_through30 batch0025Part000_window31
private theorem batch0025Part000_window32_piece128 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 128=true := by kernel_check_true
private theorem batch0025Part000_window32_piece129 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 129=true := by kernel_check_true
private theorem batch0025Part000_window32_piece130 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 130=true := by kernel_check_true
private theorem batch0025Part000_window32_piece131 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 131=true := by kernel_check_true
private theorem batch0025Part000_window32 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 32 = true :=
  (join_windows (step := 48) (j := 32) (join_windows (step := 24) (j := 64) batch0025Part000_window32_piece128 batch0025Part000_window32_piece129) (join_windows (step := 24) (j := 65) batch0025Part000_window32_piece130 batch0025Part000_window32_piece131))
private theorem batch0025Part000_through32 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 33 = true := Machine.grow batch0025Part000_through31 batch0025Part000_window32
private theorem batch0025Part000_window33_piece132 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 132=true := by kernel_check_true
private theorem batch0025Part000_window33_piece133 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 133=true := by kernel_check_true
private theorem batch0025Part000_window33_piece134 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 134=true := by kernel_check_true
private theorem batch0025Part000_window33_piece135 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 135=true := by kernel_check_true
private theorem batch0025Part000_window33 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 33 = true :=
  (join_windows (step := 48) (j := 33) (join_windows (step := 24) (j := 66) batch0025Part000_window33_piece132 batch0025Part000_window33_piece133) (join_windows (step := 24) (j := 67) batch0025Part000_window33_piece134 batch0025Part000_window33_piece135))
private theorem batch0025Part000_through33 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 34 = true := Machine.grow batch0025Part000_through32 batch0025Part000_window33
private theorem batch0025Part000_window34_piece136 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 136=true := by kernel_check_true
private theorem batch0025Part000_window34_piece137 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 137=true := by kernel_check_true
private theorem batch0025Part000_window34_piece138 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 138=true := by kernel_check_true
private theorem batch0025Part000_window34_piece139 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 139=true := by kernel_check_true
private theorem batch0025Part000_window34 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 34 = true :=
  (join_windows (step := 48) (j := 34) (join_windows (step := 24) (j := 68) batch0025Part000_window34_piece136 batch0025Part000_window34_piece137) (join_windows (step := 24) (j := 69) batch0025Part000_window34_piece138 batch0025Part000_window34_piece139))
private theorem batch0025Part000_through34 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 35 = true := Machine.grow batch0025Part000_through33 batch0025Part000_window34
private theorem batch0025Part000_window35_piece140 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 140=true := by kernel_check_true
private theorem batch0025Part000_window35_piece141 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 141=true := by kernel_check_true
private theorem batch0025Part000_window35_piece142 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 142=true := by kernel_check_true
private theorem batch0025Part000_window35_piece143 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 143=true := by kernel_check_true
private theorem batch0025Part000_window35 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 35 = true :=
  (join_windows (step := 48) (j := 35) (join_windows (step := 24) (j := 70) batch0025Part000_window35_piece140 batch0025Part000_window35_piece141) (join_windows (step := 24) (j := 71) batch0025Part000_window35_piece142 batch0025Part000_window35_piece143))
private theorem batch0025Part000_through35 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 36 = true := Machine.grow batch0025Part000_through34 batch0025Part000_window35
private theorem batch0025Part000_window36_piece144 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 144=true := by kernel_check_true
private theorem batch0025Part000_window36_piece145 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 145=true := by kernel_check_true
private theorem batch0025Part000_window36_piece146 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 146=true := by kernel_check_true
private theorem batch0025Part000_window36_piece147 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 147=true := by kernel_check_true
private theorem batch0025Part000_window36 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 36 = true :=
  (join_windows (step := 48) (j := 36) (join_windows (step := 24) (j := 72) batch0025Part000_window36_piece144 batch0025Part000_window36_piece145) (join_windows (step := 24) (j := 73) batch0025Part000_window36_piece146 batch0025Part000_window36_piece147))
private theorem batch0025Part000_through36 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 37 = true := Machine.grow batch0025Part000_through35 batch0025Part000_window36
private theorem batch0025Part000_window37_piece148 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 148=true := by kernel_check_true
private theorem batch0025Part000_window37_piece149 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 149=true := by kernel_check_true
private theorem batch0025Part000_window37_piece150 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 150=true := by kernel_check_true
private theorem batch0025Part000_window37_piece151 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 151=true := by kernel_check_true
private theorem batch0025Part000_window37 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 37 = true :=
  (join_windows (step := 48) (j := 37) (join_windows (step := 24) (j := 74) batch0025Part000_window37_piece148 batch0025Part000_window37_piece149) (join_windows (step := 24) (j := 75) batch0025Part000_window37_piece150 batch0025Part000_window37_piece151))
private theorem batch0025Part000_through37 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 38 = true := Machine.grow batch0025Part000_through36 batch0025Part000_window37
private theorem batch0025Part000_window38_piece152 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 152=true := by kernel_check_true
private theorem batch0025Part000_window38_piece153 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 153=true := by kernel_check_true
private theorem batch0025Part000_window38_piece154 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 154=true := by kernel_check_true
private theorem batch0025Part000_window38_piece155 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 155=true := by kernel_check_true
private theorem batch0025Part000_window38 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 38 = true :=
  (join_windows (step := 48) (j := 38) (join_windows (step := 24) (j := 76) batch0025Part000_window38_piece152 batch0025Part000_window38_piece153) (join_windows (step := 24) (j := 77) batch0025Part000_window38_piece154 batch0025Part000_window38_piece155))
private theorem batch0025Part000_through38 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 39 = true := Machine.grow batch0025Part000_through37 batch0025Part000_window38
private theorem batch0025Part000_window39_piece156 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 156=true := by kernel_check_true
private theorem batch0025Part000_window39_piece157 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 157=true := by kernel_check_true
private theorem batch0025Part000_window39_piece158 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 158=true := by kernel_check_true
private theorem batch0025Part000_window39_piece159 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 159=true := by kernel_check_true
private theorem batch0025Part000_window39 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 39 = true :=
  (join_windows (step := 48) (j := 39) (join_windows (step := 24) (j := 78) batch0025Part000_window39_piece156 batch0025Part000_window39_piece157) (join_windows (step := 24) (j := 79) batch0025Part000_window39_piece158 batch0025Part000_window39_piece159))
private theorem batch0025Part000_through39 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 40 = true := Machine.grow batch0025Part000_through38 batch0025Part000_window39
private theorem batch0025Part000_window40_piece160 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 160=true := by kernel_check_true
private theorem batch0025Part000_window40_piece161 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 161=true := by kernel_check_true
private theorem batch0025Part000_window40_piece162 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 162=true := by kernel_check_true
private theorem batch0025Part000_window40_piece163 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 163=true := by kernel_check_true
private theorem batch0025Part000_window40 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 40 = true :=
  (join_windows (step := 48) (j := 40) (join_windows (step := 24) (j := 80) batch0025Part000_window40_piece160 batch0025Part000_window40_piece161) (join_windows (step := 24) (j := 81) batch0025Part000_window40_piece162 batch0025Part000_window40_piece163))
private theorem batch0025Part000_through40 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 41 = true := Machine.grow batch0025Part000_through39 batch0025Part000_window40
private theorem batch0025Part000_window41_piece164 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 164=true := by kernel_check_true
private theorem batch0025Part000_window41_piece165 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 165=true := by kernel_check_true
private theorem batch0025Part000_window41_piece166 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 166=true := by kernel_check_true
private theorem batch0025Part000_window41_piece167 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 24 167=true := by kernel_check_true
private theorem batch0025Part000_window41 : Machine.window 10 0 Numbers.base0025 PriceData.ledger0025 96 41 = true :=
  (join_windows (step := 48) (j := 41) (join_windows (step := 24) (j := 82) batch0025Part000_window41_piece164 batch0025Part000_window41_piece165) (join_windows (step := 24) (j := 83) batch0025Part000_window41_piece166 batch0025Part000_window41_piece167))
private theorem batch0025Part000_through41 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 42 = true := Machine.grow batch0025Part000_through40 batch0025Part000_window41
theorem batch0025Part000 : Machine.batch 10 0 Numbers.base0025 PriceData.ledger0025 96 0 42 = true := batch0025Part000_through41

end Levine.BookPair.IntegerChecks
