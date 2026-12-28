import Levine.BookPairNumbers.Part051
import Levine.BookPairPriceData.Part051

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

private theorem w1442_0000_piece0 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 0=true := by decide +kernel
private theorem w1442_0000_piece1 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 1=true := by decide +kernel
private theorem w1442_0000_piece2 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 2=true := by decide +kernel
private theorem w1442_0000_piece3 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 3=true := by decide +kernel
private theorem w1442_0000_piece4 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 4=true := by decide +kernel
private theorem w1442_0000_piece5 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 5=true := by decide +kernel
private theorem w1442_0000_piece6 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 6=true := by decide +kernel
private theorem w1442_0000_piece7 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 7=true := by decide +kernel
private theorem w1442_0000 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1442_0000_piece0 w1442_0000_piece1) (join_windows (step := 12) (j := 1) w1442_0000_piece2 w1442_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1442_0000_piece4 w1442_0000_piece5) (join_windows (step := 12) (j := 3) w1442_0000_piece6 w1442_0000_piece7)))

private theorem w1442_0001_piece8 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 8=true := by decide +kernel
private theorem w1442_0001_piece9 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 9=true := by decide +kernel
private theorem w1442_0001_piece10 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 10=true := by decide +kernel
private theorem w1442_0001_piece11 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 11=true := by decide +kernel
private theorem w1442_0001_piece12 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 12=true := by decide +kernel
private theorem w1442_0001_piece13 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 13=true := by decide +kernel
private theorem w1442_0001_piece14 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 14=true := by decide +kernel
private theorem w1442_0001_piece15 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 15=true := by decide +kernel
private theorem w1442_0001 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1442_0001_piece8 w1442_0001_piece9) (join_windows (step := 12) (j := 5) w1442_0001_piece10 w1442_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1442_0001_piece12 w1442_0001_piece13) (join_windows (step := 12) (j := 7) w1442_0001_piece14 w1442_0001_piece15)))

private theorem w1442_0002_piece16 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 16=true := by decide +kernel
private theorem w1442_0002_piece17 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 17=true := by decide +kernel
private theorem w1442_0002_piece18 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 18=true := by decide +kernel
private theorem w1442_0002_piece19 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 19=true := by decide +kernel
private theorem w1442_0002_piece20 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 20=true := by decide +kernel
private theorem w1442_0002_piece21 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 21=true := by decide +kernel
private theorem w1442_0002_piece22 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 22=true := by decide +kernel
private theorem w1442_0002_piece23 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 23=true := by decide +kernel
private theorem w1442_0002 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1442_0002_piece16 w1442_0002_piece17) (join_windows (step := 12) (j := 9) w1442_0002_piece18 w1442_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1442_0002_piece20 w1442_0002_piece21) (join_windows (step := 12) (j := 11) w1442_0002_piece22 w1442_0002_piece23)))

private theorem w1442_0003_piece24 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 24=true := by decide +kernel
private theorem w1442_0003_piece25 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 25=true := by decide +kernel
private theorem w1442_0003_piece26 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 26=true := by decide +kernel
private theorem w1442_0003_piece27 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 27=true := by decide +kernel
private theorem w1442_0003_piece28 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 28=true := by decide +kernel
private theorem w1442_0003_piece29 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 29=true := by decide +kernel
private theorem w1442_0003_piece30 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 30=true := by decide +kernel
private theorem w1442_0003_piece31 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 31=true := by decide +kernel
private theorem w1442_0003 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1442_0003_piece24 w1442_0003_piece25) (join_windows (step := 12) (j := 13) w1442_0003_piece26 w1442_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1442_0003_piece28 w1442_0003_piece29) (join_windows (step := 12) (j := 15) w1442_0003_piece30 w1442_0003_piece31)))

private theorem w1442_0004_piece32 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 32=true := by decide +kernel
private theorem w1442_0004_piece33 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 33=true := by decide +kernel
private theorem w1442_0004_piece34 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 34=true := by decide +kernel
private theorem w1442_0004_piece35 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 35=true := by decide +kernel
private theorem w1442_0004_piece36 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 36=true := by decide +kernel
private theorem w1442_0004_piece37 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 37=true := by decide +kernel
private theorem w1442_0004_piece38 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 38=true := by decide +kernel
private theorem w1442_0004_piece39 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 39=true := by decide +kernel
private theorem w1442_0004 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1442_0004_piece32 w1442_0004_piece33) (join_windows (step := 12) (j := 17) w1442_0004_piece34 w1442_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1442_0004_piece36 w1442_0004_piece37) (join_windows (step := 12) (j := 19) w1442_0004_piece38 w1442_0004_piece39)))

private theorem w1442_0005_piece40 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 40=true := by decide +kernel
private theorem w1442_0005_piece41 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 41=true := by decide +kernel
private theorem w1442_0005_piece42 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 42=true := by decide +kernel
private theorem w1442_0005_piece43 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 43=true := by decide +kernel
private theorem w1442_0005_piece44 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 44=true := by decide +kernel
private theorem w1442_0005_piece45 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 45=true := by decide +kernel
private theorem w1442_0005_piece46 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 46=true := by decide +kernel
private theorem w1442_0005_piece47 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 47=true := by decide +kernel
private theorem w1442_0005 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1442_0005_piece40 w1442_0005_piece41) (join_windows (step := 12) (j := 21) w1442_0005_piece42 w1442_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1442_0005_piece44 w1442_0005_piece45) (join_windows (step := 12) (j := 23) w1442_0005_piece46 w1442_0005_piece47)))

private theorem w1442_0006_piece48 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 48=true := by decide +kernel
private theorem w1442_0006_piece49 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 49=true := by decide +kernel
private theorem w1442_0006_piece50 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 50=true := by decide +kernel
private theorem w1442_0006_piece51 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 51=true := by decide +kernel
private theorem w1442_0006_piece52 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 52=true := by decide +kernel
private theorem w1442_0006_piece53 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 53=true := by decide +kernel
private theorem w1442_0006_piece54 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 54=true := by decide +kernel
private theorem w1442_0006_piece55 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 55=true := by decide +kernel
private theorem w1442_0006 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1442_0006_piece48 w1442_0006_piece49) (join_windows (step := 12) (j := 25) w1442_0006_piece50 w1442_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1442_0006_piece52 w1442_0006_piece53) (join_windows (step := 12) (j := 27) w1442_0006_piece54 w1442_0006_piece55)))

private theorem w1442_0007_piece56 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 56=true := by decide +kernel
private theorem w1442_0007_piece57 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 57=true := by decide +kernel
private theorem w1442_0007_piece58 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 58=true := by decide +kernel
private theorem w1442_0007_piece59 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 59=true := by decide +kernel
private theorem w1442_0007_piece60 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 60=true := by decide +kernel
private theorem w1442_0007_piece61 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 61=true := by decide +kernel
private theorem w1442_0007_piece62 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 62=true := by decide +kernel
private theorem w1442_0007_piece63 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 63=true := by decide +kernel
private theorem w1442_0007 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1442_0007_piece56 w1442_0007_piece57) (join_windows (step := 12) (j := 29) w1442_0007_piece58 w1442_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1442_0007_piece60 w1442_0007_piece61) (join_windows (step := 12) (j := 31) w1442_0007_piece62 w1442_0007_piece63)))

private theorem w1442_0008_piece64 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 64=true := by decide +kernel
private theorem w1442_0008_piece65 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 65=true := by decide +kernel
private theorem w1442_0008_piece66 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 66=true := by decide +kernel
private theorem w1442_0008_piece67 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 67=true := by decide +kernel
private theorem w1442_0008_piece68 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 68=true := by decide +kernel
private theorem w1442_0008_piece69 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 69=true := by decide +kernel
private theorem w1442_0008_piece70 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 70=true := by decide +kernel
private theorem w1442_0008_piece71 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 71=true := by decide +kernel
private theorem w1442_0008 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1442_0008_piece64 w1442_0008_piece65) (join_windows (step := 12) (j := 33) w1442_0008_piece66 w1442_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1442_0008_piece68 w1442_0008_piece69) (join_windows (step := 12) (j := 35) w1442_0008_piece70 w1442_0008_piece71)))

private theorem w1442_0009_piece72 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 72=true := by decide +kernel
private theorem w1442_0009_piece73 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 73=true := by decide +kernel
private theorem w1442_0009_piece74 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 74=true := by decide +kernel
private theorem w1442_0009_piece75 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 75=true := by decide +kernel
private theorem w1442_0009_piece76 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 76=true := by decide +kernel
private theorem w1442_0009_piece77 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 77=true := by decide +kernel
private theorem w1442_0009_piece78 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 78=true := by decide +kernel
private theorem w1442_0009_piece79 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 79=true := by decide +kernel
private theorem w1442_0009 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1442_0009_piece72 w1442_0009_piece73) (join_windows (step := 12) (j := 37) w1442_0009_piece74 w1442_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1442_0009_piece76 w1442_0009_piece77) (join_windows (step := 12) (j := 39) w1442_0009_piece78 w1442_0009_piece79)))

private theorem w1442_0010_piece80 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 80=true := by decide +kernel
private theorem w1442_0010_piece81 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 81=true := by decide +kernel
private theorem w1442_0010_piece82 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 82=true := by decide +kernel
private theorem w1442_0010_piece83 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 83=true := by decide +kernel
private theorem w1442_0010_piece84 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 84=true := by decide +kernel
private theorem w1442_0010_piece85 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 85=true := by decide +kernel
private theorem w1442_0010_piece86 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 86=true := by decide +kernel
private theorem w1442_0010_piece87 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 87=true := by decide +kernel
private theorem w1442_0010 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1442_0010_piece80 w1442_0010_piece81) (join_windows (step := 12) (j := 41) w1442_0010_piece82 w1442_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1442_0010_piece84 w1442_0010_piece85) (join_windows (step := 12) (j := 43) w1442_0010_piece86 w1442_0010_piece87)))

private theorem w1442_0011_piece88 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 88=true := by decide +kernel
private theorem w1442_0011_piece89 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 89=true := by decide +kernel
private theorem w1442_0011_piece90 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 90=true := by decide +kernel
private theorem w1442_0011_piece91 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 91=true := by decide +kernel
private theorem w1442_0011_piece92 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 92=true := by decide +kernel
private theorem w1442_0011_piece93 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 93=true := by decide +kernel
private theorem w1442_0011_piece94 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 94=true := by decide +kernel
private theorem w1442_0011_piece95 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 95=true := by decide +kernel
private theorem w1442_0011 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1442_0011_piece88 w1442_0011_piece89) (join_windows (step := 12) (j := 45) w1442_0011_piece90 w1442_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1442_0011_piece92 w1442_0011_piece93) (join_windows (step := 12) (j := 47) w1442_0011_piece94 w1442_0011_piece95)))

private theorem w1442_0012_piece96 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 96=true := by decide +kernel
private theorem w1442_0012_piece97 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 97=true := by decide +kernel
private theorem w1442_0012_piece98 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 98=true := by decide +kernel
private theorem w1442_0012_piece99 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 99=true := by decide +kernel
private theorem w1442_0012_piece100 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 100=true := by decide +kernel
private theorem w1442_0012_piece101 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 101=true := by decide +kernel
private theorem w1442_0012_piece102 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 102=true := by decide +kernel
private theorem w1442_0012_piece103 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 103=true := by decide +kernel
private theorem w1442_0012 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1442_0012_piece96 w1442_0012_piece97) (join_windows (step := 12) (j := 49) w1442_0012_piece98 w1442_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1442_0012_piece100 w1442_0012_piece101) (join_windows (step := 12) (j := 51) w1442_0012_piece102 w1442_0012_piece103)))

private theorem w1442_0013_piece104 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 104=true := by decide +kernel
private theorem w1442_0013_piece105 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 105=true := by decide +kernel
private theorem w1442_0013_piece106 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 106=true := by decide +kernel
private theorem w1442_0013_piece107 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 107=true := by decide +kernel
private theorem w1442_0013_piece108 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 108=true := by decide +kernel
private theorem w1442_0013_piece109 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 109=true := by decide +kernel
private theorem w1442_0013_piece110 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 110=true := by decide +kernel
private theorem w1442_0013_piece111 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 12 111=true := by decide +kernel
private theorem w1442_0013 : Machine.window 12 0 Numbers.base1442 PriceData.ledger1442 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1442_0013_piece104 w1442_0013_piece105) (join_windows (step := 12) (j := 53) w1442_0013_piece106 w1442_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1442_0013_piece108 w1442_0013_piece109) (join_windows (step := 12) (j := 55) w1442_0013_piece110 w1442_0013_piece111)))

theorem batch1442_0000 : Machine.batch 12 0 Numbers.base1442 PriceData.ledger1442 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1442_0000) w1442_0001) w1442_0002) w1442_0003) w1442_0004) w1442_0005) w1442_0006) w1442_0007) w1442_0008) w1442_0009) w1442_0010) w1442_0011) w1442_0012) w1442_0013)

private theorem w1468_0000_piece0 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 0=true := by decide +kernel
private theorem w1468_0000_piece1 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 1=true := by decide +kernel
private theorem w1468_0000_piece2 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 2=true := by decide +kernel
private theorem w1468_0000_piece3 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 3=true := by decide +kernel
private theorem w1468_0000_piece4 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 4=true := by decide +kernel
private theorem w1468_0000_piece5 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 5=true := by decide +kernel
private theorem w1468_0000_piece6 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 6=true := by decide +kernel
private theorem w1468_0000_piece7 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 7=true := by decide +kernel
private theorem w1468_0000 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1468_0000_piece0 w1468_0000_piece1) (join_windows (step := 12) (j := 1) w1468_0000_piece2 w1468_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1468_0000_piece4 w1468_0000_piece5) (join_windows (step := 12) (j := 3) w1468_0000_piece6 w1468_0000_piece7)))

private theorem w1468_0001_piece8 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 8=true := by decide +kernel
private theorem w1468_0001_piece9 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 9=true := by decide +kernel
private theorem w1468_0001_piece10 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 10=true := by decide +kernel
private theorem w1468_0001_piece11 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 11=true := by decide +kernel
private theorem w1468_0001_piece12 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 12=true := by decide +kernel
private theorem w1468_0001_piece13 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 13=true := by decide +kernel
private theorem w1468_0001_piece14 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 14=true := by decide +kernel
private theorem w1468_0001_piece15 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 15=true := by decide +kernel
private theorem w1468_0001 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1468_0001_piece8 w1468_0001_piece9) (join_windows (step := 12) (j := 5) w1468_0001_piece10 w1468_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1468_0001_piece12 w1468_0001_piece13) (join_windows (step := 12) (j := 7) w1468_0001_piece14 w1468_0001_piece15)))

private theorem w1468_0002_piece16 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 16=true := by decide +kernel
private theorem w1468_0002_piece17 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 17=true := by decide +kernel
private theorem w1468_0002_piece18 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 18=true := by decide +kernel
private theorem w1468_0002_piece19 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 19=true := by decide +kernel
private theorem w1468_0002_piece20 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 20=true := by decide +kernel
private theorem w1468_0002_piece21 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 21=true := by decide +kernel
private theorem w1468_0002_piece22 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 22=true := by decide +kernel
private theorem w1468_0002_piece23 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 23=true := by decide +kernel
private theorem w1468_0002 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1468_0002_piece16 w1468_0002_piece17) (join_windows (step := 12) (j := 9) w1468_0002_piece18 w1468_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1468_0002_piece20 w1468_0002_piece21) (join_windows (step := 12) (j := 11) w1468_0002_piece22 w1468_0002_piece23)))

private theorem w1468_0003_piece24 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 24=true := by decide +kernel
private theorem w1468_0003_piece25 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 25=true := by decide +kernel
private theorem w1468_0003_piece26 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 26=true := by decide +kernel
private theorem w1468_0003_piece27 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 27=true := by decide +kernel
private theorem w1468_0003_piece28 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 28=true := by decide +kernel
private theorem w1468_0003_piece29 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 29=true := by decide +kernel
private theorem w1468_0003_piece30 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 30=true := by decide +kernel
private theorem w1468_0003_piece31 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 31=true := by decide +kernel
private theorem w1468_0003 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1468_0003_piece24 w1468_0003_piece25) (join_windows (step := 12) (j := 13) w1468_0003_piece26 w1468_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1468_0003_piece28 w1468_0003_piece29) (join_windows (step := 12) (j := 15) w1468_0003_piece30 w1468_0003_piece31)))

private theorem w1468_0004_piece32 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 32=true := by decide +kernel
private theorem w1468_0004_piece33 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 33=true := by decide +kernel
private theorem w1468_0004_piece34 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 34=true := by decide +kernel
private theorem w1468_0004_piece35 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 35=true := by decide +kernel
private theorem w1468_0004_piece36 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 36=true := by decide +kernel
private theorem w1468_0004_piece37 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 37=true := by decide +kernel
private theorem w1468_0004_piece38 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 38=true := by decide +kernel
private theorem w1468_0004_piece39 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 39=true := by decide +kernel
private theorem w1468_0004 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1468_0004_piece32 w1468_0004_piece33) (join_windows (step := 12) (j := 17) w1468_0004_piece34 w1468_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1468_0004_piece36 w1468_0004_piece37) (join_windows (step := 12) (j := 19) w1468_0004_piece38 w1468_0004_piece39)))

private theorem w1468_0005_piece40 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 40=true := by decide +kernel
private theorem w1468_0005_piece41 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 41=true := by decide +kernel
private theorem w1468_0005_piece42 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 42=true := by decide +kernel
private theorem w1468_0005_piece43 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 43=true := by decide +kernel
private theorem w1468_0005_piece44 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 44=true := by decide +kernel
private theorem w1468_0005_piece45 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 45=true := by decide +kernel
private theorem w1468_0005_piece46 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 46=true := by decide +kernel
private theorem w1468_0005_piece47 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 47=true := by decide +kernel
private theorem w1468_0005 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1468_0005_piece40 w1468_0005_piece41) (join_windows (step := 12) (j := 21) w1468_0005_piece42 w1468_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1468_0005_piece44 w1468_0005_piece45) (join_windows (step := 12) (j := 23) w1468_0005_piece46 w1468_0005_piece47)))

private theorem w1468_0006_piece48 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 48=true := by decide +kernel
private theorem w1468_0006_piece49 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 49=true := by decide +kernel
private theorem w1468_0006_piece50 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 50=true := by decide +kernel
private theorem w1468_0006_piece51 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 51=true := by decide +kernel
private theorem w1468_0006_piece52 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 52=true := by decide +kernel
private theorem w1468_0006_piece53 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 53=true := by decide +kernel
private theorem w1468_0006_piece54 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 54=true := by decide +kernel
private theorem w1468_0006_piece55 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 55=true := by decide +kernel
private theorem w1468_0006 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1468_0006_piece48 w1468_0006_piece49) (join_windows (step := 12) (j := 25) w1468_0006_piece50 w1468_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1468_0006_piece52 w1468_0006_piece53) (join_windows (step := 12) (j := 27) w1468_0006_piece54 w1468_0006_piece55)))

private theorem w1468_0007_piece56 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 56=true := by decide +kernel
private theorem w1468_0007_piece57 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 57=true := by decide +kernel
private theorem w1468_0007_piece58 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 58=true := by decide +kernel
private theorem w1468_0007_piece59 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 59=true := by decide +kernel
private theorem w1468_0007_piece60 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 60=true := by decide +kernel
private theorem w1468_0007_piece61 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 61=true := by decide +kernel
private theorem w1468_0007_piece62 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 62=true := by decide +kernel
private theorem w1468_0007_piece63 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 63=true := by decide +kernel
private theorem w1468_0007 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1468_0007_piece56 w1468_0007_piece57) (join_windows (step := 12) (j := 29) w1468_0007_piece58 w1468_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1468_0007_piece60 w1468_0007_piece61) (join_windows (step := 12) (j := 31) w1468_0007_piece62 w1468_0007_piece63)))

private theorem w1468_0008_piece64 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 64=true := by decide +kernel
private theorem w1468_0008_piece65 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 65=true := by decide +kernel
private theorem w1468_0008_piece66 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 66=true := by decide +kernel
private theorem w1468_0008_piece67 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 67=true := by decide +kernel
private theorem w1468_0008_piece68 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 68=true := by decide +kernel
private theorem w1468_0008_piece69 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 69=true := by decide +kernel
private theorem w1468_0008_piece70 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 70=true := by decide +kernel
private theorem w1468_0008_piece71 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 71=true := by decide +kernel
private theorem w1468_0008 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1468_0008_piece64 w1468_0008_piece65) (join_windows (step := 12) (j := 33) w1468_0008_piece66 w1468_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1468_0008_piece68 w1468_0008_piece69) (join_windows (step := 12) (j := 35) w1468_0008_piece70 w1468_0008_piece71)))

private theorem w1468_0009_piece72 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 72=true := by decide +kernel
private theorem w1468_0009_piece73 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 73=true := by decide +kernel
private theorem w1468_0009_piece74 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 74=true := by decide +kernel
private theorem w1468_0009_piece75 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 75=true := by decide +kernel
private theorem w1468_0009_piece76 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 76=true := by decide +kernel
private theorem w1468_0009_piece77 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 77=true := by decide +kernel
private theorem w1468_0009_piece78 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 78=true := by decide +kernel
private theorem w1468_0009_piece79 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 79=true := by decide +kernel
private theorem w1468_0009 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1468_0009_piece72 w1468_0009_piece73) (join_windows (step := 12) (j := 37) w1468_0009_piece74 w1468_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1468_0009_piece76 w1468_0009_piece77) (join_windows (step := 12) (j := 39) w1468_0009_piece78 w1468_0009_piece79)))

private theorem w1468_0010_piece80 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 80=true := by decide +kernel
private theorem w1468_0010_piece81 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 81=true := by decide +kernel
private theorem w1468_0010_piece82 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 82=true := by decide +kernel
private theorem w1468_0010_piece83 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 83=true := by decide +kernel
private theorem w1468_0010_piece84 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 84=true := by decide +kernel
private theorem w1468_0010_piece85 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 85=true := by decide +kernel
private theorem w1468_0010_piece86 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 86=true := by decide +kernel
private theorem w1468_0010_piece87 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 87=true := by decide +kernel
private theorem w1468_0010 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1468_0010_piece80 w1468_0010_piece81) (join_windows (step := 12) (j := 41) w1468_0010_piece82 w1468_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1468_0010_piece84 w1468_0010_piece85) (join_windows (step := 12) (j := 43) w1468_0010_piece86 w1468_0010_piece87)))

private theorem w1468_0011_piece88 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 88=true := by decide +kernel
private theorem w1468_0011_piece89 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 89=true := by decide +kernel
private theorem w1468_0011_piece90 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 90=true := by decide +kernel
private theorem w1468_0011_piece91 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 91=true := by decide +kernel
private theorem w1468_0011_piece92 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 92=true := by decide +kernel
private theorem w1468_0011_piece93 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 93=true := by decide +kernel
private theorem w1468_0011_piece94 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 94=true := by decide +kernel
private theorem w1468_0011_piece95 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 95=true := by decide +kernel
private theorem w1468_0011 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1468_0011_piece88 w1468_0011_piece89) (join_windows (step := 12) (j := 45) w1468_0011_piece90 w1468_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1468_0011_piece92 w1468_0011_piece93) (join_windows (step := 12) (j := 47) w1468_0011_piece94 w1468_0011_piece95)))

private theorem w1468_0012_piece96 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 96=true := by decide +kernel
private theorem w1468_0012_piece97 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 97=true := by decide +kernel
private theorem w1468_0012_piece98 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 98=true := by decide +kernel
private theorem w1468_0012_piece99 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 99=true := by decide +kernel
private theorem w1468_0012_piece100 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 100=true := by decide +kernel
private theorem w1468_0012_piece101 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 101=true := by decide +kernel
private theorem w1468_0012_piece102 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 102=true := by decide +kernel
private theorem w1468_0012_piece103 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 103=true := by decide +kernel
private theorem w1468_0012 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1468_0012_piece96 w1468_0012_piece97) (join_windows (step := 12) (j := 49) w1468_0012_piece98 w1468_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1468_0012_piece100 w1468_0012_piece101) (join_windows (step := 12) (j := 51) w1468_0012_piece102 w1468_0012_piece103)))

private theorem w1468_0013_piece104 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 104=true := by decide +kernel
private theorem w1468_0013_piece105 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 105=true := by decide +kernel
private theorem w1468_0013_piece106 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 106=true := by decide +kernel
private theorem w1468_0013_piece107 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 107=true := by decide +kernel
private theorem w1468_0013_piece108 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 108=true := by decide +kernel
private theorem w1468_0013_piece109 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 109=true := by decide +kernel
private theorem w1468_0013_piece110 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 110=true := by decide +kernel
private theorem w1468_0013_piece111 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 12 111=true := by decide +kernel
private theorem w1468_0013 : Machine.window 12 0 Numbers.base1468 PriceData.ledger1468 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1468_0013_piece104 w1468_0013_piece105) (join_windows (step := 12) (j := 53) w1468_0013_piece106 w1468_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1468_0013_piece108 w1468_0013_piece109) (join_windows (step := 12) (j := 55) w1468_0013_piece110 w1468_0013_piece111)))

theorem batch1468_0000 : Machine.batch 12 0 Numbers.base1468 PriceData.ledger1468 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1468_0000) w1468_0001) w1468_0002) w1468_0003) w1468_0004) w1468_0005) w1468_0006) w1468_0007) w1468_0008) w1468_0009) w1468_0010) w1468_0011) w1468_0012) w1468_0013)

private theorem w1469_0000_piece0 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 0=true := by decide +kernel
private theorem w1469_0000_piece1 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 1=true := by decide +kernel
private theorem w1469_0000_piece2 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 2=true := by decide +kernel
private theorem w1469_0000_piece3 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 3=true := by decide +kernel
private theorem w1469_0000_piece4 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 4=true := by decide +kernel
private theorem w1469_0000_piece5 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 5=true := by decide +kernel
private theorem w1469_0000_piece6 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 6=true := by decide +kernel
private theorem w1469_0000_piece7 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 7=true := by decide +kernel
private theorem w1469_0000 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1469_0000_piece0 w1469_0000_piece1) (join_windows (step := 12) (j := 1) w1469_0000_piece2 w1469_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1469_0000_piece4 w1469_0000_piece5) (join_windows (step := 12) (j := 3) w1469_0000_piece6 w1469_0000_piece7)))

private theorem w1469_0001_piece8 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 8=true := by decide +kernel
private theorem w1469_0001_piece9 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 9=true := by decide +kernel
private theorem w1469_0001_piece10 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 10=true := by decide +kernel
private theorem w1469_0001_piece11 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 11=true := by decide +kernel
private theorem w1469_0001_piece12 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 12=true := by decide +kernel
private theorem w1469_0001_piece13 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 13=true := by decide +kernel
private theorem w1469_0001_piece14 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 14=true := by decide +kernel
private theorem w1469_0001_piece15 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 15=true := by decide +kernel
private theorem w1469_0001 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1469_0001_piece8 w1469_0001_piece9) (join_windows (step := 12) (j := 5) w1469_0001_piece10 w1469_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1469_0001_piece12 w1469_0001_piece13) (join_windows (step := 12) (j := 7) w1469_0001_piece14 w1469_0001_piece15)))

private theorem w1469_0002_piece16 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 16=true := by decide +kernel
private theorem w1469_0002_piece17 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 17=true := by decide +kernel
private theorem w1469_0002_piece18 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 18=true := by decide +kernel
private theorem w1469_0002_piece19 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 19=true := by decide +kernel
private theorem w1469_0002_piece20 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 20=true := by decide +kernel
private theorem w1469_0002_piece21 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 21=true := by decide +kernel
private theorem w1469_0002_piece22 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 22=true := by decide +kernel
private theorem w1469_0002_piece23 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 23=true := by decide +kernel
private theorem w1469_0002 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1469_0002_piece16 w1469_0002_piece17) (join_windows (step := 12) (j := 9) w1469_0002_piece18 w1469_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1469_0002_piece20 w1469_0002_piece21) (join_windows (step := 12) (j := 11) w1469_0002_piece22 w1469_0002_piece23)))

private theorem w1469_0003_piece24 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 24=true := by decide +kernel
private theorem w1469_0003_piece25 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 25=true := by decide +kernel
private theorem w1469_0003_piece26 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 26=true := by decide +kernel
private theorem w1469_0003_piece27 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 27=true := by decide +kernel
private theorem w1469_0003_piece28 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 28=true := by decide +kernel
private theorem w1469_0003_piece29 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 29=true := by decide +kernel
private theorem w1469_0003_piece30 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 30=true := by decide +kernel
private theorem w1469_0003_piece31 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 31=true := by decide +kernel
private theorem w1469_0003 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1469_0003_piece24 w1469_0003_piece25) (join_windows (step := 12) (j := 13) w1469_0003_piece26 w1469_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1469_0003_piece28 w1469_0003_piece29) (join_windows (step := 12) (j := 15) w1469_0003_piece30 w1469_0003_piece31)))

private theorem w1469_0004_piece32 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 32=true := by decide +kernel
private theorem w1469_0004_piece33 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 33=true := by decide +kernel
private theorem w1469_0004_piece34 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 34=true := by decide +kernel
private theorem w1469_0004_piece35 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 35=true := by decide +kernel
private theorem w1469_0004_piece36 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 36=true := by decide +kernel
private theorem w1469_0004_piece37 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 37=true := by decide +kernel
private theorem w1469_0004_piece38 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 38=true := by decide +kernel
private theorem w1469_0004_piece39 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 39=true := by decide +kernel
private theorem w1469_0004 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1469_0004_piece32 w1469_0004_piece33) (join_windows (step := 12) (j := 17) w1469_0004_piece34 w1469_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1469_0004_piece36 w1469_0004_piece37) (join_windows (step := 12) (j := 19) w1469_0004_piece38 w1469_0004_piece39)))

private theorem w1469_0005_piece40 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 40=true := by decide +kernel
private theorem w1469_0005_piece41 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 41=true := by decide +kernel
private theorem w1469_0005_piece42 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 42=true := by decide +kernel
private theorem w1469_0005_piece43 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 43=true := by decide +kernel
private theorem w1469_0005_piece44 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 44=true := by decide +kernel
private theorem w1469_0005_piece45 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 45=true := by decide +kernel
private theorem w1469_0005_piece46 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 46=true := by decide +kernel
private theorem w1469_0005_piece47 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 47=true := by decide +kernel
private theorem w1469_0005 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1469_0005_piece40 w1469_0005_piece41) (join_windows (step := 12) (j := 21) w1469_0005_piece42 w1469_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1469_0005_piece44 w1469_0005_piece45) (join_windows (step := 12) (j := 23) w1469_0005_piece46 w1469_0005_piece47)))

private theorem w1469_0006_piece48 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 48=true := by decide +kernel
private theorem w1469_0006_piece49 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 49=true := by decide +kernel
private theorem w1469_0006_piece50 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 50=true := by decide +kernel
private theorem w1469_0006_piece51 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 51=true := by decide +kernel
private theorem w1469_0006_piece52 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 52=true := by decide +kernel
private theorem w1469_0006_piece53 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 53=true := by decide +kernel
private theorem w1469_0006_piece54 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 54=true := by decide +kernel
private theorem w1469_0006_piece55 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 55=true := by decide +kernel
private theorem w1469_0006 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1469_0006_piece48 w1469_0006_piece49) (join_windows (step := 12) (j := 25) w1469_0006_piece50 w1469_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1469_0006_piece52 w1469_0006_piece53) (join_windows (step := 12) (j := 27) w1469_0006_piece54 w1469_0006_piece55)))

private theorem w1469_0007_piece56 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 56=true := by decide +kernel
private theorem w1469_0007_piece57 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 57=true := by decide +kernel
private theorem w1469_0007_piece58 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 58=true := by decide +kernel
private theorem w1469_0007_piece59 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 59=true := by decide +kernel
private theorem w1469_0007_piece60 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 60=true := by decide +kernel
private theorem w1469_0007_piece61 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 61=true := by decide +kernel
private theorem w1469_0007_piece62 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 62=true := by decide +kernel
private theorem w1469_0007_piece63 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 63=true := by decide +kernel
private theorem w1469_0007 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1469_0007_piece56 w1469_0007_piece57) (join_windows (step := 12) (j := 29) w1469_0007_piece58 w1469_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1469_0007_piece60 w1469_0007_piece61) (join_windows (step := 12) (j := 31) w1469_0007_piece62 w1469_0007_piece63)))

private theorem w1469_0008_piece64 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 64=true := by decide +kernel
private theorem w1469_0008_piece65 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 65=true := by decide +kernel
private theorem w1469_0008_piece66 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 66=true := by decide +kernel
private theorem w1469_0008_piece67 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 67=true := by decide +kernel
private theorem w1469_0008_piece68 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 68=true := by decide +kernel
private theorem w1469_0008_piece69 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 69=true := by decide +kernel
private theorem w1469_0008_piece70 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 70=true := by decide +kernel
private theorem w1469_0008_piece71 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 71=true := by decide +kernel
private theorem w1469_0008 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1469_0008_piece64 w1469_0008_piece65) (join_windows (step := 12) (j := 33) w1469_0008_piece66 w1469_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1469_0008_piece68 w1469_0008_piece69) (join_windows (step := 12) (j := 35) w1469_0008_piece70 w1469_0008_piece71)))

private theorem w1469_0009_piece72 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 72=true := by decide +kernel
private theorem w1469_0009_piece73 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 73=true := by decide +kernel
private theorem w1469_0009_piece74 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 74=true := by decide +kernel
private theorem w1469_0009_piece75 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 75=true := by decide +kernel
private theorem w1469_0009_piece76 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 76=true := by decide +kernel
private theorem w1469_0009_piece77 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 77=true := by decide +kernel
private theorem w1469_0009_piece78 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 78=true := by decide +kernel
private theorem w1469_0009_piece79 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 79=true := by decide +kernel
private theorem w1469_0009 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1469_0009_piece72 w1469_0009_piece73) (join_windows (step := 12) (j := 37) w1469_0009_piece74 w1469_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1469_0009_piece76 w1469_0009_piece77) (join_windows (step := 12) (j := 39) w1469_0009_piece78 w1469_0009_piece79)))

private theorem w1469_0010_piece80 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 80=true := by decide +kernel
private theorem w1469_0010_piece81 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 81=true := by decide +kernel
private theorem w1469_0010_piece82 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 82=true := by decide +kernel
private theorem w1469_0010_piece83 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 83=true := by decide +kernel
private theorem w1469_0010_piece84 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 84=true := by decide +kernel
private theorem w1469_0010_piece85 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 85=true := by decide +kernel
private theorem w1469_0010_piece86 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 86=true := by decide +kernel
private theorem w1469_0010_piece87 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 87=true := by decide +kernel
private theorem w1469_0010 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1469_0010_piece80 w1469_0010_piece81) (join_windows (step := 12) (j := 41) w1469_0010_piece82 w1469_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1469_0010_piece84 w1469_0010_piece85) (join_windows (step := 12) (j := 43) w1469_0010_piece86 w1469_0010_piece87)))

private theorem w1469_0011_piece88 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 88=true := by decide +kernel
private theorem w1469_0011_piece89 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 89=true := by decide +kernel
private theorem w1469_0011_piece90 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 90=true := by decide +kernel
private theorem w1469_0011_piece91 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 91=true := by decide +kernel
private theorem w1469_0011_piece92 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 92=true := by decide +kernel
private theorem w1469_0011_piece93 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 93=true := by decide +kernel
private theorem w1469_0011_piece94 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 94=true := by decide +kernel
private theorem w1469_0011_piece95 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 95=true := by decide +kernel
private theorem w1469_0011 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1469_0011_piece88 w1469_0011_piece89) (join_windows (step := 12) (j := 45) w1469_0011_piece90 w1469_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1469_0011_piece92 w1469_0011_piece93) (join_windows (step := 12) (j := 47) w1469_0011_piece94 w1469_0011_piece95)))

private theorem w1469_0012_piece96 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 96=true := by decide +kernel
private theorem w1469_0012_piece97 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 97=true := by decide +kernel
private theorem w1469_0012_piece98 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 98=true := by decide +kernel
private theorem w1469_0012_piece99 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 99=true := by decide +kernel
private theorem w1469_0012_piece100 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 100=true := by decide +kernel
private theorem w1469_0012_piece101 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 101=true := by decide +kernel
private theorem w1469_0012_piece102 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 102=true := by decide +kernel
private theorem w1469_0012_piece103 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 103=true := by decide +kernel
private theorem w1469_0012 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1469_0012_piece96 w1469_0012_piece97) (join_windows (step := 12) (j := 49) w1469_0012_piece98 w1469_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1469_0012_piece100 w1469_0012_piece101) (join_windows (step := 12) (j := 51) w1469_0012_piece102 w1469_0012_piece103)))

private theorem w1469_0013_piece104 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 104=true := by decide +kernel
private theorem w1469_0013_piece105 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 105=true := by decide +kernel
private theorem w1469_0013_piece106 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 106=true := by decide +kernel
private theorem w1469_0013_piece107 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 107=true := by decide +kernel
private theorem w1469_0013_piece108 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 108=true := by decide +kernel
private theorem w1469_0013_piece109 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 109=true := by decide +kernel
private theorem w1469_0013_piece110 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 110=true := by decide +kernel
private theorem w1469_0013_piece111 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 12 111=true := by decide +kernel
private theorem w1469_0013 : Machine.window 12 0 Numbers.base1469 PriceData.ledger1469 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1469_0013_piece104 w1469_0013_piece105) (join_windows (step := 12) (j := 53) w1469_0013_piece106 w1469_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1469_0013_piece108 w1469_0013_piece109) (join_windows (step := 12) (j := 55) w1469_0013_piece110 w1469_0013_piece111)))

theorem batch1469_0000 : Machine.batch 12 0 Numbers.base1469 PriceData.ledger1469 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1469_0000) w1469_0001) w1469_0002) w1469_0003) w1469_0004) w1469_0005) w1469_0006) w1469_0007) w1469_0008) w1469_0009) w1469_0010) w1469_0011) w1469_0012) w1469_0013)

private theorem w1438_0000_piece0 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 0=true := by decide +kernel
private theorem w1438_0000_piece1 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 1=true := by decide +kernel
private theorem w1438_0000_piece2 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 2=true := by decide +kernel
private theorem w1438_0000_piece3 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 3=true := by decide +kernel
private theorem w1438_0000_piece4 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 4=true := by decide +kernel
private theorem w1438_0000_piece5 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 5=true := by decide +kernel
private theorem w1438_0000_piece6 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 6=true := by decide +kernel
private theorem w1438_0000_piece7 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 7=true := by decide +kernel
private theorem w1438_0000 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w1438_0000_piece0 w1438_0000_piece1) (join_windows (step := 12) (j := 1) w1438_0000_piece2 w1438_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w1438_0000_piece4 w1438_0000_piece5) (join_windows (step := 12) (j := 3) w1438_0000_piece6 w1438_0000_piece7)))

private theorem w1438_0001_piece8 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 8=true := by decide +kernel
private theorem w1438_0001_piece9 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 9=true := by decide +kernel
private theorem w1438_0001_piece10 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 10=true := by decide +kernel
private theorem w1438_0001_piece11 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 11=true := by decide +kernel
private theorem w1438_0001_piece12 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 12=true := by decide +kernel
private theorem w1438_0001_piece13 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 13=true := by decide +kernel
private theorem w1438_0001_piece14 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 14=true := by decide +kernel
private theorem w1438_0001_piece15 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 15=true := by decide +kernel
private theorem w1438_0001 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w1438_0001_piece8 w1438_0001_piece9) (join_windows (step := 12) (j := 5) w1438_0001_piece10 w1438_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w1438_0001_piece12 w1438_0001_piece13) (join_windows (step := 12) (j := 7) w1438_0001_piece14 w1438_0001_piece15)))

private theorem w1438_0002_piece16 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 16=true := by decide +kernel
private theorem w1438_0002_piece17 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 17=true := by decide +kernel
private theorem w1438_0002_piece18 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 18=true := by decide +kernel
private theorem w1438_0002_piece19 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 19=true := by decide +kernel
private theorem w1438_0002_piece20 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 20=true := by decide +kernel
private theorem w1438_0002_piece21 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 21=true := by decide +kernel
private theorem w1438_0002_piece22 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 22=true := by decide +kernel
private theorem w1438_0002_piece23 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 23=true := by decide +kernel
private theorem w1438_0002 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w1438_0002_piece16 w1438_0002_piece17) (join_windows (step := 12) (j := 9) w1438_0002_piece18 w1438_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w1438_0002_piece20 w1438_0002_piece21) (join_windows (step := 12) (j := 11) w1438_0002_piece22 w1438_0002_piece23)))

private theorem w1438_0003_piece24 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 24=true := by decide +kernel
private theorem w1438_0003_piece25 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 25=true := by decide +kernel
private theorem w1438_0003_piece26 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 26=true := by decide +kernel
private theorem w1438_0003_piece27 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 27=true := by decide +kernel
private theorem w1438_0003_piece28 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 28=true := by decide +kernel
private theorem w1438_0003_piece29 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 29=true := by decide +kernel
private theorem w1438_0003_piece30 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 30=true := by decide +kernel
private theorem w1438_0003_piece31 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 31=true := by decide +kernel
private theorem w1438_0003 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w1438_0003_piece24 w1438_0003_piece25) (join_windows (step := 12) (j := 13) w1438_0003_piece26 w1438_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w1438_0003_piece28 w1438_0003_piece29) (join_windows (step := 12) (j := 15) w1438_0003_piece30 w1438_0003_piece31)))

private theorem w1438_0004_piece32 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 32=true := by decide +kernel
private theorem w1438_0004_piece33 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 33=true := by decide +kernel
private theorem w1438_0004_piece34 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 34=true := by decide +kernel
private theorem w1438_0004_piece35 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 35=true := by decide +kernel
private theorem w1438_0004_piece36 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 36=true := by decide +kernel
private theorem w1438_0004_piece37 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 37=true := by decide +kernel
private theorem w1438_0004_piece38 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 38=true := by decide +kernel
private theorem w1438_0004_piece39 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 39=true := by decide +kernel
private theorem w1438_0004 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w1438_0004_piece32 w1438_0004_piece33) (join_windows (step := 12) (j := 17) w1438_0004_piece34 w1438_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w1438_0004_piece36 w1438_0004_piece37) (join_windows (step := 12) (j := 19) w1438_0004_piece38 w1438_0004_piece39)))

private theorem w1438_0005_piece40 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 40=true := by decide +kernel
private theorem w1438_0005_piece41 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 41=true := by decide +kernel
private theorem w1438_0005_piece42 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 42=true := by decide +kernel
private theorem w1438_0005_piece43 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 43=true := by decide +kernel
private theorem w1438_0005_piece44 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 44=true := by decide +kernel
private theorem w1438_0005_piece45 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 45=true := by decide +kernel
private theorem w1438_0005_piece46 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 46=true := by decide +kernel
private theorem w1438_0005_piece47 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 47=true := by decide +kernel
private theorem w1438_0005 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w1438_0005_piece40 w1438_0005_piece41) (join_windows (step := 12) (j := 21) w1438_0005_piece42 w1438_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w1438_0005_piece44 w1438_0005_piece45) (join_windows (step := 12) (j := 23) w1438_0005_piece46 w1438_0005_piece47)))

private theorem w1438_0006_piece48 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 48=true := by decide +kernel
private theorem w1438_0006_piece49 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 49=true := by decide +kernel
private theorem w1438_0006_piece50 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 50=true := by decide +kernel
private theorem w1438_0006_piece51 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 51=true := by decide +kernel
private theorem w1438_0006_piece52 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 52=true := by decide +kernel
private theorem w1438_0006_piece53 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 53=true := by decide +kernel
private theorem w1438_0006_piece54 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 54=true := by decide +kernel
private theorem w1438_0006_piece55 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 55=true := by decide +kernel
private theorem w1438_0006 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w1438_0006_piece48 w1438_0006_piece49) (join_windows (step := 12) (j := 25) w1438_0006_piece50 w1438_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w1438_0006_piece52 w1438_0006_piece53) (join_windows (step := 12) (j := 27) w1438_0006_piece54 w1438_0006_piece55)))

private theorem w1438_0007_piece56 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 56=true := by decide +kernel
private theorem w1438_0007_piece57 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 57=true := by decide +kernel
private theorem w1438_0007_piece58 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 58=true := by decide +kernel
private theorem w1438_0007_piece59 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 59=true := by decide +kernel
private theorem w1438_0007_piece60 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 60=true := by decide +kernel
private theorem w1438_0007_piece61 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 61=true := by decide +kernel
private theorem w1438_0007_piece62 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 62=true := by decide +kernel
private theorem w1438_0007_piece63 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 63=true := by decide +kernel
private theorem w1438_0007 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w1438_0007_piece56 w1438_0007_piece57) (join_windows (step := 12) (j := 29) w1438_0007_piece58 w1438_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w1438_0007_piece60 w1438_0007_piece61) (join_windows (step := 12) (j := 31) w1438_0007_piece62 w1438_0007_piece63)))

private theorem w1438_0008_piece64 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 64=true := by decide +kernel
private theorem w1438_0008_piece65 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 65=true := by decide +kernel
private theorem w1438_0008_piece66 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 66=true := by decide +kernel
private theorem w1438_0008_piece67 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 67=true := by decide +kernel
private theorem w1438_0008_piece68 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 68=true := by decide +kernel
private theorem w1438_0008_piece69 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 69=true := by decide +kernel
private theorem w1438_0008_piece70 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 70=true := by decide +kernel
private theorem w1438_0008_piece71 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 71=true := by decide +kernel
private theorem w1438_0008 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w1438_0008_piece64 w1438_0008_piece65) (join_windows (step := 12) (j := 33) w1438_0008_piece66 w1438_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w1438_0008_piece68 w1438_0008_piece69) (join_windows (step := 12) (j := 35) w1438_0008_piece70 w1438_0008_piece71)))

private theorem w1438_0009_piece72 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 72=true := by decide +kernel
private theorem w1438_0009_piece73 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 73=true := by decide +kernel
private theorem w1438_0009_piece74 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 74=true := by decide +kernel
private theorem w1438_0009_piece75 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 75=true := by decide +kernel
private theorem w1438_0009_piece76 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 76=true := by decide +kernel
private theorem w1438_0009_piece77 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 77=true := by decide +kernel
private theorem w1438_0009_piece78 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 78=true := by decide +kernel
private theorem w1438_0009_piece79 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 79=true := by decide +kernel
private theorem w1438_0009 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w1438_0009_piece72 w1438_0009_piece73) (join_windows (step := 12) (j := 37) w1438_0009_piece74 w1438_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w1438_0009_piece76 w1438_0009_piece77) (join_windows (step := 12) (j := 39) w1438_0009_piece78 w1438_0009_piece79)))

private theorem w1438_0010_piece80 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 80=true := by decide +kernel
private theorem w1438_0010_piece81 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 81=true := by decide +kernel
private theorem w1438_0010_piece82 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 82=true := by decide +kernel
private theorem w1438_0010_piece83 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 83=true := by decide +kernel
private theorem w1438_0010_piece84 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 84=true := by decide +kernel
private theorem w1438_0010_piece85 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 85=true := by decide +kernel
private theorem w1438_0010_piece86 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 86=true := by decide +kernel
private theorem w1438_0010_piece87 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 87=true := by decide +kernel
private theorem w1438_0010 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w1438_0010_piece80 w1438_0010_piece81) (join_windows (step := 12) (j := 41) w1438_0010_piece82 w1438_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w1438_0010_piece84 w1438_0010_piece85) (join_windows (step := 12) (j := 43) w1438_0010_piece86 w1438_0010_piece87)))

private theorem w1438_0011_piece88 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 88=true := by decide +kernel
private theorem w1438_0011_piece89 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 89=true := by decide +kernel
private theorem w1438_0011_piece90 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 90=true := by decide +kernel
private theorem w1438_0011_piece91 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 91=true := by decide +kernel
private theorem w1438_0011_piece92 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 92=true := by decide +kernel
private theorem w1438_0011_piece93 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 93=true := by decide +kernel
private theorem w1438_0011_piece94 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 94=true := by decide +kernel
private theorem w1438_0011_piece95 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 95=true := by decide +kernel
private theorem w1438_0011 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w1438_0011_piece88 w1438_0011_piece89) (join_windows (step := 12) (j := 45) w1438_0011_piece90 w1438_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w1438_0011_piece92 w1438_0011_piece93) (join_windows (step := 12) (j := 47) w1438_0011_piece94 w1438_0011_piece95)))

private theorem w1438_0012_piece96 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 96=true := by decide +kernel
private theorem w1438_0012_piece97 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 97=true := by decide +kernel
private theorem w1438_0012_piece98 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 98=true := by decide +kernel
private theorem w1438_0012_piece99 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 99=true := by decide +kernel
private theorem w1438_0012_piece100 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 100=true := by decide +kernel
private theorem w1438_0012_piece101 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 101=true := by decide +kernel
private theorem w1438_0012_piece102 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 102=true := by decide +kernel
private theorem w1438_0012_piece103 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 103=true := by decide +kernel
private theorem w1438_0012 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w1438_0012_piece96 w1438_0012_piece97) (join_windows (step := 12) (j := 49) w1438_0012_piece98 w1438_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w1438_0012_piece100 w1438_0012_piece101) (join_windows (step := 12) (j := 51) w1438_0012_piece102 w1438_0012_piece103)))

private theorem w1438_0013_piece104 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 104=true := by decide +kernel
private theorem w1438_0013_piece105 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 105=true := by decide +kernel
private theorem w1438_0013_piece106 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 106=true := by decide +kernel
private theorem w1438_0013_piece107 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 107=true := by decide +kernel
private theorem w1438_0013_piece108 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 108=true := by decide +kernel
private theorem w1438_0013_piece109 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 109=true := by decide +kernel
private theorem w1438_0013_piece110 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 110=true := by decide +kernel
private theorem w1438_0013_piece111 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 12 111=true := by decide +kernel
private theorem w1438_0013 : Machine.window 12 0 Numbers.base1438 PriceData.ledger1438 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w1438_0013_piece104 w1438_0013_piece105) (join_windows (step := 12) (j := 53) w1438_0013_piece106 w1438_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w1438_0013_piece108 w1438_0013_piece109) (join_windows (step := 12) (j := 55) w1438_0013_piece110 w1438_0013_piece111)))

theorem batch1438_0000 : Machine.batch 12 0 Numbers.base1438 PriceData.ledger1438 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1438_0000) w1438_0001) w1438_0002) w1438_0003) w1438_0004) w1438_0005) w1438_0006) w1438_0007) w1438_0008) w1438_0009) w1438_0010) w1438_0011) w1438_0012) w1438_0013)

private theorem w1434_0000_piece0 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 0=true := by decide +kernel
private theorem w1434_0000_piece1 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 1=true := by decide +kernel
private theorem w1434_0000_piece2 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 2=true := by decide +kernel
private theorem w1434_0000_piece3 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 3=true := by decide +kernel
private theorem w1434_0000 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w1434_0000_piece0 w1434_0000_piece1) (join_windows (step := 24) (j := 1) w1434_0000_piece2 w1434_0000_piece3))

private theorem w1434_0001_piece4 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 4=true := by decide +kernel
private theorem w1434_0001_piece5 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 5=true := by decide +kernel
private theorem w1434_0001_piece6 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 6=true := by decide +kernel
private theorem w1434_0001_piece7 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 7=true := by decide +kernel
private theorem w1434_0001 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w1434_0001_piece4 w1434_0001_piece5) (join_windows (step := 24) (j := 3) w1434_0001_piece6 w1434_0001_piece7))

private theorem w1434_0002_piece8 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 8=true := by decide +kernel
private theorem w1434_0002_piece9 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 9=true := by decide +kernel
private theorem w1434_0002_piece10 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 10=true := by decide +kernel
private theorem w1434_0002_piece11 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 11=true := by decide +kernel
private theorem w1434_0002 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w1434_0002_piece8 w1434_0002_piece9) (join_windows (step := 24) (j := 5) w1434_0002_piece10 w1434_0002_piece11))

private theorem w1434_0003_piece12 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 12=true := by decide +kernel
private theorem w1434_0003_piece13 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 13=true := by decide +kernel
private theorem w1434_0003_piece14 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 14=true := by decide +kernel
private theorem w1434_0003_piece15 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 15=true := by decide +kernel
private theorem w1434_0003 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w1434_0003_piece12 w1434_0003_piece13) (join_windows (step := 24) (j := 7) w1434_0003_piece14 w1434_0003_piece15))

private theorem w1434_0004_piece16 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 16=true := by decide +kernel
private theorem w1434_0004_piece17 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 17=true := by decide +kernel
private theorem w1434_0004_piece18 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 18=true := by decide +kernel
private theorem w1434_0004_piece19 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 19=true := by decide +kernel
private theorem w1434_0004 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w1434_0004_piece16 w1434_0004_piece17) (join_windows (step := 24) (j := 9) w1434_0004_piece18 w1434_0004_piece19))

private theorem w1434_0005_piece20 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 20=true := by decide +kernel
private theorem w1434_0005_piece21 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 21=true := by decide +kernel
private theorem w1434_0005_piece22 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 22=true := by decide +kernel
private theorem w1434_0005_piece23 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 23=true := by decide +kernel
private theorem w1434_0005 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w1434_0005_piece20 w1434_0005_piece21) (join_windows (step := 24) (j := 11) w1434_0005_piece22 w1434_0005_piece23))

private theorem w1434_0006_piece24 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 24=true := by decide +kernel
private theorem w1434_0006_piece25 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 25=true := by decide +kernel
private theorem w1434_0006_piece26 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 26=true := by decide +kernel
private theorem w1434_0006_piece27 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 27=true := by decide +kernel
private theorem w1434_0006 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w1434_0006_piece24 w1434_0006_piece25) (join_windows (step := 24) (j := 13) w1434_0006_piece26 w1434_0006_piece27))

private theorem w1434_0007_piece28 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 28=true := by decide +kernel
private theorem w1434_0007_piece29 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 29=true := by decide +kernel
private theorem w1434_0007_piece30 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 30=true := by decide +kernel
private theorem w1434_0007_piece31 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 31=true := by decide +kernel
private theorem w1434_0007 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w1434_0007_piece28 w1434_0007_piece29) (join_windows (step := 24) (j := 15) w1434_0007_piece30 w1434_0007_piece31))

private theorem w1434_0008_piece32 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 32=true := by decide +kernel
private theorem w1434_0008_piece33 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 33=true := by decide +kernel
private theorem w1434_0008_piece34 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 34=true := by decide +kernel
private theorem w1434_0008_piece35 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 35=true := by decide +kernel
private theorem w1434_0008 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w1434_0008_piece32 w1434_0008_piece33) (join_windows (step := 24) (j := 17) w1434_0008_piece34 w1434_0008_piece35))

private theorem w1434_0009_piece36 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 36=true := by decide +kernel
private theorem w1434_0009_piece37 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 37=true := by decide +kernel
private theorem w1434_0009_piece38 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 38=true := by decide +kernel
private theorem w1434_0009_piece39 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 39=true := by decide +kernel
private theorem w1434_0009 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w1434_0009_piece36 w1434_0009_piece37) (join_windows (step := 24) (j := 19) w1434_0009_piece38 w1434_0009_piece39))

private theorem w1434_0010_piece40 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 40=true := by decide +kernel
private theorem w1434_0010_piece41 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 41=true := by decide +kernel
private theorem w1434_0010_piece42 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 42=true := by decide +kernel
private theorem w1434_0010_piece43 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 43=true := by decide +kernel
private theorem w1434_0010 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w1434_0010_piece40 w1434_0010_piece41) (join_windows (step := 24) (j := 21) w1434_0010_piece42 w1434_0010_piece43))

private theorem w1434_0011_piece44 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 44=true := by decide +kernel
private theorem w1434_0011_piece45 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 45=true := by decide +kernel
private theorem w1434_0011_piece46 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 46=true := by decide +kernel
private theorem w1434_0011_piece47 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 47=true := by decide +kernel
private theorem w1434_0011 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w1434_0011_piece44 w1434_0011_piece45) (join_windows (step := 24) (j := 23) w1434_0011_piece46 w1434_0011_piece47))

private theorem w1434_0012_piece48 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 48=true := by decide +kernel
private theorem w1434_0012_piece49 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 49=true := by decide +kernel
private theorem w1434_0012_piece50 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 50=true := by decide +kernel
private theorem w1434_0012_piece51 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 51=true := by decide +kernel
private theorem w1434_0012 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w1434_0012_piece48 w1434_0012_piece49) (join_windows (step := 24) (j := 25) w1434_0012_piece50 w1434_0012_piece51))

private theorem w1434_0013_piece52 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 52=true := by decide +kernel
private theorem w1434_0013_piece53 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 53=true := by decide +kernel
private theorem w1434_0013_piece54 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 54=true := by decide +kernel
private theorem w1434_0013_piece55 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 55=true := by decide +kernel
private theorem w1434_0013 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w1434_0013_piece52 w1434_0013_piece53) (join_windows (step := 24) (j := 27) w1434_0013_piece54 w1434_0013_piece55))

private theorem w1434_0014_piece56 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 56=true := by decide +kernel
private theorem w1434_0014_piece57 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 57=true := by decide +kernel
private theorem w1434_0014_piece58 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 58=true := by decide +kernel
private theorem w1434_0014_piece59 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 59=true := by decide +kernel
private theorem w1434_0014 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w1434_0014_piece56 w1434_0014_piece57) (join_windows (step := 24) (j := 29) w1434_0014_piece58 w1434_0014_piece59))

private theorem w1434_0015_piece60 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 60=true := by decide +kernel
private theorem w1434_0015_piece61 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 61=true := by decide +kernel
private theorem w1434_0015_piece62 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 62=true := by decide +kernel
private theorem w1434_0015_piece63 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 63=true := by decide +kernel
private theorem w1434_0015 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w1434_0015_piece60 w1434_0015_piece61) (join_windows (step := 24) (j := 31) w1434_0015_piece62 w1434_0015_piece63))

private theorem w1434_0016_piece64 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 64=true := by decide +kernel
private theorem w1434_0016_piece65 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 65=true := by decide +kernel
private theorem w1434_0016_piece66 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 66=true := by decide +kernel
private theorem w1434_0016_piece67 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 24 67=true := by decide +kernel
private theorem w1434_0016 : Machine.window 11 0 Numbers.base1434 PriceData.ledger1434 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w1434_0016_piece64 w1434_0016_piece65) (join_windows (step := 24) (j := 33) w1434_0016_piece66 w1434_0016_piece67))

theorem batch1434_0000 : Machine.batch 11 0 Numbers.base1434 PriceData.ledger1434 96 0 17=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w1434_0000) w1434_0001) w1434_0002) w1434_0003) w1434_0004) w1434_0005) w1434_0006) w1434_0007) w1434_0008) w1434_0009) w1434_0010) w1434_0011) w1434_0012) w1434_0013) w1434_0014) w1434_0015) w1434_0016)

end Levine.BookPair.IntegerChecks
