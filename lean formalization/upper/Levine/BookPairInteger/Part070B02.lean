import Levine.BookPairNumbers.Part070
import Levine.BookPairPriceData.Part070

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

private theorem w8155_0000_piece0 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 0=true := by decide +kernel
private theorem w8155_0000_piece1 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 1=true := by decide +kernel
private theorem w8155_0000_piece2 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 2=true := by decide +kernel
private theorem w8155_0000_piece3 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 3=true := by decide +kernel
private theorem w8155_0000_piece4 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 4=true := by decide +kernel
private theorem w8155_0000_piece5 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 5=true := by decide +kernel
private theorem w8155_0000_piece6 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 6=true := by decide +kernel
private theorem w8155_0000_piece7 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 7=true := by decide +kernel
private theorem w8155_0000 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w8155_0000_piece0 w8155_0000_piece1) (join_windows (step := 12) (j := 1) w8155_0000_piece2 w8155_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w8155_0000_piece4 w8155_0000_piece5) (join_windows (step := 12) (j := 3) w8155_0000_piece6 w8155_0000_piece7)))

private theorem w8155_0001_piece8 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 8=true := by decide +kernel
private theorem w8155_0001_piece9 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 9=true := by decide +kernel
private theorem w8155_0001_piece10 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 10=true := by decide +kernel
private theorem w8155_0001_piece11 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 11=true := by decide +kernel
private theorem w8155_0001_piece12 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 12=true := by decide +kernel
private theorem w8155_0001_piece13 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 13=true := by decide +kernel
private theorem w8155_0001_piece14 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 14=true := by decide +kernel
private theorem w8155_0001_piece15 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 15=true := by decide +kernel
private theorem w8155_0001 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w8155_0001_piece8 w8155_0001_piece9) (join_windows (step := 12) (j := 5) w8155_0001_piece10 w8155_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w8155_0001_piece12 w8155_0001_piece13) (join_windows (step := 12) (j := 7) w8155_0001_piece14 w8155_0001_piece15)))

private theorem w8155_0002_piece16 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 16=true := by decide +kernel
private theorem w8155_0002_piece17 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 17=true := by decide +kernel
private theorem w8155_0002_piece18 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 18=true := by decide +kernel
private theorem w8155_0002_piece19 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 19=true := by decide +kernel
private theorem w8155_0002_piece20 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 20=true := by decide +kernel
private theorem w8155_0002_piece21 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 21=true := by decide +kernel
private theorem w8155_0002_piece22 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 22=true := by decide +kernel
private theorem w8155_0002_piece23 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 23=true := by decide +kernel
private theorem w8155_0002 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w8155_0002_piece16 w8155_0002_piece17) (join_windows (step := 12) (j := 9) w8155_0002_piece18 w8155_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w8155_0002_piece20 w8155_0002_piece21) (join_windows (step := 12) (j := 11) w8155_0002_piece22 w8155_0002_piece23)))

private theorem w8155_0003_piece24 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 24=true := by decide +kernel
private theorem w8155_0003_piece25 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 25=true := by decide +kernel
private theorem w8155_0003_piece26 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 26=true := by decide +kernel
private theorem w8155_0003_piece27 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 27=true := by decide +kernel
private theorem w8155_0003_piece28 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 28=true := by decide +kernel
private theorem w8155_0003_piece29 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 29=true := by decide +kernel
private theorem w8155_0003_piece30 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 30=true := by decide +kernel
private theorem w8155_0003_piece31 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 31=true := by decide +kernel
private theorem w8155_0003 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w8155_0003_piece24 w8155_0003_piece25) (join_windows (step := 12) (j := 13) w8155_0003_piece26 w8155_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w8155_0003_piece28 w8155_0003_piece29) (join_windows (step := 12) (j := 15) w8155_0003_piece30 w8155_0003_piece31)))

private theorem w8155_0004_piece32 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 32=true := by decide +kernel
private theorem w8155_0004_piece33 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 33=true := by decide +kernel
private theorem w8155_0004_piece34 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 34=true := by decide +kernel
private theorem w8155_0004_piece35 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 35=true := by decide +kernel
private theorem w8155_0004_piece36 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 36=true := by decide +kernel
private theorem w8155_0004_piece37 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 37=true := by decide +kernel
private theorem w8155_0004_piece38 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 38=true := by decide +kernel
private theorem w8155_0004_piece39 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 39=true := by decide +kernel
private theorem w8155_0004 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w8155_0004_piece32 w8155_0004_piece33) (join_windows (step := 12) (j := 17) w8155_0004_piece34 w8155_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w8155_0004_piece36 w8155_0004_piece37) (join_windows (step := 12) (j := 19) w8155_0004_piece38 w8155_0004_piece39)))

private theorem w8155_0005_piece40 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 40=true := by decide +kernel
private theorem w8155_0005_piece41 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 41=true := by decide +kernel
private theorem w8155_0005_piece42 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 42=true := by decide +kernel
private theorem w8155_0005_piece43 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 43=true := by decide +kernel
private theorem w8155_0005_piece44 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 44=true := by decide +kernel
private theorem w8155_0005_piece45 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 45=true := by decide +kernel
private theorem w8155_0005_piece46 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 46=true := by decide +kernel
private theorem w8155_0005_piece47 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 47=true := by decide +kernel
private theorem w8155_0005 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w8155_0005_piece40 w8155_0005_piece41) (join_windows (step := 12) (j := 21) w8155_0005_piece42 w8155_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w8155_0005_piece44 w8155_0005_piece45) (join_windows (step := 12) (j := 23) w8155_0005_piece46 w8155_0005_piece47)))

private theorem w8155_0006_piece48 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 48=true := by decide +kernel
private theorem w8155_0006_piece49 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 49=true := by decide +kernel
private theorem w8155_0006_piece50 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 50=true := by decide +kernel
private theorem w8155_0006_piece51 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 51=true := by decide +kernel
private theorem w8155_0006_piece52 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 52=true := by decide +kernel
private theorem w8155_0006_piece53 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 53=true := by decide +kernel
private theorem w8155_0006_piece54 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 54=true := by decide +kernel
private theorem w8155_0006_piece55 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 55=true := by decide +kernel
private theorem w8155_0006 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w8155_0006_piece48 w8155_0006_piece49) (join_windows (step := 12) (j := 25) w8155_0006_piece50 w8155_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w8155_0006_piece52 w8155_0006_piece53) (join_windows (step := 12) (j := 27) w8155_0006_piece54 w8155_0006_piece55)))

private theorem w8155_0007_piece56 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 56=true := by decide +kernel
private theorem w8155_0007_piece57 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 57=true := by decide +kernel
private theorem w8155_0007_piece58 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 58=true := by decide +kernel
private theorem w8155_0007_piece59 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 59=true := by decide +kernel
private theorem w8155_0007_piece60 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 60=true := by decide +kernel
private theorem w8155_0007_piece61 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 61=true := by decide +kernel
private theorem w8155_0007_piece62 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 62=true := by decide +kernel
private theorem w8155_0007_piece63 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 63=true := by decide +kernel
private theorem w8155_0007 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w8155_0007_piece56 w8155_0007_piece57) (join_windows (step := 12) (j := 29) w8155_0007_piece58 w8155_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w8155_0007_piece60 w8155_0007_piece61) (join_windows (step := 12) (j := 31) w8155_0007_piece62 w8155_0007_piece63)))

private theorem w8155_0008_piece64 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 64=true := by decide +kernel
private theorem w8155_0008_piece65 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 65=true := by decide +kernel
private theorem w8155_0008_piece66 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 66=true := by decide +kernel
private theorem w8155_0008_piece67 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 67=true := by decide +kernel
private theorem w8155_0008_piece68 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 68=true := by decide +kernel
private theorem w8155_0008_piece69 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 69=true := by decide +kernel
private theorem w8155_0008_piece70 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 70=true := by decide +kernel
private theorem w8155_0008_piece71 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 71=true := by decide +kernel
private theorem w8155_0008 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w8155_0008_piece64 w8155_0008_piece65) (join_windows (step := 12) (j := 33) w8155_0008_piece66 w8155_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w8155_0008_piece68 w8155_0008_piece69) (join_windows (step := 12) (j := 35) w8155_0008_piece70 w8155_0008_piece71)))

private theorem w8155_0009_piece72 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 72=true := by decide +kernel
private theorem w8155_0009_piece73 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 73=true := by decide +kernel
private theorem w8155_0009_piece74 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 74=true := by decide +kernel
private theorem w8155_0009_piece75 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 75=true := by decide +kernel
private theorem w8155_0009_piece76 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 76=true := by decide +kernel
private theorem w8155_0009_piece77 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 77=true := by decide +kernel
private theorem w8155_0009_piece78 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 78=true := by decide +kernel
private theorem w8155_0009_piece79 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 79=true := by decide +kernel
private theorem w8155_0009 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w8155_0009_piece72 w8155_0009_piece73) (join_windows (step := 12) (j := 37) w8155_0009_piece74 w8155_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w8155_0009_piece76 w8155_0009_piece77) (join_windows (step := 12) (j := 39) w8155_0009_piece78 w8155_0009_piece79)))

private theorem w8155_0010_piece80 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 80=true := by decide +kernel
private theorem w8155_0010_piece81 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 81=true := by decide +kernel
private theorem w8155_0010_piece82 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 82=true := by decide +kernel
private theorem w8155_0010_piece83 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 83=true := by decide +kernel
private theorem w8155_0010_piece84 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 84=true := by decide +kernel
private theorem w8155_0010_piece85 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 85=true := by decide +kernel
private theorem w8155_0010_piece86 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 86=true := by decide +kernel
private theorem w8155_0010_piece87 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 87=true := by decide +kernel
private theorem w8155_0010 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w8155_0010_piece80 w8155_0010_piece81) (join_windows (step := 12) (j := 41) w8155_0010_piece82 w8155_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w8155_0010_piece84 w8155_0010_piece85) (join_windows (step := 12) (j := 43) w8155_0010_piece86 w8155_0010_piece87)))

private theorem w8155_0011_piece88 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 88=true := by decide +kernel
private theorem w8155_0011_piece89 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 89=true := by decide +kernel
private theorem w8155_0011_piece90 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 90=true := by decide +kernel
private theorem w8155_0011_piece91 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 91=true := by decide +kernel
private theorem w8155_0011_piece92 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 92=true := by decide +kernel
private theorem w8155_0011_piece93 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 93=true := by decide +kernel
private theorem w8155_0011_piece94 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 94=true := by decide +kernel
private theorem w8155_0011_piece95 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 95=true := by decide +kernel
private theorem w8155_0011 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w8155_0011_piece88 w8155_0011_piece89) (join_windows (step := 12) (j := 45) w8155_0011_piece90 w8155_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w8155_0011_piece92 w8155_0011_piece93) (join_windows (step := 12) (j := 47) w8155_0011_piece94 w8155_0011_piece95)))

private theorem w8155_0012_piece96 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 96=true := by decide +kernel
private theorem w8155_0012_piece97 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 97=true := by decide +kernel
private theorem w8155_0012_piece98 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 98=true := by decide +kernel
private theorem w8155_0012_piece99 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 99=true := by decide +kernel
private theorem w8155_0012_piece100 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 100=true := by decide +kernel
private theorem w8155_0012_piece101 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 101=true := by decide +kernel
private theorem w8155_0012_piece102 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 102=true := by decide +kernel
private theorem w8155_0012_piece103 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 103=true := by decide +kernel
private theorem w8155_0012 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w8155_0012_piece96 w8155_0012_piece97) (join_windows (step := 12) (j := 49) w8155_0012_piece98 w8155_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w8155_0012_piece100 w8155_0012_piece101) (join_windows (step := 12) (j := 51) w8155_0012_piece102 w8155_0012_piece103)))

private theorem w8155_0013_piece104 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 104=true := by decide +kernel
private theorem w8155_0013_piece105 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 105=true := by decide +kernel
private theorem w8155_0013_piece106 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 106=true := by decide +kernel
private theorem w8155_0013_piece107 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 107=true := by decide +kernel
private theorem w8155_0013_piece108 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 108=true := by decide +kernel
private theorem w8155_0013_piece109 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 109=true := by decide +kernel
private theorem w8155_0013_piece110 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 110=true := by decide +kernel
private theorem w8155_0013_piece111 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 12 111=true := by decide +kernel
private theorem w8155_0013 : Machine.window 12 1 Numbers.base8155 PriceData.ledger8155 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w8155_0013_piece104 w8155_0013_piece105) (join_windows (step := 12) (j := 53) w8155_0013_piece106 w8155_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w8155_0013_piece108 w8155_0013_piece109) (join_windows (step := 12) (j := 55) w8155_0013_piece110 w8155_0013_piece111)))

theorem batch8155_0000 : Machine.batch 12 1 Numbers.base8155 PriceData.ledger8155 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8155_0000) w8155_0001) w8155_0002) w8155_0003) w8155_0004) w8155_0005) w8155_0006) w8155_0007) w8155_0008) w8155_0009) w8155_0010) w8155_0011) w8155_0012) w8155_0013)

private theorem w8158_0000_piece0 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 0=true := by decide +kernel
private theorem w8158_0000_piece1 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 1=true := by decide +kernel
private theorem w8158_0000_piece2 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 2=true := by decide +kernel
private theorem w8158_0000_piece3 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 3=true := by decide +kernel
private theorem w8158_0000_piece4 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 4=true := by decide +kernel
private theorem w8158_0000_piece5 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 5=true := by decide +kernel
private theorem w8158_0000_piece6 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 6=true := by decide +kernel
private theorem w8158_0000_piece7 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 7=true := by decide +kernel
private theorem w8158_0000 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) (join_windows (step := 12) (j := 0) w8158_0000_piece0 w8158_0000_piece1) (join_windows (step := 12) (j := 1) w8158_0000_piece2 w8158_0000_piece3)) (join_windows (step := 24) (j := 1) (join_windows (step := 12) (j := 2) w8158_0000_piece4 w8158_0000_piece5) (join_windows (step := 12) (j := 3) w8158_0000_piece6 w8158_0000_piece7)))

private theorem w8158_0001_piece8 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 8=true := by decide +kernel
private theorem w8158_0001_piece9 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 9=true := by decide +kernel
private theorem w8158_0001_piece10 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 10=true := by decide +kernel
private theorem w8158_0001_piece11 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 11=true := by decide +kernel
private theorem w8158_0001_piece12 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 12=true := by decide +kernel
private theorem w8158_0001_piece13 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 13=true := by decide +kernel
private theorem w8158_0001_piece14 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 14=true := by decide +kernel
private theorem w8158_0001_piece15 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 15=true := by decide +kernel
private theorem w8158_0001 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) (join_windows (step := 12) (j := 4) w8158_0001_piece8 w8158_0001_piece9) (join_windows (step := 12) (j := 5) w8158_0001_piece10 w8158_0001_piece11)) (join_windows (step := 24) (j := 3) (join_windows (step := 12) (j := 6) w8158_0001_piece12 w8158_0001_piece13) (join_windows (step := 12) (j := 7) w8158_0001_piece14 w8158_0001_piece15)))

private theorem w8158_0002_piece16 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 16=true := by decide +kernel
private theorem w8158_0002_piece17 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 17=true := by decide +kernel
private theorem w8158_0002_piece18 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 18=true := by decide +kernel
private theorem w8158_0002_piece19 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 19=true := by decide +kernel
private theorem w8158_0002_piece20 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 20=true := by decide +kernel
private theorem w8158_0002_piece21 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 21=true := by decide +kernel
private theorem w8158_0002_piece22 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 22=true := by decide +kernel
private theorem w8158_0002_piece23 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 23=true := by decide +kernel
private theorem w8158_0002 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) (join_windows (step := 12) (j := 8) w8158_0002_piece16 w8158_0002_piece17) (join_windows (step := 12) (j := 9) w8158_0002_piece18 w8158_0002_piece19)) (join_windows (step := 24) (j := 5) (join_windows (step := 12) (j := 10) w8158_0002_piece20 w8158_0002_piece21) (join_windows (step := 12) (j := 11) w8158_0002_piece22 w8158_0002_piece23)))

private theorem w8158_0003_piece24 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 24=true := by decide +kernel
private theorem w8158_0003_piece25 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 25=true := by decide +kernel
private theorem w8158_0003_piece26 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 26=true := by decide +kernel
private theorem w8158_0003_piece27 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 27=true := by decide +kernel
private theorem w8158_0003_piece28 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 28=true := by decide +kernel
private theorem w8158_0003_piece29 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 29=true := by decide +kernel
private theorem w8158_0003_piece30 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 30=true := by decide +kernel
private theorem w8158_0003_piece31 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 31=true := by decide +kernel
private theorem w8158_0003 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) (join_windows (step := 12) (j := 12) w8158_0003_piece24 w8158_0003_piece25) (join_windows (step := 12) (j := 13) w8158_0003_piece26 w8158_0003_piece27)) (join_windows (step := 24) (j := 7) (join_windows (step := 12) (j := 14) w8158_0003_piece28 w8158_0003_piece29) (join_windows (step := 12) (j := 15) w8158_0003_piece30 w8158_0003_piece31)))

private theorem w8158_0004_piece32 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 32=true := by decide +kernel
private theorem w8158_0004_piece33 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 33=true := by decide +kernel
private theorem w8158_0004_piece34 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 34=true := by decide +kernel
private theorem w8158_0004_piece35 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 35=true := by decide +kernel
private theorem w8158_0004_piece36 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 36=true := by decide +kernel
private theorem w8158_0004_piece37 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 37=true := by decide +kernel
private theorem w8158_0004_piece38 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 38=true := by decide +kernel
private theorem w8158_0004_piece39 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 39=true := by decide +kernel
private theorem w8158_0004 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) (join_windows (step := 12) (j := 16) w8158_0004_piece32 w8158_0004_piece33) (join_windows (step := 12) (j := 17) w8158_0004_piece34 w8158_0004_piece35)) (join_windows (step := 24) (j := 9) (join_windows (step := 12) (j := 18) w8158_0004_piece36 w8158_0004_piece37) (join_windows (step := 12) (j := 19) w8158_0004_piece38 w8158_0004_piece39)))

private theorem w8158_0005_piece40 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 40=true := by decide +kernel
private theorem w8158_0005_piece41 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 41=true := by decide +kernel
private theorem w8158_0005_piece42 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 42=true := by decide +kernel
private theorem w8158_0005_piece43 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 43=true := by decide +kernel
private theorem w8158_0005_piece44 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 44=true := by decide +kernel
private theorem w8158_0005_piece45 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 45=true := by decide +kernel
private theorem w8158_0005_piece46 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 46=true := by decide +kernel
private theorem w8158_0005_piece47 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 47=true := by decide +kernel
private theorem w8158_0005 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) (join_windows (step := 12) (j := 20) w8158_0005_piece40 w8158_0005_piece41) (join_windows (step := 12) (j := 21) w8158_0005_piece42 w8158_0005_piece43)) (join_windows (step := 24) (j := 11) (join_windows (step := 12) (j := 22) w8158_0005_piece44 w8158_0005_piece45) (join_windows (step := 12) (j := 23) w8158_0005_piece46 w8158_0005_piece47)))

private theorem w8158_0006_piece48 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 48=true := by decide +kernel
private theorem w8158_0006_piece49 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 49=true := by decide +kernel
private theorem w8158_0006_piece50 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 50=true := by decide +kernel
private theorem w8158_0006_piece51 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 51=true := by decide +kernel
private theorem w8158_0006_piece52 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 52=true := by decide +kernel
private theorem w8158_0006_piece53 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 53=true := by decide +kernel
private theorem w8158_0006_piece54 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 54=true := by decide +kernel
private theorem w8158_0006_piece55 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 55=true := by decide +kernel
private theorem w8158_0006 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) (join_windows (step := 12) (j := 24) w8158_0006_piece48 w8158_0006_piece49) (join_windows (step := 12) (j := 25) w8158_0006_piece50 w8158_0006_piece51)) (join_windows (step := 24) (j := 13) (join_windows (step := 12) (j := 26) w8158_0006_piece52 w8158_0006_piece53) (join_windows (step := 12) (j := 27) w8158_0006_piece54 w8158_0006_piece55)))

private theorem w8158_0007_piece56 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 56=true := by decide +kernel
private theorem w8158_0007_piece57 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 57=true := by decide +kernel
private theorem w8158_0007_piece58 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 58=true := by decide +kernel
private theorem w8158_0007_piece59 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 59=true := by decide +kernel
private theorem w8158_0007_piece60 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 60=true := by decide +kernel
private theorem w8158_0007_piece61 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 61=true := by decide +kernel
private theorem w8158_0007_piece62 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 62=true := by decide +kernel
private theorem w8158_0007_piece63 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 63=true := by decide +kernel
private theorem w8158_0007 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) (join_windows (step := 12) (j := 28) w8158_0007_piece56 w8158_0007_piece57) (join_windows (step := 12) (j := 29) w8158_0007_piece58 w8158_0007_piece59)) (join_windows (step := 24) (j := 15) (join_windows (step := 12) (j := 30) w8158_0007_piece60 w8158_0007_piece61) (join_windows (step := 12) (j := 31) w8158_0007_piece62 w8158_0007_piece63)))

private theorem w8158_0008_piece64 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 64=true := by decide +kernel
private theorem w8158_0008_piece65 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 65=true := by decide +kernel
private theorem w8158_0008_piece66 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 66=true := by decide +kernel
private theorem w8158_0008_piece67 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 67=true := by decide +kernel
private theorem w8158_0008_piece68 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 68=true := by decide +kernel
private theorem w8158_0008_piece69 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 69=true := by decide +kernel
private theorem w8158_0008_piece70 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 70=true := by decide +kernel
private theorem w8158_0008_piece71 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 71=true := by decide +kernel
private theorem w8158_0008 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) (join_windows (step := 12) (j := 32) w8158_0008_piece64 w8158_0008_piece65) (join_windows (step := 12) (j := 33) w8158_0008_piece66 w8158_0008_piece67)) (join_windows (step := 24) (j := 17) (join_windows (step := 12) (j := 34) w8158_0008_piece68 w8158_0008_piece69) (join_windows (step := 12) (j := 35) w8158_0008_piece70 w8158_0008_piece71)))

private theorem w8158_0009_piece72 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 72=true := by decide +kernel
private theorem w8158_0009_piece73 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 73=true := by decide +kernel
private theorem w8158_0009_piece74 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 74=true := by decide +kernel
private theorem w8158_0009_piece75 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 75=true := by decide +kernel
private theorem w8158_0009_piece76 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 76=true := by decide +kernel
private theorem w8158_0009_piece77 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 77=true := by decide +kernel
private theorem w8158_0009_piece78 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 78=true := by decide +kernel
private theorem w8158_0009_piece79 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 79=true := by decide +kernel
private theorem w8158_0009 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) (join_windows (step := 12) (j := 36) w8158_0009_piece72 w8158_0009_piece73) (join_windows (step := 12) (j := 37) w8158_0009_piece74 w8158_0009_piece75)) (join_windows (step := 24) (j := 19) (join_windows (step := 12) (j := 38) w8158_0009_piece76 w8158_0009_piece77) (join_windows (step := 12) (j := 39) w8158_0009_piece78 w8158_0009_piece79)))

private theorem w8158_0010_piece80 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 80=true := by decide +kernel
private theorem w8158_0010_piece81 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 81=true := by decide +kernel
private theorem w8158_0010_piece82 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 82=true := by decide +kernel
private theorem w8158_0010_piece83 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 83=true := by decide +kernel
private theorem w8158_0010_piece84 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 84=true := by decide +kernel
private theorem w8158_0010_piece85 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 85=true := by decide +kernel
private theorem w8158_0010_piece86 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 86=true := by decide +kernel
private theorem w8158_0010_piece87 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 87=true := by decide +kernel
private theorem w8158_0010 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) (join_windows (step := 12) (j := 40) w8158_0010_piece80 w8158_0010_piece81) (join_windows (step := 12) (j := 41) w8158_0010_piece82 w8158_0010_piece83)) (join_windows (step := 24) (j := 21) (join_windows (step := 12) (j := 42) w8158_0010_piece84 w8158_0010_piece85) (join_windows (step := 12) (j := 43) w8158_0010_piece86 w8158_0010_piece87)))

private theorem w8158_0011_piece88 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 88=true := by decide +kernel
private theorem w8158_0011_piece89 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 89=true := by decide +kernel
private theorem w8158_0011_piece90 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 90=true := by decide +kernel
private theorem w8158_0011_piece91 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 91=true := by decide +kernel
private theorem w8158_0011_piece92 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 92=true := by decide +kernel
private theorem w8158_0011_piece93 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 93=true := by decide +kernel
private theorem w8158_0011_piece94 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 94=true := by decide +kernel
private theorem w8158_0011_piece95 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 95=true := by decide +kernel
private theorem w8158_0011 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) (join_windows (step := 12) (j := 44) w8158_0011_piece88 w8158_0011_piece89) (join_windows (step := 12) (j := 45) w8158_0011_piece90 w8158_0011_piece91)) (join_windows (step := 24) (j := 23) (join_windows (step := 12) (j := 46) w8158_0011_piece92 w8158_0011_piece93) (join_windows (step := 12) (j := 47) w8158_0011_piece94 w8158_0011_piece95)))

private theorem w8158_0012_piece96 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 96=true := by decide +kernel
private theorem w8158_0012_piece97 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 97=true := by decide +kernel
private theorem w8158_0012_piece98 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 98=true := by decide +kernel
private theorem w8158_0012_piece99 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 99=true := by decide +kernel
private theorem w8158_0012_piece100 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 100=true := by decide +kernel
private theorem w8158_0012_piece101 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 101=true := by decide +kernel
private theorem w8158_0012_piece102 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 102=true := by decide +kernel
private theorem w8158_0012_piece103 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 103=true := by decide +kernel
private theorem w8158_0012 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) (join_windows (step := 12) (j := 48) w8158_0012_piece96 w8158_0012_piece97) (join_windows (step := 12) (j := 49) w8158_0012_piece98 w8158_0012_piece99)) (join_windows (step := 24) (j := 25) (join_windows (step := 12) (j := 50) w8158_0012_piece100 w8158_0012_piece101) (join_windows (step := 12) (j := 51) w8158_0012_piece102 w8158_0012_piece103)))

private theorem w8158_0013_piece104 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 104=true := by decide +kernel
private theorem w8158_0013_piece105 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 105=true := by decide +kernel
private theorem w8158_0013_piece106 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 106=true := by decide +kernel
private theorem w8158_0013_piece107 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 107=true := by decide +kernel
private theorem w8158_0013_piece108 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 108=true := by decide +kernel
private theorem w8158_0013_piece109 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 109=true := by decide +kernel
private theorem w8158_0013_piece110 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 110=true := by decide +kernel
private theorem w8158_0013_piece111 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 12 111=true := by decide +kernel
private theorem w8158_0013 : Machine.window 12 1 Numbers.base8158 PriceData.ledger8158 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) (join_windows (step := 12) (j := 52) w8158_0013_piece104 w8158_0013_piece105) (join_windows (step := 12) (j := 53) w8158_0013_piece106 w8158_0013_piece107)) (join_windows (step := 24) (j := 27) (join_windows (step := 12) (j := 54) w8158_0013_piece108 w8158_0013_piece109) (join_windows (step := 12) (j := 55) w8158_0013_piece110 w8158_0013_piece111)))

theorem batch8158_0000 : Machine.batch 12 1 Numbers.base8158 PriceData.ledger8158 96 0 14=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8158_0000) w8158_0001) w8158_0002) w8158_0003) w8158_0004) w8158_0005) w8158_0006) w8158_0007) w8158_0008) w8158_0009) w8158_0010) w8158_0011) w8158_0012) w8158_0013)

private theorem w8148_0000_piece0 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 0=true := by decide +kernel
private theorem w8148_0000_piece1 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 1=true := by decide +kernel
private theorem w8148_0000_piece2 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 2=true := by decide +kernel
private theorem w8148_0000_piece3 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 3=true := by decide +kernel
private theorem w8148_0000 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 0=true :=
  (join_windows (step := 48) (j := 0) (join_windows (step := 24) (j := 0) w8148_0000_piece0 w8148_0000_piece1) (join_windows (step := 24) (j := 1) w8148_0000_piece2 w8148_0000_piece3))

private theorem w8148_0001_piece4 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 4=true := by decide +kernel
private theorem w8148_0001_piece5 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 5=true := by decide +kernel
private theorem w8148_0001_piece6 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 6=true := by decide +kernel
private theorem w8148_0001_piece7 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 7=true := by decide +kernel
private theorem w8148_0001 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 1=true :=
  (join_windows (step := 48) (j := 1) (join_windows (step := 24) (j := 2) w8148_0001_piece4 w8148_0001_piece5) (join_windows (step := 24) (j := 3) w8148_0001_piece6 w8148_0001_piece7))

private theorem w8148_0002_piece8 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 8=true := by decide +kernel
private theorem w8148_0002_piece9 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 9=true := by decide +kernel
private theorem w8148_0002_piece10 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 10=true := by decide +kernel
private theorem w8148_0002_piece11 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 11=true := by decide +kernel
private theorem w8148_0002 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 2=true :=
  (join_windows (step := 48) (j := 2) (join_windows (step := 24) (j := 4) w8148_0002_piece8 w8148_0002_piece9) (join_windows (step := 24) (j := 5) w8148_0002_piece10 w8148_0002_piece11))

private theorem w8148_0003_piece12 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 12=true := by decide +kernel
private theorem w8148_0003_piece13 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 13=true := by decide +kernel
private theorem w8148_0003_piece14 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 14=true := by decide +kernel
private theorem w8148_0003_piece15 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 15=true := by decide +kernel
private theorem w8148_0003 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 3=true :=
  (join_windows (step := 48) (j := 3) (join_windows (step := 24) (j := 6) w8148_0003_piece12 w8148_0003_piece13) (join_windows (step := 24) (j := 7) w8148_0003_piece14 w8148_0003_piece15))

private theorem w8148_0004_piece16 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 16=true := by decide +kernel
private theorem w8148_0004_piece17 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 17=true := by decide +kernel
private theorem w8148_0004_piece18 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 18=true := by decide +kernel
private theorem w8148_0004_piece19 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 19=true := by decide +kernel
private theorem w8148_0004 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 4=true :=
  (join_windows (step := 48) (j := 4) (join_windows (step := 24) (j := 8) w8148_0004_piece16 w8148_0004_piece17) (join_windows (step := 24) (j := 9) w8148_0004_piece18 w8148_0004_piece19))

private theorem w8148_0005_piece20 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 20=true := by decide +kernel
private theorem w8148_0005_piece21 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 21=true := by decide +kernel
private theorem w8148_0005_piece22 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 22=true := by decide +kernel
private theorem w8148_0005_piece23 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 23=true := by decide +kernel
private theorem w8148_0005 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 5=true :=
  (join_windows (step := 48) (j := 5) (join_windows (step := 24) (j := 10) w8148_0005_piece20 w8148_0005_piece21) (join_windows (step := 24) (j := 11) w8148_0005_piece22 w8148_0005_piece23))

private theorem w8148_0006_piece24 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 24=true := by decide +kernel
private theorem w8148_0006_piece25 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 25=true := by decide +kernel
private theorem w8148_0006_piece26 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 26=true := by decide +kernel
private theorem w8148_0006_piece27 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 27=true := by decide +kernel
private theorem w8148_0006 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 6=true :=
  (join_windows (step := 48) (j := 6) (join_windows (step := 24) (j := 12) w8148_0006_piece24 w8148_0006_piece25) (join_windows (step := 24) (j := 13) w8148_0006_piece26 w8148_0006_piece27))

private theorem w8148_0007_piece28 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 28=true := by decide +kernel
private theorem w8148_0007_piece29 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 29=true := by decide +kernel
private theorem w8148_0007_piece30 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 30=true := by decide +kernel
private theorem w8148_0007_piece31 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 31=true := by decide +kernel
private theorem w8148_0007 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 7=true :=
  (join_windows (step := 48) (j := 7) (join_windows (step := 24) (j := 14) w8148_0007_piece28 w8148_0007_piece29) (join_windows (step := 24) (j := 15) w8148_0007_piece30 w8148_0007_piece31))

private theorem w8148_0008_piece32 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 32=true := by decide +kernel
private theorem w8148_0008_piece33 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 33=true := by decide +kernel
private theorem w8148_0008_piece34 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 34=true := by decide +kernel
private theorem w8148_0008_piece35 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 35=true := by decide +kernel
private theorem w8148_0008 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 8=true :=
  (join_windows (step := 48) (j := 8) (join_windows (step := 24) (j := 16) w8148_0008_piece32 w8148_0008_piece33) (join_windows (step := 24) (j := 17) w8148_0008_piece34 w8148_0008_piece35))

private theorem w8148_0009_piece36 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 36=true := by decide +kernel
private theorem w8148_0009_piece37 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 37=true := by decide +kernel
private theorem w8148_0009_piece38 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 38=true := by decide +kernel
private theorem w8148_0009_piece39 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 39=true := by decide +kernel
private theorem w8148_0009 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 9=true :=
  (join_windows (step := 48) (j := 9) (join_windows (step := 24) (j := 18) w8148_0009_piece36 w8148_0009_piece37) (join_windows (step := 24) (j := 19) w8148_0009_piece38 w8148_0009_piece39))

private theorem w8148_0010_piece40 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 40=true := by decide +kernel
private theorem w8148_0010_piece41 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 41=true := by decide +kernel
private theorem w8148_0010_piece42 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 42=true := by decide +kernel
private theorem w8148_0010_piece43 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 43=true := by decide +kernel
private theorem w8148_0010 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 10=true :=
  (join_windows (step := 48) (j := 10) (join_windows (step := 24) (j := 20) w8148_0010_piece40 w8148_0010_piece41) (join_windows (step := 24) (j := 21) w8148_0010_piece42 w8148_0010_piece43))

private theorem w8148_0011_piece44 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 44=true := by decide +kernel
private theorem w8148_0011_piece45 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 45=true := by decide +kernel
private theorem w8148_0011_piece46 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 46=true := by decide +kernel
private theorem w8148_0011_piece47 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 47=true := by decide +kernel
private theorem w8148_0011 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 11=true :=
  (join_windows (step := 48) (j := 11) (join_windows (step := 24) (j := 22) w8148_0011_piece44 w8148_0011_piece45) (join_windows (step := 24) (j := 23) w8148_0011_piece46 w8148_0011_piece47))

private theorem w8148_0012_piece48 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 48=true := by decide +kernel
private theorem w8148_0012_piece49 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 49=true := by decide +kernel
private theorem w8148_0012_piece50 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 50=true := by decide +kernel
private theorem w8148_0012_piece51 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 51=true := by decide +kernel
private theorem w8148_0012 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 12=true :=
  (join_windows (step := 48) (j := 12) (join_windows (step := 24) (j := 24) w8148_0012_piece48 w8148_0012_piece49) (join_windows (step := 24) (j := 25) w8148_0012_piece50 w8148_0012_piece51))

private theorem w8148_0013_piece52 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 52=true := by decide +kernel
private theorem w8148_0013_piece53 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 53=true := by decide +kernel
private theorem w8148_0013_piece54 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 54=true := by decide +kernel
private theorem w8148_0013_piece55 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 55=true := by decide +kernel
private theorem w8148_0013 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 13=true :=
  (join_windows (step := 48) (j := 13) (join_windows (step := 24) (j := 26) w8148_0013_piece52 w8148_0013_piece53) (join_windows (step := 24) (j := 27) w8148_0013_piece54 w8148_0013_piece55))

private theorem w8148_0014_piece56 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 56=true := by decide +kernel
private theorem w8148_0014_piece57 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 57=true := by decide +kernel
private theorem w8148_0014_piece58 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 58=true := by decide +kernel
private theorem w8148_0014_piece59 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 59=true := by decide +kernel
private theorem w8148_0014 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 14=true :=
  (join_windows (step := 48) (j := 14) (join_windows (step := 24) (j := 28) w8148_0014_piece56 w8148_0014_piece57) (join_windows (step := 24) (j := 29) w8148_0014_piece58 w8148_0014_piece59))

private theorem w8148_0015_piece60 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 60=true := by decide +kernel
private theorem w8148_0015_piece61 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 61=true := by decide +kernel
private theorem w8148_0015_piece62 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 62=true := by decide +kernel
private theorem w8148_0015_piece63 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 63=true := by decide +kernel
private theorem w8148_0015 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 15=true :=
  (join_windows (step := 48) (j := 15) (join_windows (step := 24) (j := 30) w8148_0015_piece60 w8148_0015_piece61) (join_windows (step := 24) (j := 31) w8148_0015_piece62 w8148_0015_piece63))

private theorem w8148_0016_piece64 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 64=true := by decide +kernel
private theorem w8148_0016_piece65 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 65=true := by decide +kernel
private theorem w8148_0016_piece66 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 66=true := by decide +kernel
private theorem w8148_0016_piece67 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 67=true := by decide +kernel
private theorem w8148_0016 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 16=true :=
  (join_windows (step := 48) (j := 16) (join_windows (step := 24) (j := 32) w8148_0016_piece64 w8148_0016_piece65) (join_windows (step := 24) (j := 33) w8148_0016_piece66 w8148_0016_piece67))

private theorem w8148_0017_piece68 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 68=true := by decide +kernel
private theorem w8148_0017_piece69 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 69=true := by decide +kernel
private theorem w8148_0017_piece70 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 70=true := by decide +kernel
private theorem w8148_0017_piece71 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 71=true := by decide +kernel
private theorem w8148_0017 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 17=true :=
  (join_windows (step := 48) (j := 17) (join_windows (step := 24) (j := 34) w8148_0017_piece68 w8148_0017_piece69) (join_windows (step := 24) (j := 35) w8148_0017_piece70 w8148_0017_piece71))

private theorem w8148_0018_piece72 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 72=true := by decide +kernel
private theorem w8148_0018_piece73 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 73=true := by decide +kernel
private theorem w8148_0018_piece74 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 74=true := by decide +kernel
private theorem w8148_0018_piece75 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 75=true := by decide +kernel
private theorem w8148_0018 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 18=true :=
  (join_windows (step := 48) (j := 18) (join_windows (step := 24) (j := 36) w8148_0018_piece72 w8148_0018_piece73) (join_windows (step := 24) (j := 37) w8148_0018_piece74 w8148_0018_piece75))

private theorem w8148_0019_piece76 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 76=true := by decide +kernel
private theorem w8148_0019_piece77 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 77=true := by decide +kernel
private theorem w8148_0019_piece78 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 78=true := by decide +kernel
private theorem w8148_0019_piece79 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 79=true := by decide +kernel
private theorem w8148_0019 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 19=true :=
  (join_windows (step := 48) (j := 19) (join_windows (step := 24) (j := 38) w8148_0019_piece76 w8148_0019_piece77) (join_windows (step := 24) (j := 39) w8148_0019_piece78 w8148_0019_piece79))

private theorem w8148_0020_piece80 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 80=true := by decide +kernel
private theorem w8148_0020_piece81 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 81=true := by decide +kernel
private theorem w8148_0020_piece82 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 82=true := by decide +kernel
private theorem w8148_0020_piece83 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 83=true := by decide +kernel
private theorem w8148_0020 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 20=true :=
  (join_windows (step := 48) (j := 20) (join_windows (step := 24) (j := 40) w8148_0020_piece80 w8148_0020_piece81) (join_windows (step := 24) (j := 41) w8148_0020_piece82 w8148_0020_piece83))

private theorem w8148_0021_piece84 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 84=true := by decide +kernel
private theorem w8148_0021_piece85 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 85=true := by decide +kernel
private theorem w8148_0021_piece86 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 86=true := by decide +kernel
private theorem w8148_0021_piece87 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 87=true := by decide +kernel
private theorem w8148_0021 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 21=true :=
  (join_windows (step := 48) (j := 21) (join_windows (step := 24) (j := 42) w8148_0021_piece84 w8148_0021_piece85) (join_windows (step := 24) (j := 43) w8148_0021_piece86 w8148_0021_piece87))

private theorem w8148_0022_piece88 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 88=true := by decide +kernel
private theorem w8148_0022_piece89 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 89=true := by decide +kernel
private theorem w8148_0022_piece90 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 90=true := by decide +kernel
private theorem w8148_0022_piece91 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 91=true := by decide +kernel
private theorem w8148_0022 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 22=true :=
  (join_windows (step := 48) (j := 22) (join_windows (step := 24) (j := 44) w8148_0022_piece88 w8148_0022_piece89) (join_windows (step := 24) (j := 45) w8148_0022_piece90 w8148_0022_piece91))

private theorem w8148_0023_piece92 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 92=true := by decide +kernel
private theorem w8148_0023_piece93 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 93=true := by decide +kernel
private theorem w8148_0023_piece94 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 94=true := by decide +kernel
private theorem w8148_0023_piece95 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 95=true := by decide +kernel
private theorem w8148_0023 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 23=true :=
  (join_windows (step := 48) (j := 23) (join_windows (step := 24) (j := 46) w8148_0023_piece92 w8148_0023_piece93) (join_windows (step := 24) (j := 47) w8148_0023_piece94 w8148_0023_piece95))

private theorem w8148_0024_piece96 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 96=true := by decide +kernel
private theorem w8148_0024_piece97 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 97=true := by decide +kernel
private theorem w8148_0024_piece98 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 98=true := by decide +kernel
private theorem w8148_0024_piece99 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 24 99=true := by decide +kernel
private theorem w8148_0024 : Machine.window 11 1 Numbers.base8148 PriceData.ledger8148 96 24=true :=
  (join_windows (step := 48) (j := 24) (join_windows (step := 24) (j := 48) w8148_0024_piece96 w8148_0024_piece97) (join_windows (step := 24) (j := 49) w8148_0024_piece98 w8148_0024_piece99))

theorem batch8148_0000 : Machine.batch 11 1 Numbers.base8148 PriceData.ledger8148 96 0 25=true :=
  (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow (Machine.grow rfl w8148_0000) w8148_0001) w8148_0002) w8148_0003) w8148_0004) w8148_0005) w8148_0006) w8148_0007) w8148_0008) w8148_0009) w8148_0010) w8148_0011) w8148_0012) w8148_0013) w8148_0014) w8148_0015) w8148_0016) w8148_0017) w8148_0018) w8148_0019) w8148_0020) w8148_0021) w8148_0022) w8148_0023) w8148_0024)

end Levine.BookPair.IntegerChecks
