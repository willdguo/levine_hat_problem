import Levine.BookPairNumbers.Part017
import Levine.BookPairPriceData.Part017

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

private theorem w0063_0000_piece0 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 0=true := by decide +kernel
private theorem w0063_0000_piece1 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 1=true := by decide +kernel
private theorem w0063_0000_piece2 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 2=true := by decide +kernel
private theorem w0063_0000_piece3 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 3=true := by decide +kernel
private theorem w0063_0000_piece4 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 4=true := by decide +kernel
private theorem w0063_0000_piece5 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 5=true := by decide +kernel
private theorem w0063_0000_piece6 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 6=true := by decide +kernel
private theorem w0063_0000_piece7 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 7=true := by decide +kernel
private theorem w0063_0000_piece8 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 8=true := by decide +kernel
private theorem w0063_0000_piece9 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 9=true := by decide +kernel
private theorem w0063_0000_piece10 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 10=true := by decide +kernel
private theorem w0063_0000_piece11 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 11=true := by decide +kernel
private theorem w0063_0000_piece12 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 12=true := by decide +kernel
private theorem w0063_0000_piece13 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 13=true := by decide +kernel
private theorem w0063_0000_piece14 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 14=true := by decide +kernel
private theorem w0063_0000_piece15 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 15=true := by decide +kernel
private theorem w0063_0000 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) (join_windows (step := 6) (j := 0) w0063_0000_piece0 w0063_0000_piece1) (join_windows (step := 6) (j := 1) w0063_0000_piece2 w0063_0000_piece3)) (join_windows (step := 12) (j := 1) (join_windows (step := 6) (j := 2) w0063_0000_piece4 w0063_0000_piece5) (join_windows (step := 6) (j := 3) w0063_0000_piece6 w0063_0000_piece7))) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) (join_windows (step := 6) (j := 4) w0063_0000_piece8 w0063_0000_piece9) (join_windows (step := 6) (j := 5) w0063_0000_piece10 w0063_0000_piece11)) (join_windows (step := 12) (j := 3) (join_windows (step := 6) (j := 6) w0063_0000_piece12 w0063_0000_piece13) (join_windows (step := 6) (j := 7) w0063_0000_piece14 w0063_0000_piece15))))

private theorem w0063_0001_piece16 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 16=true := by decide +kernel
private theorem w0063_0001_piece17 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 17=true := by decide +kernel
private theorem w0063_0001_piece18 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 18=true := by decide +kernel
private theorem w0063_0001_piece19 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 19=true := by decide +kernel
private theorem w0063_0001_piece20 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 20=true := by decide +kernel
private theorem w0063_0001_piece21 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 21=true := by decide +kernel
private theorem w0063_0001_piece22 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 22=true := by decide +kernel
private theorem w0063_0001_piece23 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 23=true := by decide +kernel
private theorem w0063_0001_piece24 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 24=true := by decide +kernel
private theorem w0063_0001_piece25 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 25=true := by decide +kernel
private theorem w0063_0001_piece26 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 26=true := by decide +kernel
private theorem w0063_0001_piece27 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 27=true := by decide +kernel
private theorem w0063_0001_piece28 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 28=true := by decide +kernel
private theorem w0063_0001_piece29 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 29=true := by decide +kernel
private theorem w0063_0001_piece30 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 30=true := by decide +kernel
private theorem w0063_0001_piece31 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 31=true := by decide +kernel
private theorem w0063_0001 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) (join_windows (step := 6) (j := 8) w0063_0001_piece16 w0063_0001_piece17) (join_windows (step := 6) (j := 9) w0063_0001_piece18 w0063_0001_piece19)) (join_windows (step := 12) (j := 5) (join_windows (step := 6) (j := 10) w0063_0001_piece20 w0063_0001_piece21) (join_windows (step := 6) (j := 11) w0063_0001_piece22 w0063_0001_piece23))) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) (join_windows (step := 6) (j := 12) w0063_0001_piece24 w0063_0001_piece25) (join_windows (step := 6) (j := 13) w0063_0001_piece26 w0063_0001_piece27)) (join_windows (step := 12) (j := 7) (join_windows (step := 6) (j := 14) w0063_0001_piece28 w0063_0001_piece29) (join_windows (step := 6) (j := 15) w0063_0001_piece30 w0063_0001_piece31))))

private theorem w0063_0002_piece32 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 32=true := by decide +kernel
private theorem w0063_0002_piece33 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 33=true := by decide +kernel
private theorem w0063_0002_piece34 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 34=true := by decide +kernel
private theorem w0063_0002_piece35 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 35=true := by decide +kernel
private theorem w0063_0002_piece36 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 36=true := by decide +kernel
private theorem w0063_0002_piece37 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 37=true := by decide +kernel
private theorem w0063_0002_piece38 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 38=true := by decide +kernel
private theorem w0063_0002_piece39 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 39=true := by decide +kernel
private theorem w0063_0002_piece40 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 40=true := by decide +kernel
private theorem w0063_0002_piece41 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 41=true := by decide +kernel
private theorem w0063_0002_piece42 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 42=true := by decide +kernel
private theorem w0063_0002_piece43 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 43=true := by decide +kernel
private theorem w0063_0002_piece44 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 44=true := by decide +kernel
private theorem w0063_0002_piece45 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 45=true := by decide +kernel
private theorem w0063_0002_piece46 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 46=true := by decide +kernel
private theorem w0063_0002_piece47 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 47=true := by decide +kernel
private theorem w0063_0002 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) (join_windows (step := 6) (j := 16) w0063_0002_piece32 w0063_0002_piece33) (join_windows (step := 6) (j := 17) w0063_0002_piece34 w0063_0002_piece35)) (join_windows (step := 12) (j := 9) (join_windows (step := 6) (j := 18) w0063_0002_piece36 w0063_0002_piece37) (join_windows (step := 6) (j := 19) w0063_0002_piece38 w0063_0002_piece39))) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) (join_windows (step := 6) (j := 20) w0063_0002_piece40 w0063_0002_piece41) (join_windows (step := 6) (j := 21) w0063_0002_piece42 w0063_0002_piece43)) (join_windows (step := 12) (j := 11) (join_windows (step := 6) (j := 22) w0063_0002_piece44 w0063_0002_piece45) (join_windows (step := 6) (j := 23) w0063_0002_piece46 w0063_0002_piece47))))

private theorem w0063_0003_piece48 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 48=true := by decide +kernel
private theorem w0063_0003_piece49 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 49=true := by decide +kernel
private theorem w0063_0003_piece50 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 50=true := by decide +kernel
private theorem w0063_0003_piece51 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 51=true := by decide +kernel
private theorem w0063_0003_piece52 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 52=true := by decide +kernel
private theorem w0063_0003_piece53 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 53=true := by decide +kernel
private theorem w0063_0003_piece54 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 54=true := by decide +kernel
private theorem w0063_0003_piece55 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 55=true := by decide +kernel
private theorem w0063_0003_piece56 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 56=true := by decide +kernel
private theorem w0063_0003_piece57 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 57=true := by decide +kernel
private theorem w0063_0003_piece58 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 58=true := by decide +kernel
private theorem w0063_0003_piece59 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 59=true := by decide +kernel
private theorem w0063_0003_piece60 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 60=true := by decide +kernel
private theorem w0063_0003_piece61 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 61=true := by decide +kernel
private theorem w0063_0003_piece62 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 62=true := by decide +kernel
private theorem w0063_0003_piece63 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 63=true := by decide +kernel
private theorem w0063_0003 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) (join_windows (step := 6) (j := 24) w0063_0003_piece48 w0063_0003_piece49) (join_windows (step := 6) (j := 25) w0063_0003_piece50 w0063_0003_piece51)) (join_windows (step := 12) (j := 13) (join_windows (step := 6) (j := 26) w0063_0003_piece52 w0063_0003_piece53) (join_windows (step := 6) (j := 27) w0063_0003_piece54 w0063_0003_piece55))) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) (join_windows (step := 6) (j := 28) w0063_0003_piece56 w0063_0003_piece57) (join_windows (step := 6) (j := 29) w0063_0003_piece58 w0063_0003_piece59)) (join_windows (step := 12) (j := 15) (join_windows (step := 6) (j := 30) w0063_0003_piece60 w0063_0003_piece61) (join_windows (step := 6) (j := 31) w0063_0003_piece62 w0063_0003_piece63))))

private theorem w0063_0004_piece64 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 64=true := by decide +kernel
private theorem w0063_0004_piece65 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 65=true := by decide +kernel
private theorem w0063_0004_piece66 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 66=true := by decide +kernel
private theorem w0063_0004_piece67 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 67=true := by decide +kernel
private theorem w0063_0004_piece68 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 68=true := by decide +kernel
private theorem w0063_0004_piece69 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 69=true := by decide +kernel
private theorem w0063_0004_piece70 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 70=true := by decide +kernel
private theorem w0063_0004_piece71 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 71=true := by decide +kernel
private theorem w0063_0004_piece72 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 72=true := by decide +kernel
private theorem w0063_0004_piece73 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 73=true := by decide +kernel
private theorem w0063_0004_piece74 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 74=true := by decide +kernel
private theorem w0063_0004_piece75 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 75=true := by decide +kernel
private theorem w0063_0004_piece76 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 76=true := by decide +kernel
private theorem w0063_0004_piece77 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 77=true := by decide +kernel
private theorem w0063_0004_piece78 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 78=true := by decide +kernel
private theorem w0063_0004_piece79 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 79=true := by decide +kernel
private theorem w0063_0004 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) (join_windows (step := 6) (j := 32) w0063_0004_piece64 w0063_0004_piece65) (join_windows (step := 6) (j := 33) w0063_0004_piece66 w0063_0004_piece67)) (join_windows (step := 12) (j := 17) (join_windows (step := 6) (j := 34) w0063_0004_piece68 w0063_0004_piece69) (join_windows (step := 6) (j := 35) w0063_0004_piece70 w0063_0004_piece71))) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) (join_windows (step := 6) (j := 36) w0063_0004_piece72 w0063_0004_piece73) (join_windows (step := 6) (j := 37) w0063_0004_piece74 w0063_0004_piece75)) (join_windows (step := 12) (j := 19) (join_windows (step := 6) (j := 38) w0063_0004_piece76 w0063_0004_piece77) (join_windows (step := 6) (j := 39) w0063_0004_piece78 w0063_0004_piece79))))

private theorem w0063_0005_piece80 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 80=true := by decide +kernel
private theorem w0063_0005_piece81 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 81=true := by decide +kernel
private theorem w0063_0005_piece82 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 82=true := by decide +kernel
private theorem w0063_0005_piece83 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 83=true := by decide +kernel
private theorem w0063_0005_piece84 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 84=true := by decide +kernel
private theorem w0063_0005_piece85 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 85=true := by decide +kernel
private theorem w0063_0005_piece86 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 86=true := by decide +kernel
private theorem w0063_0005_piece87 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 87=true := by decide +kernel
private theorem w0063_0005_piece88 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 88=true := by decide +kernel
private theorem w0063_0005_piece89 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 89=true := by decide +kernel
private theorem w0063_0005_piece90 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 90=true := by decide +kernel
private theorem w0063_0005_piece91 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 91=true := by decide +kernel
private theorem w0063_0005_piece92 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 92=true := by decide +kernel
private theorem w0063_0005_piece93 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 93=true := by decide +kernel
private theorem w0063_0005_piece94 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 94=true := by decide +kernel
private theorem w0063_0005_piece95 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 95=true := by decide +kernel
private theorem w0063_0005 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) (join_windows (step := 6) (j := 40) w0063_0005_piece80 w0063_0005_piece81) (join_windows (step := 6) (j := 41) w0063_0005_piece82 w0063_0005_piece83)) (join_windows (step := 12) (j := 21) (join_windows (step := 6) (j := 42) w0063_0005_piece84 w0063_0005_piece85) (join_windows (step := 6) (j := 43) w0063_0005_piece86 w0063_0005_piece87))) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) (join_windows (step := 6) (j := 44) w0063_0005_piece88 w0063_0005_piece89) (join_windows (step := 6) (j := 45) w0063_0005_piece90 w0063_0005_piece91)) (join_windows (step := 12) (j := 23) (join_windows (step := 6) (j := 46) w0063_0005_piece92 w0063_0005_piece93) (join_windows (step := 6) (j := 47) w0063_0005_piece94 w0063_0005_piece95))))

private theorem w0063_0006_piece96 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 96=true := by decide +kernel
private theorem w0063_0006_piece97 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 97=true := by decide +kernel
private theorem w0063_0006_piece98 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 98=true := by decide +kernel
private theorem w0063_0006_piece99 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 99=true := by decide +kernel
private theorem w0063_0006_piece100 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 100=true := by decide +kernel
private theorem w0063_0006_piece101 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 101=true := by decide +kernel
private theorem w0063_0006_piece102 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 102=true := by decide +kernel
private theorem w0063_0006_piece103 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 103=true := by decide +kernel
private theorem w0063_0006_piece104 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 104=true := by decide +kernel
private theorem w0063_0006_piece105 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 105=true := by decide +kernel
private theorem w0063_0006_piece106 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 106=true := by decide +kernel
private theorem w0063_0006_piece107 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 107=true := by decide +kernel
private theorem w0063_0006_piece108 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 108=true := by decide +kernel
private theorem w0063_0006_piece109 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 109=true := by decide +kernel
private theorem w0063_0006_piece110 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 110=true := by decide +kernel
private theorem w0063_0006_piece111 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 111=true := by decide +kernel
private theorem w0063_0006 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) (join_windows (step := 6) (j := 48) w0063_0006_piece96 w0063_0006_piece97) (join_windows (step := 6) (j := 49) w0063_0006_piece98 w0063_0006_piece99)) (join_windows (step := 12) (j := 25) (join_windows (step := 6) (j := 50) w0063_0006_piece100 w0063_0006_piece101) (join_windows (step := 6) (j := 51) w0063_0006_piece102 w0063_0006_piece103))) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) (join_windows (step := 6) (j := 52) w0063_0006_piece104 w0063_0006_piece105) (join_windows (step := 6) (j := 53) w0063_0006_piece106 w0063_0006_piece107)) (join_windows (step := 12) (j := 27) (join_windows (step := 6) (j := 54) w0063_0006_piece108 w0063_0006_piece109) (join_windows (step := 6) (j := 55) w0063_0006_piece110 w0063_0006_piece111))))

private theorem w0063_0007_piece112 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 112=true := by decide +kernel
private theorem w0063_0007_piece113 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 113=true := by decide +kernel
private theorem w0063_0007_piece114 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 114=true := by decide +kernel
private theorem w0063_0007_piece115 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 115=true := by decide +kernel
private theorem w0063_0007_piece116 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 116=true := by decide +kernel
private theorem w0063_0007_piece117 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 117=true := by decide +kernel
private theorem w0063_0007_piece118 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 118=true := by decide +kernel
private theorem w0063_0007_piece119 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 119=true := by decide +kernel
private theorem w0063_0007_piece120 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 120=true := by decide +kernel
private theorem w0063_0007_piece121 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 121=true := by decide +kernel
private theorem w0063_0007_piece122 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 122=true := by decide +kernel
private theorem w0063_0007_piece123 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 123=true := by decide +kernel
private theorem w0063_0007_piece124 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 124=true := by decide +kernel
private theorem w0063_0007_piece125 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 125=true := by decide +kernel
private theorem w0063_0007_piece126 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 126=true := by decide +kernel
private theorem w0063_0007_piece127 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 127=true := by decide +kernel
private theorem w0063_0007 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) (join_windows (step := 6) (j := 56) w0063_0007_piece112 w0063_0007_piece113) (join_windows (step := 6) (j := 57) w0063_0007_piece114 w0063_0007_piece115)) (join_windows (step := 12) (j := 29) (join_windows (step := 6) (j := 58) w0063_0007_piece116 w0063_0007_piece117) (join_windows (step := 6) (j := 59) w0063_0007_piece118 w0063_0007_piece119))) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) (join_windows (step := 6) (j := 60) w0063_0007_piece120 w0063_0007_piece121) (join_windows (step := 6) (j := 61) w0063_0007_piece122 w0063_0007_piece123)) (join_windows (step := 12) (j := 31) (join_windows (step := 6) (j := 62) w0063_0007_piece124 w0063_0007_piece125) (join_windows (step := 6) (j := 63) w0063_0007_piece126 w0063_0007_piece127))))

private theorem w0063_0008_piece128 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 128=true := by decide +kernel
private theorem w0063_0008_piece129 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 129=true := by decide +kernel
private theorem w0063_0008_piece130 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 130=true := by decide +kernel
private theorem w0063_0008_piece131 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 131=true := by decide +kernel
private theorem w0063_0008_piece132 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 132=true := by decide +kernel
private theorem w0063_0008_piece133 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 133=true := by decide +kernel
private theorem w0063_0008_piece134 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 134=true := by decide +kernel
private theorem w0063_0008_piece135 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 135=true := by decide +kernel
private theorem w0063_0008_piece136 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 136=true := by decide +kernel
private theorem w0063_0008_piece137 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 137=true := by decide +kernel
private theorem w0063_0008_piece138 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 138=true := by decide +kernel
private theorem w0063_0008_piece139 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 139=true := by decide +kernel
private theorem w0063_0008_piece140 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 140=true := by decide +kernel
private theorem w0063_0008_piece141 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 141=true := by decide +kernel
private theorem w0063_0008_piece142 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 142=true := by decide +kernel
private theorem w0063_0008_piece143 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 143=true := by decide +kernel
private theorem w0063_0008 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) (join_windows (step := 6) (j := 64) w0063_0008_piece128 w0063_0008_piece129) (join_windows (step := 6) (j := 65) w0063_0008_piece130 w0063_0008_piece131)) (join_windows (step := 12) (j := 33) (join_windows (step := 6) (j := 66) w0063_0008_piece132 w0063_0008_piece133) (join_windows (step := 6) (j := 67) w0063_0008_piece134 w0063_0008_piece135))) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) (join_windows (step := 6) (j := 68) w0063_0008_piece136 w0063_0008_piece137) (join_windows (step := 6) (j := 69) w0063_0008_piece138 w0063_0008_piece139)) (join_windows (step := 12) (j := 35) (join_windows (step := 6) (j := 70) w0063_0008_piece140 w0063_0008_piece141) (join_windows (step := 6) (j := 71) w0063_0008_piece142 w0063_0008_piece143))))

private theorem w0063_0009_piece144 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 144=true := by decide +kernel
private theorem w0063_0009_piece145 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 145=true := by decide +kernel
private theorem w0063_0009_piece146 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 146=true := by decide +kernel
private theorem w0063_0009_piece147 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 147=true := by decide +kernel
private theorem w0063_0009_piece148 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 148=true := by decide +kernel
private theorem w0063_0009_piece149 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 149=true := by decide +kernel
private theorem w0063_0009_piece150 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 150=true := by decide +kernel
private theorem w0063_0009_piece151 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 151=true := by decide +kernel
private theorem w0063_0009_piece152 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 152=true := by decide +kernel
private theorem w0063_0009_piece153 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 153=true := by decide +kernel
private theorem w0063_0009_piece154 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 154=true := by decide +kernel
private theorem w0063_0009_piece155 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 155=true := by decide +kernel
private theorem w0063_0009_piece156 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 156=true := by decide +kernel
private theorem w0063_0009_piece157 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 157=true := by decide +kernel
private theorem w0063_0009_piece158 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 158=true := by decide +kernel
private theorem w0063_0009_piece159 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 159=true := by decide +kernel
private theorem w0063_0009 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) (join_windows (step := 6) (j := 72) w0063_0009_piece144 w0063_0009_piece145) (join_windows (step := 6) (j := 73) w0063_0009_piece146 w0063_0009_piece147)) (join_windows (step := 12) (j := 37) (join_windows (step := 6) (j := 74) w0063_0009_piece148 w0063_0009_piece149) (join_windows (step := 6) (j := 75) w0063_0009_piece150 w0063_0009_piece151))) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) (join_windows (step := 6) (j := 76) w0063_0009_piece152 w0063_0009_piece153) (join_windows (step := 6) (j := 77) w0063_0009_piece154 w0063_0009_piece155)) (join_windows (step := 12) (j := 39) (join_windows (step := 6) (j := 78) w0063_0009_piece156 w0063_0009_piece157) (join_windows (step := 6) (j := 79) w0063_0009_piece158 w0063_0009_piece159))))

private theorem w0063_0010_piece160 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 160=true := by decide +kernel
private theorem w0063_0010_piece161 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 161=true := by decide +kernel
private theorem w0063_0010_piece162 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 162=true := by decide +kernel
private theorem w0063_0010_piece163 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 163=true := by decide +kernel
private theorem w0063_0010_piece164 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 164=true := by decide +kernel
private theorem w0063_0010_piece165 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 165=true := by decide +kernel
private theorem w0063_0010_piece166 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 166=true := by decide +kernel
private theorem w0063_0010_piece167 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 167=true := by decide +kernel
private theorem w0063_0010_piece168 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 168=true := by decide +kernel
private theorem w0063_0010_piece169 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 169=true := by decide +kernel
private theorem w0063_0010_piece170 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 170=true := by decide +kernel
private theorem w0063_0010_piece171 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 171=true := by decide +kernel
private theorem w0063_0010_piece172 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 172=true := by decide +kernel
private theorem w0063_0010_piece173 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 173=true := by decide +kernel
private theorem w0063_0010_piece174 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 174=true := by decide +kernel
private theorem w0063_0010_piece175 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 175=true := by decide +kernel
private theorem w0063_0010 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) (join_windows (step := 6) (j := 80) w0063_0010_piece160 w0063_0010_piece161) (join_windows (step := 6) (j := 81) w0063_0010_piece162 w0063_0010_piece163)) (join_windows (step := 12) (j := 41) (join_windows (step := 6) (j := 82) w0063_0010_piece164 w0063_0010_piece165) (join_windows (step := 6) (j := 83) w0063_0010_piece166 w0063_0010_piece167))) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) (join_windows (step := 6) (j := 84) w0063_0010_piece168 w0063_0010_piece169) (join_windows (step := 6) (j := 85) w0063_0010_piece170 w0063_0010_piece171)) (join_windows (step := 12) (j := 43) (join_windows (step := 6) (j := 86) w0063_0010_piece172 w0063_0010_piece173) (join_windows (step := 6) (j := 87) w0063_0010_piece174 w0063_0010_piece175))))

private theorem w0063_0011_piece176 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 176=true := by decide +kernel
private theorem w0063_0011_piece177 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 177=true := by decide +kernel
private theorem w0063_0011_piece178 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 178=true := by decide +kernel
private theorem w0063_0011_piece179 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 179=true := by decide +kernel
private theorem w0063_0011_piece180 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 180=true := by decide +kernel
private theorem w0063_0011_piece181 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 181=true := by decide +kernel
private theorem w0063_0011_piece182 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 182=true := by decide +kernel
private theorem w0063_0011_piece183 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 183=true := by decide +kernel
private theorem w0063_0011_piece184 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 184=true := by decide +kernel
private theorem w0063_0011_piece185 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 185=true := by decide +kernel
private theorem w0063_0011_piece186 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 186=true := by decide +kernel
private theorem w0063_0011_piece187 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 187=true := by decide +kernel
private theorem w0063_0011_piece188 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 188=true := by decide +kernel
private theorem w0063_0011_piece189 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 189=true := by decide +kernel
private theorem w0063_0011_piece190 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 190=true := by decide +kernel
private theorem w0063_0011_piece191 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 191=true := by decide +kernel
private theorem w0063_0011 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) (join_windows (step := 6) (j := 88) w0063_0011_piece176 w0063_0011_piece177) (join_windows (step := 6) (j := 89) w0063_0011_piece178 w0063_0011_piece179)) (join_windows (step := 12) (j := 45) (join_windows (step := 6) (j := 90) w0063_0011_piece180 w0063_0011_piece181) (join_windows (step := 6) (j := 91) w0063_0011_piece182 w0063_0011_piece183))) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) (join_windows (step := 6) (j := 92) w0063_0011_piece184 w0063_0011_piece185) (join_windows (step := 6) (j := 93) w0063_0011_piece186 w0063_0011_piece187)) (join_windows (step := 12) (j := 47) (join_windows (step := 6) (j := 94) w0063_0011_piece188 w0063_0011_piece189) (join_windows (step := 6) (j := 95) w0063_0011_piece190 w0063_0011_piece191))))

private theorem w0063_0012_piece192 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 192=true := by decide +kernel
private theorem w0063_0012_piece193 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 193=true := by decide +kernel
private theorem w0063_0012_piece194 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 194=true := by decide +kernel
private theorem w0063_0012_piece195 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 195=true := by decide +kernel
private theorem w0063_0012_piece196 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 196=true := by decide +kernel
private theorem w0063_0012_piece197 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 197=true := by decide +kernel
private theorem w0063_0012_piece198 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 198=true := by decide +kernel
private theorem w0063_0012_piece199 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 199=true := by decide +kernel
private theorem w0063_0012_piece200 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 200=true := by decide +kernel
private theorem w0063_0012_piece201 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 201=true := by decide +kernel
private theorem w0063_0012_piece202 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 202=true := by decide +kernel
private theorem w0063_0012_piece203 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 203=true := by decide +kernel
private theorem w0063_0012_piece204 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 204=true := by decide +kernel
private theorem w0063_0012_piece205 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 205=true := by decide +kernel
private theorem w0063_0012_piece206 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 206=true := by decide +kernel
private theorem w0063_0012_piece207 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 207=true := by decide +kernel
private theorem w0063_0012 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) (join_windows (step := 6) (j := 96) w0063_0012_piece192 w0063_0012_piece193) (join_windows (step := 6) (j := 97) w0063_0012_piece194 w0063_0012_piece195)) (join_windows (step := 12) (j := 49) (join_windows (step := 6) (j := 98) w0063_0012_piece196 w0063_0012_piece197) (join_windows (step := 6) (j := 99) w0063_0012_piece198 w0063_0012_piece199))) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) (join_windows (step := 6) (j := 100) w0063_0012_piece200 w0063_0012_piece201) (join_windows (step := 6) (j := 101) w0063_0012_piece202 w0063_0012_piece203)) (join_windows (step := 12) (j := 51) (join_windows (step := 6) (j := 102) w0063_0012_piece204 w0063_0012_piece205) (join_windows (step := 6) (j := 103) w0063_0012_piece206 w0063_0012_piece207))))

private theorem w0063_0013_piece208 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 208=true := by decide +kernel
private theorem w0063_0013_piece209 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 209=true := by decide +kernel
private theorem w0063_0013_piece210 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 210=true := by decide +kernel
private theorem w0063_0013_piece211 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 211=true := by decide +kernel
private theorem w0063_0013_piece212 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 212=true := by decide +kernel
private theorem w0063_0013_piece213 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 213=true := by decide +kernel
private theorem w0063_0013_piece214 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 214=true := by decide +kernel
private theorem w0063_0013_piece215 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 215=true := by decide +kernel
private theorem w0063_0013_piece216 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 216=true := by decide +kernel
private theorem w0063_0013_piece217 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 217=true := by decide +kernel
private theorem w0063_0013_piece218 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 218=true := by decide +kernel
private theorem w0063_0013_piece219 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 219=true := by decide +kernel
private theorem w0063_0013_piece220 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 220=true := by decide +kernel
private theorem w0063_0013_piece221 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 221=true := by decide +kernel
private theorem w0063_0013_piece222 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 222=true := by decide +kernel
private theorem w0063_0013_piece223 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 223=true := by decide +kernel
private theorem w0063_0013 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) (join_windows (step := 6) (j := 104) w0063_0013_piece208 w0063_0013_piece209) (join_windows (step := 6) (j := 105) w0063_0013_piece210 w0063_0013_piece211)) (join_windows (step := 12) (j := 53) (join_windows (step := 6) (j := 106) w0063_0013_piece212 w0063_0013_piece213) (join_windows (step := 6) (j := 107) w0063_0013_piece214 w0063_0013_piece215))) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) (join_windows (step := 6) (j := 108) w0063_0013_piece216 w0063_0013_piece217) (join_windows (step := 6) (j := 109) w0063_0013_piece218 w0063_0013_piece219)) (join_windows (step := 12) (j := 55) (join_windows (step := 6) (j := 110) w0063_0013_piece220 w0063_0013_piece221) (join_windows (step := 6) (j := 111) w0063_0013_piece222 w0063_0013_piece223))))

private theorem w0063_0014_piece224 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 224=true := by decide +kernel
private theorem w0063_0014_piece225 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 225=true := by decide +kernel
private theorem w0063_0014_piece226 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 226=true := by decide +kernel
private theorem w0063_0014_piece227 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 227=true := by decide +kernel
private theorem w0063_0014_piece228 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 228=true := by decide +kernel
private theorem w0063_0014_piece229 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 229=true := by decide +kernel
private theorem w0063_0014_piece230 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 230=true := by decide +kernel
private theorem w0063_0014_piece231 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 231=true := by decide +kernel
private theorem w0063_0014_piece232 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 232=true := by decide +kernel
private theorem w0063_0014_piece233 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 233=true := by decide +kernel
private theorem w0063_0014_piece234 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 234=true := by decide +kernel
private theorem w0063_0014_piece235 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 235=true := by decide +kernel
private theorem w0063_0014_piece236 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 236=true := by decide +kernel
private theorem w0063_0014_piece237 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 237=true := by decide +kernel
private theorem w0063_0014_piece238 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 238=true := by decide +kernel
private theorem w0063_0014_piece239 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 239=true := by decide +kernel
private theorem w0063_0014 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) (join_windows (step := 6) (j := 112) w0063_0014_piece224 w0063_0014_piece225) (join_windows (step := 6) (j := 113) w0063_0014_piece226 w0063_0014_piece227)) (join_windows (step := 12) (j := 57) (join_windows (step := 6) (j := 114) w0063_0014_piece228 w0063_0014_piece229) (join_windows (step := 6) (j := 115) w0063_0014_piece230 w0063_0014_piece231))) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) (join_windows (step := 6) (j := 116) w0063_0014_piece232 w0063_0014_piece233) (join_windows (step := 6) (j := 117) w0063_0014_piece234 w0063_0014_piece235)) (join_windows (step := 12) (j := 59) (join_windows (step := 6) (j := 118) w0063_0014_piece236 w0063_0014_piece237) (join_windows (step := 6) (j := 119) w0063_0014_piece238 w0063_0014_piece239))))

private theorem w0063_0015_piece240 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 240=true := by decide +kernel
private theorem w0063_0015_piece241 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 241=true := by decide +kernel
private theorem w0063_0015_piece242 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 242=true := by decide +kernel
private theorem w0063_0015_piece243 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 243=true := by decide +kernel
private theorem w0063_0015_piece244 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 244=true := by decide +kernel
private theorem w0063_0015_piece245 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 245=true := by decide +kernel
private theorem w0063_0015_piece246 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 246=true := by decide +kernel
private theorem w0063_0015_piece247 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 247=true := by decide +kernel
private theorem w0063_0015_piece248 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 248=true := by decide +kernel
private theorem w0063_0015_piece249 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 249=true := by decide +kernel
private theorem w0063_0015_piece250 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 250=true := by decide +kernel
private theorem w0063_0015_piece251 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 251=true := by decide +kernel
private theorem w0063_0015_piece252 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 252=true := by decide +kernel
private theorem w0063_0015_piece253 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 253=true := by decide +kernel
private theorem w0063_0015_piece254 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 254=true := by decide +kernel
private theorem w0063_0015_piece255 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 6 255=true := by decide +kernel
private theorem w0063_0015 : Machine.window 13 0 Numbers.base0063 PriceData.ledger0063 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) (join_windows (step := 12) (j := 60) (join_windows (step := 6) (j := 120) w0063_0015_piece240 w0063_0015_piece241) (join_windows (step := 6) (j := 121) w0063_0015_piece242 w0063_0015_piece243)) (join_windows (step := 12) (j := 61) (join_windows (step := 6) (j := 122) w0063_0015_piece244 w0063_0015_piece245) (join_windows (step := 6) (j := 123) w0063_0015_piece246 w0063_0015_piece247))) (join_windows (step := 24) (j := 31) (join_windows (step := 12) (j := 62) (join_windows (step := 6) (j := 124) w0063_0015_piece248 w0063_0015_piece249) (join_windows (step := 6) (j := 125) w0063_0015_piece250 w0063_0015_piece251)) (join_windows (step := 12) (j := 63) (join_windows (step := 6) (j := 126) w0063_0015_piece252 w0063_0015_piece253) (join_windows (step := 6) (j := 127) w0063_0015_piece254 w0063_0015_piece255))))

theorem batch0063_0000 : Machine.batch 13 0 Numbers.base0063 PriceData.ledger0063 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0063_0000) w0063_0001) w0063_0002) w0063_0003) w0063_0004) w0063_0005) w0063_0006) w0063_0007) w0063_0008) w0063_0009) w0063_0010) w0063_0011) w0063_0012) w0063_0013) w0063_0014) w0063_0015)

private theorem w0064_0000_piece0 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 0=true := by decide +kernel
private theorem w0064_0000_piece1 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 1=true := by decide +kernel
private theorem w0064_0000_piece2 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 2=true := by decide +kernel
private theorem w0064_0000_piece3 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 3=true := by decide +kernel
private theorem w0064_0000_piece4 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 4=true := by decide +kernel
private theorem w0064_0000_piece5 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 5=true := by decide +kernel
private theorem w0064_0000_piece6 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 6=true := by decide +kernel
private theorem w0064_0000_piece7 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 7=true := by decide +kernel
private theorem w0064_0000_piece8 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 8=true := by decide +kernel
private theorem w0064_0000_piece9 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 9=true := by decide +kernel
private theorem w0064_0000_piece10 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 10=true := by decide +kernel
private theorem w0064_0000_piece11 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 11=true := by decide +kernel
private theorem w0064_0000_piece12 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 12=true := by decide +kernel
private theorem w0064_0000_piece13 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 13=true := by decide +kernel
private theorem w0064_0000_piece14 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 14=true := by decide +kernel
private theorem w0064_0000_piece15 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 15=true := by decide +kernel
private theorem w0064_0000 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) (join_windows (step := 6) (j := 0) w0064_0000_piece0 w0064_0000_piece1) (join_windows (step := 6) (j := 1) w0064_0000_piece2 w0064_0000_piece3)) (join_windows (step := 12) (j := 1) (join_windows (step := 6) (j := 2) w0064_0000_piece4 w0064_0000_piece5) (join_windows (step := 6) (j := 3) w0064_0000_piece6 w0064_0000_piece7))) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) (join_windows (step := 6) (j := 4) w0064_0000_piece8 w0064_0000_piece9) (join_windows (step := 6) (j := 5) w0064_0000_piece10 w0064_0000_piece11)) (join_windows (step := 12) (j := 3) (join_windows (step := 6) (j := 6) w0064_0000_piece12 w0064_0000_piece13) (join_windows (step := 6) (j := 7) w0064_0000_piece14 w0064_0000_piece15))))

private theorem w0064_0001_piece16 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 16=true := by decide +kernel
private theorem w0064_0001_piece17 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 17=true := by decide +kernel
private theorem w0064_0001_piece18 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 18=true := by decide +kernel
private theorem w0064_0001_piece19 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 19=true := by decide +kernel
private theorem w0064_0001_piece20 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 20=true := by decide +kernel
private theorem w0064_0001_piece21 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 21=true := by decide +kernel
private theorem w0064_0001_piece22 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 22=true := by decide +kernel
private theorem w0064_0001_piece23 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 23=true := by decide +kernel
private theorem w0064_0001_piece24 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 24=true := by decide +kernel
private theorem w0064_0001_piece25 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 25=true := by decide +kernel
private theorem w0064_0001_piece26 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 26=true := by decide +kernel
private theorem w0064_0001_piece27 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 27=true := by decide +kernel
private theorem w0064_0001_piece28 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 28=true := by decide +kernel
private theorem w0064_0001_piece29 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 29=true := by decide +kernel
private theorem w0064_0001_piece30 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 30=true := by decide +kernel
private theorem w0064_0001_piece31 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 31=true := by decide +kernel
private theorem w0064_0001 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) (join_windows (step := 6) (j := 8) w0064_0001_piece16 w0064_0001_piece17) (join_windows (step := 6) (j := 9) w0064_0001_piece18 w0064_0001_piece19)) (join_windows (step := 12) (j := 5) (join_windows (step := 6) (j := 10) w0064_0001_piece20 w0064_0001_piece21) (join_windows (step := 6) (j := 11) w0064_0001_piece22 w0064_0001_piece23))) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) (join_windows (step := 6) (j := 12) w0064_0001_piece24 w0064_0001_piece25) (join_windows (step := 6) (j := 13) w0064_0001_piece26 w0064_0001_piece27)) (join_windows (step := 12) (j := 7) (join_windows (step := 6) (j := 14) w0064_0001_piece28 w0064_0001_piece29) (join_windows (step := 6) (j := 15) w0064_0001_piece30 w0064_0001_piece31))))

private theorem w0064_0002_piece32 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 32=true := by decide +kernel
private theorem w0064_0002_piece33 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 33=true := by decide +kernel
private theorem w0064_0002_piece34 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 34=true := by decide +kernel
private theorem w0064_0002_piece35 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 35=true := by decide +kernel
private theorem w0064_0002_piece36 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 36=true := by decide +kernel
private theorem w0064_0002_piece37 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 37=true := by decide +kernel
private theorem w0064_0002_piece38 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 38=true := by decide +kernel
private theorem w0064_0002_piece39 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 39=true := by decide +kernel
private theorem w0064_0002_piece40 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 40=true := by decide +kernel
private theorem w0064_0002_piece41 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 41=true := by decide +kernel
private theorem w0064_0002_piece42 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 42=true := by decide +kernel
private theorem w0064_0002_piece43 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 43=true := by decide +kernel
private theorem w0064_0002_piece44 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 44=true := by decide +kernel
private theorem w0064_0002_piece45 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 45=true := by decide +kernel
private theorem w0064_0002_piece46 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 46=true := by decide +kernel
private theorem w0064_0002_piece47 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 47=true := by decide +kernel
private theorem w0064_0002 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) (join_windows (step := 6) (j := 16) w0064_0002_piece32 w0064_0002_piece33) (join_windows (step := 6) (j := 17) w0064_0002_piece34 w0064_0002_piece35)) (join_windows (step := 12) (j := 9) (join_windows (step := 6) (j := 18) w0064_0002_piece36 w0064_0002_piece37) (join_windows (step := 6) (j := 19) w0064_0002_piece38 w0064_0002_piece39))) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) (join_windows (step := 6) (j := 20) w0064_0002_piece40 w0064_0002_piece41) (join_windows (step := 6) (j := 21) w0064_0002_piece42 w0064_0002_piece43)) (join_windows (step := 12) (j := 11) (join_windows (step := 6) (j := 22) w0064_0002_piece44 w0064_0002_piece45) (join_windows (step := 6) (j := 23) w0064_0002_piece46 w0064_0002_piece47))))

private theorem w0064_0003_piece48 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 48=true := by decide +kernel
private theorem w0064_0003_piece49 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 49=true := by decide +kernel
private theorem w0064_0003_piece50 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 50=true := by decide +kernel
private theorem w0064_0003_piece51 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 51=true := by decide +kernel
private theorem w0064_0003_piece52 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 52=true := by decide +kernel
private theorem w0064_0003_piece53 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 53=true := by decide +kernel
private theorem w0064_0003_piece54 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 54=true := by decide +kernel
private theorem w0064_0003_piece55 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 55=true := by decide +kernel
private theorem w0064_0003_piece56 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 56=true := by decide +kernel
private theorem w0064_0003_piece57 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 57=true := by decide +kernel
private theorem w0064_0003_piece58 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 58=true := by decide +kernel
private theorem w0064_0003_piece59 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 59=true := by decide +kernel
private theorem w0064_0003_piece60 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 60=true := by decide +kernel
private theorem w0064_0003_piece61 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 61=true := by decide +kernel
private theorem w0064_0003_piece62 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 62=true := by decide +kernel
private theorem w0064_0003_piece63 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 63=true := by decide +kernel
private theorem w0064_0003 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) (join_windows (step := 6) (j := 24) w0064_0003_piece48 w0064_0003_piece49) (join_windows (step := 6) (j := 25) w0064_0003_piece50 w0064_0003_piece51)) (join_windows (step := 12) (j := 13) (join_windows (step := 6) (j := 26) w0064_0003_piece52 w0064_0003_piece53) (join_windows (step := 6) (j := 27) w0064_0003_piece54 w0064_0003_piece55))) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) (join_windows (step := 6) (j := 28) w0064_0003_piece56 w0064_0003_piece57) (join_windows (step := 6) (j := 29) w0064_0003_piece58 w0064_0003_piece59)) (join_windows (step := 12) (j := 15) (join_windows (step := 6) (j := 30) w0064_0003_piece60 w0064_0003_piece61) (join_windows (step := 6) (j := 31) w0064_0003_piece62 w0064_0003_piece63))))

private theorem w0064_0004_piece64 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 64=true := by decide +kernel
private theorem w0064_0004_piece65 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 65=true := by decide +kernel
private theorem w0064_0004_piece66 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 66=true := by decide +kernel
private theorem w0064_0004_piece67 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 67=true := by decide +kernel
private theorem w0064_0004_piece68 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 68=true := by decide +kernel
private theorem w0064_0004_piece69 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 69=true := by decide +kernel
private theorem w0064_0004_piece70 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 70=true := by decide +kernel
private theorem w0064_0004_piece71 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 71=true := by decide +kernel
private theorem w0064_0004_piece72 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 72=true := by decide +kernel
private theorem w0064_0004_piece73 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 73=true := by decide +kernel
private theorem w0064_0004_piece74 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 74=true := by decide +kernel
private theorem w0064_0004_piece75 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 75=true := by decide +kernel
private theorem w0064_0004_piece76 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 76=true := by decide +kernel
private theorem w0064_0004_piece77 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 77=true := by decide +kernel
private theorem w0064_0004_piece78 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 78=true := by decide +kernel
private theorem w0064_0004_piece79 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 79=true := by decide +kernel
private theorem w0064_0004 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) (join_windows (step := 6) (j := 32) w0064_0004_piece64 w0064_0004_piece65) (join_windows (step := 6) (j := 33) w0064_0004_piece66 w0064_0004_piece67)) (join_windows (step := 12) (j := 17) (join_windows (step := 6) (j := 34) w0064_0004_piece68 w0064_0004_piece69) (join_windows (step := 6) (j := 35) w0064_0004_piece70 w0064_0004_piece71))) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) (join_windows (step := 6) (j := 36) w0064_0004_piece72 w0064_0004_piece73) (join_windows (step := 6) (j := 37) w0064_0004_piece74 w0064_0004_piece75)) (join_windows (step := 12) (j := 19) (join_windows (step := 6) (j := 38) w0064_0004_piece76 w0064_0004_piece77) (join_windows (step := 6) (j := 39) w0064_0004_piece78 w0064_0004_piece79))))

private theorem w0064_0005_piece80 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 80=true := by decide +kernel
private theorem w0064_0005_piece81 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 81=true := by decide +kernel
private theorem w0064_0005_piece82 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 82=true := by decide +kernel
private theorem w0064_0005_piece83 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 83=true := by decide +kernel
private theorem w0064_0005_piece84 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 84=true := by decide +kernel
private theorem w0064_0005_piece85 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 85=true := by decide +kernel
private theorem w0064_0005_piece86 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 86=true := by decide +kernel
private theorem w0064_0005_piece87 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 87=true := by decide +kernel
private theorem w0064_0005_piece88 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 88=true := by decide +kernel
private theorem w0064_0005_piece89 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 89=true := by decide +kernel
private theorem w0064_0005_piece90 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 90=true := by decide +kernel
private theorem w0064_0005_piece91 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 91=true := by decide +kernel
private theorem w0064_0005_piece92 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 92=true := by decide +kernel
private theorem w0064_0005_piece93 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 93=true := by decide +kernel
private theorem w0064_0005_piece94 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 94=true := by decide +kernel
private theorem w0064_0005_piece95 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 95=true := by decide +kernel
private theorem w0064_0005 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) (join_windows (step := 6) (j := 40) w0064_0005_piece80 w0064_0005_piece81) (join_windows (step := 6) (j := 41) w0064_0005_piece82 w0064_0005_piece83)) (join_windows (step := 12) (j := 21) (join_windows (step := 6) (j := 42) w0064_0005_piece84 w0064_0005_piece85) (join_windows (step := 6) (j := 43) w0064_0005_piece86 w0064_0005_piece87))) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) (join_windows (step := 6) (j := 44) w0064_0005_piece88 w0064_0005_piece89) (join_windows (step := 6) (j := 45) w0064_0005_piece90 w0064_0005_piece91)) (join_windows (step := 12) (j := 23) (join_windows (step := 6) (j := 46) w0064_0005_piece92 w0064_0005_piece93) (join_windows (step := 6) (j := 47) w0064_0005_piece94 w0064_0005_piece95))))

private theorem w0064_0006_piece96 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 96=true := by decide +kernel
private theorem w0064_0006_piece97 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 97=true := by decide +kernel
private theorem w0064_0006_piece98 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 98=true := by decide +kernel
private theorem w0064_0006_piece99 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 99=true := by decide +kernel
private theorem w0064_0006_piece100 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 100=true := by decide +kernel
private theorem w0064_0006_piece101 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 101=true := by decide +kernel
private theorem w0064_0006_piece102 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 102=true := by decide +kernel
private theorem w0064_0006_piece103 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 103=true := by decide +kernel
private theorem w0064_0006_piece104 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 104=true := by decide +kernel
private theorem w0064_0006_piece105 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 105=true := by decide +kernel
private theorem w0064_0006_piece106 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 106=true := by decide +kernel
private theorem w0064_0006_piece107 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 107=true := by decide +kernel
private theorem w0064_0006_piece108 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 108=true := by decide +kernel
private theorem w0064_0006_piece109 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 109=true := by decide +kernel
private theorem w0064_0006_piece110 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 110=true := by decide +kernel
private theorem w0064_0006_piece111 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 111=true := by decide +kernel
private theorem w0064_0006 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) (join_windows (step := 6) (j := 48) w0064_0006_piece96 w0064_0006_piece97) (join_windows (step := 6) (j := 49) w0064_0006_piece98 w0064_0006_piece99)) (join_windows (step := 12) (j := 25) (join_windows (step := 6) (j := 50) w0064_0006_piece100 w0064_0006_piece101) (join_windows (step := 6) (j := 51) w0064_0006_piece102 w0064_0006_piece103))) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) (join_windows (step := 6) (j := 52) w0064_0006_piece104 w0064_0006_piece105) (join_windows (step := 6) (j := 53) w0064_0006_piece106 w0064_0006_piece107)) (join_windows (step := 12) (j := 27) (join_windows (step := 6) (j := 54) w0064_0006_piece108 w0064_0006_piece109) (join_windows (step := 6) (j := 55) w0064_0006_piece110 w0064_0006_piece111))))

private theorem w0064_0007_piece112 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 112=true := by decide +kernel
private theorem w0064_0007_piece113 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 113=true := by decide +kernel
private theorem w0064_0007_piece114 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 114=true := by decide +kernel
private theorem w0064_0007_piece115 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 115=true := by decide +kernel
private theorem w0064_0007_piece116 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 116=true := by decide +kernel
private theorem w0064_0007_piece117 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 117=true := by decide +kernel
private theorem w0064_0007_piece118 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 118=true := by decide +kernel
private theorem w0064_0007_piece119 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 119=true := by decide +kernel
private theorem w0064_0007_piece120 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 120=true := by decide +kernel
private theorem w0064_0007_piece121 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 121=true := by decide +kernel
private theorem w0064_0007_piece122 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 122=true := by decide +kernel
private theorem w0064_0007_piece123 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 123=true := by decide +kernel
private theorem w0064_0007_piece124 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 124=true := by decide +kernel
private theorem w0064_0007_piece125 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 125=true := by decide +kernel
private theorem w0064_0007_piece126 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 126=true := by decide +kernel
private theorem w0064_0007_piece127 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 127=true := by decide +kernel
private theorem w0064_0007 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) (join_windows (step := 6) (j := 56) w0064_0007_piece112 w0064_0007_piece113) (join_windows (step := 6) (j := 57) w0064_0007_piece114 w0064_0007_piece115)) (join_windows (step := 12) (j := 29) (join_windows (step := 6) (j := 58) w0064_0007_piece116 w0064_0007_piece117) (join_windows (step := 6) (j := 59) w0064_0007_piece118 w0064_0007_piece119))) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) (join_windows (step := 6) (j := 60) w0064_0007_piece120 w0064_0007_piece121) (join_windows (step := 6) (j := 61) w0064_0007_piece122 w0064_0007_piece123)) (join_windows (step := 12) (j := 31) (join_windows (step := 6) (j := 62) w0064_0007_piece124 w0064_0007_piece125) (join_windows (step := 6) (j := 63) w0064_0007_piece126 w0064_0007_piece127))))

private theorem w0064_0008_piece128 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 128=true := by decide +kernel
private theorem w0064_0008_piece129 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 129=true := by decide +kernel
private theorem w0064_0008_piece130 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 130=true := by decide +kernel
private theorem w0064_0008_piece131 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 131=true := by decide +kernel
private theorem w0064_0008_piece132 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 132=true := by decide +kernel
private theorem w0064_0008_piece133 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 133=true := by decide +kernel
private theorem w0064_0008_piece134 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 134=true := by decide +kernel
private theorem w0064_0008_piece135 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 135=true := by decide +kernel
private theorem w0064_0008_piece136 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 136=true := by decide +kernel
private theorem w0064_0008_piece137 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 137=true := by decide +kernel
private theorem w0064_0008_piece138 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 138=true := by decide +kernel
private theorem w0064_0008_piece139 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 139=true := by decide +kernel
private theorem w0064_0008_piece140 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 140=true := by decide +kernel
private theorem w0064_0008_piece141 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 141=true := by decide +kernel
private theorem w0064_0008_piece142 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 142=true := by decide +kernel
private theorem w0064_0008_piece143 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 143=true := by decide +kernel
private theorem w0064_0008 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) (join_windows (step := 6) (j := 64) w0064_0008_piece128 w0064_0008_piece129) (join_windows (step := 6) (j := 65) w0064_0008_piece130 w0064_0008_piece131)) (join_windows (step := 12) (j := 33) (join_windows (step := 6) (j := 66) w0064_0008_piece132 w0064_0008_piece133) (join_windows (step := 6) (j := 67) w0064_0008_piece134 w0064_0008_piece135))) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) (join_windows (step := 6) (j := 68) w0064_0008_piece136 w0064_0008_piece137) (join_windows (step := 6) (j := 69) w0064_0008_piece138 w0064_0008_piece139)) (join_windows (step := 12) (j := 35) (join_windows (step := 6) (j := 70) w0064_0008_piece140 w0064_0008_piece141) (join_windows (step := 6) (j := 71) w0064_0008_piece142 w0064_0008_piece143))))

private theorem w0064_0009_piece144 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 144=true := by decide +kernel
private theorem w0064_0009_piece145 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 145=true := by decide +kernel
private theorem w0064_0009_piece146 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 146=true := by decide +kernel
private theorem w0064_0009_piece147 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 147=true := by decide +kernel
private theorem w0064_0009_piece148 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 148=true := by decide +kernel
private theorem w0064_0009_piece149 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 149=true := by decide +kernel
private theorem w0064_0009_piece150 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 150=true := by decide +kernel
private theorem w0064_0009_piece151 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 151=true := by decide +kernel
private theorem w0064_0009_piece152 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 152=true := by decide +kernel
private theorem w0064_0009_piece153 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 153=true := by decide +kernel
private theorem w0064_0009_piece154 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 154=true := by decide +kernel
private theorem w0064_0009_piece155 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 155=true := by decide +kernel
private theorem w0064_0009_piece156 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 156=true := by decide +kernel
private theorem w0064_0009_piece157 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 157=true := by decide +kernel
private theorem w0064_0009_piece158 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 158=true := by decide +kernel
private theorem w0064_0009_piece159 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 159=true := by decide +kernel
private theorem w0064_0009 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) (join_windows (step := 6) (j := 72) w0064_0009_piece144 w0064_0009_piece145) (join_windows (step := 6) (j := 73) w0064_0009_piece146 w0064_0009_piece147)) (join_windows (step := 12) (j := 37) (join_windows (step := 6) (j := 74) w0064_0009_piece148 w0064_0009_piece149) (join_windows (step := 6) (j := 75) w0064_0009_piece150 w0064_0009_piece151))) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) (join_windows (step := 6) (j := 76) w0064_0009_piece152 w0064_0009_piece153) (join_windows (step := 6) (j := 77) w0064_0009_piece154 w0064_0009_piece155)) (join_windows (step := 12) (j := 39) (join_windows (step := 6) (j := 78) w0064_0009_piece156 w0064_0009_piece157) (join_windows (step := 6) (j := 79) w0064_0009_piece158 w0064_0009_piece159))))

private theorem w0064_0010_piece160 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 160=true := by decide +kernel
private theorem w0064_0010_piece161 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 161=true := by decide +kernel
private theorem w0064_0010_piece162 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 162=true := by decide +kernel
private theorem w0064_0010_piece163 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 163=true := by decide +kernel
private theorem w0064_0010_piece164 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 164=true := by decide +kernel
private theorem w0064_0010_piece165 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 165=true := by decide +kernel
private theorem w0064_0010_piece166 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 166=true := by decide +kernel
private theorem w0064_0010_piece167 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 167=true := by decide +kernel
private theorem w0064_0010_piece168 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 168=true := by decide +kernel
private theorem w0064_0010_piece169 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 169=true := by decide +kernel
private theorem w0064_0010_piece170 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 170=true := by decide +kernel
private theorem w0064_0010_piece171 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 171=true := by decide +kernel
private theorem w0064_0010_piece172 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 172=true := by decide +kernel
private theorem w0064_0010_piece173 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 173=true := by decide +kernel
private theorem w0064_0010_piece174 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 174=true := by decide +kernel
private theorem w0064_0010_piece175 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 175=true := by decide +kernel
private theorem w0064_0010 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) (join_windows (step := 6) (j := 80) w0064_0010_piece160 w0064_0010_piece161) (join_windows (step := 6) (j := 81) w0064_0010_piece162 w0064_0010_piece163)) (join_windows (step := 12) (j := 41) (join_windows (step := 6) (j := 82) w0064_0010_piece164 w0064_0010_piece165) (join_windows (step := 6) (j := 83) w0064_0010_piece166 w0064_0010_piece167))) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) (join_windows (step := 6) (j := 84) w0064_0010_piece168 w0064_0010_piece169) (join_windows (step := 6) (j := 85) w0064_0010_piece170 w0064_0010_piece171)) (join_windows (step := 12) (j := 43) (join_windows (step := 6) (j := 86) w0064_0010_piece172 w0064_0010_piece173) (join_windows (step := 6) (j := 87) w0064_0010_piece174 w0064_0010_piece175))))

private theorem w0064_0011_piece176 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 176=true := by decide +kernel
private theorem w0064_0011_piece177 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 177=true := by decide +kernel
private theorem w0064_0011_piece178 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 178=true := by decide +kernel
private theorem w0064_0011_piece179 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 179=true := by decide +kernel
private theorem w0064_0011_piece180 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 180=true := by decide +kernel
private theorem w0064_0011_piece181 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 181=true := by decide +kernel
private theorem w0064_0011_piece182 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 182=true := by decide +kernel
private theorem w0064_0011_piece183 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 183=true := by decide +kernel
private theorem w0064_0011_piece184 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 184=true := by decide +kernel
private theorem w0064_0011_piece185 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 185=true := by decide +kernel
private theorem w0064_0011_piece186 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 186=true := by decide +kernel
private theorem w0064_0011_piece187 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 187=true := by decide +kernel
private theorem w0064_0011_piece188 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 188=true := by decide +kernel
private theorem w0064_0011_piece189 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 189=true := by decide +kernel
private theorem w0064_0011_piece190 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 190=true := by decide +kernel
private theorem w0064_0011_piece191 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 191=true := by decide +kernel
private theorem w0064_0011 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) (join_windows (step := 6) (j := 88) w0064_0011_piece176 w0064_0011_piece177) (join_windows (step := 6) (j := 89) w0064_0011_piece178 w0064_0011_piece179)) (join_windows (step := 12) (j := 45) (join_windows (step := 6) (j := 90) w0064_0011_piece180 w0064_0011_piece181) (join_windows (step := 6) (j := 91) w0064_0011_piece182 w0064_0011_piece183))) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) (join_windows (step := 6) (j := 92) w0064_0011_piece184 w0064_0011_piece185) (join_windows (step := 6) (j := 93) w0064_0011_piece186 w0064_0011_piece187)) (join_windows (step := 12) (j := 47) (join_windows (step := 6) (j := 94) w0064_0011_piece188 w0064_0011_piece189) (join_windows (step := 6) (j := 95) w0064_0011_piece190 w0064_0011_piece191))))

private theorem w0064_0012_piece192 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 192=true := by decide +kernel
private theorem w0064_0012_piece193 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 193=true := by decide +kernel
private theorem w0064_0012_piece194 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 194=true := by decide +kernel
private theorem w0064_0012_piece195 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 195=true := by decide +kernel
private theorem w0064_0012_piece196 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 196=true := by decide +kernel
private theorem w0064_0012_piece197 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 197=true := by decide +kernel
private theorem w0064_0012_piece198 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 198=true := by decide +kernel
private theorem w0064_0012_piece199 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 199=true := by decide +kernel
private theorem w0064_0012_piece200 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 200=true := by decide +kernel
private theorem w0064_0012_piece201 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 201=true := by decide +kernel
private theorem w0064_0012_piece202 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 202=true := by decide +kernel
private theorem w0064_0012_piece203 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 203=true := by decide +kernel
private theorem w0064_0012_piece204 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 204=true := by decide +kernel
private theorem w0064_0012_piece205 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 205=true := by decide +kernel
private theorem w0064_0012_piece206 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 206=true := by decide +kernel
private theorem w0064_0012_piece207 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 207=true := by decide +kernel
private theorem w0064_0012 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) (join_windows (step := 6) (j := 96) w0064_0012_piece192 w0064_0012_piece193) (join_windows (step := 6) (j := 97) w0064_0012_piece194 w0064_0012_piece195)) (join_windows (step := 12) (j := 49) (join_windows (step := 6) (j := 98) w0064_0012_piece196 w0064_0012_piece197) (join_windows (step := 6) (j := 99) w0064_0012_piece198 w0064_0012_piece199))) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) (join_windows (step := 6) (j := 100) w0064_0012_piece200 w0064_0012_piece201) (join_windows (step := 6) (j := 101) w0064_0012_piece202 w0064_0012_piece203)) (join_windows (step := 12) (j := 51) (join_windows (step := 6) (j := 102) w0064_0012_piece204 w0064_0012_piece205) (join_windows (step := 6) (j := 103) w0064_0012_piece206 w0064_0012_piece207))))

private theorem w0064_0013_piece208 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 208=true := by decide +kernel
private theorem w0064_0013_piece209 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 209=true := by decide +kernel
private theorem w0064_0013_piece210 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 210=true := by decide +kernel
private theorem w0064_0013_piece211 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 211=true := by decide +kernel
private theorem w0064_0013_piece212 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 212=true := by decide +kernel
private theorem w0064_0013_piece213 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 213=true := by decide +kernel
private theorem w0064_0013_piece214 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 214=true := by decide +kernel
private theorem w0064_0013_piece215 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 215=true := by decide +kernel
private theorem w0064_0013_piece216 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 216=true := by decide +kernel
private theorem w0064_0013_piece217 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 217=true := by decide +kernel
private theorem w0064_0013_piece218 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 218=true := by decide +kernel
private theorem w0064_0013_piece219 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 219=true := by decide +kernel
private theorem w0064_0013_piece220 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 220=true := by decide +kernel
private theorem w0064_0013_piece221 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 221=true := by decide +kernel
private theorem w0064_0013_piece222 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 222=true := by decide +kernel
private theorem w0064_0013_piece223 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 223=true := by decide +kernel
private theorem w0064_0013 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) (join_windows (step := 6) (j := 104) w0064_0013_piece208 w0064_0013_piece209) (join_windows (step := 6) (j := 105) w0064_0013_piece210 w0064_0013_piece211)) (join_windows (step := 12) (j := 53) (join_windows (step := 6) (j := 106) w0064_0013_piece212 w0064_0013_piece213) (join_windows (step := 6) (j := 107) w0064_0013_piece214 w0064_0013_piece215))) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) (join_windows (step := 6) (j := 108) w0064_0013_piece216 w0064_0013_piece217) (join_windows (step := 6) (j := 109) w0064_0013_piece218 w0064_0013_piece219)) (join_windows (step := 12) (j := 55) (join_windows (step := 6) (j := 110) w0064_0013_piece220 w0064_0013_piece221) (join_windows (step := 6) (j := 111) w0064_0013_piece222 w0064_0013_piece223))))

private theorem w0064_0014_piece224 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 224=true := by decide +kernel
private theorem w0064_0014_piece225 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 225=true := by decide +kernel
private theorem w0064_0014_piece226 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 226=true := by decide +kernel
private theorem w0064_0014_piece227 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 227=true := by decide +kernel
private theorem w0064_0014_piece228 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 228=true := by decide +kernel
private theorem w0064_0014_piece229 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 229=true := by decide +kernel
private theorem w0064_0014_piece230 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 230=true := by decide +kernel
private theorem w0064_0014_piece231 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 231=true := by decide +kernel
private theorem w0064_0014_piece232 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 232=true := by decide +kernel
private theorem w0064_0014_piece233 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 233=true := by decide +kernel
private theorem w0064_0014_piece234 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 234=true := by decide +kernel
private theorem w0064_0014_piece235 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 235=true := by decide +kernel
private theorem w0064_0014_piece236 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 236=true := by decide +kernel
private theorem w0064_0014_piece237 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 237=true := by decide +kernel
private theorem w0064_0014_piece238 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 238=true := by decide +kernel
private theorem w0064_0014_piece239 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 239=true := by decide +kernel
private theorem w0064_0014 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) (join_windows (step := 6) (j := 112) w0064_0014_piece224 w0064_0014_piece225) (join_windows (step := 6) (j := 113) w0064_0014_piece226 w0064_0014_piece227)) (join_windows (step := 12) (j := 57) (join_windows (step := 6) (j := 114) w0064_0014_piece228 w0064_0014_piece229) (join_windows (step := 6) (j := 115) w0064_0014_piece230 w0064_0014_piece231))) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) (join_windows (step := 6) (j := 116) w0064_0014_piece232 w0064_0014_piece233) (join_windows (step := 6) (j := 117) w0064_0014_piece234 w0064_0014_piece235)) (join_windows (step := 12) (j := 59) (join_windows (step := 6) (j := 118) w0064_0014_piece236 w0064_0014_piece237) (join_windows (step := 6) (j := 119) w0064_0014_piece238 w0064_0014_piece239))))

private theorem w0064_0015_piece240 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 240=true := by decide +kernel
private theorem w0064_0015_piece241 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 241=true := by decide +kernel
private theorem w0064_0015_piece242 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 242=true := by decide +kernel
private theorem w0064_0015_piece243 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 243=true := by decide +kernel
private theorem w0064_0015_piece244 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 244=true := by decide +kernel
private theorem w0064_0015_piece245 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 245=true := by decide +kernel
private theorem w0064_0015_piece246 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 246=true := by decide +kernel
private theorem w0064_0015_piece247 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 247=true := by decide +kernel
private theorem w0064_0015_piece248 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 248=true := by decide +kernel
private theorem w0064_0015_piece249 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 249=true := by decide +kernel
private theorem w0064_0015_piece250 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 250=true := by decide +kernel
private theorem w0064_0015_piece251 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 251=true := by decide +kernel
private theorem w0064_0015_piece252 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 252=true := by decide +kernel
private theorem w0064_0015_piece253 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 253=true := by decide +kernel
private theorem w0064_0015_piece254 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 254=true := by decide +kernel
private theorem w0064_0015_piece255 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 6 255=true := by decide +kernel
private theorem w0064_0015 : Machine.window 13 0 Numbers.base0064 PriceData.ledger0064 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) (join_windows (step := 12) (j := 60) (join_windows (step := 6) (j := 120) w0064_0015_piece240 w0064_0015_piece241) (join_windows (step := 6) (j := 121) w0064_0015_piece242 w0064_0015_piece243)) (join_windows (step := 12) (j := 61) (join_windows (step := 6) (j := 122) w0064_0015_piece244 w0064_0015_piece245) (join_windows (step := 6) (j := 123) w0064_0015_piece246 w0064_0015_piece247))) (join_windows (step := 24) (j := 31) (join_windows (step := 12) (j := 62) (join_windows (step := 6) (j := 124) w0064_0015_piece248 w0064_0015_piece249) (join_windows (step := 6) (j := 125) w0064_0015_piece250 w0064_0015_piece251)) (join_windows (step := 12) (j := 63) (join_windows (step := 6) (j := 126) w0064_0015_piece252 w0064_0015_piece253) (join_windows (step := 6) (j := 127) w0064_0015_piece254 w0064_0015_piece255))))

theorem batch0064_0000 : Machine.batch 13 0 Numbers.base0064 PriceData.ledger0064 96 0 16=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0064_0000) w0064_0001) w0064_0002) w0064_0003) w0064_0004) w0064_0005) w0064_0006) w0064_0007) w0064_0008) w0064_0009) w0064_0010) w0064_0011) w0064_0012) w0064_0013) w0064_0014) w0064_0015)

private theorem w0065_0000_piece0 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 0=true := by decide +kernel
private theorem w0065_0000_piece1 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 1=true := by decide +kernel
private theorem w0065_0000_piece2 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 2=true := by decide +kernel
private theorem w0065_0000_piece3 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 3=true := by decide +kernel
private theorem w0065_0000_piece4 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 4=true := by decide +kernel
private theorem w0065_0000_piece5 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 5=true := by decide +kernel
private theorem w0065_0000_piece6 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 6=true := by decide +kernel
private theorem w0065_0000_piece7 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 7=true := by decide +kernel
private theorem w0065_0000_piece8 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 8=true := by decide +kernel
private theorem w0065_0000_piece9 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 9=true := by decide +kernel
private theorem w0065_0000_piece10 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 10=true := by decide +kernel
private theorem w0065_0000_piece11 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 11=true := by decide +kernel
private theorem w0065_0000_piece12 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 12=true := by decide +kernel
private theorem w0065_0000_piece13 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 13=true := by decide +kernel
private theorem w0065_0000_piece14 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 14=true := by decide +kernel
private theorem w0065_0000_piece15 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 15=true := by decide +kernel
private theorem w0065_0000_piece16 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 16=true := by decide +kernel
private theorem w0065_0000_piece17 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 17=true := by decide +kernel
private theorem w0065_0000_piece18 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 18=true := by decide +kernel
private theorem w0065_0000_piece19 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 19=true := by decide +kernel
private theorem w0065_0000_piece20 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 20=true := by decide +kernel
private theorem w0065_0000_piece21 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 21=true := by decide +kernel
private theorem w0065_0000_piece22 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 22=true := by decide +kernel
private theorem w0065_0000_piece23 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 23=true := by decide +kernel
private theorem w0065_0000_piece24 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 24=true := by decide +kernel
private theorem w0065_0000_piece25 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 25=true := by decide +kernel
private theorem w0065_0000_piece26 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 26=true := by decide +kernel
private theorem w0065_0000_piece27 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 27=true := by decide +kernel
private theorem w0065_0000_piece28 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 28=true := by decide +kernel
private theorem w0065_0000_piece29 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 29=true := by decide +kernel
private theorem w0065_0000_piece30 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 30=true := by decide +kernel
private theorem w0065_0000_piece31 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 31=true := by decide +kernel
private theorem w0065_0000 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) (join_windows (step := 6) (j := 0) (join_windows (step := 3) (j := 0) w0065_0000_piece0 w0065_0000_piece1) (join_windows (step := 3) (j := 1) w0065_0000_piece2 w0065_0000_piece3)) (join_windows (step := 6) (j := 1) (join_windows (step := 3) (j := 2) w0065_0000_piece4 w0065_0000_piece5) (join_windows (step := 3) (j := 3) w0065_0000_piece6 w0065_0000_piece7))) (join_windows (step := 12) (j := 1) (join_windows (step := 6) (j := 2) (join_windows (step := 3) (j := 4) w0065_0000_piece8 w0065_0000_piece9) (join_windows (step := 3) (j := 5) w0065_0000_piece10 w0065_0000_piece11)) (join_windows (step := 6) (j := 3) (join_windows (step := 3) (j := 6) w0065_0000_piece12 w0065_0000_piece13) (join_windows (step := 3) (j := 7) w0065_0000_piece14 w0065_0000_piece15)))) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) (join_windows (step := 6) (j := 4) (join_windows (step := 3) (j := 8) w0065_0000_piece16 w0065_0000_piece17) (join_windows (step := 3) (j := 9) w0065_0000_piece18 w0065_0000_piece19)) (join_windows (step := 6) (j := 5) (join_windows (step := 3) (j := 10) w0065_0000_piece20 w0065_0000_piece21) (join_windows (step := 3) (j := 11) w0065_0000_piece22 w0065_0000_piece23))) (join_windows (step := 12) (j := 3) (join_windows (step := 6) (j := 6) (join_windows (step := 3) (j := 12) w0065_0000_piece24 w0065_0000_piece25) (join_windows (step := 3) (j := 13) w0065_0000_piece26 w0065_0000_piece27)) (join_windows (step := 6) (j := 7) (join_windows (step := 3) (j := 14) w0065_0000_piece28 w0065_0000_piece29) (join_windows (step := 3) (j := 15) w0065_0000_piece30 w0065_0000_piece31)))))

private theorem w0065_0001_piece32 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 32=true := by decide +kernel
private theorem w0065_0001_piece33 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 33=true := by decide +kernel
private theorem w0065_0001_piece34 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 34=true := by decide +kernel
private theorem w0065_0001_piece35 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 35=true := by decide +kernel
private theorem w0065_0001_piece36 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 36=true := by decide +kernel
private theorem w0065_0001_piece37 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 37=true := by decide +kernel
private theorem w0065_0001_piece38 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 38=true := by decide +kernel
private theorem w0065_0001_piece39 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 39=true := by decide +kernel
private theorem w0065_0001_piece40 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 40=true := by decide +kernel
private theorem w0065_0001_piece41 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 41=true := by decide +kernel
private theorem w0065_0001_piece42 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 42=true := by decide +kernel
private theorem w0065_0001_piece43 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 43=true := by decide +kernel
private theorem w0065_0001_piece44 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 44=true := by decide +kernel
private theorem w0065_0001_piece45 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 45=true := by decide +kernel
private theorem w0065_0001_piece46 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 46=true := by decide +kernel
private theorem w0065_0001_piece47 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 47=true := by decide +kernel
private theorem w0065_0001_piece48 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 48=true := by decide +kernel
private theorem w0065_0001_piece49 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 49=true := by decide +kernel
private theorem w0065_0001_piece50 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 50=true := by decide +kernel
private theorem w0065_0001_piece51 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 51=true := by decide +kernel
private theorem w0065_0001_piece52 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 52=true := by decide +kernel
private theorem w0065_0001_piece53 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 53=true := by decide +kernel
private theorem w0065_0001_piece54 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 54=true := by decide +kernel
private theorem w0065_0001_piece55 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 55=true := by decide +kernel
private theorem w0065_0001_piece56 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 56=true := by decide +kernel
private theorem w0065_0001_piece57 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 57=true := by decide +kernel
private theorem w0065_0001_piece58 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 58=true := by decide +kernel
private theorem w0065_0001_piece59 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 59=true := by decide +kernel
private theorem w0065_0001_piece60 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 60=true := by decide +kernel
private theorem w0065_0001_piece61 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 61=true := by decide +kernel
private theorem w0065_0001_piece62 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 62=true := by decide +kernel
private theorem w0065_0001_piece63 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 63=true := by decide +kernel
private theorem w0065_0001 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) (join_windows (step := 6) (j := 8) (join_windows (step := 3) (j := 16) w0065_0001_piece32 w0065_0001_piece33) (join_windows (step := 3) (j := 17) w0065_0001_piece34 w0065_0001_piece35)) (join_windows (step := 6) (j := 9) (join_windows (step := 3) (j := 18) w0065_0001_piece36 w0065_0001_piece37) (join_windows (step := 3) (j := 19) w0065_0001_piece38 w0065_0001_piece39))) (join_windows (step := 12) (j := 5) (join_windows (step := 6) (j := 10) (join_windows (step := 3) (j := 20) w0065_0001_piece40 w0065_0001_piece41) (join_windows (step := 3) (j := 21) w0065_0001_piece42 w0065_0001_piece43)) (join_windows (step := 6) (j := 11) (join_windows (step := 3) (j := 22) w0065_0001_piece44 w0065_0001_piece45) (join_windows (step := 3) (j := 23) w0065_0001_piece46 w0065_0001_piece47)))) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) (join_windows (step := 6) (j := 12) (join_windows (step := 3) (j := 24) w0065_0001_piece48 w0065_0001_piece49) (join_windows (step := 3) (j := 25) w0065_0001_piece50 w0065_0001_piece51)) (join_windows (step := 6) (j := 13) (join_windows (step := 3) (j := 26) w0065_0001_piece52 w0065_0001_piece53) (join_windows (step := 3) (j := 27) w0065_0001_piece54 w0065_0001_piece55))) (join_windows (step := 12) (j := 7) (join_windows (step := 6) (j := 14) (join_windows (step := 3) (j := 28) w0065_0001_piece56 w0065_0001_piece57) (join_windows (step := 3) (j := 29) w0065_0001_piece58 w0065_0001_piece59)) (join_windows (step := 6) (j := 15) (join_windows (step := 3) (j := 30) w0065_0001_piece60 w0065_0001_piece61) (join_windows (step := 3) (j := 31) w0065_0001_piece62 w0065_0001_piece63)))))

private theorem w0065_0002_piece64 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 64=true := by decide +kernel
private theorem w0065_0002_piece65 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 65=true := by decide +kernel
private theorem w0065_0002_piece66 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 66=true := by decide +kernel
private theorem w0065_0002_piece67 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 67=true := by decide +kernel
private theorem w0065_0002_piece68 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 68=true := by decide +kernel
private theorem w0065_0002_piece69 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 69=true := by decide +kernel
private theorem w0065_0002_piece70 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 70=true := by decide +kernel
private theorem w0065_0002_piece71 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 71=true := by decide +kernel
private theorem w0065_0002_piece72 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 72=true := by decide +kernel
private theorem w0065_0002_piece73 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 73=true := by decide +kernel
private theorem w0065_0002_piece74 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 74=true := by decide +kernel
private theorem w0065_0002_piece75 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 75=true := by decide +kernel
private theorem w0065_0002_piece76 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 76=true := by decide +kernel
private theorem w0065_0002_piece77 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 77=true := by decide +kernel
private theorem w0065_0002_piece78 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 78=true := by decide +kernel
private theorem w0065_0002_piece79 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 79=true := by decide +kernel
private theorem w0065_0002_piece80 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 80=true := by decide +kernel
private theorem w0065_0002_piece81 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 81=true := by decide +kernel
private theorem w0065_0002_piece82 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 82=true := by decide +kernel
private theorem w0065_0002_piece83 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 83=true := by decide +kernel
private theorem w0065_0002_piece84 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 84=true := by decide +kernel
private theorem w0065_0002_piece85 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 85=true := by decide +kernel
private theorem w0065_0002_piece86 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 86=true := by decide +kernel
private theorem w0065_0002_piece87 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 87=true := by decide +kernel
private theorem w0065_0002_piece88 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 88=true := by decide +kernel
private theorem w0065_0002_piece89 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 89=true := by decide +kernel
private theorem w0065_0002_piece90 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 90=true := by decide +kernel
private theorem w0065_0002_piece91 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 91=true := by decide +kernel
private theorem w0065_0002_piece92 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 92=true := by decide +kernel
private theorem w0065_0002_piece93 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 93=true := by decide +kernel
private theorem w0065_0002_piece94 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 94=true := by decide +kernel
private theorem w0065_0002_piece95 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 95=true := by decide +kernel
private theorem w0065_0002 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) (join_windows (step := 6) (j := 16) (join_windows (step := 3) (j := 32) w0065_0002_piece64 w0065_0002_piece65) (join_windows (step := 3) (j := 33) w0065_0002_piece66 w0065_0002_piece67)) (join_windows (step := 6) (j := 17) (join_windows (step := 3) (j := 34) w0065_0002_piece68 w0065_0002_piece69) (join_windows (step := 3) (j := 35) w0065_0002_piece70 w0065_0002_piece71))) (join_windows (step := 12) (j := 9) (join_windows (step := 6) (j := 18) (join_windows (step := 3) (j := 36) w0065_0002_piece72 w0065_0002_piece73) (join_windows (step := 3) (j := 37) w0065_0002_piece74 w0065_0002_piece75)) (join_windows (step := 6) (j := 19) (join_windows (step := 3) (j := 38) w0065_0002_piece76 w0065_0002_piece77) (join_windows (step := 3) (j := 39) w0065_0002_piece78 w0065_0002_piece79)))) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) (join_windows (step := 6) (j := 20) (join_windows (step := 3) (j := 40) w0065_0002_piece80 w0065_0002_piece81) (join_windows (step := 3) (j := 41) w0065_0002_piece82 w0065_0002_piece83)) (join_windows (step := 6) (j := 21) (join_windows (step := 3) (j := 42) w0065_0002_piece84 w0065_0002_piece85) (join_windows (step := 3) (j := 43) w0065_0002_piece86 w0065_0002_piece87))) (join_windows (step := 12) (j := 11) (join_windows (step := 6) (j := 22) (join_windows (step := 3) (j := 44) w0065_0002_piece88 w0065_0002_piece89) (join_windows (step := 3) (j := 45) w0065_0002_piece90 w0065_0002_piece91)) (join_windows (step := 6) (j := 23) (join_windows (step := 3) (j := 46) w0065_0002_piece92 w0065_0002_piece93) (join_windows (step := 3) (j := 47) w0065_0002_piece94 w0065_0002_piece95)))))

private theorem w0065_0003_piece96 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 96=true := by decide +kernel
private theorem w0065_0003_piece97 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 97=true := by decide +kernel
private theorem w0065_0003_piece98 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 98=true := by decide +kernel
private theorem w0065_0003_piece99 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 99=true := by decide +kernel
private theorem w0065_0003_piece100 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 100=true := by decide +kernel
private theorem w0065_0003_piece101 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 101=true := by decide +kernel
private theorem w0065_0003_piece102 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 102=true := by decide +kernel
private theorem w0065_0003_piece103 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 103=true := by decide +kernel
private theorem w0065_0003_piece104 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 104=true := by decide +kernel
private theorem w0065_0003_piece105 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 105=true := by decide +kernel
private theorem w0065_0003_piece106 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 106=true := by decide +kernel
private theorem w0065_0003_piece107 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 107=true := by decide +kernel
private theorem w0065_0003_piece108 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 108=true := by decide +kernel
private theorem w0065_0003_piece109 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 109=true := by decide +kernel
private theorem w0065_0003_piece110 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 110=true := by decide +kernel
private theorem w0065_0003_piece111 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 111=true := by decide +kernel
private theorem w0065_0003_piece112 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 112=true := by decide +kernel
private theorem w0065_0003_piece113 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 113=true := by decide +kernel
private theorem w0065_0003_piece114 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 114=true := by decide +kernel
private theorem w0065_0003_piece115 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 115=true := by decide +kernel
private theorem w0065_0003_piece116 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 116=true := by decide +kernel
private theorem w0065_0003_piece117 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 117=true := by decide +kernel
private theorem w0065_0003_piece118 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 118=true := by decide +kernel
private theorem w0065_0003_piece119 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 119=true := by decide +kernel
private theorem w0065_0003_piece120 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 120=true := by decide +kernel
private theorem w0065_0003_piece121 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 121=true := by decide +kernel
private theorem w0065_0003_piece122 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 122=true := by decide +kernel
private theorem w0065_0003_piece123 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 123=true := by decide +kernel
private theorem w0065_0003_piece124 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 124=true := by decide +kernel
private theorem w0065_0003_piece125 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 125=true := by decide +kernel
private theorem w0065_0003_piece126 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 126=true := by decide +kernel
private theorem w0065_0003_piece127 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 127=true := by decide +kernel
private theorem w0065_0003 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) (join_windows (step := 6) (j := 24) (join_windows (step := 3) (j := 48) w0065_0003_piece96 w0065_0003_piece97) (join_windows (step := 3) (j := 49) w0065_0003_piece98 w0065_0003_piece99)) (join_windows (step := 6) (j := 25) (join_windows (step := 3) (j := 50) w0065_0003_piece100 w0065_0003_piece101) (join_windows (step := 3) (j := 51) w0065_0003_piece102 w0065_0003_piece103))) (join_windows (step := 12) (j := 13) (join_windows (step := 6) (j := 26) (join_windows (step := 3) (j := 52) w0065_0003_piece104 w0065_0003_piece105) (join_windows (step := 3) (j := 53) w0065_0003_piece106 w0065_0003_piece107)) (join_windows (step := 6) (j := 27) (join_windows (step := 3) (j := 54) w0065_0003_piece108 w0065_0003_piece109) (join_windows (step := 3) (j := 55) w0065_0003_piece110 w0065_0003_piece111)))) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) (join_windows (step := 6) (j := 28) (join_windows (step := 3) (j := 56) w0065_0003_piece112 w0065_0003_piece113) (join_windows (step := 3) (j := 57) w0065_0003_piece114 w0065_0003_piece115)) (join_windows (step := 6) (j := 29) (join_windows (step := 3) (j := 58) w0065_0003_piece116 w0065_0003_piece117) (join_windows (step := 3) (j := 59) w0065_0003_piece118 w0065_0003_piece119))) (join_windows (step := 12) (j := 15) (join_windows (step := 6) (j := 30) (join_windows (step := 3) (j := 60) w0065_0003_piece120 w0065_0003_piece121) (join_windows (step := 3) (j := 61) w0065_0003_piece122 w0065_0003_piece123)) (join_windows (step := 6) (j := 31) (join_windows (step := 3) (j := 62) w0065_0003_piece124 w0065_0003_piece125) (join_windows (step := 3) (j := 63) w0065_0003_piece126 w0065_0003_piece127)))))

private theorem w0065_0004_piece128 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 128=true := by decide +kernel
private theorem w0065_0004_piece129 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 129=true := by decide +kernel
private theorem w0065_0004_piece130 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 130=true := by decide +kernel
private theorem w0065_0004_piece131 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 131=true := by decide +kernel
private theorem w0065_0004_piece132 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 132=true := by decide +kernel
private theorem w0065_0004_piece133 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 133=true := by decide +kernel
private theorem w0065_0004_piece134 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 134=true := by decide +kernel
private theorem w0065_0004_piece135 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 135=true := by decide +kernel
private theorem w0065_0004_piece136 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 136=true := by decide +kernel
private theorem w0065_0004_piece137 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 137=true := by decide +kernel
private theorem w0065_0004_piece138 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 138=true := by decide +kernel
private theorem w0065_0004_piece139 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 139=true := by decide +kernel
private theorem w0065_0004_piece140 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 140=true := by decide +kernel
private theorem w0065_0004_piece141 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 141=true := by decide +kernel
private theorem w0065_0004_piece142 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 142=true := by decide +kernel
private theorem w0065_0004_piece143 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 143=true := by decide +kernel
private theorem w0065_0004_piece144 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 144=true := by decide +kernel
private theorem w0065_0004_piece145 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 145=true := by decide +kernel
private theorem w0065_0004_piece146 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 146=true := by decide +kernel
private theorem w0065_0004_piece147 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 147=true := by decide +kernel
private theorem w0065_0004_piece148 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 148=true := by decide +kernel
private theorem w0065_0004_piece149 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 149=true := by decide +kernel
private theorem w0065_0004_piece150 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 150=true := by decide +kernel
private theorem w0065_0004_piece151 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 151=true := by decide +kernel
private theorem w0065_0004_piece152 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 152=true := by decide +kernel
private theorem w0065_0004_piece153 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 153=true := by decide +kernel
private theorem w0065_0004_piece154 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 154=true := by decide +kernel
private theorem w0065_0004_piece155 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 155=true := by decide +kernel
private theorem w0065_0004_piece156 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 156=true := by decide +kernel
private theorem w0065_0004_piece157 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 157=true := by decide +kernel
private theorem w0065_0004_piece158 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 158=true := by decide +kernel
private theorem w0065_0004_piece159 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 159=true := by decide +kernel
private theorem w0065_0004 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) (join_windows (step := 6) (j := 32) (join_windows (step := 3) (j := 64) w0065_0004_piece128 w0065_0004_piece129) (join_windows (step := 3) (j := 65) w0065_0004_piece130 w0065_0004_piece131)) (join_windows (step := 6) (j := 33) (join_windows (step := 3) (j := 66) w0065_0004_piece132 w0065_0004_piece133) (join_windows (step := 3) (j := 67) w0065_0004_piece134 w0065_0004_piece135))) (join_windows (step := 12) (j := 17) (join_windows (step := 6) (j := 34) (join_windows (step := 3) (j := 68) w0065_0004_piece136 w0065_0004_piece137) (join_windows (step := 3) (j := 69) w0065_0004_piece138 w0065_0004_piece139)) (join_windows (step := 6) (j := 35) (join_windows (step := 3) (j := 70) w0065_0004_piece140 w0065_0004_piece141) (join_windows (step := 3) (j := 71) w0065_0004_piece142 w0065_0004_piece143)))) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) (join_windows (step := 6) (j := 36) (join_windows (step := 3) (j := 72) w0065_0004_piece144 w0065_0004_piece145) (join_windows (step := 3) (j := 73) w0065_0004_piece146 w0065_0004_piece147)) (join_windows (step := 6) (j := 37) (join_windows (step := 3) (j := 74) w0065_0004_piece148 w0065_0004_piece149) (join_windows (step := 3) (j := 75) w0065_0004_piece150 w0065_0004_piece151))) (join_windows (step := 12) (j := 19) (join_windows (step := 6) (j := 38) (join_windows (step := 3) (j := 76) w0065_0004_piece152 w0065_0004_piece153) (join_windows (step := 3) (j := 77) w0065_0004_piece154 w0065_0004_piece155)) (join_windows (step := 6) (j := 39) (join_windows (step := 3) (j := 78) w0065_0004_piece156 w0065_0004_piece157) (join_windows (step := 3) (j := 79) w0065_0004_piece158 w0065_0004_piece159)))))

private theorem w0065_0005_piece160 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 160=true := by decide +kernel
private theorem w0065_0005_piece161 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 161=true := by decide +kernel
private theorem w0065_0005_piece162 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 162=true := by decide +kernel
private theorem w0065_0005_piece163 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 163=true := by decide +kernel
private theorem w0065_0005_piece164 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 164=true := by decide +kernel
private theorem w0065_0005_piece165 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 165=true := by decide +kernel
private theorem w0065_0005_piece166 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 166=true := by decide +kernel
private theorem w0065_0005_piece167 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 167=true := by decide +kernel
private theorem w0065_0005_piece168 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 168=true := by decide +kernel
private theorem w0065_0005_piece169 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 169=true := by decide +kernel
private theorem w0065_0005_piece170 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 170=true := by decide +kernel
private theorem w0065_0005_piece171 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 171=true := by decide +kernel
private theorem w0065_0005_piece172 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 172=true := by decide +kernel
private theorem w0065_0005_piece173 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 173=true := by decide +kernel
private theorem w0065_0005_piece174 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 174=true := by decide +kernel
private theorem w0065_0005_piece175 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 175=true := by decide +kernel
private theorem w0065_0005_piece176 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 176=true := by decide +kernel
private theorem w0065_0005_piece177 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 177=true := by decide +kernel
private theorem w0065_0005_piece178 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 178=true := by decide +kernel
private theorem w0065_0005_piece179 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 179=true := by decide +kernel
private theorem w0065_0005_piece180 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 180=true := by decide +kernel
private theorem w0065_0005_piece181 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 181=true := by decide +kernel
private theorem w0065_0005_piece182 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 182=true := by decide +kernel
private theorem w0065_0005_piece183 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 183=true := by decide +kernel
private theorem w0065_0005_piece184 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 184=true := by decide +kernel
private theorem w0065_0005_piece185 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 185=true := by decide +kernel
private theorem w0065_0005_piece186 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 186=true := by decide +kernel
private theorem w0065_0005_piece187 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 187=true := by decide +kernel
private theorem w0065_0005_piece188 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 188=true := by decide +kernel
private theorem w0065_0005_piece189 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 189=true := by decide +kernel
private theorem w0065_0005_piece190 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 190=true := by decide +kernel
private theorem w0065_0005_piece191 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 191=true := by decide +kernel
private theorem w0065_0005 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) (join_windows (step := 6) (j := 40) (join_windows (step := 3) (j := 80) w0065_0005_piece160 w0065_0005_piece161) (join_windows (step := 3) (j := 81) w0065_0005_piece162 w0065_0005_piece163)) (join_windows (step := 6) (j := 41) (join_windows (step := 3) (j := 82) w0065_0005_piece164 w0065_0005_piece165) (join_windows (step := 3) (j := 83) w0065_0005_piece166 w0065_0005_piece167))) (join_windows (step := 12) (j := 21) (join_windows (step := 6) (j := 42) (join_windows (step := 3) (j := 84) w0065_0005_piece168 w0065_0005_piece169) (join_windows (step := 3) (j := 85) w0065_0005_piece170 w0065_0005_piece171)) (join_windows (step := 6) (j := 43) (join_windows (step := 3) (j := 86) w0065_0005_piece172 w0065_0005_piece173) (join_windows (step := 3) (j := 87) w0065_0005_piece174 w0065_0005_piece175)))) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) (join_windows (step := 6) (j := 44) (join_windows (step := 3) (j := 88) w0065_0005_piece176 w0065_0005_piece177) (join_windows (step := 3) (j := 89) w0065_0005_piece178 w0065_0005_piece179)) (join_windows (step := 6) (j := 45) (join_windows (step := 3) (j := 90) w0065_0005_piece180 w0065_0005_piece181) (join_windows (step := 3) (j := 91) w0065_0005_piece182 w0065_0005_piece183))) (join_windows (step := 12) (j := 23) (join_windows (step := 6) (j := 46) (join_windows (step := 3) (j := 92) w0065_0005_piece184 w0065_0005_piece185) (join_windows (step := 3) (j := 93) w0065_0005_piece186 w0065_0005_piece187)) (join_windows (step := 6) (j := 47) (join_windows (step := 3) (j := 94) w0065_0005_piece188 w0065_0005_piece189) (join_windows (step := 3) (j := 95) w0065_0005_piece190 w0065_0005_piece191)))))

private theorem w0065_0006_piece192 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 192=true := by decide +kernel
private theorem w0065_0006_piece193 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 193=true := by decide +kernel
private theorem w0065_0006_piece194 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 194=true := by decide +kernel
private theorem w0065_0006_piece195 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 195=true := by decide +kernel
private theorem w0065_0006_piece196 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 196=true := by decide +kernel
private theorem w0065_0006_piece197 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 197=true := by decide +kernel
private theorem w0065_0006_piece198 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 198=true := by decide +kernel
private theorem w0065_0006_piece199 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 199=true := by decide +kernel
private theorem w0065_0006_piece200 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 200=true := by decide +kernel
private theorem w0065_0006_piece201 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 201=true := by decide +kernel
private theorem w0065_0006_piece202 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 202=true := by decide +kernel
private theorem w0065_0006_piece203 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 203=true := by decide +kernel
private theorem w0065_0006_piece204 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 204=true := by decide +kernel
private theorem w0065_0006_piece205 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 205=true := by decide +kernel
private theorem w0065_0006_piece206 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 206=true := by decide +kernel
private theorem w0065_0006_piece207 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 207=true := by decide +kernel
private theorem w0065_0006_piece208 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 208=true := by decide +kernel
private theorem w0065_0006_piece209 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 209=true := by decide +kernel
private theorem w0065_0006_piece210 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 210=true := by decide +kernel
private theorem w0065_0006_piece211 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 211=true := by decide +kernel
private theorem w0065_0006_piece212 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 212=true := by decide +kernel
private theorem w0065_0006_piece213 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 213=true := by decide +kernel
private theorem w0065_0006_piece214 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 214=true := by decide +kernel
private theorem w0065_0006_piece215 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 215=true := by decide +kernel
private theorem w0065_0006_piece216 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 216=true := by decide +kernel
private theorem w0065_0006_piece217 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 217=true := by decide +kernel
private theorem w0065_0006_piece218 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 218=true := by decide +kernel
private theorem w0065_0006_piece219 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 219=true := by decide +kernel
private theorem w0065_0006_piece220 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 220=true := by decide +kernel
private theorem w0065_0006_piece221 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 221=true := by decide +kernel
private theorem w0065_0006_piece222 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 222=true := by decide +kernel
private theorem w0065_0006_piece223 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 223=true := by decide +kernel
private theorem w0065_0006 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) (join_windows (step := 6) (j := 48) (join_windows (step := 3) (j := 96) w0065_0006_piece192 w0065_0006_piece193) (join_windows (step := 3) (j := 97) w0065_0006_piece194 w0065_0006_piece195)) (join_windows (step := 6) (j := 49) (join_windows (step := 3) (j := 98) w0065_0006_piece196 w0065_0006_piece197) (join_windows (step := 3) (j := 99) w0065_0006_piece198 w0065_0006_piece199))) (join_windows (step := 12) (j := 25) (join_windows (step := 6) (j := 50) (join_windows (step := 3) (j := 100) w0065_0006_piece200 w0065_0006_piece201) (join_windows (step := 3) (j := 101) w0065_0006_piece202 w0065_0006_piece203)) (join_windows (step := 6) (j := 51) (join_windows (step := 3) (j := 102) w0065_0006_piece204 w0065_0006_piece205) (join_windows (step := 3) (j := 103) w0065_0006_piece206 w0065_0006_piece207)))) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) (join_windows (step := 6) (j := 52) (join_windows (step := 3) (j := 104) w0065_0006_piece208 w0065_0006_piece209) (join_windows (step := 3) (j := 105) w0065_0006_piece210 w0065_0006_piece211)) (join_windows (step := 6) (j := 53) (join_windows (step := 3) (j := 106) w0065_0006_piece212 w0065_0006_piece213) (join_windows (step := 3) (j := 107) w0065_0006_piece214 w0065_0006_piece215))) (join_windows (step := 12) (j := 27) (join_windows (step := 6) (j := 54) (join_windows (step := 3) (j := 108) w0065_0006_piece216 w0065_0006_piece217) (join_windows (step := 3) (j := 109) w0065_0006_piece218 w0065_0006_piece219)) (join_windows (step := 6) (j := 55) (join_windows (step := 3) (j := 110) w0065_0006_piece220 w0065_0006_piece221) (join_windows (step := 3) (j := 111) w0065_0006_piece222 w0065_0006_piece223)))))

private theorem w0065_0007_piece224 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 224=true := by decide +kernel
private theorem w0065_0007_piece225 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 225=true := by decide +kernel
private theorem w0065_0007_piece226 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 226=true := by decide +kernel
private theorem w0065_0007_piece227 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 227=true := by decide +kernel
private theorem w0065_0007_piece228 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 228=true := by decide +kernel
private theorem w0065_0007_piece229 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 229=true := by decide +kernel
private theorem w0065_0007_piece230 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 230=true := by decide +kernel
private theorem w0065_0007_piece231 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 231=true := by decide +kernel
private theorem w0065_0007_piece232 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 232=true := by decide +kernel
private theorem w0065_0007_piece233 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 233=true := by decide +kernel
private theorem w0065_0007_piece234 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 234=true := by decide +kernel
private theorem w0065_0007_piece235 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 235=true := by decide +kernel
private theorem w0065_0007_piece236 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 236=true := by decide +kernel
private theorem w0065_0007_piece237 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 237=true := by decide +kernel
private theorem w0065_0007_piece238 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 238=true := by decide +kernel
private theorem w0065_0007_piece239 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 239=true := by decide +kernel
private theorem w0065_0007_piece240 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 240=true := by decide +kernel
private theorem w0065_0007_piece241 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 241=true := by decide +kernel
private theorem w0065_0007_piece242 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 242=true := by decide +kernel
private theorem w0065_0007_piece243 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 243=true := by decide +kernel
private theorem w0065_0007_piece244 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 244=true := by decide +kernel
private theorem w0065_0007_piece245 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 245=true := by decide +kernel
private theorem w0065_0007_piece246 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 246=true := by decide +kernel
private theorem w0065_0007_piece247 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 247=true := by decide +kernel
private theorem w0065_0007_piece248 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 248=true := by decide +kernel
private theorem w0065_0007_piece249 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 249=true := by decide +kernel
private theorem w0065_0007_piece250 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 250=true := by decide +kernel
private theorem w0065_0007_piece251 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 251=true := by decide +kernel
private theorem w0065_0007_piece252 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 252=true := by decide +kernel
private theorem w0065_0007_piece253 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 253=true := by decide +kernel
private theorem w0065_0007_piece254 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 254=true := by decide +kernel
private theorem w0065_0007_piece255 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 255=true := by decide +kernel
private theorem w0065_0007 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) (join_windows (step := 6) (j := 56) (join_windows (step := 3) (j := 112) w0065_0007_piece224 w0065_0007_piece225) (join_windows (step := 3) (j := 113) w0065_0007_piece226 w0065_0007_piece227)) (join_windows (step := 6) (j := 57) (join_windows (step := 3) (j := 114) w0065_0007_piece228 w0065_0007_piece229) (join_windows (step := 3) (j := 115) w0065_0007_piece230 w0065_0007_piece231))) (join_windows (step := 12) (j := 29) (join_windows (step := 6) (j := 58) (join_windows (step := 3) (j := 116) w0065_0007_piece232 w0065_0007_piece233) (join_windows (step := 3) (j := 117) w0065_0007_piece234 w0065_0007_piece235)) (join_windows (step := 6) (j := 59) (join_windows (step := 3) (j := 118) w0065_0007_piece236 w0065_0007_piece237) (join_windows (step := 3) (j := 119) w0065_0007_piece238 w0065_0007_piece239)))) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) (join_windows (step := 6) (j := 60) (join_windows (step := 3) (j := 120) w0065_0007_piece240 w0065_0007_piece241) (join_windows (step := 3) (j := 121) w0065_0007_piece242 w0065_0007_piece243)) (join_windows (step := 6) (j := 61) (join_windows (step := 3) (j := 122) w0065_0007_piece244 w0065_0007_piece245) (join_windows (step := 3) (j := 123) w0065_0007_piece246 w0065_0007_piece247))) (join_windows (step := 12) (j := 31) (join_windows (step := 6) (j := 62) (join_windows (step := 3) (j := 124) w0065_0007_piece248 w0065_0007_piece249) (join_windows (step := 3) (j := 125) w0065_0007_piece250 w0065_0007_piece251)) (join_windows (step := 6) (j := 63) (join_windows (step := 3) (j := 126) w0065_0007_piece252 w0065_0007_piece253) (join_windows (step := 3) (j := 127) w0065_0007_piece254 w0065_0007_piece255)))))

private theorem w0065_0008_piece256 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 256=true := by decide +kernel
private theorem w0065_0008_piece257 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 257=true := by decide +kernel
private theorem w0065_0008_piece258 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 258=true := by decide +kernel
private theorem w0065_0008_piece259 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 259=true := by decide +kernel
private theorem w0065_0008_piece260 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 260=true := by decide +kernel
private theorem w0065_0008_piece261 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 261=true := by decide +kernel
private theorem w0065_0008_piece262 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 262=true := by decide +kernel
private theorem w0065_0008_piece263 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 263=true := by decide +kernel
private theorem w0065_0008_piece264 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 264=true := by decide +kernel
private theorem w0065_0008_piece265 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 265=true := by decide +kernel
private theorem w0065_0008_piece266 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 266=true := by decide +kernel
private theorem w0065_0008_piece267 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 267=true := by decide +kernel
private theorem w0065_0008_piece268 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 268=true := by decide +kernel
private theorem w0065_0008_piece269 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 269=true := by decide +kernel
private theorem w0065_0008_piece270 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 270=true := by decide +kernel
private theorem w0065_0008_piece271 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 271=true := by decide +kernel
private theorem w0065_0008_piece272 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 272=true := by decide +kernel
private theorem w0065_0008_piece273 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 273=true := by decide +kernel
private theorem w0065_0008_piece274 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 274=true := by decide +kernel
private theorem w0065_0008_piece275 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 275=true := by decide +kernel
private theorem w0065_0008_piece276 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 276=true := by decide +kernel
private theorem w0065_0008_piece277 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 277=true := by decide +kernel
private theorem w0065_0008_piece278 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 278=true := by decide +kernel
private theorem w0065_0008_piece279 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 279=true := by decide +kernel
private theorem w0065_0008_piece280 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 280=true := by decide +kernel
private theorem w0065_0008_piece281 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 281=true := by decide +kernel
private theorem w0065_0008_piece282 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 282=true := by decide +kernel
private theorem w0065_0008_piece283 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 283=true := by decide +kernel
private theorem w0065_0008_piece284 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 284=true := by decide +kernel
private theorem w0065_0008_piece285 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 285=true := by decide +kernel
private theorem w0065_0008_piece286 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 286=true := by decide +kernel
private theorem w0065_0008_piece287 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 287=true := by decide +kernel
private theorem w0065_0008 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) (join_windows (step := 6) (j := 64) (join_windows (step := 3) (j := 128) w0065_0008_piece256 w0065_0008_piece257) (join_windows (step := 3) (j := 129) w0065_0008_piece258 w0065_0008_piece259)) (join_windows (step := 6) (j := 65) (join_windows (step := 3) (j := 130) w0065_0008_piece260 w0065_0008_piece261) (join_windows (step := 3) (j := 131) w0065_0008_piece262 w0065_0008_piece263))) (join_windows (step := 12) (j := 33) (join_windows (step := 6) (j := 66) (join_windows (step := 3) (j := 132) w0065_0008_piece264 w0065_0008_piece265) (join_windows (step := 3) (j := 133) w0065_0008_piece266 w0065_0008_piece267)) (join_windows (step := 6) (j := 67) (join_windows (step := 3) (j := 134) w0065_0008_piece268 w0065_0008_piece269) (join_windows (step := 3) (j := 135) w0065_0008_piece270 w0065_0008_piece271)))) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) (join_windows (step := 6) (j := 68) (join_windows (step := 3) (j := 136) w0065_0008_piece272 w0065_0008_piece273) (join_windows (step := 3) (j := 137) w0065_0008_piece274 w0065_0008_piece275)) (join_windows (step := 6) (j := 69) (join_windows (step := 3) (j := 138) w0065_0008_piece276 w0065_0008_piece277) (join_windows (step := 3) (j := 139) w0065_0008_piece278 w0065_0008_piece279))) (join_windows (step := 12) (j := 35) (join_windows (step := 6) (j := 70) (join_windows (step := 3) (j := 140) w0065_0008_piece280 w0065_0008_piece281) (join_windows (step := 3) (j := 141) w0065_0008_piece282 w0065_0008_piece283)) (join_windows (step := 6) (j := 71) (join_windows (step := 3) (j := 142) w0065_0008_piece284 w0065_0008_piece285) (join_windows (step := 3) (j := 143) w0065_0008_piece286 w0065_0008_piece287)))))

private theorem w0065_0009_piece288 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 288=true := by decide +kernel
private theorem w0065_0009_piece289 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 289=true := by decide +kernel
private theorem w0065_0009_piece290 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 290=true := by decide +kernel
private theorem w0065_0009_piece291 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 291=true := by decide +kernel
private theorem w0065_0009_piece292 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 292=true := by decide +kernel
private theorem w0065_0009_piece293 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 293=true := by decide +kernel
private theorem w0065_0009_piece294 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 294=true := by decide +kernel
private theorem w0065_0009_piece295 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 295=true := by decide +kernel
private theorem w0065_0009_piece296 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 296=true := by decide +kernel
private theorem w0065_0009_piece297 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 297=true := by decide +kernel
private theorem w0065_0009_piece298 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 298=true := by decide +kernel
private theorem w0065_0009_piece299 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 299=true := by decide +kernel
private theorem w0065_0009_piece300 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 300=true := by decide +kernel
private theorem w0065_0009_piece301 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 301=true := by decide +kernel
private theorem w0065_0009_piece302 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 302=true := by decide +kernel
private theorem w0065_0009_piece303 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 303=true := by decide +kernel
private theorem w0065_0009_piece304 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 304=true := by decide +kernel
private theorem w0065_0009_piece305 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 305=true := by decide +kernel
private theorem w0065_0009_piece306 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 306=true := by decide +kernel
private theorem w0065_0009_piece307 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 307=true := by decide +kernel
private theorem w0065_0009_piece308 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 308=true := by decide +kernel
private theorem w0065_0009_piece309 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 309=true := by decide +kernel
private theorem w0065_0009_piece310 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 310=true := by decide +kernel
private theorem w0065_0009_piece311 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 311=true := by decide +kernel
private theorem w0065_0009_piece312 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 312=true := by decide +kernel
private theorem w0065_0009_piece313 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 313=true := by decide +kernel
private theorem w0065_0009_piece314 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 314=true := by decide +kernel
private theorem w0065_0009_piece315 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 315=true := by decide +kernel
private theorem w0065_0009_piece316 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 316=true := by decide +kernel
private theorem w0065_0009_piece317 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 317=true := by decide +kernel
private theorem w0065_0009_piece318 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 318=true := by decide +kernel
private theorem w0065_0009_piece319 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 319=true := by decide +kernel
private theorem w0065_0009 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) (join_windows (step := 6) (j := 72) (join_windows (step := 3) (j := 144) w0065_0009_piece288 w0065_0009_piece289) (join_windows (step := 3) (j := 145) w0065_0009_piece290 w0065_0009_piece291)) (join_windows (step := 6) (j := 73) (join_windows (step := 3) (j := 146) w0065_0009_piece292 w0065_0009_piece293) (join_windows (step := 3) (j := 147) w0065_0009_piece294 w0065_0009_piece295))) (join_windows (step := 12) (j := 37) (join_windows (step := 6) (j := 74) (join_windows (step := 3) (j := 148) w0065_0009_piece296 w0065_0009_piece297) (join_windows (step := 3) (j := 149) w0065_0009_piece298 w0065_0009_piece299)) (join_windows (step := 6) (j := 75) (join_windows (step := 3) (j := 150) w0065_0009_piece300 w0065_0009_piece301) (join_windows (step := 3) (j := 151) w0065_0009_piece302 w0065_0009_piece303)))) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) (join_windows (step := 6) (j := 76) (join_windows (step := 3) (j := 152) w0065_0009_piece304 w0065_0009_piece305) (join_windows (step := 3) (j := 153) w0065_0009_piece306 w0065_0009_piece307)) (join_windows (step := 6) (j := 77) (join_windows (step := 3) (j := 154) w0065_0009_piece308 w0065_0009_piece309) (join_windows (step := 3) (j := 155) w0065_0009_piece310 w0065_0009_piece311))) (join_windows (step := 12) (j := 39) (join_windows (step := 6) (j := 78) (join_windows (step := 3) (j := 156) w0065_0009_piece312 w0065_0009_piece313) (join_windows (step := 3) (j := 157) w0065_0009_piece314 w0065_0009_piece315)) (join_windows (step := 6) (j := 79) (join_windows (step := 3) (j := 158) w0065_0009_piece316 w0065_0009_piece317) (join_windows (step := 3) (j := 159) w0065_0009_piece318 w0065_0009_piece319)))))

private theorem w0065_0010_piece320 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 320=true := by decide +kernel
private theorem w0065_0010_piece321 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 321=true := by decide +kernel
private theorem w0065_0010_piece322 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 322=true := by decide +kernel
private theorem w0065_0010_piece323 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 323=true := by decide +kernel
private theorem w0065_0010_piece324 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 324=true := by decide +kernel
private theorem w0065_0010_piece325 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 325=true := by decide +kernel
private theorem w0065_0010_piece326 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 326=true := by decide +kernel
private theorem w0065_0010_piece327 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 327=true := by decide +kernel
private theorem w0065_0010_piece328 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 328=true := by decide +kernel
private theorem w0065_0010_piece329 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 329=true := by decide +kernel
private theorem w0065_0010_piece330 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 330=true := by decide +kernel
private theorem w0065_0010_piece331 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 331=true := by decide +kernel
private theorem w0065_0010_piece332 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 332=true := by decide +kernel
private theorem w0065_0010_piece333 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 333=true := by decide +kernel
private theorem w0065_0010_piece334 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 334=true := by decide +kernel
private theorem w0065_0010_piece335 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 335=true := by decide +kernel
private theorem w0065_0010_piece336 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 336=true := by decide +kernel
private theorem w0065_0010_piece337 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 337=true := by decide +kernel
private theorem w0065_0010_piece338 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 338=true := by decide +kernel
private theorem w0065_0010_piece339 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 339=true := by decide +kernel
private theorem w0065_0010_piece340 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 340=true := by decide +kernel
private theorem w0065_0010_piece341 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 341=true := by decide +kernel
private theorem w0065_0010_piece342 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 342=true := by decide +kernel
private theorem w0065_0010_piece343 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 343=true := by decide +kernel
private theorem w0065_0010_piece344 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 344=true := by decide +kernel
private theorem w0065_0010_piece345 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 345=true := by decide +kernel
private theorem w0065_0010_piece346 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 346=true := by decide +kernel
private theorem w0065_0010_piece347 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 347=true := by decide +kernel
private theorem w0065_0010_piece348 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 348=true := by decide +kernel
private theorem w0065_0010_piece349 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 349=true := by decide +kernel
private theorem w0065_0010_piece350 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 350=true := by decide +kernel
private theorem w0065_0010_piece351 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 351=true := by decide +kernel
private theorem w0065_0010 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) (join_windows (step := 6) (j := 80) (join_windows (step := 3) (j := 160) w0065_0010_piece320 w0065_0010_piece321) (join_windows (step := 3) (j := 161) w0065_0010_piece322 w0065_0010_piece323)) (join_windows (step := 6) (j := 81) (join_windows (step := 3) (j := 162) w0065_0010_piece324 w0065_0010_piece325) (join_windows (step := 3) (j := 163) w0065_0010_piece326 w0065_0010_piece327))) (join_windows (step := 12) (j := 41) (join_windows (step := 6) (j := 82) (join_windows (step := 3) (j := 164) w0065_0010_piece328 w0065_0010_piece329) (join_windows (step := 3) (j := 165) w0065_0010_piece330 w0065_0010_piece331)) (join_windows (step := 6) (j := 83) (join_windows (step := 3) (j := 166) w0065_0010_piece332 w0065_0010_piece333) (join_windows (step := 3) (j := 167) w0065_0010_piece334 w0065_0010_piece335)))) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) (join_windows (step := 6) (j := 84) (join_windows (step := 3) (j := 168) w0065_0010_piece336 w0065_0010_piece337) (join_windows (step := 3) (j := 169) w0065_0010_piece338 w0065_0010_piece339)) (join_windows (step := 6) (j := 85) (join_windows (step := 3) (j := 170) w0065_0010_piece340 w0065_0010_piece341) (join_windows (step := 3) (j := 171) w0065_0010_piece342 w0065_0010_piece343))) (join_windows (step := 12) (j := 43) (join_windows (step := 6) (j := 86) (join_windows (step := 3) (j := 172) w0065_0010_piece344 w0065_0010_piece345) (join_windows (step := 3) (j := 173) w0065_0010_piece346 w0065_0010_piece347)) (join_windows (step := 6) (j := 87) (join_windows (step := 3) (j := 174) w0065_0010_piece348 w0065_0010_piece349) (join_windows (step := 3) (j := 175) w0065_0010_piece350 w0065_0010_piece351)))))

private theorem w0065_0011_piece352 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 352=true := by decide +kernel
private theorem w0065_0011_piece353 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 353=true := by decide +kernel
private theorem w0065_0011_piece354 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 354=true := by decide +kernel
private theorem w0065_0011_piece355 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 355=true := by decide +kernel
private theorem w0065_0011_piece356 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 356=true := by decide +kernel
private theorem w0065_0011_piece357 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 357=true := by decide +kernel
private theorem w0065_0011_piece358 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 358=true := by decide +kernel
private theorem w0065_0011_piece359 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 359=true := by decide +kernel
private theorem w0065_0011_piece360 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 360=true := by decide +kernel
private theorem w0065_0011_piece361 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 361=true := by decide +kernel
private theorem w0065_0011_piece362 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 362=true := by decide +kernel
private theorem w0065_0011_piece363 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 363=true := by decide +kernel
private theorem w0065_0011_piece364 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 364=true := by decide +kernel
private theorem w0065_0011_piece365 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 365=true := by decide +kernel
private theorem w0065_0011_piece366 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 366=true := by decide +kernel
private theorem w0065_0011_piece367 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 367=true := by decide +kernel
private theorem w0065_0011_piece368 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 368=true := by decide +kernel
private theorem w0065_0011_piece369 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 369=true := by decide +kernel
private theorem w0065_0011_piece370 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 370=true := by decide +kernel
private theorem w0065_0011_piece371 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 371=true := by decide +kernel
private theorem w0065_0011_piece372 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 372=true := by decide +kernel
private theorem w0065_0011_piece373 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 373=true := by decide +kernel
private theorem w0065_0011_piece374 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 374=true := by decide +kernel
private theorem w0065_0011_piece375 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 375=true := by decide +kernel
private theorem w0065_0011_piece376 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 376=true := by decide +kernel
private theorem w0065_0011_piece377 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 377=true := by decide +kernel
private theorem w0065_0011_piece378 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 378=true := by decide +kernel
private theorem w0065_0011_piece379 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 379=true := by decide +kernel
private theorem w0065_0011_piece380 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 380=true := by decide +kernel
private theorem w0065_0011_piece381 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 381=true := by decide +kernel
private theorem w0065_0011_piece382 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 382=true := by decide +kernel
private theorem w0065_0011_piece383 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 383=true := by decide +kernel
private theorem w0065_0011 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) (join_windows (step := 6) (j := 88) (join_windows (step := 3) (j := 176) w0065_0011_piece352 w0065_0011_piece353) (join_windows (step := 3) (j := 177) w0065_0011_piece354 w0065_0011_piece355)) (join_windows (step := 6) (j := 89) (join_windows (step := 3) (j := 178) w0065_0011_piece356 w0065_0011_piece357) (join_windows (step := 3) (j := 179) w0065_0011_piece358 w0065_0011_piece359))) (join_windows (step := 12) (j := 45) (join_windows (step := 6) (j := 90) (join_windows (step := 3) (j := 180) w0065_0011_piece360 w0065_0011_piece361) (join_windows (step := 3) (j := 181) w0065_0011_piece362 w0065_0011_piece363)) (join_windows (step := 6) (j := 91) (join_windows (step := 3) (j := 182) w0065_0011_piece364 w0065_0011_piece365) (join_windows (step := 3) (j := 183) w0065_0011_piece366 w0065_0011_piece367)))) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) (join_windows (step := 6) (j := 92) (join_windows (step := 3) (j := 184) w0065_0011_piece368 w0065_0011_piece369) (join_windows (step := 3) (j := 185) w0065_0011_piece370 w0065_0011_piece371)) (join_windows (step := 6) (j := 93) (join_windows (step := 3) (j := 186) w0065_0011_piece372 w0065_0011_piece373) (join_windows (step := 3) (j := 187) w0065_0011_piece374 w0065_0011_piece375))) (join_windows (step := 12) (j := 47) (join_windows (step := 6) (j := 94) (join_windows (step := 3) (j := 188) w0065_0011_piece376 w0065_0011_piece377) (join_windows (step := 3) (j := 189) w0065_0011_piece378 w0065_0011_piece379)) (join_windows (step := 6) (j := 95) (join_windows (step := 3) (j := 190) w0065_0011_piece380 w0065_0011_piece381) (join_windows (step := 3) (j := 191) w0065_0011_piece382 w0065_0011_piece383)))))

private theorem w0065_0012_piece384 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 384=true := by decide +kernel
private theorem w0065_0012_piece385 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 385=true := by decide +kernel
private theorem w0065_0012_piece386 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 386=true := by decide +kernel
private theorem w0065_0012_piece387 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 387=true := by decide +kernel
private theorem w0065_0012_piece388 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 388=true := by decide +kernel
private theorem w0065_0012_piece389 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 389=true := by decide +kernel
private theorem w0065_0012_piece390 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 390=true := by decide +kernel
private theorem w0065_0012_piece391 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 391=true := by decide +kernel
private theorem w0065_0012_piece392 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 392=true := by decide +kernel
private theorem w0065_0012_piece393 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 393=true := by decide +kernel
private theorem w0065_0012_piece394 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 394=true := by decide +kernel
private theorem w0065_0012_piece395 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 395=true := by decide +kernel
private theorem w0065_0012_piece396 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 396=true := by decide +kernel
private theorem w0065_0012_piece397 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 397=true := by decide +kernel
private theorem w0065_0012_piece398 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 398=true := by decide +kernel
private theorem w0065_0012_piece399 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 399=true := by decide +kernel
private theorem w0065_0012_piece400 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 400=true := by decide +kernel
private theorem w0065_0012_piece401 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 401=true := by decide +kernel
private theorem w0065_0012_piece402 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 402=true := by decide +kernel
private theorem w0065_0012_piece403 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 403=true := by decide +kernel
private theorem w0065_0012_piece404 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 404=true := by decide +kernel
private theorem w0065_0012_piece405 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 405=true := by decide +kernel
private theorem w0065_0012_piece406 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 406=true := by decide +kernel
private theorem w0065_0012_piece407 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 407=true := by decide +kernel
private theorem w0065_0012_piece408 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 408=true := by decide +kernel
private theorem w0065_0012_piece409 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 409=true := by decide +kernel
private theorem w0065_0012_piece410 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 410=true := by decide +kernel
private theorem w0065_0012_piece411 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 411=true := by decide +kernel
private theorem w0065_0012_piece412 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 412=true := by decide +kernel
private theorem w0065_0012_piece413 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 413=true := by decide +kernel
private theorem w0065_0012_piece414 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 414=true := by decide +kernel
private theorem w0065_0012_piece415 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 415=true := by decide +kernel
private theorem w0065_0012 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) (join_windows (step := 6) (j := 96) (join_windows (step := 3) (j := 192) w0065_0012_piece384 w0065_0012_piece385) (join_windows (step := 3) (j := 193) w0065_0012_piece386 w0065_0012_piece387)) (join_windows (step := 6) (j := 97) (join_windows (step := 3) (j := 194) w0065_0012_piece388 w0065_0012_piece389) (join_windows (step := 3) (j := 195) w0065_0012_piece390 w0065_0012_piece391))) (join_windows (step := 12) (j := 49) (join_windows (step := 6) (j := 98) (join_windows (step := 3) (j := 196) w0065_0012_piece392 w0065_0012_piece393) (join_windows (step := 3) (j := 197) w0065_0012_piece394 w0065_0012_piece395)) (join_windows (step := 6) (j := 99) (join_windows (step := 3) (j := 198) w0065_0012_piece396 w0065_0012_piece397) (join_windows (step := 3) (j := 199) w0065_0012_piece398 w0065_0012_piece399)))) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) (join_windows (step := 6) (j := 100) (join_windows (step := 3) (j := 200) w0065_0012_piece400 w0065_0012_piece401) (join_windows (step := 3) (j := 201) w0065_0012_piece402 w0065_0012_piece403)) (join_windows (step := 6) (j := 101) (join_windows (step := 3) (j := 202) w0065_0012_piece404 w0065_0012_piece405) (join_windows (step := 3) (j := 203) w0065_0012_piece406 w0065_0012_piece407))) (join_windows (step := 12) (j := 51) (join_windows (step := 6) (j := 102) (join_windows (step := 3) (j := 204) w0065_0012_piece408 w0065_0012_piece409) (join_windows (step := 3) (j := 205) w0065_0012_piece410 w0065_0012_piece411)) (join_windows (step := 6) (j := 103) (join_windows (step := 3) (j := 206) w0065_0012_piece412 w0065_0012_piece413) (join_windows (step := 3) (j := 207) w0065_0012_piece414 w0065_0012_piece415)))))

private theorem w0065_0013_piece416 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 416=true := by decide +kernel
private theorem w0065_0013_piece417 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 417=true := by decide +kernel
private theorem w0065_0013_piece418 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 418=true := by decide +kernel
private theorem w0065_0013_piece419 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 419=true := by decide +kernel
private theorem w0065_0013_piece420 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 420=true := by decide +kernel
private theorem w0065_0013_piece421 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 421=true := by decide +kernel
private theorem w0065_0013_piece422 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 422=true := by decide +kernel
private theorem w0065_0013_piece423 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 423=true := by decide +kernel
private theorem w0065_0013_piece424 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 424=true := by decide +kernel
private theorem w0065_0013_piece425 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 425=true := by decide +kernel
private theorem w0065_0013_piece426 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 426=true := by decide +kernel
private theorem w0065_0013_piece427 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 427=true := by decide +kernel
private theorem w0065_0013_piece428 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 428=true := by decide +kernel
private theorem w0065_0013_piece429 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 429=true := by decide +kernel
private theorem w0065_0013_piece430 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 430=true := by decide +kernel
private theorem w0065_0013_piece431 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 431=true := by decide +kernel
private theorem w0065_0013_piece432 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 432=true := by decide +kernel
private theorem w0065_0013_piece433 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 433=true := by decide +kernel
private theorem w0065_0013_piece434 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 434=true := by decide +kernel
private theorem w0065_0013_piece435 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 435=true := by decide +kernel
private theorem w0065_0013_piece436 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 436=true := by decide +kernel
private theorem w0065_0013_piece437 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 437=true := by decide +kernel
private theorem w0065_0013_piece438 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 438=true := by decide +kernel
private theorem w0065_0013_piece439 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 439=true := by decide +kernel
private theorem w0065_0013_piece440 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 440=true := by decide +kernel
private theorem w0065_0013_piece441 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 441=true := by decide +kernel
private theorem w0065_0013_piece442 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 442=true := by decide +kernel
private theorem w0065_0013_piece443 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 443=true := by decide +kernel
private theorem w0065_0013_piece444 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 444=true := by decide +kernel
private theorem w0065_0013_piece445 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 445=true := by decide +kernel
private theorem w0065_0013_piece446 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 446=true := by decide +kernel
private theorem w0065_0013_piece447 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 447=true := by decide +kernel
private theorem w0065_0013 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) (join_windows (step := 6) (j := 104) (join_windows (step := 3) (j := 208) w0065_0013_piece416 w0065_0013_piece417) (join_windows (step := 3) (j := 209) w0065_0013_piece418 w0065_0013_piece419)) (join_windows (step := 6) (j := 105) (join_windows (step := 3) (j := 210) w0065_0013_piece420 w0065_0013_piece421) (join_windows (step := 3) (j := 211) w0065_0013_piece422 w0065_0013_piece423))) (join_windows (step := 12) (j := 53) (join_windows (step := 6) (j := 106) (join_windows (step := 3) (j := 212) w0065_0013_piece424 w0065_0013_piece425) (join_windows (step := 3) (j := 213) w0065_0013_piece426 w0065_0013_piece427)) (join_windows (step := 6) (j := 107) (join_windows (step := 3) (j := 214) w0065_0013_piece428 w0065_0013_piece429) (join_windows (step := 3) (j := 215) w0065_0013_piece430 w0065_0013_piece431)))) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) (join_windows (step := 6) (j := 108) (join_windows (step := 3) (j := 216) w0065_0013_piece432 w0065_0013_piece433) (join_windows (step := 3) (j := 217) w0065_0013_piece434 w0065_0013_piece435)) (join_windows (step := 6) (j := 109) (join_windows (step := 3) (j := 218) w0065_0013_piece436 w0065_0013_piece437) (join_windows (step := 3) (j := 219) w0065_0013_piece438 w0065_0013_piece439))) (join_windows (step := 12) (j := 55) (join_windows (step := 6) (j := 110) (join_windows (step := 3) (j := 220) w0065_0013_piece440 w0065_0013_piece441) (join_windows (step := 3) (j := 221) w0065_0013_piece442 w0065_0013_piece443)) (join_windows (step := 6) (j := 111) (join_windows (step := 3) (j := 222) w0065_0013_piece444 w0065_0013_piece445) (join_windows (step := 3) (j := 223) w0065_0013_piece446 w0065_0013_piece447)))))

private theorem w0065_0014_piece448 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 448=true := by decide +kernel
private theorem w0065_0014_piece449 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 449=true := by decide +kernel
private theorem w0065_0014_piece450 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 450=true := by decide +kernel
private theorem w0065_0014_piece451 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 451=true := by decide +kernel
private theorem w0065_0014_piece452 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 452=true := by decide +kernel
private theorem w0065_0014_piece453 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 453=true := by decide +kernel
private theorem w0065_0014_piece454 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 454=true := by decide +kernel
private theorem w0065_0014_piece455 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 455=true := by decide +kernel
private theorem w0065_0014_piece456 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 456=true := by decide +kernel
private theorem w0065_0014_piece457 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 457=true := by decide +kernel
private theorem w0065_0014_piece458 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 458=true := by decide +kernel
private theorem w0065_0014_piece459 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 459=true := by decide +kernel
private theorem w0065_0014_piece460 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 460=true := by decide +kernel
private theorem w0065_0014_piece461 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 461=true := by decide +kernel
private theorem w0065_0014_piece462 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 462=true := by decide +kernel
private theorem w0065_0014_piece463 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 463=true := by decide +kernel
private theorem w0065_0014_piece464 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 464=true := by decide +kernel
private theorem w0065_0014_piece465 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 465=true := by decide +kernel
private theorem w0065_0014_piece466 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 466=true := by decide +kernel
private theorem w0065_0014_piece467 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 467=true := by decide +kernel
private theorem w0065_0014_piece468 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 468=true := by decide +kernel
private theorem w0065_0014_piece469 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 469=true := by decide +kernel
private theorem w0065_0014_piece470 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 470=true := by decide +kernel
private theorem w0065_0014_piece471 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 471=true := by decide +kernel
private theorem w0065_0014_piece472 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 472=true := by decide +kernel
private theorem w0065_0014_piece473 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 473=true := by decide +kernel
private theorem w0065_0014_piece474 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 474=true := by decide +kernel
private theorem w0065_0014_piece475 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 475=true := by decide +kernel
private theorem w0065_0014_piece476 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 476=true := by decide +kernel
private theorem w0065_0014_piece477 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 477=true := by decide +kernel
private theorem w0065_0014_piece478 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 478=true := by decide +kernel
private theorem w0065_0014_piece479 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 479=true := by decide +kernel
private theorem w0065_0014 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) (join_windows (step := 12) (j := 56) (join_windows (step := 6) (j := 112) (join_windows (step := 3) (j := 224) w0065_0014_piece448 w0065_0014_piece449) (join_windows (step := 3) (j := 225) w0065_0014_piece450 w0065_0014_piece451)) (join_windows (step := 6) (j := 113) (join_windows (step := 3) (j := 226) w0065_0014_piece452 w0065_0014_piece453) (join_windows (step := 3) (j := 227) w0065_0014_piece454 w0065_0014_piece455))) (join_windows (step := 12) (j := 57) (join_windows (step := 6) (j := 114) (join_windows (step := 3) (j := 228) w0065_0014_piece456 w0065_0014_piece457) (join_windows (step := 3) (j := 229) w0065_0014_piece458 w0065_0014_piece459)) (join_windows (step := 6) (j := 115) (join_windows (step := 3) (j := 230) w0065_0014_piece460 w0065_0014_piece461) (join_windows (step := 3) (j := 231) w0065_0014_piece462 w0065_0014_piece463)))) (join_windows (step := 24) (j := 29) (join_windows (step := 12) (j := 58) (join_windows (step := 6) (j := 116) (join_windows (step := 3) (j := 232) w0065_0014_piece464 w0065_0014_piece465) (join_windows (step := 3) (j := 233) w0065_0014_piece466 w0065_0014_piece467)) (join_windows (step := 6) (j := 117) (join_windows (step := 3) (j := 234) w0065_0014_piece468 w0065_0014_piece469) (join_windows (step := 3) (j := 235) w0065_0014_piece470 w0065_0014_piece471))) (join_windows (step := 12) (j := 59) (join_windows (step := 6) (j := 118) (join_windows (step := 3) (j := 236) w0065_0014_piece472 w0065_0014_piece473) (join_windows (step := 3) (j := 237) w0065_0014_piece474 w0065_0014_piece475)) (join_windows (step := 6) (j := 119) (join_windows (step := 3) (j := 238) w0065_0014_piece476 w0065_0014_piece477) (join_windows (step := 3) (j := 239) w0065_0014_piece478 w0065_0014_piece479)))))

private theorem w0065_0015_piece480 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 480=true := by decide +kernel
private theorem w0065_0015_piece481 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 481=true := by decide +kernel
private theorem w0065_0015_piece482 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 482=true := by decide +kernel
private theorem w0065_0015_piece483 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 483=true := by decide +kernel
private theorem w0065_0015_piece484 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 484=true := by decide +kernel
private theorem w0065_0015_piece485 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 485=true := by decide +kernel
private theorem w0065_0015_piece486 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 486=true := by decide +kernel
private theorem w0065_0015_piece487 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 487=true := by decide +kernel
private theorem w0065_0015_piece488 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 488=true := by decide +kernel
private theorem w0065_0015_piece489 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 489=true := by decide +kernel
private theorem w0065_0015_piece490 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 490=true := by decide +kernel
private theorem w0065_0015_piece491 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 491=true := by decide +kernel
private theorem w0065_0015_piece492 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 492=true := by decide +kernel
private theorem w0065_0015_piece493 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 493=true := by decide +kernel
private theorem w0065_0015_piece494 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 494=true := by decide +kernel
private theorem w0065_0015_piece495 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 495=true := by decide +kernel
private theorem w0065_0015_piece496 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 496=true := by decide +kernel
private theorem w0065_0015_piece497 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 497=true := by decide +kernel
private theorem w0065_0015_piece498 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 498=true := by decide +kernel
private theorem w0065_0015_piece499 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 499=true := by decide +kernel
private theorem w0065_0015_piece500 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 500=true := by decide +kernel
private theorem w0065_0015_piece501 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 501=true := by decide +kernel
private theorem w0065_0015_piece502 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 502=true := by decide +kernel
private theorem w0065_0015_piece503 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 503=true := by decide +kernel
private theorem w0065_0015_piece504 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 504=true := by decide +kernel
private theorem w0065_0015_piece505 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 505=true := by decide +kernel
private theorem w0065_0015_piece506 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 506=true := by decide +kernel
private theorem w0065_0015_piece507 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 507=true := by decide +kernel
private theorem w0065_0015_piece508 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 508=true := by decide +kernel
private theorem w0065_0015_piece509 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 509=true := by decide +kernel
private theorem w0065_0015_piece510 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 510=true := by decide +kernel
private theorem w0065_0015_piece511 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 511=true := by decide +kernel
private theorem w0065_0015 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) (join_windows (step := 12) (j := 60) (join_windows (step := 6) (j := 120) (join_windows (step := 3) (j := 240) w0065_0015_piece480 w0065_0015_piece481) (join_windows (step := 3) (j := 241) w0065_0015_piece482 w0065_0015_piece483)) (join_windows (step := 6) (j := 121) (join_windows (step := 3) (j := 242) w0065_0015_piece484 w0065_0015_piece485) (join_windows (step := 3) (j := 243) w0065_0015_piece486 w0065_0015_piece487))) (join_windows (step := 12) (j := 61) (join_windows (step := 6) (j := 122) (join_windows (step := 3) (j := 244) w0065_0015_piece488 w0065_0015_piece489) (join_windows (step := 3) (j := 245) w0065_0015_piece490 w0065_0015_piece491)) (join_windows (step := 6) (j := 123) (join_windows (step := 3) (j := 246) w0065_0015_piece492 w0065_0015_piece493) (join_windows (step := 3) (j := 247) w0065_0015_piece494 w0065_0015_piece495)))) (join_windows (step := 24) (j := 31) (join_windows (step := 12) (j := 62) (join_windows (step := 6) (j := 124) (join_windows (step := 3) (j := 248) w0065_0015_piece496 w0065_0015_piece497) (join_windows (step := 3) (j := 249) w0065_0015_piece498 w0065_0015_piece499)) (join_windows (step := 6) (j := 125) (join_windows (step := 3) (j := 250) w0065_0015_piece500 w0065_0015_piece501) (join_windows (step := 3) (j := 251) w0065_0015_piece502 w0065_0015_piece503))) (join_windows (step := 12) (j := 63) (join_windows (step := 6) (j := 126) (join_windows (step := 3) (j := 252) w0065_0015_piece504 w0065_0015_piece505) (join_windows (step := 3) (j := 253) w0065_0015_piece506 w0065_0015_piece507)) (join_windows (step := 6) (j := 127) (join_windows (step := 3) (j := 254) w0065_0015_piece508 w0065_0015_piece509) (join_windows (step := 3) (j := 255) w0065_0015_piece510 w0065_0015_piece511)))))

private theorem w0065_0016_piece512 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 512=true := by decide +kernel
private theorem w0065_0016_piece513 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 513=true := by decide +kernel
private theorem w0065_0016_piece514 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 514=true := by decide +kernel
private theorem w0065_0016_piece515 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 515=true := by decide +kernel
private theorem w0065_0016_piece516 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 516=true := by decide +kernel
private theorem w0065_0016_piece517 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 517=true := by decide +kernel
private theorem w0065_0016_piece518 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 518=true := by decide +kernel
private theorem w0065_0016_piece519 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 519=true := by decide +kernel
private theorem w0065_0016_piece520 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 520=true := by decide +kernel
private theorem w0065_0016_piece521 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 521=true := by decide +kernel
private theorem w0065_0016_piece522 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 522=true := by decide +kernel
private theorem w0065_0016_piece523 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 523=true := by decide +kernel
private theorem w0065_0016_piece524 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 524=true := by decide +kernel
private theorem w0065_0016_piece525 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 525=true := by decide +kernel
private theorem w0065_0016_piece526 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 526=true := by decide +kernel
private theorem w0065_0016_piece527 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 527=true := by decide +kernel
private theorem w0065_0016_piece528 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 528=true := by decide +kernel
private theorem w0065_0016_piece529 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 529=true := by decide +kernel
private theorem w0065_0016_piece530 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 530=true := by decide +kernel
private theorem w0065_0016_piece531 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 531=true := by decide +kernel
private theorem w0065_0016_piece532 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 532=true := by decide +kernel
private theorem w0065_0016_piece533 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 533=true := by decide +kernel
private theorem w0065_0016_piece534 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 534=true := by decide +kernel
private theorem w0065_0016_piece535 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 535=true := by decide +kernel
private theorem w0065_0016_piece536 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 536=true := by decide +kernel
private theorem w0065_0016_piece537 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 537=true := by decide +kernel
private theorem w0065_0016_piece538 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 538=true := by decide +kernel
private theorem w0065_0016_piece539 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 539=true := by decide +kernel
private theorem w0065_0016_piece540 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 540=true := by decide +kernel
private theorem w0065_0016_piece541 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 541=true := by decide +kernel
private theorem w0065_0016_piece542 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 542=true := by decide +kernel
private theorem w0065_0016_piece543 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 543=true := by decide +kernel
private theorem w0065_0016 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) (join_windows (step := 12) (j := 64) (join_windows (step := 6) (j := 128) (join_windows (step := 3) (j := 256) w0065_0016_piece512 w0065_0016_piece513) (join_windows (step := 3) (j := 257) w0065_0016_piece514 w0065_0016_piece515)) (join_windows (step := 6) (j := 129) (join_windows (step := 3) (j := 258) w0065_0016_piece516 w0065_0016_piece517) (join_windows (step := 3) (j := 259) w0065_0016_piece518 w0065_0016_piece519))) (join_windows (step := 12) (j := 65) (join_windows (step := 6) (j := 130) (join_windows (step := 3) (j := 260) w0065_0016_piece520 w0065_0016_piece521) (join_windows (step := 3) (j := 261) w0065_0016_piece522 w0065_0016_piece523)) (join_windows (step := 6) (j := 131) (join_windows (step := 3) (j := 262) w0065_0016_piece524 w0065_0016_piece525) (join_windows (step := 3) (j := 263) w0065_0016_piece526 w0065_0016_piece527)))) (join_windows (step := 24) (j := 33) (join_windows (step := 12) (j := 66) (join_windows (step := 6) (j := 132) (join_windows (step := 3) (j := 264) w0065_0016_piece528 w0065_0016_piece529) (join_windows (step := 3) (j := 265) w0065_0016_piece530 w0065_0016_piece531)) (join_windows (step := 6) (j := 133) (join_windows (step := 3) (j := 266) w0065_0016_piece532 w0065_0016_piece533) (join_windows (step := 3) (j := 267) w0065_0016_piece534 w0065_0016_piece535))) (join_windows (step := 12) (j := 67) (join_windows (step := 6) (j := 134) (join_windows (step := 3) (j := 268) w0065_0016_piece536 w0065_0016_piece537) (join_windows (step := 3) (j := 269) w0065_0016_piece538 w0065_0016_piece539)) (join_windows (step := 6) (j := 135) (join_windows (step := 3) (j := 270) w0065_0016_piece540 w0065_0016_piece541) (join_windows (step := 3) (j := 271) w0065_0016_piece542 w0065_0016_piece543)))))

private theorem w0065_0017_piece544 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 544=true := by decide +kernel
private theorem w0065_0017_piece545 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 545=true := by decide +kernel
private theorem w0065_0017_piece546 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 546=true := by decide +kernel
private theorem w0065_0017_piece547 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 547=true := by decide +kernel
private theorem w0065_0017_piece548 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 548=true := by decide +kernel
private theorem w0065_0017_piece549 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 549=true := by decide +kernel
private theorem w0065_0017_piece550 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 550=true := by decide +kernel
private theorem w0065_0017_piece551 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 551=true := by decide +kernel
private theorem w0065_0017_piece552 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 552=true := by decide +kernel
private theorem w0065_0017_piece553 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 553=true := by decide +kernel
private theorem w0065_0017_piece554 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 554=true := by decide +kernel
private theorem w0065_0017_piece555 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 555=true := by decide +kernel
private theorem w0065_0017_piece556 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 556=true := by decide +kernel
private theorem w0065_0017_piece557 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 557=true := by decide +kernel
private theorem w0065_0017_piece558 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 558=true := by decide +kernel
private theorem w0065_0017_piece559 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 559=true := by decide +kernel
private theorem w0065_0017_piece560 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 560=true := by decide +kernel
private theorem w0065_0017_piece561 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 561=true := by decide +kernel
private theorem w0065_0017_piece562 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 562=true := by decide +kernel
private theorem w0065_0017_piece563 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 563=true := by decide +kernel
private theorem w0065_0017_piece564 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 564=true := by decide +kernel
private theorem w0065_0017_piece565 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 565=true := by decide +kernel
private theorem w0065_0017_piece566 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 566=true := by decide +kernel
private theorem w0065_0017_piece567 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 567=true := by decide +kernel
private theorem w0065_0017_piece568 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 568=true := by decide +kernel
private theorem w0065_0017_piece569 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 569=true := by decide +kernel
private theorem w0065_0017_piece570 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 570=true := by decide +kernel
private theorem w0065_0017_piece571 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 571=true := by decide +kernel
private theorem w0065_0017_piece572 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 572=true := by decide +kernel
private theorem w0065_0017_piece573 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 573=true := by decide +kernel
private theorem w0065_0017_piece574 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 574=true := by decide +kernel
private theorem w0065_0017_piece575 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 3 575=true := by decide +kernel
private theorem w0065_0017 : Machine.window 14 0 Numbers.base0065 PriceData.ledger0065 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) (join_windows (step := 12) (j := 68) (join_windows (step := 6) (j := 136) (join_windows (step := 3) (j := 272) w0065_0017_piece544 w0065_0017_piece545) (join_windows (step := 3) (j := 273) w0065_0017_piece546 w0065_0017_piece547)) (join_windows (step := 6) (j := 137) (join_windows (step := 3) (j := 274) w0065_0017_piece548 w0065_0017_piece549) (join_windows (step := 3) (j := 275) w0065_0017_piece550 w0065_0017_piece551))) (join_windows (step := 12) (j := 69) (join_windows (step := 6) (j := 138) (join_windows (step := 3) (j := 276) w0065_0017_piece552 w0065_0017_piece553) (join_windows (step := 3) (j := 277) w0065_0017_piece554 w0065_0017_piece555)) (join_windows (step := 6) (j := 139) (join_windows (step := 3) (j := 278) w0065_0017_piece556 w0065_0017_piece557) (join_windows (step := 3) (j := 279) w0065_0017_piece558 w0065_0017_piece559)))) (join_windows (step := 24) (j := 35) (join_windows (step := 12) (j := 70) (join_windows (step := 6) (j := 140) (join_windows (step := 3) (j := 280) w0065_0017_piece560 w0065_0017_piece561) (join_windows (step := 3) (j := 281) w0065_0017_piece562 w0065_0017_piece563)) (join_windows (step := 6) (j := 141) (join_windows (step := 3) (j := 282) w0065_0017_piece564 w0065_0017_piece565) (join_windows (step := 3) (j := 283) w0065_0017_piece566 w0065_0017_piece567))) (join_windows (step := 12) (j := 71) (join_windows (step := 6) (j := 142) (join_windows (step := 3) (j := 284) w0065_0017_piece568 w0065_0017_piece569) (join_windows (step := 3) (j := 285) w0065_0017_piece570 w0065_0017_piece571)) (join_windows (step := 6) (j := 143) (join_windows (step := 3) (j := 286) w0065_0017_piece572 w0065_0017_piece573) (join_windows (step := 3) (j := 287) w0065_0017_piece574 w0065_0017_piece575)))))

theorem batch0065_0000 : Machine.batch 14 0 Numbers.base0065 PriceData.ledger0065 96 0 18=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w0065_0000) w0065_0001) w0065_0002) w0065_0003) w0065_0004) w0065_0005) w0065_0006) w0065_0007) w0065_0008) w0065_0009) w0065_0010) w0065_0011) w0065_0012) w0065_0013) w0065_0014) w0065_0015) w0065_0016) w0065_0017)

end Levine.BookPair.IntegerChecks
